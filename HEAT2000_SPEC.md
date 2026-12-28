# BritMax F1 Stock Cars — NASCAR Heat 2000 spec (Richard, 27 Dec 2026)

Must feel like NASCAR Heat 2000, BriSCA F1: chase camera, pack racing, contact/bumping, damage, heats/consolation/final/Grand National, graded starts, roof colours, season points.
All-new track set, paper-clip ovals, anti-clockwise/counter-clockwise (left turns), 4 shale + 4 tarmac, outside fence only (armco/concrete/post-wire), slippy centre, no inside fence.
Cars accurate BriSCA F1: front V8 RWD, open wheels, central driver, roll cage, bumpers, nerf rails, roof wing (tall shale sail / low tarmac), at least 5 selectable, heats 20+, championship more.
Multiplayer: easy server setup. Web build phone playable, no download, Google Sites embed. Candidate: Godot web export + WebSocket relay, or Three.js + WebSocket; rooms by code, host/join, AI fill.
Assets: original only. Do NOT port/copy ModSquad or other mod-library tracks/assets without explicit licence — build original tracks inspired by BriSCA layouts/facts.
Gemini: grunt code/design in GitHub britmax/britmax-f1-stock-cars; Brit-Max briefs locked decisions, checks, tests controls/direction/fence/pace before reporting done.

## Richard additions 27 Dec 2026 23:56
Standalone, not for profit, fun with friends. Easy creator mode: grade colours, mix liveries/own style, modern skins. Downloadable offline play. Online = demo game, one track, easy multiplayer server/room code. Controls: PlayStation + Xbox controllers (Gamepad API), keyboard, touch. Locked differential handling. BriSCA F1 gears (2 forward + reverse, Doug Nash style) including rev limiter.
Track porting filter: only tracks max 600m and under (BriSCA quarter-mile ~402m typical), counter-clockwise, permission/readme checked.
Platform: Windows 7 and upwards offline downloadable; online one-track demo. Engine choice must support Win7 (Godot 3.x GLES2 candidate) + web demo + Gamepad.

Track set (Richard 28 Dec 2026): Old Coventry, Belle Vue, Long Eaton, Leicester. Current Scunthorpe, Kings Lynn, Sheffield, Northampton, Buxton, Hednesford Hills, Mildenhall, Mendips, Skegness, Aldershot, Foxhall. Outlaw extras Ringwood, Grimley, Brampton, Swaffham, Trent. Research reference photos/details appearance size type; only <=600m port.
Extra tracks: Cowdenbeath, Lochgelly, Knockhill tri-oval. Euro Venray, Texel, FAC Circuit Blauwhuis, Austrian F2 stock car track. Fantasy Leicester Speedway armco, Oxford Speedway armco.

Flags (Richard 28 Dec 2026): visible from starter podium (3D animated flag + HUD). Blocked track forces yellow; car upside down enforces yellow. Green go/continue. Yellow static stationary car, no overtaking localised incident. Yellow waved slow to 5mph prepare stop. Black retire car to infield. British flag race at half way. Chequered flag winner crossed line. Red+chequered end of race.
Starts: grid order, rolling start, single-file restarts after 5 laps (Richard 28 Dec 2026).
Starting grid spacing: 7 car lengths between cars.

Name (Richard 28 Dec 2026): V8 Stox Racing (VSR), avoid copyright/formula/series issues until approval granted. Season follows similar championships to BriSCA F1 structure with generic names until approval: national points, world final, British championship, European, UK open, shootout/series, track championships - verify exact structure research, do not use protected branding in public build without approval.
Final name: V8SR — V8 Stox Racing (Richard chose 28 Dec 2026).
UI/menu: modern metallic and muddy (dark steel, brushed metal, shale splatter, gold/silver accents, readable phone/TV/controller navigation).
Track scenes: 2D cardboard-cutout look-3D (billboards/layers) for performance Win7; venue select aerial shot photo-quality (original render or licensed photo only).
