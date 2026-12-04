<!-- gf-brief source=6d6d0e7b23b2f0d0bc668b90e57995bdf400b6c8fa34526927e7dc4cf7480e68 written=2026-11-30T21:20:40+03:00 -->
# Tiger Lanterns

## What it is

Tiger Lanterns is a logic puzzle game in which tapping a lantern switches it and other lanterns on a 3×3 board. It is for players who enjoy working out patterns, solving short puzzles, and trying to match the fewest possible moves.

## Launch and onboarding

1. The system launch screen gives way directly to the home screen. There is no welcome sequence, tutorial overlay, or setup prompt.
2. On a fresh install, the home screen shows “Tiger Lanterns”, “Play courtyard 1”, and “Festival map” with “0 / 96”. Each of the six districts shows “0/16”. The map also offers “Daily challenge” and “Festival honours” (“Festival honors” in U.S. English).
3. Tapping “Play courtyard 1” opens “Courtyard 1” in “Paper gate”. The board shows “Cross • switch the lamp and its four neighbours.” in British English, “Light every lantern.”, “Moves 0”, “Par 1”, “Hint”, and “Restart”. Tapping the centre lantern solves it in one move. The board then shows “Courtyard illuminated” and “Next courtyard”.

## Screens

Braces in quoted labels mark a changing number. The braces themselves do not appear in the app. The home screen leads to the other screens through buttons. There is no tab bar.

### “Tiger Lanterns” and “Festival map”

- “Play courtyard {number}” opens the current campaign courtyard, with its board and move count as last played. It starts at “Play courtyard 1”.
- The “Festival map” count shows distinct campaign courtyards solved out of 96, for example “0 / 96”.
- The six district buttons are “Paper gate”, “Lotus pond”, “Silk arcade”, “Bell tower”, “Moon bridge”, and “Night parade”. Each opens that district’s courtyard grid and shows its completion count out of 16, for example “0/16”. All six can be opened immediately.
- “Daily challenge” opens the current day’s board.
- “Festival honours” (“Festival honors” in U.S. English) opens the milestone screen.

### District grid

The navigation title is “Festival map”. The page heading is the selected district’s name. Each district has 16 buttons labelled “Courtyard {number}” with “Par {number}” underneath. A flame marks a courtyard already solved in the campaign. A diamond marks one still unsolved.

| District heading | Courtyard buttons |
|---|---|
| “Paper gate” | “Courtyard 1” through “Courtyard 16” |
| “Lotus pond” | “Courtyard 17” through “Courtyard 32” |
| “Silk arcade” | “Courtyard 33” through “Courtyard 48” |
| “Bell tower” | “Courtyard 49” through “Courtyard 64” |
| “Moon bridge” | “Courtyard 65” through “Courtyard 80” |
| “Night parade” | “Courtyard 81” through “Courtyard 96” |

Tapping a courtyard opens it, even if earlier courtyards are unsolved. The system back chevron returns to the home screen.

### “Courtyard {number}”

The navigation bar shows the courtyard number. The page shows its district name, one wiring rule, and either “Light every lantern.” or “Only lamps marked with a star should glow.” The first 16 courtyards and the first four in each later district use the all-lit goal. The remaining courtyards use stars to mark which lanterns must be lit.

| District | Rule shown in British English |
|---|---|
| “Paper gate” | “Cross • switch the lamp and its four neighbours.” |
| “Lotus pond” | “Diamond • switch the lamp and its diagonal neighbours.” |
| “Silk arcade” | “Ribbon • switch the whole row and the lamps immediately above and below.” |
| “Bell tower” | “Column • switch the whole column and the lamps immediately left and right.” |
| “Moon bridge” | “Mosaic • corner and centre lamps use a cross. Edge lamps use diagonals.” |
| “Night parade” | “Weave • corner and centre lamps switch a row. Edge lamps switch a column.” |

- The nine lanterns are icon buttons. Their accessibility labels run from “Lantern 1” through “Lantern 9”, with values “Lit” and “Unlit”. Tapping one switches its state and the connected lanterns according to the rule.
- “Moves {number}” counts taps in the current attempt. “Par {number}” gives the fewest moves needed from the starting board.
- “Hint” outlines one lantern that can be tapped next on a shortest route from the current board. The player makes the move.
- “Restart” immediately restores this courtyard’s starting board, resets the move count to “Moves 0”, and clears hint use for the new attempt.
- “Courtyard illuminated” appears when the goal is met. “Next courtyard” then opens the next numbered courtyard in the same screen, including across district boundaries. It appears through “Courtyard 95”.
- The system back control returns to the screen that opened the board. When opened from a district, that screen is titled “Festival map”.

### “Daily challenge”

The page shows the assigned courtyard’s district, wiring rule, goal, nine lantern buttons, “Moves {number}”, and “Par {number}”. The lanterns work as in the campaign. “Restart” resets today’s board and move count. The system back chevron returns to the home screen.

Completing the board shows “Courtyard illuminated” plus “Daily seal earned” if that day’s seal has been earned, or “Try again at par for the daily seal.” if it has yet to be earned. The daily board offers “Restart” and back navigation after completion.

### “Festival honours” / “Festival honors”

The navigation title is “Tiger Lanterns”. The page heading is “Festival honours” in British English and “Festival honors” in U.S. English. Five read-only rows show a count and a badge. A rosette replaces the diamond when the target is reached.

| Row label | Fresh-install count |
|---|---|
| “Light your first courtyard” | “0 / 1” |
| “Solve a courtyard in every district” | “0 / 6” |
| “Finish 24 at par without hints” | “0 / 24” |
| “Earn seven daily seals” | “0 / 7” |
| “Light all 96 courtyards” | “0 / 96” |

The system back chevron returns to the home screen.

## Features

- “Festival map” with 96 playable courtyards across six districts, all available from the start.
- Six wiring rules, with boards that ask players to light every lantern or only the starred lanterns.
- “Moves” and “Par” counters, plus “Hint”, “Restart”, and “Next courtyard” in the campaign.
- “Daily challenge” with one seal per date for solving in exactly the fewest possible moves.
- “Festival honours” with five milestones for campaign completion, district coverage, at-par finishes without hints, and daily seals.
- Automatic resume for the current campaign attempt and the current day’s challenge.

## Behaviours that can look like bugs

- “Next courtyard” appears only after “Courtyard illuminated”. The board can be completed above “Par {number}” and still advance. After “Courtyard 96”, use the back control to return to the map or home screen.
- When “Courtyard illuminated” appears, the lanterns stop responding and “Hint” becomes disabled in the campaign. Tap “Restart” to replay or “Next courtyard” to advance where available.
- “Hint” highlights a lantern without switching it or adding a move. Tap the outlined lantern to act on it. An attempt that used “Hint” can still count as a solved courtyard. To qualify that courtyard for “Finish 24 at par without hints”, use “Restart” and solve at par without tapping “Hint”.
- “Only lamps marked with a star should glow.” requires every starred lantern to be lit and every unstarred lantern to be dark. Lighting all nine leaves that goal unfinished.
- “Restart” resets the current attempt immediately. Counts for previously solved courtyards and earned seals stay in place. Choosing a different campaign courtyard or tapping “Next courtyard” replaces the current campaign attempt, so returning to the previous board through the map starts it again.
- “Daily challenge” has no “Hint” or “Next courtyard”. If “Try again at par for the daily seal.” appears, tap “Restart” and solve in exactly the displayed “Par {number}”. A seal already earned that day stays earned, and replaying the board cannot earn another seal for the same date. Opening the challenge on a different date replaces the previous daily attempt. The same puzzle can occur on different dates.
- The map starts at “0 / 96” and “0/16” per district. Solving a campaign courtyard increases those counts once for that courtyard. Solving a daily board affects daily seals. The milestone rows start at zero and stop increasing visually when they reach their displayed targets.

## Starter content and resume

All 96 built-in courtyards are available on a fresh install, with no sample completions or pre-earned seals. “Play courtyard 1” starts with four dark lanterns directly above, below, left, and right of the centre lantern, with the other five lit.

The app opens to the home screen each time it launches. “Play courtyard {number}” resumes the current campaign board with its move count, including a solved board awaiting “Next courtyard”. “Daily challenge” resumes the same date’s board and move count. A visible hint outline clears when reopening the board, while the attempt still records that a hint was used.

## Permissions

None.

## Absent

- Login or accounts
- In-app purchases
- Ads
- Analytics
- User-generated content
- Account deletion flow
- App Tracking Transparency prompt

## Data and support

Campaign progress, the current campaign and daily boards, best campaign move counts, and earned daily seals stay on the device. The app has no settings screen or on-screen contact or support control.

## Scanning and health

None.

## Platform

The app supports iPhone and iPad and requires iOS 17.0 or iPadOS 17.0. The build declares portrait, upside-down portrait, and both landscape orientations, subject to the device’s supported orientations. At wider window sizes the home artwork and map sit side by side.

The home-screen app icon name is “Tiger Lanterns”. In-game text follows the app language. Available localizations include English, U.S. English, U.K. English, Saudi Arabic, and Traditional Chinese. The same gameplay is available across regions. The daily puzzle is chosen by date.

U.S. English uses “Festival honors” and the following rule variants. Other English gameplay text is shared.

- “Cross • switch the lamp and its four neighbors.”
- “Diamond • switch the lamp and its diagonal neighbors.”
- “Mosaic • corner and center lamps use a cross. Edge lamps use diagonals.”
- “Weave • corner and center lamps switch a row. Edge lamps switch a column.”

| English reference | Saudi Arabic | Traditional Chinese |
|---|---|---|
| “Tiger Lanterns” | “فوانيس النمر” | “虎燈庭院” |
| “Play courtyard {number}” | “العب في الفناء {number}” | “挑戰庭院 {number}” |
| “Festival map” | “خريطة المهرجان” | “燈會地圖” |
| “Paper gate” | “بوابة الورق” | “紙燈門” |
| “Lotus pond” | “بركة اللوتس” | “荷花池” |
| “Silk arcade” | “رواق الحرير” | “絲綢長廊” |
| “Bell tower” | “برج الجرس” | “鐘樓” |
| “Moon bridge” | “جسر القمر” | “月橋” |
| “Night parade” | “الموكب الليلي” | “夜間巡遊” |
| “Daily challenge” | “تحدي اليوم” | “每日挑戰” |
| “Festival honours” | “أوسمة المهرجان” | “燈會勳章” |
| “Courtyard {number}” | “الفناء {number}” | “庭院 {number}” |
| “Cross • switch the lamp and its four neighbours.” | “صليب • بدّل الفانوس وجيرانه الأربعة المتعامدين معه.” | “十字：切換本燈與上下左右相鄰的燈。” |
| “Diamond • switch the lamp and its diagonal neighbours.” | “مُعيّن • بدّل الفانوس وجيرانه على الأقطار.” | “菱形：切換本燈與斜角相鄰的燈。” |
| “Ribbon • switch the whole row and the lamps immediately above and below.” | “شريط • بدّل الصف كله والفانوسين الملاصقين من الأعلى والأسفل.” | “橫帶：切換整列橫排，以及正上方和正下方相鄰的燈。” |
| “Column • switch the whole column and the lamps immediately left and right.” | “عمود • بدّل العمود كله والفانوسين الملاصقين يمينًا ويسارًا.” | “直柱：切換整條直排，以及左右相鄰的燈。” |
| “Mosaic • corner and centre lamps use a cross. Edge lamps use diagonals.” | “فسيفساء • فوانيس الزوايا والوسط تبدّل بشكل صليب، وفوانيس الحواف تبدّل بشكل قطري.” | “鑲嵌：四角與中心使用十字，邊緣中點使用菱形。” |
| “Weave • corner and centre lamps switch a row. Edge lamps switch a column.” | “نسيج • فوانيس الزوايا والوسط تبدّل صفًا، وفوانيس الحواف تبدّل عمودًا.” | “交織：四角與中心切換橫排，邊緣中點切換直排。” |
| “Light every lantern.” | “أضئ جميع الفوانيس.” | “點亮每一盞燈。” |
| “Only lamps marked with a star should glow.” | “أضئ الفوانيس المعلّمة بنجمة فقط.” | “只點亮標有星號的燈。” |
| “Lantern {number}” | “فانوس {number}” | “燈籠 {number}” |
| “Lit” | “مضاء” | “已亮” |
| “Unlit” | “مطفأ” | “未亮” |
| “Moves {number}” | “الحركات {number}” | “步數 {number}” |
| “Par {number}” | “الحدّ الأمثل {number}” | “最少 {number} 步” |
| “Hint” | “تلميح” | “提示” |
| “Restart” | “البدء من جديد” | “重新開始” |
| “Courtyard illuminated” | “أُضيء الفناء” | “庭院已全部點亮” |
| “Next courtyard” | “الفناء التالي” | “下一座庭院” |
| “Daily seal earned” | “حصلت على ختم اليوم” | “已取得每日印章” |
| “Try again at par for the daily seal.” | “أعد المحاولة بالعدد الأمثل لتحصل على ختم اليوم.” | “再試一次，以最少步數取得每日印章。” |
| “Light your first courtyard” | “أضئ فناءك الأول” | “點亮第一座庭院” |
| “Solve a courtyard in every district” | “حلّ فناءً في كل حيّ” | “每區各解開一座庭院” |
| “Finish 24 at par without hints” | “أتمّ 24 فناءً بالحدّ الأمثل دون تلميحات” | “不用提示，以最少步數解開 24 座庭院” |
| “Earn seven daily seals” | “اكسب سبعة أختام يومية” | “獲得七枚每日印章” |
| “Light all 96 courtyards” | “أضئ الأفنية الـ96 كلها” | “點亮全部 96 座庭院” |

## Category

Games — Puzzle.
