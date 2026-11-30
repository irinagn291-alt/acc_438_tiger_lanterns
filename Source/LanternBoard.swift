import Foundation

struct CourtyardLevel {
    enum Wiring: Int, CaseIterable {
        case cross, diagonal, horizontal, vertical, star, alternating

        func mask(at tile: Int) -> Int {
            (0..<9).reduce(0) { bits, other in
                let x = abs(tile % 3 - other % 3)
                let y = abs(tile / 3 - other / 3)
                let connected: Bool
                switch self {
                case .cross: connected = x + y <= 1
                case .diagonal: connected = (x == 1 && y == 1) || x+y == 0
                case .horizontal: connected = y == 0 || (x == 0 && y == 1)
                case .vertical: connected = x == 0 || (y == 0 && x == 1)
                case .star: connected = tile % 2 == 0 ? x+y <= 1 : (x == 1 && y == 1) || x+y == 0
                case .alternating: connected = tile % 2 == 0 ? y == 0 : x == 0
                }
                return connected ? bits | (1 << other) : bits
            }
        }
        func effect(_ taps: Int) -> Int {
            (0..<9).reduce(0) { taps & (1 << $1) == 0 ? $0 : $0 ^ mask(at: $1) }
        }
    }

    let wiring: Wiring
    let opening: Int
    let goal: Int
    var par: Int { solution(for: opening).nonzeroBitCount }
    func solution(for board: Int) -> Int {
        Self.solutions[wiring.rawValue][board ^ goal]!
    }
    static let solutions = Wiring.allCases.map { wiring in
        var shortest = [Int:Int]()
        for mask in 0..<512 {
            let effect = wiring.effect(mask)
            if mask.nonzeroBitCount < (shortest[effect]?.nonzeroBitCount ?? 10) { shortest[effect] = mask }
        }
        return shortest
    }
    static let chapters = ["Paper gate","Lotus pond","Silk arcade","Bell tower","Moon bridge","Night parade"]
    static let rules = ["Cross • switch the lamp and its four neighbours.","Diamond • switch the lamp and its diagonal neighbours.","Ribbon • switch the whole row and the lamps immediately above and below.","Column • switch the whole column and the lamps immediately left and right.","Mosaic • corner and centre lamps use a cross. Edge lamps use diagonals.","Weave • corner and centre lamps switch a row. Edge lamps switch a column."]
    static let chapterSize = 16
    static let all: [Self] = {
        // Keep the twelve original puzzles in place for existing saves.
        let originals = [[4],[0,8],[1,6],[4,2,8],[0,3,7],[2,4,6],[0,1,5,7],[1,2,3,8],[3,4,6,7],[0,2,3,5,8],[1,2,4,6,7],[0,3,5,7,8]]
        let old = originals.map { $0.reduce(0) { $0 | (1 << $1) } }
        var levels = [Self]()
        for wiring in Wiring.allCases {
            let table = solutions[wiring.rawValue]
            let effects = table.keys.filter { $0 != 0 }.sorted { a,b in
                let ac = table[a]!.nonzeroBitCount, bc = table[b]!.nonzeroBitCount
                return ac == bc ? ((a*157)%521 < (b*157)%521) : ac < bc
            }
            for i in 0..<chapterSize {
                let goal = wiring == .cross || i < 4 ? 511 : [341,186,273,365][i%4]
                let effect: Int
                if wiring == .cross && i < old.count { effect = wiring.effect(old[i]) }
                else if wiring == .cross {
                    effect = Array(effects.filter { !old.contains(table[$0]!) }.suffix(4))[i - old.count]
                } else { effect = effects[i * (effects.count-1) / (chapterSize-1)] }
                levels.append(Self(wiring:wiring, opening:goal ^ effect, goal:goal))
            }
        }
        return levels
    }()
}

struct LampRun: Codable {
    var route = 0
    var taps = 0
    var moves = 0
    var usedHint = false
    var level: CourtyardLevel { CourtyardLevel.all[route] }
    var board: Int { level.opening ^ level.wiring.effect(taps) }
    var solved: Bool { board == level.goal }
    mutating func tap(_ tile: Int) {
        guard !solved else { return }
        taps ^= 1 << tile
        moves += 1
    }
}

struct LampJournal: Codable {
    var campaign = LampRun()
    var challenge = LampRun()
    var challengeDay = ""
    var days = Set<String>()
    var best = [Int:Int]()
    var unassisted = Set<Int>()

    static func load(_ data: Data) -> Self {
        if let journal = try? JSONDecoder().decode(Self.self, from:data) { return journal }
        struct Old: Decodable { let route:Int; let taps:Int; let moves:Int; let best:[Int:Int] }
        var journal = Self()
        if let old = try? JSONDecoder().decode(Old.self, from:data), (0..<12).contains(old.route) {
            journal.campaign = LampRun(route:old.route,taps:old.taps,moves:old.moves)
            journal.best = old.best.filter { (0..<12).contains($0.key) }
        }
        return journal
    }
    mutating func tap(_ tile: Int, daily: Bool) {
        var run = daily ? challenge : campaign
        guard !run.solved else { return }
        run.tap(tile)
        if daily {
            challenge = run
            if run.solved && !run.usedHint && run.moves == run.level.par { days.insert(challengeDay) }
        } else {
            campaign = run
            if run.solved {
                best[run.route] = min(best[run.route] ?? run.moves, run.moves)
                if !run.usedHint && run.moves == run.level.par { unassisted.insert(run.route) }
            }
        }
    }
}
