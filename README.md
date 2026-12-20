# QuietHUD

<img src="assets/icon.png" width="128" alt="QuietHUD">

A WoW Forever addon that fades the HUD out when you're idle. I made it to save my OLEDs from burn-in, and I also
just don't like a ton of stuff on the screen all the time. Interface 16001, no dependencies. Every element and every trigger is
optional, and nothing is hidden unless you turn it on.

## What it does

Open the settings with `/qhud`, or from the game's options: Esc, Options, AddOns, QuietHUD, "Open QuietHUD settings". It opens on the Elements page, and there are seven pages. Hover a column heading or an element's name to see what it means.

**Elements** (what fades, and what shows each one)
- A grid with a row for each element, in groups. Bars: the action bars (with the stance and totem bars), pet bar, XP bar (with the reputation bar), bags bar and menu bar, plus Dominos while it's loaded. Controller (only while a controller is enabled in the game's options): the controller bar, the aiming dot in the middle of the screen and the button reminder box at the top left, a row each. Unit frames: player frame, target and focus, pet frame, party and raid, and the party panel (the side panel that pops out of the arrow tab, with the party markers and Leave Party). Auras and alerts: buffs, debuffs, cooldown trackers and alerts (the durability icon, the loss of control alert, external defensives and the "world will refresh" notice). Info: objective tracker, chat, minimap and battleground (the score at the top of the screen and the enemy flag carrier frames). Other: damage meter and frames you added, plus Naowh, Naowh alerts and Flight timer while Naowh Forever is loaded. While RestedXP is loaded, its windows get a group at the end.
- The groups fold: click a group's name to open it, and the group that was open folds. The one you opened last is open the next time you open the window.
- Each row has a Fade box, then one box per thing that can show that element: Show in combat, Hide in combat, Moving, Target, Mouse move (while you move the mouse or turn the camera with it or with a controller stick), Mouse over, Dungeon or raid (while you're inside one), Weapon drawn, and New info (quest progress for the tracker, new messages for chat, a zone change for the minimap).
- A small cog beside a heading holds more for that column. Fade: how long the fade out takes (the chat has its own time on the Chat page). Show in combat: how long things stay shown after a fight (up to 3 minutes). Weapon drawn: keep my weapon drawn after spells, chests and crafting (off by default, see below). Target: only an enemy target counts (off by default), so a vendor, a quest giver or a friendly player leaves the HUD faded. Mouse move: how many seconds things stay after the mouse stops. New info: how long quest progress or a new zone keeps the tracker, the minimap and RestedXP up (up to 3 minutes; the chat has its own time on the Chat page).
- The cog beside Player frame: show the player frame while health or power is changing (off by default). Only the player frame comes up, and it fades a few seconds after the last change (3, or 8 for mana), so once you're topped off.
- Show in combat and Hide in combat sit together. Ticking one unticks the other. Hide in combat takes the element away completely in a fight, whatever else is ticked and whatever the Faded opacity is. With both empty, the fight doesn't matter.
- Mouse over is optional for every element. For "only on mouse over", leave just that one box ticked in the row. An element with only Fade ticked sits at the Faded opacity all the time, so with Faded at 0 it stays hidden, which is a way to keep the bags bar or the menu bar off.
- On a fresh install everything fades, and comes up in combat, while you move and on mouse over (the tracker, chat and minimap also for New info). The Battleground row is the exception: its Fade starts unticked.
- The cast bar and the breath bar (the underwater timer, which also shows fatigue and feign death) aren't in the grid. They appear by themselves when needed: casting shows the cast bar and a running timer shows the breath bar, even when everything else is faded, so they only have an opacity.
- The minimap's row works like the others. Moving shows it only while you move and an unticked Fade never fades it. Everything fades to the Global Faded on the Opacity page, unless you gave it a Faded of its own there.
- A flight path doesn't count as moving. The HUD fades during the flight like you're standing still and comes back when you land and walk.
- While the game marks you AFK, everything that fades is hidden, even an element with a Faded of its own, and nothing brings it up by itself: not a target, a drawn weapon, a zone change, quest news or your health changing. Only a whisper brings up the chat (when whispers are ticked on the Chat page). Mouse over, Mouse move and your Show all key still work, and a fight brings it back. Elements with Fade unticked stay as you set them.
- An element with Fade unticked is never faded. It stays at its own opacity from the Opacity page, or fully solid when that is Global. So to keep something at 0.5 all the time, untick its Fade and set its own opacity to 0.5.

**Show all** (show the whole HUD at once)
- Hold Alt, Ctrl or Shift, or tap one to toggle it, or use a key you bind (Esc, Options, Keybindings, QuietHUD), held or as a toggle. With a controller (the Controller part of the page), hold LB and RB together, or LT and RT, or one button: LB, RB, LT or RT, a box for each (the game keeps those buttons for itself, so they can't be bound to QuietHUD's keys). With Stay shown while the mouse moves after I let go (off by default), letting go while you move the mouse keeps the HUD up until the mouse stops. With Stay shown after I let go, for the Mouse move time (under the controller boxes, off by default), the whole HUD stays shown for the Mouse move seconds after you let go of a ticked controller button, then fades.

**Opacity** (how solid each thing is; the page scrolls, with the mouse wheel or the scroll bar. To see more of it at once, drag the corner at the window's bottom right down: the window gets taller, up to your screen, and keeps that size. Right-click the corner to go back to the default size)
- Global: one value for Shown and one for Faded (0 hides it completely and reads Hidden). Every element follows Global unless it has its own: under "Shown per element" there's a slider for each element, in two columns and the same groups as the Elements page, where Global (the far left of the slider) follows the global value and any number uses that instead. Under "Faded per element" there's a list that starts empty. Click Add an element and pick one, and it gets a row with its own Faded bar while the rest keep fading to the Global Faded. The x on the row takes it off the list again. Nothing fades to more than its own Shown.
- The open bag windows and tooltips, and a box to darken the minimap instead of making it see-through (see Minimap below).
- Chat, the minimap, the open bag windows and tooltips are solid until you change them.

**Action bars** (per action bar, Action Bars 1 to 8)
- Whether each bar fades (while Fade is ticked for Action bars on the Elements page, the master switch), and whether to hide its hotkey text or its macro names.
- Mouse over only: the bar fades by itself and only comes up when your mouse is on it. Fights and targets don't bring it up.
- Low health and Low mana: the bar comes up while your health or mana is low. Low health goes by Naowh Forever's "Show Below" for its health potion icon when you have Naowh, 35% without it. Low mana is 35%. One or the other per bar.
- Click through: a ticked bar's buttons never take mouse clicks, shown or faded; its keys still work.
- Show with ... (named after your way to show the whole HUD, like Show with Alt; there once the Show all page has one): ticked (default), the bar is shown with the whole HUD; unticked, that leaves it as it is.
- The pet bar has a row of its own, under Action Bar 8. With WackyBars, the rows are named after its bars.
- Optionally shorten the hotkey text on all bars, and on the pet, stance, possess and totem bars: Num Pad 1 shows N1, Mouse Button 4 shows M4, Ctrl plus Num Pad 1 shows cN1, Shift plus 1 shows s1, and so on, so long key names no longer show as "NUM...". Turning it off puts the original text back.

**Chat**
- How long chat stays after a message, the fade out time, and which kinds of message bring it up: whispers, party/raid/instance chat, guild chat, say/yell/emotes from players, channels such as General and Trade, loot/money/XP/reputation, system messages, and NPC speech. By default only whispers, group chat, guild chat and system messages do, so channel chatter, loot and nearby players don't keep waking it. `/qhud debug` prints the event that woke it. Chat's opacity is on the Opacity page.

**Extras**
- Always hidden: the beta Issue Reporter button, the minimap buttons that other addons add, and the party panel. The minimap buttons include the loose ones that sit on the screen and never fade with the minimap; the game's own minimap controls and map pins are left alone, and unticking it shows the buttons again (`/qhud minimapbuttons list` says which ones it hid). The party panel is only made invisible, its arrow tab still works; its row on the Elements page is for fading it instead.
- Open bags (off by default): drag an open bag by its title bar or an empty part of it to move all the open bags together, and where you put them is remembered. The default UI doesn't let you move them. They always stay on the screen. The Reset position button (or `/qhud bags reset`) puts them back. If BlizzMove is installed, QuietHUD leaves the bags to it.
- An experimental pixel shift (below).
- The quest-mob targeting key (experimental), off by default.

**About**
- Who made QuietHUD (and who tested it), links to the website, the CurseForge page and GitHub, ready to copy, the addons it works with, and what to do when something doesn't fade.

At the bottom of every page: Enable QuietHUD (the master switch), Show the whole HUD, and Reset to defaults, which asks first (click it again within five seconds).

Chat comes back on a new message, when you press Enter, or when the mouse is over it. The objective tracker comes back briefly after quest progress. The minimap comes back for a few seconds after a zone change.
## Why you might want each option

**Hide hotkey text (Action bars page).** Action buttons print the key bound to them in their corner. If you play
with an MMO mouse whose side buttons are bound to number-pad keys, that text reads `NUM...` on every
slot, which is noise and not information. A tidy way around it: give each macro a short name like
`n1`, `n2`, `n3`, turn on "Hide hotkeys" for that bar, and the label you see is your own name for the
slot instead of the key. Use "Hide names" if you'd rather hide the macro names and keep the
hotkeys. Each of the 8 bars is separate, so you can hide it only where it bothers you.

**Fade a bar, or leave it out.** A bar you want to see at all times, such as a small utility bar, can
have "Fade" unticked on the Action bars page while the rest still fade.

**Faded opacity.** Zero hides an element completely. A small value like 0.2 leaves a faint ghost of
it, which is handy if you sometimes need to find a button without bringing up the whole HUD. Faded can never be
brighter than Shown, so if you drag one slider past the other, the other one moves with it. To give one element
a Faded of its own, add it under Faded per element on the Opacity page.

**Weapon drawn.** Draw your weapon (or your wand) to bring things up, sheathe it to send them
away. QuietHUD asks the game whether a weapon is out, so it stays right through fights and the wand.
Ghost Wolf and druid forms count as put away, since there's no weapon to see.

**Keep my weapon drawn after spells, chests and crafting** (off by default). Out of combat the game puts
your weapon away by itself when you buff, open a chest, pick a lock, craft or loot, and the HUD drops with
it. With this ticked, QuietHUD draws the weapon again as soon as the cast is over, so the HUD stays up. You'll
see your character draw it again. The sheath key still puts it away and hides the HUD. The weapon is
left alone while you're mounted, swimming, dead, on a flight path or in a fight.

**Target.** For people who want the HUD whenever they're interacting with something,
whether or not it's a fight.

**Show the player frame while health or power is changing.** For seeing how far along you are while you eat,
drink or wait on energy between fights, without waking the rest of the HUD. The game doesn't let addons read
your health or power, so QuietHUD goes by them changing: the frame stays while they move and for a few seconds after (3, or 8 for mana, which waits a moment after a cast before it comes back).

**Dungeons and raids.** Every row of the Elements grid has a Dungeon or raid box. Tick one and that element stays shown while you're inside a dungeon, a raid
or a battleground (any instance except arenas), and fades again when you leave. If it doesn't seem to
work, run `/qhud instance` inside the instance and report what it prints.

**Battleground.** Its row on the Elements page covers the score at the top of the screen (flags, bases, the timer) and the
enemy flag carrier frames under the minimap. Its Fade starts unticked, so QuietHUD leaves both alone until you tick it.
Ticked, they show in battlegrounds (its Dungeon or raid box) and on mouse over, and fade everywhere else. The score frame
also holds world event and zone widgets, so those fade with it. If you added the score yourself with `/qhud add`, it stays
where you put it. To give it to the row instead, take it off your list with `/qhud remove <frame name>` (`/qhud list` shows the name).

**Minimap.** Its row in the Elements grid works like any other. Moving fades it
out when you stand still and brings it back when you move, which suits a minimap that's only really useful while
travelling, and New info brings it back for a few seconds after a zone change. Untick Fade to never fade it (it then
stays at its own opacity). It fades to the same Faded as everything else. By default it's solid while
shown; on the Opacity page, Global makes it follow the global Shown value and any number gives it its own. Below full
opacity the minimap is see-through everywhere. The game draws a blank map in buildings and cities when the minimap
frame is partly transparent, and when it's hidden and shown again, so QuietHUD keeps the frame solid and makes the
map see-through with its round mask instead (the ring, buttons and map pins follow it), and a faded-out minimap is
shrunk to almost nothing rather than hidden. The game's own icons on the map (the player arrow, quest, tracking and
party icons) can't be faded, because the game doesn't let addons change their opacity. They get smaller as the map
fades instead, and go out with it. If you keep your minimap partly shown and still read it, add the Minimap under Faded per element
(on the Opacity page) and untick "Shrink its icons" on its row. They keep their full size on the faded map then. "Darken the minimap instead of making it see-through" (on the Opacity page) dims the map with a dark layer instead, which
dims those icons too and leaves their size alone, but the map isn't see-through. "Darkened map's Faded" under it sets how bright the darkened map stays while faded, so it doesn't turn into a black hole (Global, the default, darkens it as far as the Global Faded). "Arrow cover" puts a small dark circle of its own opacity and size over the middle of the faded map, to tone down the bright arrow (Off by default). Use whichever you prefer. A square minimap (Leatrix Plus has
that option) works the same way with square masks, and gets a square dark layer. A minimap of another shape keeps its
own mask: it uses real transparency outdoors and the dark layer in buildings and cities.

**Your own arrow (only with Questie).** The game doesn't let addons fade its arrow, so it stays bright on a faded map.
`/qhud myarrow on` swaps it for an arrow QuietHUD draws itself, which fades with the map. Party dots too. It's off unless
you turn it on, and there's no box for it on purpose. Read this before you do:

- It hides the game's arrow by hiding every icon the game draws on the minimap. That takes the flight master, innkeeper
  and other town icons with it. They only show while the minimap is at full opacity (its Shown at 1.00 on the Opacity
  page). At any lower Shown they are always hidden.
- Quest icons stay because Questie draws them. Without Questie the command refuses to turn on.
- Herbs, ore and anything else you track still show. The arrow steps aside while a tracking spell is on.
- It does nothing while "Darken the minimap" is ticked or in a dungeon. The game's own icons show there as usual.
- `/qhud myarrow size 24` sets how big the arrow is, from 12 to 48. It starts at 32. The other icons aren't touched.
- `/qhud myarrow off` turns it off and the game's icons are back.

**A note on the minimap.** Finding a good way to fade the minimap has been an ongoing source of frustration. The game
blanks the map in buildings and cities when it's partly transparent, the player arrow and the quest icons ignore
transparency altogether, and I went back and forth for a long time on whether to just darken it instead. What's
described above is what's in place now. I'll keep looking for better solutions.

**Chat opacity.** By default chat is fully opaque when it appears, so it stays readable.
On the Opacity page, set the Chat slider to Global to dim it to the same level as everything else.

**Bags bar, menu bar, Issue Reporter.** These sit on screen permanently and burn in fastest. The bags bar and the menu
bar are rows of the Elements grid and fade by default, and the beta Issue Reporter button fades with the Menu bar row. Leave only Fade ticked to
keep one hidden (at Faded 0), or untick Fade to keep it solid. Hiding them doesn't disable them: their keybinds
still work.

**Pixel shift (Extras page, experimental, off by default).** OLED panels can burn in from shapes that stay in one place. With this on, the minimap, the objective tracker (Questie's too), the game's damage meter, the chat windows (Chattynator's too), the waypoint arrow (RestedXP's arrow or Naowh's navigator, when you use them) and, with a controller, the dot in the middle of the screen (plus any frame you add with `/qhud add shift <frame name>`, and two checkboxes for the action bars (the controller's bar too), bags and menu bar and for the player, target and party frames) move a couple of pixels every few minutes, around a small circle, so the wear is spread out. You choose the distance (1 to 15 pixels) and the minutes between moves. It never changes a saved position: a frame is put back exactly where it was when you turn the option off, when Edit Mode opens and when you log out, and nothing is moved during combat. The action bars and unit frames are protected, so they only move when you're out of combat: in a long fight they stay where they are, and the shift benefits you across fights, not within one. A frame that's anchored to another shifted frame moves with it instead of being shifted twice. While you drag a shifted window the shift pauses, so the spot its addon saves has no shift in it. If another addon or the game moves a frame while it's shifted, the shift steps aside and takes the new position as the normal one, and an addon that puts a frame straight back every time (ClassicUI Forever does that with the action bars) isn't fought: after three such moves the frame is left alone until the option is turned on again. `/qhud shift` shows what it's doing and `/qhud shift off` puts everything back at once.

## Quest-mob targeting (experimental)

A key that works like Tab, but only through the mobs your quest needs. **It's experimental**: it depends on how
the beta reports quest and tooltip data. It's off by default, and bug reports are welcome. Here's how to use it.

1. **Turn it on.** Open `/qhud`, go to the **Extras** page, and tick "Enable quest-mob targeting key".
2. **Bind a key.** Esc, Options, Keybindings, QuietHUD, "Target highlighted quest mob". (In a
   macro, `/click QuietHUDTargetButton` does the same.)
3. **Turn on enemy nameplates.** The key reads the nameplates of the enemies around you to find quest mobs. With
   nameplates off it can still reach a "kill X" objective by name (see below), but not item-drop quests.
4. **Select the quest.** In the objective tracker, click the quest you're working on so it's the
   highlighted (tracked) quest. Its icon gets a glow, and the key then only looks for mobs that quest needs.
   This works for both "kill X" and item-drop quests. The key stays on the quest you picked, even when the game tracks a different one by itself after quest progress, until you click another quest or the quest is done. If no quest is tracked, the key tries every quest in your log, but that's less tested, so clicking the quest is the reliable way. With `/qhud debug` on, each press says which quest it used.
5. **Stand near the mobs and press the key.** It targets a quest mob and puts the skull on it. Press it again and it goes to the next one, nearest first, then round again, the way Tab does. It never targets a mob that isn't a quest mob.

What counts as a quest mob: for "kill X" objectives, mobs with that name. For objectives such as "collect
X", mobs whose tooltip mentions the quest or the item. It skips mobs that another player has already tagged.

How it targets: the game doesn't let an addon target a nameplate directly (the attempt ends with your own character targeted), and a name can't tell identical mobs apart. So the key looks at the enemies with a nameplate around you and picks one of two ways (with `/qhud debug` on, each press says which).

- **Only quest mobs are around.** If two or more quest mobs have a nameplate and no other attackable enemy does, the press is the game's own Tab. Tab then only has quest mobs to choose from, and it steps through identical ones too, so a pack of the same mob is a row of stops.
- **Other enemies are mixed in.** The key targets a quest mob by name, so it can skip the others, but a name always goes to the nearest mob with that name. It steps between different kinds of quest mob, for example a boar, then a nightsaber, then a boar again, and skips the identical ones. To reach a second mob of the same kind, move so it's the nearest, or use Tab or click it.

Range: the key only sees mobs that have a nameplate, and how far nameplates show is a game setting (the
`nameplateMaxDistance` setting), which is often shorter than what Tab or `/target` reach. When no quest mob is on a
nameplate, a "kill X" objective is targeted by name, which reaches as far as `/target` does. It can't do that for
item-drop quests, because it doesn't know which mobs drop the item.

In combat the game locks addon changes to the key, so the key uses what it prepared before the fight. If every enemy near you was a quest mob it's a plain Tab. Otherwise it targets the nearest quest mob it had seen (or the quest's first kill objective) by name with the skull, and it can't step to other kinds until combat ends. If it knew of no quest mob it's a plain Tab plus the skull.
Troubleshooting: "no quest mob found among the nearby enemies" means none of the enemies with a nameplate
matches the highlighted quest. Check that the right quest is highlighted and that you're close enough for
the nameplates to show. The message "quest targeting is off" means the Extras checkbox isn't ticked.
`/qhud debug` prints what the key sees and decides, and saves it so a bug report can include it (type
`/reload` afterwards and look in the addon's saved-variables file).

## Commands

| Command | What it does |
| --- | --- |
| `/qhud` | Open the settings menu |
| `/qhud toggle` | Flip the "weapon drawn" state by hand, until you next draw or sheathe (not in Ghost Wolf or a druid form) |
| `/qhud myarrow on` or `off` | QuietHUD's own minimap arrow for Questie players. It hides the game's town icons, so read "Your own arrow" above first |
| `/qhud peek` | Show the whole HUD for two minutes, or until you use it again. The "Show all (hold)" key uses `peek down` and `peek up`; `peek toggle` (the "Show all (toggle)" key) stays on until you use it again |
| `/qhud shift [on\|off\|now]` | Pixel shift (experimental): show what it's doing, turn it on or off, or move to its next position now. Off puts every frame back where it was |
| `/qhud reset` | Reset all settings to defaults |
| `/qhud quest`, `/qhud map`, `/qhud chat` | Show that element for a few seconds |
| `/qhud bars` | List the action bar frames the addon found |
| `/qhud state` | Print whether the HUD is currently active or idle, what triggered it, and the real opacity of a few frames |
| `/qhud instance` | Print what the game says about your instance, and whether the HUD is being held on |
| `/qhud where [seconds]` | Print the frame under the mouse and the frames that hold it. With a number of seconds it waits first, so you can move the mouse onto a frame |
| `/qhud mouse` | Watches your right-clicks and prints which frame took one that should have turned the camera, with details about that frame. It says nothing while the camera works. It stays on after a reload until you type it again |
| `/qhud arrow` | Keep the nav group (the arrow) visible until you use it again. Handy as a macro |
| `/qhud hotkeys` | Show the hotkey text of a few action buttons: what the game gives, what's shown, and what the shortening rules make of it |
| `/qhud methods <frame> [text]` | List the functions a frame offers, optionally only those whose name contains some text. For finding out what can be changed on a frame |
| `/qhud find <text>` | Find which frame is showing some text, e.g. a notice you want to hide. If it isn't on screen it keeps watching for 30 minutes |
| `/qhud add bars\|player\|hud\|quest\|map\|chat\|nav\|shift\|mouseover\|hidden [frame name]` | Put a frame into a group (saved). Without a name it uses the frame under the mouse. `mouseover` makes it fade by itself and come up only under the mouse |
| `/qhud remove <name>`, `/qhud list` | Take a frame you added back out, or list them |
| `/qhud bags [reset]` | Show how far the open bags were moved, or put them back where the game puts them at full opacity |
| `/qhud minimapbuttons [on\|off\|list]` | Hide or show the minimap buttons other addons add (the Extras checkbox), or list the ones it's hiding |
| `/qhud hidepanel [on\|off]` | Hide or show the party panel completely (the Extras checkbox) |
| `/qhud debug` | Toggle debug output for the sheath detection and quest targeting |

The `nav` group is for a direction arrow or similar, for example a quest guide's waypoint arrow. Its row on the Elements page (Arrow, in the RestedXP group, while RestedXP is loaded) chooses when it
shows, like any other row. It's faded otherwise. `/qhud nav` says whether a frame is hooked up. Frames in it are faded through a container of ours, so a frame that
sets its own opacity to show and hide itself doesn't fight with the fade.

The `chat` group is for other chat frames that should fade with the chat, such as the window or background of a chat
replacement addon: find the frame with `/qhud find <text from a chat message>`, then `/qhud add chat <frame name>`.

`/qhud add` is for frames the addon doesn't know about, such as a frame from another addon: hover
over it and run the command with the group you want it to fade with (or `hidden` to always hide it). `/qhud add hud`
puts it on the Added frames row.

Keybinds: Esc, Options, Keybindings, QuietHUD (its own section). You can bind "Weapon drawn (toggle)" (the same as `/qhud toggle`), "Show all
(hold)" (hold it to see everything at once, let go and it fades again), "Show all (toggle)" (press it once to see
everything, press it again to go back), and, if you turn the feature on, "Target highlighted
quest mob". If you'd rather not use a key binding, the Show all page has boxes that show the whole HUD while you hold Alt, Ctrl
or Shift, or toggle it when you tap one on its own (Alt+1 and Alt+click don't count, so your keybinds still work). Hold
or tap, one at a time: ticking a box on one side unticks the other side.

## Works with other addons

QuietHUD only changes opacity, and hides what you ask it to hide, so it sits next to unit frame and nameplate addons such as BetterBlizzFrames, BetterBlizzPlates and HealthBarColor. It fades frames by name. A frame from another addon that doesn't fade with the rest (one that ignores its parent's opacity, or one the addon keeps on the screen by itself) can be put into a group with `/qhud add`.

- **Dominos:** while it's loaded there's a Dominos row on the Elements page and a Dominos slider on the Opacity page. It covers Dominos' action bars, its pet, stance and possess bars, its XP bar, its bag bar and its menu. It starts as a copy of your Action bars row the first time you open the settings, and after that the two are separate. I'd leave Dominos' own fade off so the two don't fight.
- **RestedXP:** while it's loaded its guide window (the new one too), targets and items windows and waypoint arrow are rows on the Elements page (each with its own Fade box), with their own Shown sliders on the Opacity page. Mouse over counts the whole guide window, not only its bottom bar. Its flight timer bars fade with the guide window.
- **Guidelime and Polestar:** their guide windows, buttons and arrows use the same quest guide rows, which show while RestedXP, Guidelime or Polestar is loaded, under that addon's name.
- **Polestar: UI:** its player, target, focus, pet and party frames fade with the game's frames they stand in for.
- **Naowh Forever:** while it's loaded there are three rows on the Elements page. Naowh has its XP bar and ticker, the campfire, the bag counter, the top bar with its FPS readout, the Journey card and the consumable and food bars (mouse over only on a fresh install). Naowh alerts has low health, +Combat, buff reminders and the alert stack at one see-through opacity (0.50 on a fresh install). Flight timer is its "In flight" card. Its threat meter fades with the Damage meter row, its Dungeon Quest Tracker with the Naowh row, and the other pieces of its HUD Editor join the Naowh rows by themselves (panels in Naowh, the rest in Naowh alerts). While its HUD Editor is open everything is shown like in Edit Mode.
- **Warlock HUD:** fades with the Added frames row, its Multi-Target window too.
- **Nock:** while it's loaded its HUD has a row on the Elements page, and its warnings, aggro flash and eating and drinking banner have a Nock alerts row (see-through at 50% on a fresh install). Nock's edit mode shows everything at full while you move its pieces.
- **Rogue Resources:** while it's loaded its bar has a row on the Elements page, under Other. Unlocked to move it, it shows at full. Its poison icons, Riposte pop-up and diminishing returns row are left alone.
- **ClassicUI Forever:** with its classic bar on, its gryphon band (with the micro menu and bags it draws on the band) fades with Action Bar 1, the action buttons it moves onto the band fade with their bars and come up when you point at them, and its chat scroll arrows and the blinking "to the bottom" arrow fade with the chat. The Bags bar and Menu bar rows have nothing left to do then.
- **Questie:** its quest tracker (Questie hides the game's tracker and shows its own) fades with the Objective tracker row, and its minimap icons fade with the minimap.
- **Chattynator:** its chat window fades with the chat and comes back when you point at it, nothing to add by hand.
- **BetterBlizzFrames:** its pet cast bar fades with the pet frame, and its solid range background on party and raid frames fades with the Party and raid row.
- **Animated Blizzard Portraits:** the 3D portraits it draws on the unit frames (and on RestedXP's target buttons) fade with the frame they sit in. The game doesn't pass a frame's opacity on to a 3D model, so QuietHUD sets the model's own opacity to match.
- **Leatrix Plus:** its square minimap fades, see Minimap above.
- **Guild OS:** its guildmate dots under the minimap fade with the minimap.
- **Forever Dual Gathering:** the minimap stays faded while it scans for herbs and ore.
- **EllesmereUI:** it's a full UI with its own fading for its bars, so QuietHUD leaves those alone, and it doesn't bring back the game's bars that EllesmereUI hides. It also moves the minimap somewhere QuietHUD's minimap fade doesn't reach (the arrow and its mail button stay), so for its minimap use EllesmereUI's own visibility setting and untick Fade on QuietHUD's Minimap row.

In general, buttons that another addon moves out of their bar are faded by name, so they follow the Action bars page like the rest, and the checkbox on the Extras page hides the minimap buttons other addons add.

## Notes and limits

- Hidden frames still work with their keybinds.
- Quest-mob targeting is experimental. When other enemies are mixed in with the quest mobs it steps between kinds of quest mob but not between identical ones, and in combat it can only use what it prepared before the fight.

## Settings

QuietHUD keeps its settings in the game's saved variables only. Up to 1.5.0 it also kept a copy in account macros
(`QuietHUD data`, `QuietHUD bags`, `QuietHUD opacity`, `QuietHUD groups` and `QuietHUD frames`) because the Forever beta
didn't read saved variables back for a while. 1.6.0 doesn't use them anymore, so you can delete them. Your settings from
1.5.0 carry over when you update. Since 1.7.5 QuietHUD ships one manifest, `QuietHUD.toc`.

## Install

Run `.\install.ps1`, or delete your old `QuietHUD` folder and copy the new one into
`World of Warcraft\_forever_\Interface\AddOns\` yourself, including the `masks` folder inside it, then fully
restart the client (it only reads addon manifests and new image files at startup).

## About this addon

I built QuietHUD with Claude Code (AI) and I test it in game myself as I play. It's only been tested
on my setup so far, so expect some rough edges. Bug reports are welcome on GitHub:
https://github.com/Jackafur/quiethud/issues

Made by Jackafur: https://jackafur.com

## License

MIT, see `LICENSE`.
