# CooldownTimeline 3 (CDTL3)

> **WoW:** Retail 12.1 (Midnight) · Classic Era · TBC Anniversary · MoP Classic · **World of Warcraft: Forever** · **Maintainer:** Nelnamara · **Original V2 author:** cliffclive · **Original author:** Vreenak (US-Remulos)

CooldownTimeline tracks your ability cooldowns as moving icons along a timeline bar. As a cooldown expires it slides toward a "ready" zone; when it comes off cooldown, a configurable alert plays. It also tracks item cooldowns, your buffs and debuffs, internal cooldowns, and optional GCD / health / power / swing tracking on the lane itself, with optional Masque skinning.

---

## Features

- **Visual cooldown timeline** — icons slide along a lane toward a "ready" marker as their cooldowns count down; optional bar frames show the same cooldowns as countdown bars
- **Auto-detection** — spells, items, buffs and debuffs are discovered as you use them; no manual setup required
- **Three lanes, three bar frames, three ready frames** — send each category (or individual spell) where you want it
- **Buff and debuff tracking** — your own buffs/debuffs counting down on a lane or bar
- **Combat timers (Retail, WoW: Forever)** — in combat, spell cooldowns follow the game's own timer at their real length, and buffs in the Cooldown Manager's Tracked Bars get an exact timer (experimental, on by default)
- **Flight timers** — a countdown to landing on every flight path, exact once you've flown the route (on by default; Global tab)
- **Works with CooldownCollaborator** — group cooldowns from the separate addon CooldownCollaborator show on your lanes, with each caster's name under their icon (see [below](#works-with-cooldowncollaborator))
- **Group play tools** — a Caster lane for other players' cooldowns, a Ready frame that shows every cooldown you pin, a Fight Timeline, a Burst pack for lust, Sated, trinkets and a potion, and a strip on your cooldown showing who you gave an external to
- **Easy start** — a short tour on first install, a Simple tab, and Starter, Healer, Tank and DPS setups you can preview and keep or undo
- **Ready alerts** — sound, flash and highlight when something comes off cooldown; each spell can have its own sound, or say its name out loud
- **The original looks** — eight highlight effects for the spells you mark Highlight (Glow, Pulse, Border, Border Pulse, Bounce, Shake, Scale, Flash Icon) with an Effect speed slider and round versions for round Masque skins, a Finish effect when an icon reaches the Ready end, a Show and hide tab on every frame, and up to five split marks per lane
- **Internal cooldown (ICD) and custom cooldowns** — add anything not auto-detected, including aura-triggered custom timers
- **Shared cooldown handling** — optionally tracks abilities that lock each other out
- **Lane tracking** — GCD, health, class power, combo points, mana/energy ticks, swing timers drawn on the lane bar
- **Edit Mode** — move and resize lanes, bar frames and ready frames in Blizzard's Edit Mode (Retail, Forever, TBC Anniversary, MoP Classic), with positions kept per Edit Mode layout
- **Quick Style** — one click restyles everything (CDTL3 Classic, Minimal, Blizzard Modern, Class Colours); copy all settings from one lane or frame to another
- **Colors your way** — per-lane and per-frame colors, class colors, spell-school colors, Dynamic Color as a bar nears ready, and a color of its own for any single spell, item or buff
- **Modern Blizzard bar textures** — the current unit-frame and cast bar art on clients that have it, alongside any SharedMedia texture
- **Per-spec profiles** — switch profile automatically with your specialization or talent group
- **Masque support** — skins all cooldown icons through Masque if installed
- **LibSharedMedia-3.0** — fonts, textures, sounds and borders from any SharedMedia pack
- **Minimap button** — left-click opens settings, right-click toggles frame lock, drag to reposition
- **One movable settings window** — every panel is a tab; per-character or shared profiles

---

## Requirements

- Any supported client (see [Client support](#client-support)) — all libraries are embedded, no dependencies
- [Masque](https://www.curseforge.com/wow/addons/masque) *(optional)* — skins cooldown icons
- CooldownCollaborator *(optional)* — shows group cooldowns on CDTL3's lanes (see [Works with CooldownCollaborator](#works-with-cooldowncollaborator))

---

## Installation

Install via the CurseForge or Wago app, or extract the release zip into your client's AddOns folder as a folder named exactly **`CooldownTimeline3`** (it should contain `CDTL3.lua`, the `.toc` files and the `Libs`/`Media` folders). One download works on all five clients:

| Client | AddOns folder |
|---|---|
| Retail (Midnight) | `World of Warcraft\_retail_\Interface\AddOns\` |
| MoP Classic | `World of Warcraft\_classic_\Interface\AddOns\` |
| TBC Anniversary | `World of Warcraft\_anniversary_\Interface\AddOns\` |
| Classic Era | `World of Warcraft\_classic_era_\Interface\AddOns\` |
| World of Warcraft: Forever | `World of Warcraft\_forever_\Interface\AddOns\` |

A GitHub source zip unpacks as `cdtl3-dev-<branch>` and won't show up in the AddOns list until the folder is renamed to `CooldownTimeline3`. New addons are only picked up on a full client restart, not `/reload`. On first install a short tour shows what the lane, the bars and the Ready frame are, then lets you lock the frames in place. If you skip it, the frames appear unlocked in the center — drag them into place, then `/cdtl3 lock`.

---

## Usage

Type `/cdtl3` to open the settings window. Cooldowns appear as you use abilities and items; buffs and debuffs appear as they land on you. Everything detected is listed under **Filters**, where you can enable, ignore, pin or highlight it and choose its lane, bar frame and ready frame. Long cooldowns and buffs are auto-**ignored** above a per-category threshold (Filters → Defaults → Ignore Threshold) — untick *Ignored* on an entry to show it.

### Slash Commands

Primary command is `/cdtl3` (or `/cooldowntimeline3`). The old `/cdtl2` / `/cooldowntimeline2` remain as legacy aliases.

- **`/cdtl3 help`** — List every subcommand with a line each
- **`/cdtl3`** — Open the settings window (movable; every panel is a tab)
- **`/cdtl3 lanes`** / **`ready`** / **`bars`** / **`filters`** / **`profiles`** — Jump straight to that tab
- **`/cdtl3 lock`** / **`/cdtl3 unlock`** — Lock the frames in place, or unlock them so you can drag them
- **`/cdtl3 test`** — Toggle test mode (fills the frames with sample icons)
- **`/cdtl3 minimap`** — Show/hide the minimap button (account-wide; also in the Global tab)
- **`/cdtl3 debug`** — Toggle debug mode (debug frame + chat diagnostics)
- **`/cdtl3 auras`** — Print every buff/debuff on you as CDTL3 sees it: readable or hidden by the game, saved or not, ignored, which lane, and whether it's assigned to your character. Use this first if a buff won't show up
- **`/cdtl3 oaf`** — Print the built-in spell list size, every saved "cooldown starts when used" spell (Nature's Swiftness, Presence of Mind, Stealth…) and the live state of those cooldowns. Use this if one of them goes straight to ready
- **`/cdtl3 combattimers`** — Print the combat timers status: on or off, how many spells and buffs are following the game's timer, the buffs in your Tracked Bars, and any errors. `/cdtl3 combattimers off` / `on` switch them (Retail and Forever)
- **`/cdtl3 report`** — Open a box with a ready-to-copy bug report (version, client, settings that differ from the defaults, recent errors). Paste it into your issue
- **`/cdtl3 log`** — Open a box with the errors CDTL3 caught quietly
- **`/cdtl3 perf`** — Print the update rate, CPU, memory and frame counts
- **`/cdtl3 tour`** — Take the three-step tour again
- **`/cdtl3 whatsnew`** — Open the What's new window with the changelog
- **`/cdtl3 help`** — List every command in chat. The **Help** tab in the settings window (also Alt-click on the minimap button) lists them with a Run button each

### Works with CooldownCollaborator

CooldownCollaborator is a separate addon that shares major group cooldowns between players who run it. CDTL3 and CooldownCollaborator work together: with both installed, CooldownCollaborator sends your group's cooldowns to CDTL3, and they show on CDTL3's lanes next to your own.

- **Whose cooldowns:** yours, and those of group members who also run CooldownCollaborator, wherever CooldownCollaborator is installed
- **Where they show:** Lane 1 by default. Choose another lane, bar frame and Ready frame, or switch them off, under **Filters › Defaults** (pick *Group cooldowns* in the list: *Enabled*, *Default Lane*, *Default Bar*, *Default Ready*)
- **Who cast it:** tick **Lanes › (a lane) › General › Caster lane** and each caster's name shows under their icon, in their class colour
- **On the other side:** in CooldownCollaborator's own settings, the checkbox *Show group cooldowns on CDTL3's lanes* sends its timers to CDTL3. It is on by default when CDTL3 is loaded
- **Without it:** on MoP Classic, TBC Anniversary and Classic Era, CDTL3 can read other players' raid cooldowns from the combat log by itself (**Filters › Defaults › Track raid cooldowns**). On Retail and WoW: Forever the game hides other players' casts, so their cooldowns need CooldownCollaborator on both players

### For addon authors

CDTL3 sends messages when a timer starts, becomes ready and ends, has a read-only API of what it tracks, and lets other addons add their own timers to the lanes (CooldownCollaborator does). See [Extending CDTL3](docs/EXTENDING.md).

### Settings Window

- **Simple** — the few settings most people change: what to track, timeline width, icon size, ready sound, lock button
- **Quick Style** — apply a ready-made look to every lane, bar frame and ready frame at once, or pick a Starter, Healer, Tank or DPS setup (Setup) and Keep or Undo it
- **Global / Colors** — when CDTL3 is active (always / in group / in instance), class and spell-school colors
- **Lanes** — size, position, direction, icon style, lane tracking (GCD, health, power, swing…)
- **Ready** — sound, flash and duration for ready alerts
- **Bar Frames** — bar texture, size, text and Dynamic Color
- **Filters** — every detected spell, item, buff and debuff, with per-entry settings (lane, bar, ready frame, highlight, custom cooldown, its own bar color); **Custom** for your own cooldowns and aura triggers
- **Profiles** — per-character or shared profiles, optionally one per specialization
- **Fight Timeline** — a strip from the pull to a set time, with a bar for each pinned cooldown
- **Import/Export** — share a profile as a string
- **Help** — every command, with a Run button each

---

## Client support

One package covers every client; they all share the same saved settings (`CDTL3DB`).

| | Retail (Midnight 12.1) | Classic Era / TBC Anniversary / MoP Classic | World of Warcraft: Forever |
|---|---|---|---|
| Spell & item cooldowns | ✓ | ✓ | ✓ |
| Your buffs / debuffs | ✓ | ✓ | ✓ |
| Debuffs you put on enemies | ✗ (no combat log for addons) | ✓ | ✗ (no combat log for addons) |
| Melee swing timers | ✗ (no combat log for addons) | ✓ | ✗ (no combat log for addons) |
| Ranged auto-attack timer | ✓ | ✓ | ✓ |
| Spell school bar colors | ✗ (no combat log for addons) | ✓ | ✗ (no combat log for addons) |
| Lane health / power tracking | ✓ | ✓ | ✓ |
| Edit Mode | ✓ | TBC Anniversary / MoP Classic ✓, Classic Era ✗ (use `/cdtl3 unlock`) | ✓ |
| Modern Blizzard bar textures | ✓ | where the client has them | ✓ |

**Secret values.** On Midnight and Forever the game hides ("makes secret") many numbers from addons — cooldown timings, health and power, and aura details during combat, encounters, Mythic+ and PvP. CDTL3 never does math on a hidden value: cooldowns fall back to tracked cast times, health/power go straight into the lane bar (which can display hidden values), and a buff that becomes unreadable keeps counting down from its last known time instead of disappearing. Buffs gained or recast while hidden are picked up when combat ends.

**World of Warcraft: Forever** runs the modern retail engine but reports a vanilla-era interface number (`16001`). CDTL3 detects it by that number, uses the retail code paths there, and uses the vanilla-era spell data. It loads its own `CooldownTimeline3_Camelot.toc`, with a plain `CooldownTimeline3.toc` as a fallback in case Blizzard renames the Forever suffix.

---

## Known Issues

- **Midnight / Forever:** debuffs on enemies, melee swing timers and spell-school colors need the combat log, which both close to addons
- **Edit Mode positions** are per Edit Mode layout; a layout you've never placed a frame in uses the frame's last position
- **Midnight / Forever:** the game hides buff details from addons in combat. Buffs you add to **Tracked Bars** in Blizzard's Cooldown Manager (`/cdm`) get an exact timer through combat timers; any other buff gained in combat, or refreshed by someone else, appears (or updates) only after combat ends, and your own recast restarts it from its last known length (an estimate, shown in dimmed text). Item cooldowns, the GCD tracker and spells with a **Custom CD Time** are also estimated while timings are hidden
- **Midnight / Forever, combat timers:** Grouped stacking leaves moving icons out in combat, so they can overlap until combat ends; Blizzard's Tracked Bars must stay switched on to feed CDTL3 (use *Hide Blizzard's Tracked Bars* on the Global tab to make them invisible), and stay invisible in Edit Mode while hidden
- **Midnight, with combat timers off:** the game reports a spell's *base* cooldown, not the talent-reduced one — use **Custom CD Time** on the spell (Filters) to enter the real value
- **WoW: Forever:** the debug frame's *Reload* button may be blocked by the client — type `/reload` instead
- Some proc ICDs aren't in the built-in data — add them as custom cooldowns
- The frames may briefly appear at 0,0 on a first-ever login before their position saves — drag them into place and `/reload` once

---

## Changelog

### v3.3.3

- Retail: marked for 12.1.7, so it's no longer listed as out of date
- WoW: Forever: the built-in spell list has the new cooldowns: Volley 30 seconds, Lightning Mastery 2 minutes

### v3.3.2

- WoW: Forever: a cooldown no longer shows Ready a second after you use it once you've learned a higher rank of the spell (Shank Rank 2 was the first report). Forever's new ranked spells keep a separate cooldown per rank, and CDTL3 kept asking about the rank it first saw. A spell's timer now follows the rank you cast, and the right rank is picked up again the first time you use it after updating. If you set Custom CD Time on such a spell as a workaround, you can turn it off again

### v3.3.1

- Global › Blizzard's Cooldown Manager: hide any of its four frames to clear your screen (Essential cooldowns, Utility cooldowns, Tracked Buffs, Tracked Bars), each with its own checkbox. A hidden frame keeps working underneath, and unticking brings back Blizzard's own opacity. Hide Tracked Bars now works whether combat timers are on or off
- WoW: Forever: Fury Warriors with the Gore Drinker talent get an 8 second Gore Drinker buff timer when they use Bloodthirst, Bloodrage, Berserker Rage, Death Wish or Reckless Swings. Forever hides buffs from addons in combat, the only place Gore Drinker lands, so CDTL3 starts the timer from those abilities. It's an estimate: a miss, Enrage going off, or the buff ending early after its 3 hits doesn't show

### v3.3.0

- The original looks are back: eight highlight effects for spells you mark Highlight in Filters (Lanes › Icons › Highlight Style): Glow, Pulse, Border, Border Pulse, Bounce, Shake, Scale and Flash Icon. Pulse, Bounce, Shake and Scale return from the original Cooldown Timeline, and Border Flash is called Border Pulse again
- New Effect speed slider next to Highlight Style (Lanes › Icons, and each Ready frame): 50%, half the original's speed, out of the box, from 25% to 200%
- Border and Border Pulse highlights now show without a border texture chosen: they draw a thin edge in the highlight colour (GitHub issue 13). Thanks to TeZwo. Glow is now a gold halo CDTL3 draws itself, so it shows on every client. On a round Masque skin (Cirque and the like) the glow, the plain border and Flash Icon are round too
- New Finish effect per lane (Lanes › Icons › Finish effect): when an icon reaches the Ready end it can grow and fade, or shrink away as a gold ring goes out. Off by default
- The What's new window now has live samples at the top: the two Finish effects on a short lane and each highlight effect on a small icon. It opens once for everyone after this update
- Split (%) and Split (Time) lanes can now have up to five marks (GitHub issue 14): Split Count goes to 5, each mark has its own position and value sliders, and marks 4 and 5 get their own text slots (Text 6 and Text 7). Nothing changes on a lane until its Split Count is raised
- Every lane, Ready frame and bar frame has a Show and hide tab: pick Fade or Scale for how it comes in and goes out, with its own length, start and end, number of plays and Bounce. The defaults look exactly as before
- Under the hood: the code now passes the WoW API check that addon reviewers use with no warnings, and about 2,000 lines of copied code are gone. Nothing looks or works differently in game
- Boss fights only now asks the game's current encounter call first, so it keeps working if you switch off Blizzard's old-API fallbacks

### v3.2.2

- Icon borders no longer throw "secret number value" errors in combat on Retail and WoW: Forever. Since 3.1.0 an icon with a border (set by hand, or by the Minimal or Blizzard Modern look) spammed errors while it moved along the lane in combat and again when its cooldown finished. Thanks to TeZwo for posting the full error
- Two settings labels are no longer cut off: Border Texture (on every lane, Ready frame and bar frame) and Warn before ready (seconds) in Filters

### v3.2.1

- You can take the tour again any time with `/cdtl3 tour`, and `/cdtl3 whatsnew` opens the What's new window with the changelog. Both are on the Help tab with a Run button

### v3.2.0

**Getting started**
- **A three-step tour** on a first install, a **Simple tab** that comes first, and **setups by role** (Quick Style — Setup: Starter, Healer, Tank, DPS) tried on your real frames, then *Keep* or *Undo*. Alt-click the minimap button for a Help tab with every command
- **Update notice** — players who already use CDTL3 see what's new once, with a *Take the tour* button

**Lanes, icons and boards**
- **Charge pips**, buff alerts, a burst window, a pulse before a cooldown is back, a mana gauge, and GCD waits that sit in the Ready frame
- **A Ready frame that shows every cooldown you pin** (*Stay until used*) and a **Fight Timeline** showing where each pinned cooldown will be
- **A Caster lane** for other players' cooldowns, with each caster's name: from the combat log on MoP, TBC and Classic Era, and from CooldownCollaborator on every client (on Retail and WoW: Forever the other player needs it too). **Group cooldowns from CooldownCollaborator** show on your lanes

**Filters, sounds and profiles**
- **Filters say why a spell or buff isn't showing**, list your spellbook's cooldowns, and can pull buffs from the Cooldown Manager
- **A ready sound per spell**, names said out loud, and Blizzard sounds in their own menu beside every sound menu
- **Anchor to** the player frame or any frame, **profiles by zone** and for new characters, and **share strings that show what's in them** before you import
- /cdtl3 report, log, perf and help; other addons can add and read timers: see [Extending CDTL3](https://github.com/Nelnamara/cdtl3-dev/blob/main/docs/EXTENDING.md)

**Fixes**
- Importing a *Settings only* string no longer empties your Filters lists, and Reset Profile, Copy From and clearing a spell's settings ask first when other characters use them
- Cooldowns on a switched-off lane keep their bar; early resets show the Ready icon with the sound
- Ready Highlight Duration and Pinned Hide Time now do what they say; Edit Mode sliders match the options window
- In combat on Retail and WoW: Forever the GCD marker shows and a Tracked Bars buff no longer jumps to Ready; TBC Anniversary flights that don't start from the flight map no longer count down under internal names
- WoW: Forever: Haunt leaves the built-in Warlock list, as Blizzard removed it
### v3.1.1

**Flight timers (every client, on by default)**
- **A countdown to landing on every flight path** — take a flight and an icon named for where you're going counts down on lane 1 and bar frame 1, then goes to ready frame 1 with the ready sound as you land. It stays in view for the whole flight, past the lane's Max Time and with *Hide out of combat* on
- **Exact after one flight** — a route you have flown on any character counts down from your last real time. A route you haven't flown counts down from an estimate built from the game's route data, in dimmed text. If the countdown runs out first, the icon waits at the end of the lane until you land
- **Flights that don't start from the flight map** — the druids' flights out of Moonglade and quest flights started from a chat option get a countdown too: from the first flight when only one route leaves that spot, otherwise from the second
- **Picks up after a `/reload` or a logout** in mid-air
- **Settings** — the Global tab's *Flight timers* section turns them off, picks the lane, bar frame and ready frame, and forgets learned flight times

### v3.1.0

**Combat timers (Retail and WoW: Forever, experimental, on by default)**
- **Cooldowns keep moving in combat** — in combat the game hides cooldown timings from addons, so CDTL3 used to estimate them from your cast and the spell's base cooldown: talent and haste reductions were missed and icons could reach ready late. Spell icons now slide, bars drain and countdown text counts from the game's own timer, at the real length, and an icon goes to ready when the spell does
- **Exact buff timers in combat, for buffs in Tracked Bars** — add a buff to *Tracked Bars* in Blizzard's Cooldown Manager (`/cdm`) and CDTL3 follows Blizzard's own timer for it in combat: refreshes, buffs gained mid-fight and buffs that drop off all show at once. Split (Time) lanes keep their shape for these buffs. Every other buff still uses the estimate, now shown in dimmed text while it is one. In Filters, each buff says whether it gets the exact timer
- **Settings** — the Global tab has *Combat timers (experimental)* to turn this off and *Hide Blizzard's Tracked Bars* to make Blizzard's own bars invisible while they keep feeding CDTL3. `/cdtl3 combattimers` prints what's running; `/cdtl3 combattimers off` and `on` switch it. A window on the first login after updating explains this
- **Limits in combat** — item cooldowns keep the estimate (the game gives addons no timer for them); Grouped stacking leaves moving icons out, so they can overlap until combat ends; an icon text with more than the `[cd.time]` tag keeps the estimate. Spells with charges are the least tested part: please report anything odd

**Lanes**
- **Max Time and the Split (Time) values go up to an hour on the slider** — the Max Time slider stopped at 180 and the split values at 360, while a larger typed number was saved out of sight. Both sliders now reach every value they can hold, and Filters' *Ignore Threshold* slider reaches 7200
- **Long buffs scale** — a button next to the lane's Mode sets the lane up for 10 and 60 minute buffs: Split (Time) over an hour, with a quarter of the lane each for the last 30 seconds, 30 seconds to 2 minutes and 2 to 10 minutes

**Fixes**
- **Bar frames: unticking *Transition bars* brings hidden bars back** — a bar the option had hidden stayed hidden until a `/reload`, so unticking it looked like it did nothing
- **Unticking *Ignored* on a buff that's up shows it at once** — it used to wait for the buff to be applied again

### v3.0.13

**WoW: Forever**
- **Spell list updated for Forever's November changes** — Elemental Mastery is now **Lightning Mastery**, Totemic Projection is now **Totemic Call** with a 30-second cooldown, Lava Burst is gone from Shaman, and **Swift Judgement** is a normal cooldown again (it no longer waits for its effect to end). Checked against Forever's current game data, hotfixes included
- **Buffs you recast in combat restart** (Forever and Retail) — while the game hides buff details in combat, a recast went unseen and the icon kept counting down the old buff until combat ended. Recasting a buff you track now restarts it from its last known length. It's an estimate that corrects itself when combat ends; a buff whose length varies (Slice and Dice) or one refreshed by someone else still only updates then

**Fixes**
- **Custom CD Time works on spells without a cooldown** — with a Custom CD Time on a spell the game gives no cooldown (a Paladin seal on Forever, to time its 30 seconds), the icon vanished after the global cooldown, or at once in combat. It now counts the custom time from your last cast
- **Custom timers with trigger type Spell fire for spells you know** — they only fired for spells outside your spellbook, so a timer couldn't be tied to a seal or any other spell you have. They now fire for any spell you cast

### v3.0.12

**WoW: Forever launch**
- **Forever gets its own spell data** — Forever reads the Classic Era spell list, but its spells differ. The list is now corrected from Forever's own game data: spells and ranks Forever doesn't have are dropped, renamed spells use their Forever names, and cooldowns match Forever (Lay on Hands is 20 minutes). Forever's new **Swift Judgement** now starts its cooldown when used, and **Elemental Mastery**, which no longer does on Forever, is treated as a normal cooldown
- **Pet abilities and ranked spells count down in combat** (Forever and Retail) — while the game hides cooldown timings, pet abilities, and spells cast at a higher rank than the one CDTL3 first saw, kept resetting to just under their full cooldown. Their casts are now timed properly
- **"Cooldown starts when used" spells count from when the effect ends** (Forever and Retail, while timings are hidden) — a Stealth opener or a held Nature's Swiftness no longer shows ready early

**Fixes**
- **MoP Classic and Retail: "cooldown starts when used" spells work** — Nature's Swiftness, Presence of Mind, Stealth, Prowl, Feign Death, Misdirection, Tricks of the Trade and the rest went straight to "ready" because these clients had no spell list. They now have one, checked against each client's game data
- **Retail: no longer listed as out of date** — the retail TOC now declares 12.1.5
- **Items are no longer hidden by mistake** — an item could be saved as Ignored when its cooldown stayed hidden from addons until it ran out (Forever, Retail), or after a ready item was moved to another lane or the Ignore Threshold slider was dragged. If an item vanished that way, untick *Ignored* on it under Filters
- **Moving cooldowns keeps their timers** — the Ignore Threshold slider and the Filters lane picker no longer restart running timers or set off a burst of ready sounds
- **Filters bulk controls change only this character's entries** — the Ignore Threshold slider, *Set All*, *Clear Settings* and *Clear Quest Items* also changed other characters' entries, which the list doesn't show. Clearing an entry another character also uses now only removes it for you
- **Retail: options that need the combat log are hidden** — Blizzard closed the combat log to addons in 12.0, so enemy debuffs, melee swing timers and spell-school colors are hidden as on Forever
- **Spell School Color no longer greys out bars where the combat log is closed** — a profile imported with it on painted every bar grey with no visible way to turn it off
- **Minimap button: right-click toggles lock and unlock** — it could only lock
- **Spell list upkeep** — Classic Era Season of Discovery rune cooldowns corrected and a spell ID that doesn't exist removed; the Wrath Death Knight list no longer loads on MoP Classic and Retail, where its IDs and names are wrong

### v3.0.11

**Fixes**
- **Nature's Swiftness and the other "cooldown starts when used" spells now work on Classic Era, TBC Anniversary and WoW: Forever** — the 3.0.10 fix finds these spells in the addon's built-in spell lists, but those lists were only ever loaded on Cataclysm-and-newer clients, which have no lists of their own. On Classic Era, TBC Anniversary and Forever the fix had nothing to read, so Nature's Swiftness still went straight to "ready". The lists now load on every client
- **Shaman Nature's Swiftness** was missing from the Classic Era spell list, and Classic Era **Cold Blood** wasn't marked as starting its cooldown when used; both corrected, checked against the Classic Era game data
- **New `/cdtl3 oaf`** — prints the built-in spell list, every saved "cooldown starts when used" spell and the live state of any such cooldown, for troubleshooting

### v3.0.10

**New**
- **Hide out of combat** — Global tab toggle: every lane, bar frame and ready frame fades while you're out of combat and appears the moment a pull starts. Cooldown detection keeps running the whole time, so a cooldown started on the last pull is still tracked and shown on the next one. Unlock frames, Edit Mode and test mode always show the frames

**Fixes**
- **Nature's Swiftness (and other "cooldown starts when used" spells) now show their cooldown** — spells whose cooldown only begins once their effect is used up (Nature's Swiftness, Presence of Mind, Divine Favor, Combustion, Prowl, Feign Death and others) went straight to "ready" when cast and never showed the real cooldown once it started. The addon's special handling for these spells was only ever applied to Stealth and Shadowmeld; it now applies to every spell in its list, including ones you've already saved

### v3.0.9

**Minimap button**
- **Can now be hidden** — Global tab → *Minimap button*, or `/cdtl3 minimap` (account-wide). For anyone decluttering the new Forever minimap
- **Rides the rim of any minimap size** — the orbit radius was fixed for the old small minimap, leaving the button floating inside the larger Forever minimap; it now follows the minimap's live size and re-anchors when the minimap is resized or rescaled

### v3.0.8
**New**
- **Edit Mode support** (LibEditMode) — lanes, bar frames and ready frames appear in Edit Mode with quick size sliders and a shortcut to their full settings; positions are saved per Edit Mode layout and follow layout switches. Classic Era keeps `/cdtl3 unlock`
- **Quick Style** — one-click looks for every lane, bar frame and ready frame: CDTL3 Classic, Minimal, Blizzard Modern, Class Colours. Minimal and Modern also make icon highlighting visible (the shipped highlight border is "None")
- **Copy settings** — each lane, bar frame and ready frame can copy every setting from another (name, position and enabled state are kept)
- **Per-spell bar colors** — Filters → any entry → *Own Bar Color*; wins over school, class and frame colors
- **Spell School Color actually works** — schools were never recorded and had no pickers, so every bar was grey. They're now learned from your casts (combat log) with a picker per school under Colors; hidden where the combat log is closed
- **Modern Blizzard bar textures** — unit-frame health/power bars (including grey, tintable versions) and cast bars, offered only where the client has them
- **Per-spec profiles** (LibDualSpec) — Profiles → *Enable spec profiles*

**Audit and restructure** — the code was audited end to end (it has passed through three maintainers) and the duplicated parts consolidated:
- Import now really applies (it replaced the profile table AceDB doesn't save) and validates the string before touching anything
- Filters fixes: Set All, Clear Individual Settings and Save Custom; items matched by item name; time inputs validated; Ignore Threshold applied once
- Power text tags work for every class; "highlighted" tags read the right setting; class color pickers update live; lanes 2/3 got the time-format default lane 1 had
- Every newly discovered spell, item, buff, rune and custom is built by one set of helpers (13 copies had drifted apart — e.g. the Ignore Threshold was inclusive in some and not others)
- Lanes, bar frames and ready frames are each declared once in the defaults (about 1,150 duplicated lines removed); border options are generated from one function
- Unit events are registered for you and your pet only, so raids no longer wake the addon for every member
- Options that depend on the combat log (enemy debuffs, melee swing, school colors) say so or hide where it's closed
- Dead code removed throughout

**WoW: Forever and compatibility**
- **World of Warcraft: Forever support** — Forever reports a vanilla-era interface number (`16001`) but runs the modern Midnight-era API, so the old version check sent it down the Classic code paths and called functions Forever doesn't have (`GetSpellInfo`, `GetSpellCooldown`, `UnitAura`, the old spellbook API). CDTL3 now detects Forever by its interface number and uses the retail API paths while keeping the vanilla-era spell data. Ships a `_Camelot` TOC (the Forever client doesn't fall back to `_Mainline`) plus a plain `CooldownTimeline3.toc` fallback
- **Combat log registration can't break detection** — it's only registered where the client provides it, and a refusal no longer aborts registering the other cooldown events. The combat log is closed to addons on Forever
- **Updated the bundled Ace3 libraries to r1403** — the old copy called globals newer clients removed (`SetDesaturation`) and passed a boolean as tooltip alpha, which errored in the options window on Forever and will on WoW 12.1.5
- **Item/spellbook lookups ready for 12.1.5** — `GetItemSpell`/`GetItemInfoInstant` (removed in 12.1.5) and `IsSpellKnown`/`IsSpellKnownOrOverridesKnown` (deprecation-only since 11.2) now go through wrappers that use `C_Item`/`C_SpellBook` when the old globals are gone; the action-button glow highlight falls back to the border highlight where the glow API is missing
- **Buff/debuff detection without the combat log** — buffs and debuffs on you (and custom aura triggers) were only discovered through the combat log, which Forever closes to addons, so e.g. Mark of the Wild never appeared under Buffs. They're now also picked up from `UNIT_AURA`: newly added auras, recasts of a buff you already have (an aura *update*), and buffs already on you at login, `/reload` or zoning (a *full* update). Auras that are secret (in combat, encounters, M+, PvP) are skipped. Debuffs you apply to enemies and the swing timer still need the combat log
- **Secret-value hardening for lanes, items and auras** — on Forever (and Midnight while restricted) player health/power, attack speed, item cooldowns and even the `UNIT_AURA` payload can be secret. Lane HEALTH / CLASS_POWER / COMBO_POINTS tracking now feeds secret values straight to the status bar (which accepts them) instead of dividing them; swing timers show a full bar, the mana/energy tick estimate pauses, item cooldowns keep counting down from their last readable value, and text tags show `?` when a value is secret
- **Fixed detected buffs/debuffs missing from the Filters list** — a buff seen at login, before the character was known, was saved without an owner and never listed for anyone (Mark of the Wild showed `yours=false` in `/cdtl3 auras`). Saved entries are now claimed for your character whenever the aura is seen again, and the login scan waits until the character is known
- **Fixed the debug frame's Options button** — it still used `Settings.OpenToCategory("CDTL3")`, which errors on Midnight and Forever; it now opens the CDTL3 window like `/cdtl3`
- **New `/cdtl3 auras`** — prints every buff/debuff on you as CDTL3 sees it (or that it's hidden/secret), whether it's saved, ignored and assigned to you, plus whether aura events are arriving — for troubleshooting buff detection
- **Fixed an options error in Filters** — with `<< Select >>` (no entry) chosen in a Filters list, the Custom CD Time fields looked up settings that don't exist and errored (`Options.lua: attempt to index local 's'`); they now stay hidden until a real entry is selected
- **Fixed buffs/debuffs recording spell ID 0 on Classic clients** — a typo in the Classic aura reader dropped the spell ID
- TOCs bumped: MoP Classic `50504`, TBC Anniversary `20506`, Classic Era `11509`

### v3.0.7
- **All settings now live in one movable window** — `/cdtl3` opens the full configuration with every panel (Lanes, Ready, Bar Frames, Filters, Profiles) as a tab. Previously the standalone window showed only a fraction of the settings; the rest were buried in Blizzard's unmovable Settings frame — including the lane and bar color/texture options many users never found. Blizzard's AddOns entry is now just a launcher button
- **New slash shortcuts** — `/cdtl3 lanes | ready | bars | filters | profiles` jump straight to a tab
- **New: Dynamic Color for cooldown bars** — the bar blends from a warning color into a ready color over its final seconds (Bar Frames → Bars → Dynamic Color; off by default)
- **New: Spell School Color for bars** — the toggle existed in the engine but was never exposed in options
- **Midnight 12.1 (Curse of Ula'tek) compatibility** — aura tracking (buffs/debuffs/offensives) now reads aura data inside a protected call, so 12.1's secret-aura rules no longer cause error spam in combat, Mythic+, or PvP; tracking degrades gracefully while auras are secret
- **Fixed aura-triggered entries recording spell ID 0** — a long-standing bug inherited from CDTL2
- TOC bumped to Interface 120100

### v3.0.6
- **Fixed the manual "Custom CD Time" override** — it was being silently overwritten every frame by the game's live cooldown duration, which on Midnight reports the *base* cooldown (talent reductions stripped out). Custom values never took effect. The override now reliably drives the timeline, so you can correct talent-reduced cooldowns the game reports at base duration (e.g. Bestial Wrath showing 90s instead of the talented 30s) — toggle **Custom CD Time** on the spell in Filters and enter the real value

### v3.0.5
- **Fixed the checkerboard minimap button & AddOns-list icon on Midnight** — PNG textures render as the missing-texture checkerboard on 12.0.x; CDTL3 now ships `.tga` versions (`minimap.tga`, `icon-128.tga`)

### v3.0.4
- **Fixed secret-value crashes (Midnight 12.0.7)** — `C_Spell.GetSpellCooldown`/`GetSpellCharges` timing fields are secret when execution is tainted; comparing them threw "attempt to compare a secret number value" and spammed the Lane view. Both now compare *inside* a `pcall` and fall back to event-tracked cast time on failure
- **Completed the CDTL2 → CDTL3 rename** — object, AceAddon name, AceConfig keys, frame names, and Masque group are all `CDTL3` now. The saved DB migrates `CDTL2DB → CDTL3DB` automatically on first load, so existing profiles carry over
- Added `/cdtl3` + `/cooldowntimeline3` slash commands (`/cdtl2` kept as a legacy alias)

### v3.0.3
- Minimap button and AddOns-list icon (new artwork, standard 24px)
- Rebranded remaining CDTL2 labels to CDTL3

### v3.0.2
- **Fixed MoP Classic profile wipe** — the Classic TOCs declared the wrong SavedVariables name, silently wiping profiles; all TOCs now agree
- Fixed an `OpenToCategory` error on Midnight by opening options through `AceConfigDialog:Open`
- Unified Classic TOC versions

### v3.0.1
- 12.0.7 compatibility patch; guarded `SetFont` asset/height

### v3.0.0 (CDTL3 continuation)
- Renamed project to CooldownTimeline 3 (CDTL3) for continued development
- Updated for Midnight: SetFont secret-value fix, nil-check fixes
- Added GitHub repository and automated release pipeline (CurseForge + Wago)

### v2.6r3 (cliffclive)
- Near-complete V2 rewrite: multi-lane support, AceConfig options, auto-detection overhaul, Masque + LibSharedMedia integration, ICD tracking, shared cooldown handling, AceDB profiles

### v1.x (Vreenak)
- Original Cooldown Timeline addon — the cooldown-icon timeline concept

---

## Roadmap

<details>
<summary>Planned</summary>

- **Drop the legacy `CDTL2DB` declaration** — once users have migrated, remove it from the TOCs
- **Improved spell detection** — catch more proc ICDs automatically
- **Compact mode** — smaller single-row layout option

</details>

---

## Feature Requests

<details>
<summary>How to request</summary>

Open an issue on [GitHub](https://github.com/Nelnamara/cdtl3-dev/issues) or leave a CurseForge comment — include your class/spec and the spell or behavior you'd like.

</details>

---

## Credits

- **Original addon** — Vreenak (US-Remulos)
- **V2 rewrite** — cliffclive
- **Midnight patch & CDTL3 continuation** — Nelnamara

---

## License

Personal use. Credits to original authors above.
