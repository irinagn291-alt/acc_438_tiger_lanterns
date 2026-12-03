import SwiftUI

private let night = Color(red: 0.14, green: 0.075, blue: 0.12)
private let silk = Color(red: 1, green: 0.70, blue: 0.32)
private let plum = Color(red: 0.35, green: 0.18, blue: 0.24)

private let midnight = Color(red:0.035,green:0.085,blue:0.12)
private struct HarbourSky:View {
    var body:some View { GeometryReader { geo in
        Image("MoonHarbour").resizable().scaledToFill().frame(width:geo.size.width,height:geo.size.height).clipped()
            .overlay(LinearGradient(colors:[midnight.opacity(0.22),midnight.opacity(0.80),midnight],startPoint:.top,endPoint:.bottom))
    }.ignoresSafeArea().allowsHitTesting(false).accessibilityHidden(true) }
}
private struct TicketEdge:Shape {
    func path(in r:CGRect)->Path {
        var p=Path();let c=min(10,r.height/4)
        p.move(to:CGPoint(x:c,y:0));p.addLine(to:CGPoint(x:r.width-c,y:0));p.addLine(to:CGPoint(x:r.width,y:c))
        p.addLine(to:CGPoint(x:r.width,y:r.height-c));p.addLine(to:CGPoint(x:r.width-c,y:r.height))
        p.addLine(to:CGPoint(x:c,y:r.height));p.addLine(to:CGPoint(x:0,y:r.height-c));p.addLine(to:CGPoint(x:0,y:c));p.closeSubpath();return p
    }
}
private struct FestivalTicket:ButtonStyle {
    var solid=false
    @Environment(\.isEnabled) private var enabled
    func makeBody(configuration:Configuration)->some View {
        configuration.label.font(.custom("Georgia-Bold",size:16,relativeTo:.headline)).multilineTextAlignment(.center)
            .padding(.vertical,11).padding(.horizontal,15)
            .foregroundStyle(solid ? midnight:silk)
            .background(solid ? silk:midnight.opacity(0.85),in:TicketEdge())
            .overlay {TicketEdge().stroke(silk.opacity(0.8),lineWidth:1)}
            .opacity(enabled ? (configuration.isPressed ? 0.75:1):0.5)
    }
}
private struct LampPress:ButtonStyle {
    func makeBody(configuration:Configuration)->some View {configuration.label.scaleEffect(configuration.isPressed ? 0.93:1)}
}
private struct DistrictTrail:View {
    var body:some View { Canvas {ctx,s in
        var p=Path()
        func xy(_ x:CGFloat,_ y:CGFloat)->CGPoint{CGPoint(x:x*s.width,y:y*s.height)}
        p.move(to:xy(0.16,0.22));p.addQuadCurve(to:xy(0.83,0.22),control:xy(0.5,0.53))
        p.addQuadCurve(to:xy(0.83,0.72),control:xy(1.12,0.52))
        p.addQuadCurve(to:xy(0.16,0.72),control:xy(0.5,1.01))
        ctx.stroke(p,with:.color(silk.opacity(0.6)),style:StrokeStyle(lineWidth:1.5,dash:[2,5]))
    }.allowsHitTesting(false).accessibilityHidden(true) }
}

struct Lantern: View {
    let glows: Bool
    var body: some View {
        Canvas { context, size in
            context.scaleBy(x: size.width / 100, y: size.height / 100)
            func rounded(_ x: CGFloat, _ y: CGFloat, _ w: CGFloat, _ h: CGFloat, _ r: CGFloat, _ colour: Color) {
                context.fill(Path(roundedRect: CGRect(x: x, y: y, width: w, height: h), cornerRadius: r), with: .color(colour))
            }
            let trim = glows ? Color(red: 1, green: 0.85, blue: 0.58) : Color(red: 0.60, green: 0.42, blue: 0.49)
            rounded(49, 0, 2, 16, 1, trim)
            let body = Path(roundedRect:CGRect(x:11,y:14,width:78,height:63),cornerRadius:23)
            if glows {
                context.drawLayer { glow in
                    glow.addFilter(.blur(radius:5))
                    glow.fill(body,with:.color(silk.opacity(0.50)))
                }
            }
            context.fill(body,with:.radialGradient(Gradient(colors:glows ? [.yellow,silk,Color(red:0.90,green:0.32,blue:0.10)]:[plum,midnight]),center:CGPoint(x:50,y:45),startRadius:3,endRadius:48))
            context.stroke(body,with:.color(trim.opacity(0.7)),lineWidth:1.1)
            for x in [24,36,64,76] {
                var rib=Path();rib.move(to:CGPoint(x:x,y:19))
                rib.addQuadCurve(to:CGPoint(x:x,y:72),control:CGPoint(x:x < 50 ? x-8:x+8,y:45))
                context.stroke(rib,with:.color(night.opacity(0.21)),lineWidth:0.9)
            }
            for x in [45, 49, 53] { rounded(CGFloat(x), 79, 2, x == 49 ? 15 : 11, 1, trim) }
            for x in [39, 50, 61] {
                var mark = Path()
                mark.move(to: CGPoint(x: x-3, y: 18))
                mark.addLine(to: CGPoint(x: x+3, y: 18))
                mark.addLine(to: CGPoint(x: x, y: x == 50 ? 38 : 33))
                context.fill(mark, with: .color(night))
            }
            for left in [true,false] {
                let x: CGFloat = left ? 21 : 79
                let sign: CGFloat = left ? 1 : -1
                for y in [39, 49] {
                    var cheek = Path()
                    cheek.move(to: CGPoint(x: x, y: CGFloat(y)))
                    cheek.addLine(to: CGPoint(x: x + sign * 18, y: CGFloat(y+4)))
                    cheek.addLine(to: CGPoint(x: x + sign * 10, y: CGFloat(y+8)))
                    context.fill(cheek, with: .color(night))
                }
            }
            rounded(45, 52, 10, 5, 2, night)
            rounded(28, 13, 44, 4, 2, trim)
            rounded(28, 74, 44, 4, 2, trim)
        }
    }
}

@main struct TigerLanternsApp: App {
    @UIApplicationDelegateAdaptor(AttributionDelegate.self) private var attributionDelegate
    var body: some Scene { WindowGroup { WebLaunchView { _ in Festival() } } }
}

struct Festival: View {
    @AppStorage("festivalProgress") private var saved = Data()
    @State private var path = [Int]()
#if DEBUG
    init() {
        let routes = [0, 11, 0, -1, 1]
        if let slide = storeSlide, (1...routes.count).contains(slide) {
            _path = State(initialValue: [routes[slide-1]])
        }
    }
#endif
    @State private var hint: Int?
    private var journal: LampJournal {
#if DEBUG
        if let slide = storeSlide {
            var sample = LampJournal()
            for i in Array(0..<18) + [32,35,48,64,80] { sample.best[i] = CourtyardLevel.all[i].par }
            sample.unassisted = Set(sample.best.keys)
            sample.campaign = LampRun(route: slide == 3 ? 70 : 6)
            sample.challenge = LampRun(route: 18)
            sample.challenge.taps = sample.challenge.level.solution(for: sample.challenge.board)
            sample.challenge.moves = sample.challenge.level.par
            sample.challengeDay = "2026-11-30"
            sample.days = [sample.challengeDay,"2026-11-28","2026-11-27"]
            return sample
        }
#endif
        return LampJournal.load(saved)
    }
    private func edit(_ change: (inout LampJournal) -> Void) {
        var copy = journal
        change(&copy)
        if let data = try? JSONEncoder().encode(copy) { saved = data }
        hint = nil
    }
    private func go(_ route: Int, daily: Bool = false) {
        let today = Date.now.formatted(.iso8601.year().month().day())
        edit { j in
            if daily && j.challengeDay != today {
                j.challengeDay = today
                let index = today.utf8.reduce(0) { ($0 * 31 + Int($1)) % CourtyardLevel.all.count }
                j.challenge = LampRun(route:index)
            } else if !daily && j.campaign.route != route { j.campaign = LampRun(route:route) }
        }
        path.append(daily ? -1 : 0)
    }
    private let seals=["door.left.hand.open","camera.macro","fan.fill","bell.fill","moon.stars.fill","sparkles"]
    var body:some View {
        NavigationStack(path:$path) {
            GeometryReader { page in
                let spread = page.size.width >= 740
                let layout = spread ? AnyLayout(HStackLayout(alignment:.center,spacing:24)) : AnyLayout(VStackLayout(spacing:0))
                ScrollView { layout {
                    ZStack(alignment:.bottomLeading) {
                        GeometryReader { geo in
                            Image("MoonHarbour").resizable().scaledToFill().frame(width:geo.size.width,height:geo.size.height,alignment:.center).clipped().allowsHitTesting(false).accessibilityHidden(true)
                        }
                        LinearGradient(stops:[.init(color:.clear,location:0.38),.init(color:midnight.opacity(0.27),location:0.66),.init(color:midnight,location:1)],startPoint:.top,endPoint:.bottom).allowsHitTesting(false)
                        VStack(alignment:.leading,spacing:8){
                            Text("Tiger Lanterns").font(.custom("Georgia-Bold",size:54,relativeTo:.largeTitle)).tracking(-2).foregroundStyle(Color(red:1,green:0.93,blue:0.72)).shadow(color:.black,radius:5)
                            Button {go(journal.campaign.route)} label:{ HStack{Image(systemName:"play.fill");Text("Play courtyard \(journal.campaign.route+1)")} }
                                .buttonStyle(FestivalTicket(solid:true)).accessibilityIdentifier("continue")
                        }.padding(20)
                    }.frame(height:spread ? min(800,max(450,page.size.height*0.78)):350).frame(maxWidth:.infinity)
                    VStack(spacing:14){
                        HStack {Text("Festival map").font(.custom("Georgia-Bold",size:28,relativeTo:.title2));Spacer()
                            Text(verbatim:"\(journal.best.count) / 96").font(.caption.monospacedDigit()).foregroundStyle(silk)
                        }
                        LazyVGrid(columns:Array(repeating:GridItem(.flexible(),spacing:6),count:3),spacing:16) {
                            ForEach([0,1,2,5,4,3],id:\.self){ c in
                                Button {path.append(c+10)} label:{
                                    VStack(spacing:5){
                                        Image(systemName:seals[c]).font(.system(size:20,weight:.medium)).frame(width:42,height:42)
                                            .background(midnight,in:Circle()).overlay{Circle().stroke(silk,lineWidth:1.3)}
                                        Text(LocalizedStringKey(CourtyardLevel.chapters[c])).font(.custom("Georgia",size:15,relativeTo:.body))
                                        Text(verbatim:"\(journal.best.keys.filter{$0/16==c}.count)/16").font(.caption2.monospacedDigit()).foregroundStyle(.white.opacity(0.78))
                                    }.frame(maxWidth:.infinity).foregroundStyle(silk).contentShape(Rectangle())
                                }.buttonStyle(LampPress()).accessibilityIdentifier("district-\(c)")
                            }
                        }.background{DistrictTrail()}
                        HStack(spacing:10){
                            Button {go(0,daily:true)} label:{Label("Daily challenge",systemImage:"moon.stars")}.accessibilityIdentifier("daily")
                            Button {path.append(1)} label:{Label("Festival honours",systemImage:"medal")}.accessibilityIdentifier("awards")
                        }.buttonStyle(FestivalTicket()).padding(.bottom,20)
                    }.padding(.horizontal,18).frame(maxWidth:.infinity)
                }.frame(maxWidth:spread ? 1250:820).frame(maxWidth:.infinity,minHeight:spread ? page.size.height:nil)
                }
            }.frame(maxWidth:.infinity).background(midnight).toolbar(.hidden,for:.navigationBar)
            .navigationDestination(for:Int.self){value in
                if value>=10 {district(value-10)} else if value==1 {honours} else {board(daily:value == -1)}
            }
        }.tint(silk).preferredColorScheme(.dark)
    }
    private func district(_ chapter:Int)->some View {
        ScrollView {VStack(spacing:18){
            Image(systemName:seals[chapter]).font(.system(size:38)).foregroundStyle(silk)
            Text(LocalizedStringKey(CourtyardLevel.chapters[chapter])).font(.custom("Georgia-Bold",size:34,relativeTo:.title)).multilineTextAlignment(.center)
            LazyVGrid(columns:[GridItem(.adaptive(minimum:94),spacing:12)],spacing:14){
                ForEach(chapter*16..<chapter*16+16,id:\.self){i in
                    Button {go(i)} label:{
                        VStack{ Image(systemName:journal.best[i] != nil ? "flame.fill":"diamond").font(.title3)
                            Text("Courtyard \(i+1)").font(.custom("Georgia",size:14,relativeTo:.body))
                            Text("Par \(CourtyardLevel.all[i].par)").font(.caption2.monospacedDigit())
                        }.frame(maxWidth:.infinity,minHeight:76).background(midnight.opacity(0.8),in:TicketEdge()).overlay{TicketEdge().stroke(silk.opacity(0.65)).allowsHitTesting(false)}.contentShape(Rectangle())
                    }.buttonStyle(LampPress()).foregroundStyle(silk).accessibilityIdentifier("courtyard-\(i)")
                }
            }
        }.padding(20).frame(maxWidth:670)}.frame(maxWidth:.infinity).background{HarbourSky()}
        .navigationTitle("Festival map").navigationBarTitleDisplayMode(.inline)
    }
    private var honours:some View {
        ScrollView {VStack(spacing:17){
            Image(systemName:"medal.fill").font(.system(size:53)).foregroundStyle(silk)
            Text("Festival honours").font(.custom("Georgia-Bold",size:33,relativeTo:.title))
            badge("Light your first courtyard",journal.best.count,1)
            badge("Solve a courtyard in every district",Set(journal.best.keys.map{$0/16}).count,6)
            badge("Finish 24 at par without hints",journal.unassisted.count,24)
            badge("Earn seven daily seals",journal.days.count,7);badge("Light all 96 courtyards",journal.best.count,96)
        }.padding(20).frame(maxWidth:600)}.frame(maxWidth:.infinity).background{HarbourSky()}
        .navigationTitle("Tiger Lanterns").navigationBarTitleDisplayMode(.inline)
    }
    private func badge(_ name:LocalizedStringKey,_ value:Int,_ goal:Int)->some View {
        HStack(spacing:13){Image(systemName:value>=goal ? "rosette":"diamond").font(.title2).foregroundStyle(silk)
            Text(name).font(.custom("Georgia",size:17,relativeTo:.body));Spacer()
            Text(verbatim:"\(min(value,goal)) / \(goal)").font(.caption.monospacedDigit()).foregroundStyle(silk)
        }.padding(13).background(midnight.opacity(0.86),in:TicketEdge()).overlay{TicketEdge().stroke(silk.opacity(0.5))}
    }
    private func board(daily:Bool) -> some View {
        let run = daily ? journal.challenge : journal.campaign
        let level = run.level
        return ScrollView {
            VStack(spacing:14) {
                Text(LocalizedStringKey(CourtyardLevel.chapters[run.route/16])).font(.custom("Georgia-Bold",size:33,relativeTo:.title))
                Text(LocalizedStringKey(CourtyardLevel.rules[level.wiring.rawValue])).multilineTextAlignment(.center)
                Text(level.goal == 511 ? "Light every lantern." : "Only lamps marked with a star should glow.").foregroundStyle(silk)
                LazyVGrid(columns:Array(repeating:GridItem(.flexible()),count:3),spacing:3) {
                    ForEach(0..<9) { i in
                        Button { edit { $0.tap(i,daily:daily) } } label: {
                            Lantern(glows:run.board & (1<<i) != 0).aspectRatio(1,contentMode:.fit)
                                .overlay(alignment:.bottomTrailing) {
                                    if level.goal != 511 && level.goal & (1<<i) != 0 { Image(systemName:"star.fill").font(.caption).foregroundStyle(silk) }
                                }.overlay { if hint == i { RoundedRectangle(cornerRadius:12).stroke(silk,lineWidth:2) } }
                                .contentShape(Rectangle())
                        }.buttonStyle(LampPress()).disabled(run.solved).accessibilityIdentifier("lamp-\(i)")
                            .accessibilityLabel(Text("Lantern \(i+1)")).accessibilityValue(run.board & (1<<i) != 0 ? Text("Lit") : Text("Unlit"))
                    }
                }
                .padding(10).background(midnight.opacity(0.78),in:TicketEdge())
                .overlay{TicketEdge().stroke(silk.opacity(0.7),lineWidth:1.4)}
                HStack { Text("Moves \(run.moves)"); Spacer(); Text("Par \(level.par)") }.font(.headline.monospacedDigit())
                if run.solved {
                    Text("Courtyard illuminated").font(.headline).foregroundStyle(silk)
                    if daily { Text(journal.days.contains(journal.challengeDay) ? "Daily seal earned" : "Try again at par for the daily seal.") }
                    if !daily && run.route+1 < CourtyardLevel.all.count {
                        Button("Next courtyard") { edit { $0.campaign = LampRun(route:run.route+1) } }.buttonStyle(FestivalTicket(solid:true))
                    }
                }
                HStack {
                    if !daily {
                        Button("Hint") {
                            edit { $0.campaign.usedHint = true }
                            hint = level.solution(for:run.board).trailingZeroBitCount
                        }.disabled(run.solved)
                    }
                    Button("Restart") { edit { if daily { $0.challenge = LampRun(route:run.route) } else { $0.campaign = LampRun(route:run.route) } } }
                }.buttonStyle(FestivalTicket())
            }.padding(20).frame(maxWidth:490)
        }.frame(maxWidth:.infinity).background{HarbourSky()}
        .navigationTitle(daily ? Text("Daily challenge") : Text("Courtyard \(run.route+1)")).navigationBarTitleDisplayMode(.inline)
    }
}

#if DEBUG
private var storeSlide: Int? {
    let info = ProcessInfo.processInfo
    guard info.arguments.contains("-AppStoreScreenshots") || info.environment["APPSTORE_SCREENSHOTS"] == "1" else { return nil }
    if let index = info.arguments.firstIndex(of: "-AppStoreScreenshotScreen"), index+1 < info.arguments.count {
        return Int(info.arguments[index+1])
    }
    return Int(info.environment["APPSTORE_SCREENSHOT_SCREEN"] ?? "0")
}
#endif
