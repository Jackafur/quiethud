# Changelog

## 1.7.5-beta6

A test build. Your settings carry over. Everything in 1.7.5-beta5, plus:

### Added

- **AFK hides the HUD.** While the game marks you AFK, everything that fades is hidden, even an element with a Faded of its own, and nothing brings it up by itself: not a target, a drawn weapon, a zone change, quest news or your health changing. Only a whisper brings up the chat (when whispers are ticked on the Chat page). Mouse over, Mouse move and your Show all key still work, and a fight brings it back. Elements with Fade unticked stay as you set them.

### Changed

- **A tidier settings window.** It's 560 tall on every page now, so at UI scale 1.0 it fits the screen without shrinking. The Elements groups fold: click a group's name to open it, one at a time, and the one you opened last is open next time too. The settings that go with a column sit behind a small cog on its heading: Fade (the fade out animation), Show in combat (stay shown after combat), Weapon drawn (keep my weapon drawn), Target (only an enemy target counts), Mouse move and New info (their seconds). The player frame's "while health or power is changing" box is behind a cog by the Player frame row. Show when is called Show all and holds only the keys and the controller boxes that show the whole HUD. The Opacity page keeps every slider and scrolls with the mouse wheel or the scroll bar. Want the window taller? Drag the corner at its bottom right down (up to your screen; it keeps that size), and right-click the corner to go back to the default size. On Extras the pixel shift sliders are one short row each and the quest-mob key's explanation is its hover text. Your settings stay as they were, things just moved.
- **Dungeon or raid** now also counts battlegrounds (arenas still don't), so whatever you tick there, like the minimap, stays shown in a battleground.
- **Battleground**, a new row on the Elements page (under Info): the score at the top of the screen and the enemy flag carrier frames under the minimap. Fade starts unticked, so nothing changes until you tick it; then it shows in battlegrounds and on mouse over. How solid it gets is the Battleground slider on the Opacity page. If you added the score yourself with `/qhud add`, it stays where you put it.
- **Lighter fades.** While something fades, QuietHUD checks what should be shown ten times a second instead of every frame, as it already did at rest. The fade itself still moves every frame, so it looks the same.
- **One TOC file.** QuietHUD now ships only `QuietHUD.toc` (`QuietHUD_Camelot.toc` is gone). WowUp and CurseForge handle this by themselves. If you install by hand, delete the old `QuietHUD` folder first, or the old file stays and the game keeps reading it.

### Fixed

- **The Add an element list on the Opacity page** now closes on a right click too. Before, a right click or a right drag to turn the camera did nothing while it was open.
- **Your own arrow's party dots** (`/qhud myarrow`) and **the quest key** no longer risk an error where the game won't say who is who, as it can in battlegrounds.
- **`/qhud state` and `/qhud nav`** no longer stop with an error when the game hides a frame's opacity (Low health on a bar does). They print "hidden by the game" there, and say when another addon took over a frame's opacity (another UI's chat tabs, for example), which is why such a frame may not fade.

## 1.7.5-beta5

A test build. Your settings carry over. Everything in 1.7.5-beta4, plus:

### Added

- **Stay shown after I let go** on a controller: a new box under the controller boxes on the Show when page. After you let go of a ticked shoulder button or trigger, the whole HUD stays shown for the seconds set under Mouse move (Stay shown after the mouse stops), then fades. Picking up the mouse doesn't cut it short. Off by default.

## 1.7.5-beta4

A test build. Your settings carry over. Everything in 1.7.5-beta3, plus:

### Added

- **One shoulder button or one trigger shows the whole HUD** on a controller: the Show when page has a Controller part now, one box a line: LB+RB and LT+RT as before, then new boxes for LB, RB, LT and RT. Holding a ticked button shows the HUD, so you can read a trigger's actions while everything is faded. Tick as many as you like. Off by default.

### Fixed

- **Forever Dual Gathering:** switching QuietHUD off, or unticking the minimap's Fade, while its HUD or a scan had the minimap left the minimap, or the buttons around it, faded afterwards. They come back to full now.
- **Forever Dual Gathering's HUD:** with the minimap's Shown at 1.00, the buttons around it stopped just short of full while its HUD was on. They come up all the way now.
- **Forever Dual Gathering's HUD:** an addon's minimap pin that sets its own opacity (RestedXP's step pin) blinked in its HUD while the minimap was faded. It stays faded with the rest now.
- **Forever Dual Gathering's HUD:** after a fade to hidden the buttons around the minimap (the zone name, tracking, mail) could stay gone until its HUD went off. They come back now.
- **Forever Dual Gathering's HUD with Darken the minimap ticked:** after a scan from its HUD the buttons around the minimap stood at full and flickered. They stay faded now.

## 1.7.5-beta3

A test build. Your settings carry over. Everything in 1.7.5-beta2, plus:

### Fixed

- **Forever Dual Gathering's HUD:** after its HUD went off, the clock, the calendar button and the minimap's border could stay invisible until a reload, even with QuietHUD switched off. They come back now.
- **Forever Dual Gathering's HUD:** while it was on, the buttons around the minimap (the zone name, tracking, mail) stayed at the opacity they had when it went on. They fade with the minimap again.
- **Forever Dual Gathering's HUD with your own minimap arrow** (`/qhud myarrow on`): herbs, ore and the game's other icons were missing in its HUD, and QuietHUD's arrow came along into it. While the HUD is on, the game's icons are back and QuietHUD's arrow steps aside. It comes back when the HUD goes off.
- **Forever Dual Gathering's HUD:** after its HUD had been on once, the minimap could turn square whenever it came back to full opacity (also in Edit Mode or with QuietHUD switched off) until a reload. It stays round now.
- **Forever Dual Gathering before QuietHUD's first fade:** with QuietHUD switched off or the minimap's Fade unticked at login, a scan or its HUD before you switched it on could make the minimap fade further than set and go blank in buildings and cities. Fixed.
- **`/qhud myarrow`** takes capital letters (`OFF`, `On`, `Size 20`). It says the arrow is showing when it is, also with the minimap's Fade unticked and a Shown of its own. `/qhud myarrow test` works with QuietHUD switched off or the minimap's Fade unticked, and puts the game's icons back after its 30 seconds even if you switch QuietHUD off meanwhile.
- **Key bindings:** the settings window, `/qhud target` and the README still sent you to Keybindings, AddOns. QuietHUD's keys have their own section since 1.7.5-beta1: Esc, Options, Keybindings, QuietHUD.
- `install.ps1` stops with "WoW not found" when it can't find the game folder, instead of copying the files into the folder you ran it from.

## 1.7.5-beta2

A test build. Your settings carry over. Everything in 1.7.5-beta1, plus:

### Changed

- **WackyBars' two Caps bars** (WackyBars 0.6.0 and later) follow their row on the Action bars page and move with Pixel shift, like its other bars.
- `install.ps1` finds WoW in a Lutris install on Linux by itself.

## 1.7.5-beta1

A test build. Your settings carry over.

### Added

- **Your own minimap arrow, for Questie players** (`/qhud myarrow on`, off unless you turn it on, a chat command only). The game's arrow can't be faded, so this hides it and draws QuietHUD's own arrow and party dots, which fade with the minimap. Know the cost before you turn it on. Hiding the game's arrow hides the game's other minimap icons too (flight master, innkeeper and other town icons) unless your minimap's Shown is 1.00. Quest icons stay because Questie draws them, and it refuses to turn on without Questie. Herbs, ore and anything else you track still show, the arrow steps aside while a tracking spell is on. `/qhud myarrow size 24` makes the arrow smaller or bigger (12 to 48, it starts at 32). If the game's bright arrow is still there, `/qhud myarrow` tells you what's in the way. `/qhud myarrow off` puts everything back.
- **Shrink its icons**, a box on the Minimap's row in the Faded per element list (Opacity page), ticked by default. Since 1.7.4 the game's icons on the minimap get smaller as it fades. If you keep your minimap partly shown and still read it, add the Minimap to that list and untick the box. The icons then keep their full size on the faded map, as they did before. They still go when the minimap is gone.

### Changed

- **QuietHUD's keys have their own section in Keybindings**, like Bagnon's, instead of sitting loose in AddOns where "Toggle the whole HUD" could be mistaken for the game's own. The names are shorter too: Weapon drawn (toggle), Show all (hold), Show all (toggle), Target highlighted quest mob. Keys you already bound stay bound.

### Fixed

- **Forever Dual Gathering:** each time it scanned for herbs or ore the minimap flashed to full for about two seconds, and the game's icons came back smaller after every scan. The minimap stays faded through its scans now and the icons keep their size.

## 1.7.4

Your settings carry over.

### Added

- **Nock.** While Nock is loaded, its HUD has a row on the Elements page and fades like the rest of your HUD. Its warnings, aggro flash and eating and drinking banner get a Nock alerts row, see-through at 50% by default. Nock's edit mode shows everything at full while you move its pieces, and its HUD and alerts move with the pixel shift.
- **A Faded for one element.** The Opacity page has a new list, Faded per element. It's empty until you click Add an element and pick one. That element gets a row with one bar, its own Faded, and the rest keep fading to the Global Faded. The x on the row takes it off again. So your player frame can fade to 0.35 while everything else fades to 0.50, and still come up to the same Shown.
- **Rogue Resources.** While it's loaded, its bar has a row on the Elements page (under Other) and fades like the rest of your HUD. While you have it unlocked to move it, it shows at full. Its poison icons, Riposte pop-up and diminishing returns row are left as they are.
- **Polestar's target list** fades with its target and item buttons.
- **Hold LB and RB, or LT and RT, to show the whole HUD** on a controller (two boxes on the Show when page, listed while a controller is enabled in the game's options). A key binding can't be two buttons held together, so this needs the boxes. One button on its own can still be bound to the hold key. Stay shown while the mouse moves after I let go counts for them too.

### Changed

- **An element set below the Global Faded** no longer fades lower by itself (1.7.3 did that with a rule you couldn't see). If you had one set that way, it's now on the Faded per element list at the level it faded to, so nothing changes on your screen. Without a Faded of its own, an element set below the Global Faded stays at its Shown.

### Fixed

- **The game's minimap icons** (your arrow, town icons, party dots, tracked herbs and ore) stayed at full until the minimap was gone. They now shrink with the map as it fades and grow back with it.
- **Pixel shift** moves by whole screen pixels, so an addon that keeps its frames on whole pixels no longer pulls them back.
- **Alerts QuietHUD fades through a holder of its own** (Naowh's alerts, the guide arrows) keep their own layer instead of dropping behind other windows.
- **Guild OS:** a black box could cover half the screen around the minimap, often after an alt-tab, while a guildmate was in your zone. Guild OS's dots under the minimap keep their thin border now.
- **Chattynator:** since its latest update, its chat window's background stayed up when the chat faded. It fades with the chat again.

## 1.7.3

Your settings carry over.

### Added

- **Polestar and Polestar: UI.** While Polestar is loaded, its guide window, its item, target, hearth and travel buttons and its arrow fade with the quest guide rows on the Elements page, the same rows RestedXP uses. Polestar: UI's player, target, focus, pet and party frames fade with the game's frames they stand in for.
- **Guidelime:** its windows and arrow use the quest guide rows too. The rows show while RestedXP, Guidelime or Polestar is loaded, under that addon's name.
- **RestedXP's new guide window** fades with the Guide window row and moves with the pixel shift.
- **Naowh Forever:** the pieces in Naowh's HUD Editor that QuietHUD didn't know by name join the Naowh rows by themselves (panels in Naowh, the rest in Naowh alerts), Druid Mana and Trinkets included. Naowh's Dungeon Quest Tracker fades with the Naowh row.
- **Only an enemy target counts** (Show when page, under Target): Target on the Elements page then shows things only while your target is something you can attack. A vendor, a quest giver or a friendly player leaves the HUD faded. Unticked (the default) works as before.
- **Stay shown while the mouse moves after I let go** (Show when page, off by default): for the While I hold boxes and the hold key. Let go while you're moving the mouse and the HUD stays up until the mouse stops, with a slider for how long it waits.
- **An element's Shown can go below the Global Faded** now, and it still fades: it drops to the same share of its Shown as the rest of the HUD does. Before, the slider stopped at the Global Faded. Every other element fades as before.

### Fixed

- **A frame you added with `/qhud add` that covers the whole screen** (Polestar's layer, for one) fades now. The mouse was always over it, so it never did. Mouse over counts the frames inside it instead.
- **A frame QuietHUD now supports by itself** is no longer also handled by an older `/qhud add` of the same frame. `/qhud add` turns such a frame down and `/qhud list` says so. Frames you added to hide, to mouse over or to the pixel shift stay as they are.
- **Party and raid frames:** BetterBlizzFrames' solid range background (on by default) left a dark box where the faded party frames were. It fades with the Party and raid row now, and so does the yellow box on the party member you target.
- **Buffs that Edit Mode hangs on the minimap** stay where they are when the faded minimap shrinks. They slid into the corner.
- **Pixel shift:** the game's damage meter and Questie's tracker move with the rest, so windows lined up against them stay lined up. Dragging a shifted window pauses the shift until a second after you let go, so the spot its addon saves has no shift in it. Naowh's HUD Editor pieces anchored to another piece follow that piece instead of being shifted a second time, and Naowh putting a window back no longer makes the shift give up on it.
- Fixes from two code reviews: Guidelime loading late, Naowh pieces added by hand, the game's own frame containers, party frames drifting with the pixel shift.

## 1.7.2

Your settings carry over.

### Fixed

- **Arrow cover** goes away when the minimap comes up. It stayed on while the map was up at a Shown under 1 (the default 0.75).
- **Darkened map's Faded** set above your Shown no longer makes the map brighter when it comes up than the Shown says.
- **Spy's window** no longer creeps across the screen with pixel shift on while you drag Spy's Window scale slider.

## 1.7.1

Your settings carry over.

### Added

- **A Controller group** on the Elements and Opacity pages, listed while a controller is enabled in the game's options, with a row each for the controller bar, the aiming dot in the middle of the screen and the button reminder box at the top left (LB/RB targeting, Ping, Auto-Run). They no longer fade with the Action bars. Each row starts as a copy of your Action bars row, so nothing changes until you change it. The aiming dot has no Mouse over: it sits where you aim, so putting the cursor on a player or a mob no longer brings your bars up.
- **A Spy row** on the Elements and Opacity pages while Spy is loaded: its window (the list of enemy players near you) fades and comes up like the rest of the HUD, and comes up for a few seconds whenever Spy's alarm goes off (New info, ticked; the same seconds as the tracker and minimap). Spy's warning in the middle of the screen and its sound are never faded. Untick Fade on the row to keep the list up. Pixel shift moves Spy's window too.
- **Darkened map's Faded** (Opacity page, under "Darken the minimap"): how bright the darkened minimap stays while it's faded. With the Global Faded at 0.30 the darkened map went 70% black, a dark hole in the screen (and on an OLED a circle that wears less than the rest). Set it to 0.60 and it only goes 40% dark. The ring and buttons around it still fade to the Global Faded. Global (the default) keeps the old look.
- **Arrow cover** (Opacity page, under the minimap's darken box, Off by default): a small dark circle over the middle of the minimap while it's faded, to take the edge off your bright arrow. The game doesn't let addons fade the arrow itself. Set how dark it is with Arrow cover and how big with Arrow cover size.
- **The group finder eye** next to the minimap fades with the minimap now.

### Known issue

- Low health on an action bar can make other addons that read that bar's opacity throw errors. I've seen it with Naowh's XP bar and Chattynator. If you get those, untick Low health.

## 1.7.0

Your settings carry over. If you ran 1.7.0-beta1 this is that build plus the fixes below.

### Added

- **Pet bar on the Elements page.** The pet bar has its own row there now with Fade and every box after it. So it can fade or stay hidden by itself while your action bars come up. How solid it gets is the Pet bar slider on the Opacity page. On the Action bars page its row keeps Hide hotkeys, Hide names and Click through.
- **Pixel shift moves the waypoint arrow too.** RestedXP's arrow and Naowh's navigator (and its "behind you" arrow) now move with the minimap and tracker, by the same distance and as often. Naowh's pin in the world stays put, it already moves with the world.
- **The game's controller layout fades.** Its action bar (the one that takes Action Bar 1's place) and the dot in the middle of the screen fade and come back with the action bars.
- **Pixel shift moves the chat window (Chattynator's too) and the controller dot**, and the controller's action bar with "Also the action bars". The distance now goes up to 15 pixels, for big interfaces on a TV.
- **Mouse move counts a controller stick.** Turning the camera with the stick keeps things shown, for the same "Stay shown after the mouse stops" seconds. The sticks are only looked at while you're playing with a controller and a row has Mouse move ticked; walking with the stick is the Moving box, as before.
- **Click through** (Action bars page): a ticked bar's buttons never take mouse clicks, shown or faded; its keys still work.
- **Show with ...** (Action bars page, named after your way to show the whole HUD, like Show with Alt): untick it on a bar and showing the whole HUD leaves that bar alone, mid fade too. Ticked by default.
- **Show Mouse over only bars together** (Action bars page, under the grid, off by default): the mouse on one Mouse over only bar shows them all.
- **Pixel shift moves more:** Warlock HUD's icon rows and Multi-Target window, Naowh's pieces and RestedXP windows, and once per reload it picks up any other addon's frames on the screen by itself (`/qhud shift` lists them).
- **WackyBars:** with it showing, the Action bars rows are named after its bars (Keyboard, Shift keyboard, Hypershift...). A WackyBars bar holding your pet keys fades with the Pet bar row. And a bar that only shows while you hold its key (WackyBars 0.4.0) comes up to your Action bars Shown while you hold it, even with Faded at 0 or the row on Mouse over only.
- **Naowh's Sleeping Bag button** beside the campfire fades with the Naowh row.

### Changed

- **Settings window:** the Action bars columns are grouped (when a bar is shown, what's printed on it, clicks) and spaced like the Elements page, with a hover text on every heading. Show the whole HUD is first on the Show when page and Pixel shift first on Extras. The notes are short now.

### Fixed

- **Tap Alt** doesn't flip the whole HUD anymore when Alt went with a key the game's binding list can't see. That's WackyBars' keys, an action key you moved to another key and the mouse wheel.
- **Your beta1 settings move over cleanly.** A beta1 pet bar with Fade unticked stays solid and a broken saved value can't stop your settings from loading.
- **The Show with hover text** names your way to show the whole HUD again.

### Known issue

- Low health on an action bar can make other addons that read that bar's opacity throw errors. I've seen it with Naowh's XP bar and Chattynator. If you get those, untick Low health.

## 1.6.1

Your settings carry over.

### Added

- **Tap Alt to toggle the whole HUD.** On the Show when page, next to "While I hold Alt", tick "Tap Alt to toggle". A quick tap of Alt on its own shows the whole HUD until you tap it again. Alt+1, Alt+click and your other Alt keybinds don't count. Ctrl and Shift have one too. Hold or tap, one at a time: ticking one side unticks the other.
- **A "Toggle the whole HUD" key.** Press it once and the whole HUD shows, press it again and it fades back. Set it in Keybindings, AddOns, QuietHUD, right under "Hold to show the whole HUD".

### Fixed

- **Ghost Wolf and druid forms kept the HUD up.** The game says your weapon is out the whole time you're in a form, so with Weapon drawn ticked the HUD never faded. A shaman's Ghost Wolf and every druid form count as weapon put away now. Warriors, rogues and everyone else work like before.

## 1.6.0

Your settings carry over from 1.5.0. Nothing should look different right after you update.

### Added

- **Low health and Low mana on the Action bars page.** Tick one on a bar and that bar pops up when you're low. Both are 35%. Each bar gets one or the other but not both.
- **Mouse over on the Action bars page.** Tick it on a bar and that bar stays faded until you put your mouse on it. Fights and targets won't bring it up. Handy for bars you don't need up all the time.
- **`/qhud add mouseover`** does the same thing for any frame. Point at it and type the command.
- **RestedXP's flight timer fades with the guide window now.** Before it just stayed on screen. It fades during the flight too so mouse over it if you want to check the time.

### Changed

- **Flight paths don't count as moving anymore.** The HUD fades while you fly and comes back when you land and start walking.
- **One opacity slider per element.** The minimap's own Faded slider is gone. So are RestedXP's and the arrow's. Everything fades to the one Faded on the Opacity page now. If you had one of those set to keep something visible it stays visible and stops fading. You'll get a chat message about it once. Tick Fade on the Elements page if you want it fading again.
- **Settings are only in the game's saved file now.** QuietHUD doesn't use its macros anymore (QuietHUD data, bags, opacity, groups and frames). You can delete them.
- **Whisper windows fade with the chat.**
- **Reset to defaults gives every row its own defaults now.** Debuffs won't follow Buffs after a reset.
- **New installs start with Shown at 0.75.** Bags and tooltips stay solid. If you're updating this doesn't touch your settings.

### Fixed

- **The minimap disappearing in a fight.** Going into combat with the minimap faded out could throw an "action blocked" error and the minimap stayed gone until you reloaded. That's fixed.
- **The cast bar blinking while crafting.** If another addon hides the cast bar QuietHUD leaves it alone now instead of fighting it.
- **Pixel shift could get the action bars blocked.** It moves frames the same way Edit Mode does now.
- A chat button you hid with `/qhud add hidden` keeps its icons and blink hidden too.
- `/qhud add` only takes frames now. Adding something that wasn't a frame could break the fading.
- QuietHUD does a lot less work when nothing's happening.

## 1.5.0

Big thanks to Sage_on_twitch for the long list of suggestions. Splitting Awake into columns, the new defaults, the cleaned up settings window and Dominos support all came out of it.

Your settings carry over. If you ran the betas, this is the same code as beta5.

### Added

- **Dominos support.** With Dominos loaded there's a Dominos row under Menu bar on the Elements page, and a Dominos slider on the Opacity page. It covers Dominos' action bars, its pet, stance and possess bars, its XP bar, its bag bar and its menu. The first time you open the settings with Dominos loaded, the row starts as a copy of your Action bars row. After that it's its own row: changing Action bars doesn't touch Dominos, and the other way round. Without Dominos you won't see the row at all. I'd leave Dominos' own fade off so the two don't fight.
- **Keep my weapon drawn after spells, chests and crafting** (off by default, on the Show when page, goes with the Weapon drawn column). Out of combat the game puts your weapon away on its own when you buff, loot, open a chest or craft, and the HUD went with it. Tick this and QuietHUD pulls the weapon back out once the cast is done. The sheath key still puts both away. It leaves you alone while you're mounted, swimming, dead, on a taxi or in a fight.

### Changed

- **"Awake" is gone, its parts are columns now.** The Elements page has Show in combat, Weapon drawn, Target and Mouse move columns where the one Awake box used to be, so every element picks its own. Bars up in combat but the minimap only with your weapon out? That works now. The four boxes on the Show when page went with it (the timing sliders stayed there). Your settings get moved over the first time you log in, so nothing changes on your screen.
- **The settings window got sorted.** It opens on Elements now. Show when has a heading for each column it goes with (Show in combat, Weapon drawn, Mouse move, New info), and the New info time moved there from Extras. Bars is called Action bars. The RXP tab is gone: when you have RestedXP, its windows are rows on the Elements page (each with its own Fade box) and its sliders are on the Opacity page, and the "Works with" list moved to About. On a fresh install RestedXP's windows fade like everything else now; if you already use QuietHUD, yours stay as you set them. Enable QuietHUD sits in the bottom bar so you can reach it from any page, and the hide boxes on Extras are together under Always hidden. Your settings stay as they were, things just moved.
- **First time using QuietHUD? Everything starts faded out.** It comes up when you move, fight or point at it, and the tracker, chat and minimap also pop up for something new. Already using it? Your settings stay as they are.
- **Show in combat and Hide in combat sit together,** right after Fade, between two thin lines. Show in combat brings the row up in a fight, Hide in combat (red) takes it away. Ticking one unticks the other, since they say opposite things, and with both empty the fight doesn't matter.
- **Hide in combat really hides now.** It used to drop the row to your Faded opacity, so with Faded above 0 it stayed on the screen in a fight. Now it goes all the way to 0, whatever the slider says.
- **Same words everywhere.** Shown when something brings it up, Faded when it's down, Fade for the switch. On the Opacity page "Active" is "Shown" now and "Idle" is "Faded", and the minimap and RestedXP sliders say Faded too; at 0 they all read Hidden. The minimap's Faded slider has its own Minimap heading on the Opacity page. Hidden only means gone completely. "While moving" on Elements is just Moving, the "Show/hide HUD now" button is "Show the whole HUD" (that's what it does), and the "Show/hide HUD" keybind is "Toggle Weapon drawn", which is what it always did.
- **The "world around you will refresh" notice and its little arrow fade** with the Alerts row now, like the durability icon. It still comes up when you move or mouse over it.
- **The beta Issue Reporter button fades.** It used to just sit there solid unless you hid it. Now it fades with the Menu bar row. Hiding it still works.
- **QuietHUD does a lot less work when nothing's going on.** It used to set every faded frame's opacity on every single frame. Now it only writes when something actually changes, and while nothing is fading it checks ten times a second instead of every frame. Combat, targeting, casting, moving and the mouse still wake it up right away. Standing around in Elwynn it went from 0.230 ms a frame to 0.010.

### Fixed

- **The Elements page shows the right boxes after a reset.** Target and focus, Pet frame, the party rows, Buffs, Debuffs, Cooldown trackers, Alerts and Damage meter showed empty boxes on a fresh install or after Reset to defaults, even though they worked like the Added frames row. They show what they really do now.
- **Bars another addon hid could come back.** Some addons hide the game's action bar by making it invisible instead of actually hiding it (EllesmereUI does this), and QuietHUD was making it visible again. So you'd get the old bar art showing up behind your bars. QuietHUD leaves that stuff alone now.
- **Leatrix Plus Square minimap:** the border and buttons faded but the map itself stayed solid. QuietHUD now notices Leatrix putting its own mask back and fades the map with a dark layer instead, like "Darken the minimap" does. You'll see one chat line about it at login.

## 1.4.0

Your settings carry over.

### Added

- **"Show the player frame while health or power is changing" on the Show when page** (off by default). Your player frame comes up while your health or your power bar goes up or down, and stays for a few seconds after the last change (3 seconds, or 8 for mana, which waits a moment after a cast before it comes back). In practice it stays until you are topped off, then fades like before. Only the player frame comes up, nothing else, and Hide in combat on the Player frame row still wins. The game does not let addons read your health or power, so QuietHUD cannot check for "not full": it goes by the bars changing. With the box unticked, QuietHUD does not listen for any of it. Not while you are dead.

## 1.3.11

Your settings carry over.

### Added

- **"Show while I move the mouse" on the Show when page** (off by default). The HUD counts as awake while you move the cursor or turn the camera with a mouse button, and stays for the seconds you pick on the slider under it (3 to start with). Take your hand off the mouse, on auto-run for example, and the HUD fades.
- **QuietHUD is in the game's options.** Esc, Options, AddOns, QuietHUD has a button that opens the settings window. `/qhud` still works.
- **"Fade out animation (seconds)" on the Show when page.** How long an element takes to fade out, from 0.1 to 5 seconds. It is 0.35 seconds until you change it, as before. The chat keeps its own fade out time on the Chat page. The minimap fades in small steps, so a slow fade shows them a little.

### Changed

- **"Stay visible after combat" goes up to 180 seconds** (it stopped at 15). "New info stays, for quests and zone changes" on the Extras page goes up to 180 seconds too (it stopped at 30).

### Fixed

- **A setting changed right before a `/reload` is no longer undone.** The game saves addon settings again (client build 1.60.1.70338), and QuietHUD now goes by that saved file. Before, the bag, opacity and per-element settings were read from their macros, which are written a moment after a change, so a quick reload could bring the old values back. The macros are still written as a backup, also at logout.
- **Switching QuietHUD off now switches all of it off.** Tooltip opacity, pixel shift and the open bag opacity and position used to keep working with "Enable QuietHUD" unticked. They now go back to normal until you tick it again.
- **Settings are no longer lost when you change a lot of them.** QuietHUD keeps your settings in a macro, and a macro holds only 255 characters. With enough settings changed, new changes silently stopped being saved and were gone after a reload. The rest now goes into a second macro ("QuietHUD data 2"), and if the game ever refuses to save them (a full macro list, for example), QuietHUD tells you in chat.
- **Reset to defaults now also unticks "Hide other addons' minimap buttons" and "Hide the party panel".**
- **3D portraits no longer flash solid.** With Animated Blizzard Portraits, a face (on RestedXP's Active Targets, for example) showed at full opacity for a moment when it first appeared, and kept blinking while the mouse moved over mobs. It now fades with its frame at once.
- **A frame taken out of the nav group during combat now goes back where it was after the fight,** also when QuietHUD was switched off before the fight ended. Before, the game blocked the move in combat and the frame stayed with QuietHUD until a reload.

### Other

- QuietHUD does less work in the background. It no longer searches for 3D portraits once a second (it looks when a new one can appear), it no longer checks the breath timer ten times a second (the game says when one starts and stops), and "Hide other addons' minimap buttons" no longer looks for new buttons every 2 seconds (it looks when an addon loads or makes a button, and once more about 5 seconds later, for an addon that finishes its button late).
- The totem bar workaround from 1.3.1 is gone. The game fixed the error itself (pointing at the summon or recall button before level 20), so QuietHUD no longer checks those buttons once a second.

## 1.3.10

### Fixed

- **"Show while my weapon is drawn" no longer gets out of step.** QuietHUD used to guess whether your weapon was out by counting presses of the sheath key. That went wrong with a wand (the key cycles through weapon, wand and sheathed), and after a fight the HUD could stay up with your weapon put away. It now asks the game, so it is right every time. `/qhud toggle` still flips it by hand until you next draw or sheathe.

### Other

- Tidier code behind the scenes (no change in game).

## 1.3.9

### Changed

- **Moving the open bags is now an option, off by default.** Tick "Let me drag my open bags around" under Open bags on the Extras page to drag them by their title bar again. If you had moved your bags with QuietHUD, they are back where the game places them after this update; tick the box and they go back to the spot you had picked. The Reset position button moved there too.

### Fixed

- **QuietHUD no longer fights BlizzMove over your bags.** With both addons, the bags could get stuck, jump around the screen or go past its edges. When BlizzMove is installed, QuietHUD leaves the bag windows to it (ticked or not) and only sets their opacity.

## 1.3.8

Your settings carry over.

### Fixed

- **Open bags can no longer be dragged off the screen.** Before, a drag could take them past the edge with no way to grab them again, and the spot was remembered, so they stayed out of reach after a reload. Now they stop at the edge, and bags that were already off the screen come back onto it.

### Added

- **A Reset position button** for the open bags, on the Opacity page next to "Open bag windows". It puts them back where the game places them. (`/qhud bags reset` still works too, and also sets their opacity back to full.)

## 1.3.7

Your settings carry over. No setting was added or taken away: this release is about the settings window.

### Changed

- **The settings window looks like the game's own windows.** It uses the game's window frame and tabs (like the macro window), shows the version in its title, and Esc closes it.
- **It fits on the screen.** The window is only as tall as its tallest page, so it fits at UI scale 1.0, and on a screen shorter than that it shrinks to fit. It is as wide as its tabs need, so they all fit.
- **The Elements page is in groups:** Bars, Unit frames, Auras and alerts, Info and Other, with a faint band behind every second row so a row is easy to follow across the columns.
- **Hover help.** Hover a column heading (Awake, New info and so on) or an element's name to see what it means. This replaces the long notes under the grid.
- **The Opacity page has two columns,** in the same groups as the Elements page.
- **The minimap's darken option moved and is clearer.** It is now on the Opacity page next to "Minimap idle", called "Darken the minimap instead of making it see-through", with a short note on what each choice looks like.
- **Reset to defaults asks first.** The first click arms it, and a second click within five seconds resets everything.

### Added

- **An About tab:** who made QuietHUD and who tested it, and links to the website, the CurseForge page and GitHub, ready to copy.

## 1.3.6

Your settings carry over.

### Changed

- **Buffs and debuffs have a row each.** The "Buffs and debuffs" row on the Elements page (and its slider on the Opacity page) is now two: Buffs (with weapon enchants and the totem timers) and Debuffs. So you can keep your debuffs on the screen and let your buffs fade, or the other way round. Debuffs starts with the settings Buffs had, so nothing changes until you change it.
- The settings window grows a few pixels when a page needs the room (the Opacity page, with its new slider).

## 1.3.5

Your settings carry over.

### Fixed

- **3D portraits did not fade with their frame.** Addons such as Animated Blizzard Portraits draw a live 3D model on the player, target, party and pet frames (and on RestedXP's target buttons), and the game does not pass a frame's opacity on to a 3D model, so the faces stayed solid while the rest of the frame faded. QuietHUD now gives each model the opacity of the frame it sits in, and puts it back at once when a new target or party member resets the model.
- **ClassicUI Forever: the blinking "to the bottom" arrow on the chat stayed on while the chat was faded.** The arrow blinks while the chat is scrolled up, and ClassicUI Forever draws the blink so it ignores the chat's opacity. It now fades with the chat.
- **ClassicUI Forever: action bars 6 to 8 woke the bars while turned off.** Those bars sit in the middle of the screen by default, and with ClassicUI Forever their hidden buttons still counted for mouse over, so moving the mouse across the middle of the screen brought the action bars up. Only buttons that are actually on the screen count now.

## 1.3.4

Your settings carry over.

### Added

- **Questie's quest tracker fades with the Objective tracker row.** Questie hides the game's tracker and shows its own, which QuietHUD did not know about, so it stayed solid. It now fades and comes back the same way the game's tracker does, and Fade unticked on that row keeps it solid.

### Fixed

- **A Questie icon could show faded on the world map.** Questie reuses the same icons on the minimap and the world map, so an icon QuietHUD had faded on the minimap could keep that opacity after Questie moved it to the world map. QuietHUD now lets go of an icon the moment it leaves the minimap, and gives it back its own opacity.

## 1.3.3

Your settings carry over.

### Fixed

- **A minimap pin that its addon keeps setting back to full opacity blinked** (RestedXP's step pin on the minimap). QuietHUD only re-checked the map's pins every half second, so the pin showed at full opacity in between. A pin's opacity is now put back the moment its owner changes it, and an opacity the owner sets while the map is awake is kept as the pin's own, the same as before.

## 1.3.2

Works with ClassicUI Forever's classic bar. Your settings carry over.

### Changed

- **The bags bar and the menu bar fade by default**, like the rest of the HUD. They sit on screen all the time and burn in fastest, and new users did not realize those two rows were off. They come back with Awake and Mouse over, the same as the action bars. If you had never changed those two rows, they start fading after this update; to keep one solid, untick Fade on its row on the Elements page.

### Fixed

- **Action buttons that another addon moves out of their bar** (ClassicUI Forever puts every button into a holder of its own) fade with the bars now, and pointing at them brings the bars up. Before, the buttons stayed solid while the HUD faded, or came up faded after a target change while everything else woke, because that addon copies the bar's opacity into its holder only when it lays the bar out again. While QuietHUD fades their bar, those buttons ignore the holder's copy; they follow their parent again when they are back in their bar or when the bar is not faded.
- **ClassicUI Forever's gryphon bar** (the stone band and gryphons, with the micro menu and bags it draws on them) fades with Action Bar 1, like the old MainMenuBar did, and counts for mouse over. Its micro menu and bags follow the Action bars row, not the Bags bar and Menu bar rows, because that addon draws both on the band.
- **Chat scroll arrows restyled by another addon** (ClassicUI Forever's) stayed solid while the chat faded, because their pictures ignore the chat window's opacity. Pictures that do are faded on their own now.
- **The pixel shift no longer fights an addon that puts a frame straight back** (ClassicUI Forever lays its bar out again whenever the game's bar frames move, so the bags jumped once a second). After three such moves the frame is left alone until the option is turned on again, and `/qhud shift` says so.

## 1.3.1

Mostly for shamans. Your settings carry over.

### Added

- **The shaman totem bar** (the bar with the totem buttons) fades with the action bars now. It follows the Action bars row on the Elements page, like the stance and pet bars, counts for mouse over (its column of totems that opens above it too, so the bars stay up while you pick a totem; Blizzard's spell flyouts on the action bars count the same way), moves with the bars' pixel shift, and gets the shorter hotkey text. The small totem timers next to the player frame already faded with Buffs and debuffs.

### Fixed

- **A Lua error from the totem bar** (a Blizzard bug, worked around): when the totem bar comes up before the shaman has trained Call of the Elements and Totemic Recall (level 20), for example when it is turned on in Edit Mode on a new shaman, Blizzard leaves those two buttons visible without a spell, and pointing at one throws an error. While such a button has no spell it now ignores the mouse, and it works normally once the spell is learned. This is a temporary workaround until Blizzard fixes it.

## 1.3.0

Your settings carry over. This version adds a `masks` folder with image files, so restart the game fully once after updating (a `/reload` does not pick up new files).

A word on the minimap first. Finding a good way to fade it has been an ongoing source of frustration. The game draws a blank map in buildings and cities whenever the minimap is partly transparent, and the map breaks the same way if it is hidden and shown again. On top of that, the player arrow and the quest icons the game draws on the map ignore transparency completely, and I went back and forth for a long time on whether to just darken the whole thing instead. I'll keep looking for better solutions. What is in place now: the map fades with real transparency everywhere, the game's own icons stay solid until the minimap has faded out completely, and if you would rather have everything dimmed together, the darken checkbox is still there. The details are below, along with the other changes.

### Changed

- **The minimap fades with real transparency everywhere**, in buildings and cities too, where it used to be dimmed with a dark layer. The game draws a blank map in cities and buildings when the minimap frame is partly transparent, so QuietHUD no longer fades that frame at all. The map fades through its round mask instead (QuietHUD brings mask images with the opacity built in, in 5% steps), and the ring, buttons, zone name, clock and map pins fade with it. This also fixes a blank minimap in cities such as Stormwind, whose streets count as outdoors. The game's own icons on the map (the player arrow, quest, tracking and party icons) stay solid, because the game does not let addons change their opacity; they go away when the minimap fades out completely. The "darken" checkbox, now called "Minimap: darken instead of see-through", dims them with the map, but the map is not see-through; a note on the Elements page explains the choice. A square minimap (Leatrix Plus has that option) gets the same see-through fade with square masks, and a square dark layer when darkened. A minimap of another shape keeps its own mask and fades the old way.

### Added

- **A fixed opacity without fading.** An element with Fade unticked on the Elements page now stays at its own opacity from the Opacity page, so to keep something at 0.5 all the time, untick its Fade and set its own opacity to 0.5. With its opacity on Global it stays fully solid, as before. If you had unticked Fade for something that has an opacity of its own, it now sits at that opacity instead of fully solid.
- **`/qhud fakeinstance [on|off]`**, a test switch. QuietHUD acts as if you were inside a dungeon or raid, so the "Dungeon or raid" column on the Elements page can be tried without entering one. It only changes what QuietHUD believes, it is not saved, and a `/reload` ends it. `/qhud instance` says when it is on.

### Fixed

- **RestedXP's targets window flickered** when you changed target while it was faded. RestedXP sets it to full opacity each time it redraws the list, and QuietHUD only put its own opacity back a frame later. It now puts it back at once.
- **Tooltips could flash at full opacity** when you moved the mouse quickly from one thing to the next. The game puts a tooltip back to full opacity when it gets new content while already shown, and QuietHUD only caught a tooltip being shown for the first time. It now puts its opacity back at once in that case too.

## 1.2.2

Fixes. Your settings carry over, and nothing changes unless you use the addon or option named below.

### Fixed

- **Frames you added with `/qhud add` were forgotten.** They were stored in the main settings macro, which holds only 255 characters. Once your settings had grown enough that one more frame did not fit, every added frame was dropped at the next reload (a chat window that had been added to the chat group faded until then, and then stopped). They now have a macro of their own, `QuietHUD frames`, and what you had added carries over by itself. If there are ever too many to fit, QuietHUD says so and keeps the ones that fit.
- **Show/hide HUD now** (settings window) did nothing unless the weapon-sheath option was on. It now shows the whole HUD, the same as `/qhud peek`, and pressing it again puts things back.

### Changed

- **Chattynator's chat window** is part of the chat group by itself now, with no `/qhud add` needed. Its container frame has no size of its own (the window is a child of it), so "mouse over" for the chat now also looks at the children of the frames in the chat group. That also means a chat window you added by hand comes back when you point at it. Nothing changes without that addon.

### Good to know

The frames you add with `/qhud add` are kept in a fifth small macro, `QuietHUD frames`, next to `QuietHUD data`, `QuietHUD bags`, `QuietHUD opacity` and `QuietHUD groups`. Please leave it alone with the others.

## 1.2.1

Small additions. Your settings carry over, and nothing changes until you use the new options, except that the party panel now fades with the rest of the HUD.

### New

- **Party panel row.** The side panel that pops out of the arrow tab on the left (Party 1/1, the markers, Leave Party) now has its own row on the Elements and Opacity pages, so it fades like the other elements. It starts with the values of the old Enemy, party, buffs row.
- **Hide the party panel.** An Extras checkbox (and `/qhud hidepanel [on|off]`) that hides the panel completely. It is only made invisible, its arrow tab still works.
- **Hide other addons' minimap buttons.** An Extras checkbox (and `/qhud minimapbuttons [on|off|list]`) that hides the round buttons other addons put around the minimap, including the loose ones that sit on the screen and never fade with the minimap. The game's own minimap controls and the map pins are left alone, untick it to show the buttons again, and `list` says which ones it hid. It is off by default.

### Changed

- BetterBlizzFrames' pet cast bar is a separate frame on the screen, so it did not fade with the pet frame. It is now part of the Pet frame row. Nothing changes without that addon.
- The README says how settings are saved on the Forever beta (the four `QuietHUD` macros) and which addons QuietHUD works next to.

### Good to know

The two new checkboxes are kept in the small `QuietHUD groups` macro, next to the ones from 1.2.0. Please leave those macros alone.
## 1.2.0

A bigger update: the settings are reorganized, and there is a lot more control over how solid each part of the HUD is. Your settings carry over, and the new rows start with the values of the old Enemy, party, buffs row, so nothing changes until you change it.

### New

- **Opacity page.** One global value for when the HUD is active and one for when it is idle. Every element follows the global value unless it has its own: a row for each element, where Global (the far left) follows the global value and a number uses that instead. Chat, the minimap, open bags and tooltips are solid until you change them.
- **The Enemy, party, buffs row is split** into Target and focus, Pet frame, Party and raid, Buffs and debuffs, Cooldown trackers, Damage meter and Alerts (durability, loss of control, external defensives). Each has its own Fade box, triggers and opacity.
- **Cast bar and breath bar** have their own opacity. Casting shows the cast bar, and a running breath, fatigue or feign death timer shows the breath bar, even when the HUD is idle. A finished cast bar no longer gets stuck on screen.
- **Open bags can be moved and dimmed.** Drag any open bag by its title bar or an empty part of it and all the open bags move together. Where you put them is remembered, and `/qhud bags reset` puts them back.
- **Show when** now holds everything about when the HUD appears, including the hold Alt, Ctrl or Shift options for showing the whole HUD.

### Changed

- The Elements grid rows are ordered so the ones with the most columns are together, and the tick boxes are one size on every page.
- The settings window is wider and taller.
- Chat's and the minimap's opacity checkboxes are folded into their rows on the Opacity page, so nothing is set in two places.

### Fixed

- Sliders stopped following the mouse when it drifted off the thin bar during a drag.
- Tooltips flashing at full opacity when an addon re-shows them many times a second.

### Good to know

The new settings are kept in small macros named `QuietHUD bags`, `QuietHUD opacity` and `QuietHUD groups`, next to `QuietHUD data`. Please leave them alone.

## 1.1.6

- The quest key (experimental, off by default) now works more like Tab, but only through quest mobs. When every enemy with a nameplate around you is a quest mob, the press is the game's own Tab, which only has quest mobs to choose from and steps through identical ones too. When other enemies are mixed in, it goes to the next kind of quest mob by name and puts the skull on it, so those enemies are skipped. The game does not let an addon target a nameplate directly and a name cannot tell identical mobs apart, so in that mixed case a pack of the same mob counts as one stop. In combat the key uses what it prepared before the fight: a plain Tab if only quest mobs were near, otherwise the nearest quest mob by name.
- Fixed the right mouse button failing to turn the camera near RestedXP's minimap pins. Fading the minimap shrinks it to almost nothing, and an addon that measures text on it during that time (RestedXP's step pins) ended up with a frame as big as the screen that took the mouse when the minimap came back. Frames on the minimap that are far bigger than the minimap are now cut back to a small size when it comes back, so their tooltips still work.
- Fixed the tooltip opacity setting making tooltips flash at full opacity when an addon re-shows them many times a second (RestedXP's map pin tooltips did). The opacity is now applied the moment a tooltip is shown, and a tooltip the game is fading out is left alone.
- The quest key stays on the quest you picked. The game re-tracks quests by itself when one makes progress (a kill, a loot), which used to send the key to a different quest's mobs. Now a change that comes right after quest progress is ignored, and clicking a quest yourself still switches the key. The quest is dropped once it is complete or gone from the log. With debug mode on, every press names the quest the key is working from. Outside debug mode the key stays quiet and only says why when a press does nothing, at most once every 3 seconds.
- When no quest mob is on a nameplate, a "kill X" objective is now targeted by name, which reaches as far as /target does, even with enemy nameplates off or the mob too far for one. Item-drop quests still need a nameplate.

## 1.1.5

- New trigger grid on the Elements page. The action bars, player frame, enemy, party and other frames, objective tracker
  and chat each get a row of columns: Fade, Awake (combat, a drawn weapon or a target), While moving, Mouse over,
  Dungeon or raid, Hide in combat, which beats the rest, and for some rows New info (quest progress for the
  tracker, new messages for chat, a zone change for the minimap). Mouse over is now optional for every element, and "only on mouse over" is just leaving that one box ticked.
  This replaces "Show action bars on mouse over" (Show when page) and the loose arrow and tracker mouse over boxes.
  The defaults are what each element did before, and the old action bars setting carries over. The player and unit
  frames can now come back on mouse over too, and the chat can also show while awake or moving, or hide in combat
  (typing always brings it up).
- The minimap is a row of the Elements grid, and the mode button is gone. Awake makes it follow the HUD, While moving shows
  it only while you move, an unticked Fade never fades it, and the new slider "Minimap opacity when idle" replaces the
  dimmed mode. New info brings it back after a zone change (it always did, and the Extras slider sets how long), and
  Hide in combat and Dungeon or raid work on it like on every other row. Your old mode carries over.
- The "Always show in dungeons and raids" option on the Show when page is gone. Dungeon or raid is a column of the
  grid for every element, so it is a choice per element and no longer part of "awake". If you had the old
  option on, it carries over to those boxes.
- The bags bar and the menu bar are rows of the Elements grid instead of "always hide" checkboxes. Tick Fade and leave
  the other boxes empty to keep one hidden, or tick Awake and Mouse over to have it appear when needed. If you had one
  hidden it carries over that way.
- New RXP tab for the RestedXP addon: tick to fade its guide window, its targets and active items windows and its waypoint arrow, no
  `/qhud add` needed. Two sliders set the opacity of the guide and targets when shown (default 0.70) and when idle
  (default 0, hidden), and the arrow has its own pair (default 0.60 and 0). The guide and targets, and the arrow, each
  get a row of the same trigger columns.
- New experimental pixel shift (Extras page, off by default): the minimap and the objective tracker, and any frame added with
  `/qhud add shift <frame name>` or the two checkboxes for the action bars, bags and menu bar and for the player, target and party
  frames, move a couple of pixels every few minutes to spread wear on an OLED panel. Saved positions are
  never changed, everything is put back exactly when it is turned off, when Edit Mode opens and at logout, and nothing moves in
  combat. `/qhud shift` shows its state.
- New tooltip opacity slider (Extras page). It fades the whole tooltip, text included.
- The durability icon, the loss of control alert and External Defensives follow the Enemy, party, buffs row.
- New key binding "Hold to show the whole HUD" (Esc, Options, Keybindings, AddOns, QuietHUD): hold it and everything shows, even
  what is set to hide in combat, and it fades again when you let go. `/qhud peek` does the same for a macro (it toggles).
- New Extras options that show the whole HUD while you hold Alt, Ctrl or Shift, for when a key binding is not wanted or possible.
- New `/qhud mouse` command: watches your right-clicks and prints which frame took one that should have turned the camera, with
  details about that frame. It stays on after a reload and says nothing while the camera works.
- Fixed: mouse over on the RestedXP guide only worked over the small bar at its bottom. Mouse over now counts the
  whole window, not only the frame's own rectangle.
- Fixed: a frame that leaves a fade group (unticking a box, `/qhud remove`) now gets its full opacity back. Before
  it stayed faded.
- Fixed: frames added with `/qhud add` were forgotten after a reload once the settings grew. The settings are stored
  in a macro limited to 255 characters, and storing every setting left no room for the frames, so they were dropped.
  Only settings that differ from their default are stored now. If you had added frames, add them again once.
- New `nav` group for `/qhud add`, for a direction arrow such as a quest guide's waypoint arrow. Its row of the
  trigger grid (RXP tab) chooses when it shows. `/qhud arrow` keeps it visible until used again, for a macro. The
  frame is faded through a container of ours, so a frame that sets its own opacity to show and hide itself does not
  fight with the fade.
- Frames added to the quest group (`/qhud add quest <frame name>`) now also come back when you hover them, like the
  objective tracker does. Handy for a quest guide window.
- New slider "Chat fade out animation" (Chat page, default 1.5 seconds) for how long the chat, including the window or
  background of a chat addon in the chat group, takes to fade out. The rest of the HUD keeps its fade speed.
- "Chat uses the HUD opacity when active" moved to the Chat page, next to the other chat settings, and "Fade chat" is
  a column of the Elements grid. New slider "Chat opacity when active" sets the chat's own opacity when it is not
  using the HUD's.
- New `chat` group for `/qhud add`: frames added to it fade together with the chat, for example the window or the
  background of a chat replacement addon. Find the frame with `/qhud find <text from a chat message>`.
- The quest key's "no enemy nameplates" message now shows once per session instead of on every key press.

## 1.1.4

- The minimap can fade without going blank in interiors. Two things blanked it: hiding the minimap and showing it
  again, and being partly transparent while the game redraws the map of a building interior. Now a faded-out
  minimap is shrunk to almost nothing instead of hidden (which also takes the player and quest arrows, which ignore
  opacity), and indoors the map stays fully opaque and is dimmed with a dark layer instead (which also dims the
  arrows). Outdoors it uses real transparency. "Use the HUD opacity on the minimap" (Elements page, off by default)
  makes it follow "Opacity when active", and "Darken it instead of fading it" uses the dark layer everywhere.
- New option on the Bars page, "Shorten hotkey text" (also covers the pet, stance and possess bars): Num Pad 1 shows N1, Mouse Button 4 shows M4, Ctrl plus Num Pad 1
  shows cN1, Shift plus 1 shows s1, and so on, so long key names stop showing as "NUM...". Off by default; turning it off restores the original text.
- Shortened hotkey text also widens the text slot to the width of the button, so it is not cut off with "...".
  New `/qhud hotkeys` shows what the game gives for a few buttons and what the rules make of it.
- New `/qhud methods <frame> [text]` command that lists what a frame offers, for working out what can be changed.

## 1.1.3

- New Chat page: choose which kinds of message bring the chat up (whispers, party/raid/instance, guild, say/yell/
  emotes, channels, loot and XP, system messages, NPC speech). The defaults are quieter: only whispers, group
  chat, guild chat and system messages. Before, every kind including channel chatter and loot woke it. The
  "chat stays" slider moved here from Extras. `/qhud debug` now prints the event that woke the chat.
- The player cast bar now fades with the player frame.
- "Only while I am moving" now detects movement two ways (walking speed, and whether your position changed), so
  it no longer depends on the game reporting your speed. `/qhud state` also saves what it prints to the trace
  file and says how movement was detected.
- The minimap is now fully solid when it is shown, instead of taking the HUD opacity. In cities and interiors
  the map could come up blank at partial opacity. A short log of the minimap's decisions is also kept and saved
  with the settings, so a minimap that does not show can be diagnosed afterwards.
- New `/qhud find <text>` finds the frame showing some text, and `/qhud add <group> <frame name>` adds a frame by
  name, so a notice can be hidden without hovering it.

## 1.1.2

- Quest targeting reworked. The game lets an addon change the target only once per key press, so the old idea
  of pressing Tab repeatedly until a quest mob turned up could not work, and it kept stopping on mobs that were
  not quest mobs and skull-marking them. The key now reads the enemy nameplates, picks the nearest quest mob
  and targets it by name, with the skull. It never targets a mob that is not a quest mob. The limit is that a
  pack of identically named mobs is always entered at its nearest one: kill it and press again for the next.
- With enemy nameplates off the key now says so and does nothing, instead of pressing Tab blindly.
- `/qhud debug` for the quest key now prints the quest it is using, the words it looks for, every nameplate and
  why each counted or not, and what it decided, and it keeps this in the addon's saved-variables file (written
  on `/reload`) so a report can include it.

## 1.1.1

- Quest targeting now checks the nearby enemy nameplates for a quest mob before it presses Tab. If there is
  none it does nothing, instead of targeting and skull-marking a mob that is not a quest mob.

## 1.1.0

Known limits: the dungeon and raid option has not been tested inside an actual instance yet, and quest-mob
targeting is still a work in progress.

- New option "Always show in dungeons and raids" (Show when page, off by default). The settings window is
  one row taller to fit it.
- The two opacity sliders no longer conflict: idle can not go above the shown opacity, and dragging one past
  the other carries the other along. The idle slider now goes up to 1.00 instead of stopping at 0.50.
- The opacity sliders are now labeled "Opacity when active" and "Opacity when idle", and the README says they
  apply to everything that fades.
- New `/qhud state` command that prints whether the HUD is active or idle, what triggered it, and the real
  opacity of a few frames.
- Quest targeting with no quest highlighted now checks every quest in your log the same precise way as a
  highlighted one, instead of using the game's looser "related to a quest" flag, which could stop on mobs that
  are not quest mobs.
- New `/qhud instance` command that prints what the game reports about your instance.
- The two overlapping minimap checkboxes are now one labeled row with a button that cycles four modes: follows
  the HUD, only while moving, always shown, and a new "always on, dimmed" mode with its own opacity slider.

## 1.0.1

- The quest-mob targeting key now works in combat. The game locks addon changes to secure buttons in
  combat, so there it falls back to a plain Tab plus the skull marker, without the quest check.
  Out of combat it behaves as before.

## 1.0.0

First release, for the Forever (Classic+ beta) client, build 1.60.1.

- Fades the HUD when idle and brings it back on combat, weapon drawn, a target, mouse over, chat
  activity, quest progress, zone changes and movement. Every element and trigger is a toggle.
- Settings menu with four pages (Show when, Elements, Bars, Extras), idle opacity, per-action-bar
  fade, hotkey text and macro name hiding, and a reset button.
- Settings persist on the Forever beta by also storing them in an account-wide macro, working around
  the client not reading saved variables back.
- Experimental quest-mob targeting key: presses Tab until it lands on a mob your highlighted quest
  needs, then puts the skull on it.
