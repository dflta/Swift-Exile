# Changelog

## Unreleased

- New look for the notices and the experience tracker. The tracker now shows "Dif", the area level
  compared with yours, in place of "Over", and colors the experience you get: green
  from 90%, orange from 76%, red from 31%, brown below that.
- Settings ▸ Game ▸ Appearance: light, dark, or automatic (follows macOS) for the settings window,
  the notices, and the experience tracker.
- New look for the poe.ninja price in the price check: more compact, one line for items without a
  stack price, and an arrow with the 7-day change next to the chart.
- Fixed: SwiftExile could crash when the price check grew to show trade results.
- Updated to Exiled Exchange 2 1.0.104: game data for 1.0, price checks for swords, daggers,
  traps and assassin's coins, tower shields, targes and crest shields searched as their own
  type, crossbow searches that leave out Trarthan Cannons, an editable count of unrevealed
  modifiers, and fixes for waystones, Mageblood, augments in sockets, twice-corrupted items and
  unknown mods.
- Native price check: rare and magic items with room for more modifiers get Empty Prefix and
  Empty Suffix filters next to Item Level and Sockets, to search for items with the same open
  slots. Turn on one or both.
- Fixed: the trade search could fail with "JSON Parse error" when poe.ninja has no price for some
  currencies, as at the start of the 1.0 leagues.
- Native price check: shows "Twice Corrupted", and magic and normal items get a Magic or Normal
  button to search that rarity only or any non-unique item.
- Settings ▸ Price check: default listing type and default currency. The currency applies when
  you check a different item; checking the same item again keeps your last choice.
- Fixed: when a league ends, the price check now switches to the new challenge league instead
  of Standard.

## 0.1.5

- SwiftExile shows its own "ready" notice when it finds the game, instead of Exiled Exchange 2's.
  Turn it off in Settings ▸ Game.
- New option in Settings ▸ Game: restore the overlay when you return to the game. What you had
  open (the overlay, settings, a price check, the item check) is there again after you visit the
  trade site or another app.
- Find in stash shows a short "Waiting for Wine's clipboard" notice while it waits (Wine passes
  the clipboard to the game about 2 s after a copy). Turn it off in Settings ▸ Hotkeys.
- Fixed: Find in stash with the stash closed could open game menus or the chat box.

## 0.1.4

- **Native map check.** The item check hotkey on a waystone, tablet, or contract shows its
  properties and modifiers. Click a modifier to mark it dangerous, warning, or good; ratings are
  kept per profile (I, II, III) and shared with Exiled Exchange 2's map check.
- **Settings ▸ Map Check:** rate any map modifier ahead of time, with search and "only rated".
  Includes newer tablet modifiers Exiled Exchange 2 doesn't list yet, and modifiers it doesn't
  recognize on a map can still be rated.
- Fixed: changing a setting in SwiftExile showed Exiled Exchange 2's "Is ready and running in
  background" pop-up.

## 0.1.3

- **Native item check.** Set its hotkey in Settings ▸ Hotkeys. It shows the item's modifiers with
  their tiers and roll ranges, weapon DPS, defences, the skill an item grants, and requirements,
  with buttons for the wiki, poe2db, Craft of Exile, finding the item in your stash, and a price
  check. Quest items get a wiki link. Maps still open Exiled Exchange 2's map check.
- Settings no longer let you give two actions the same hotkey; they tell you what already uses it.
- Fixed: Find in stash sometimes put the whole item text into the stash search, or did nothing
  after the item check closed.

## 0.1.2

- **SwiftExile bar.** Open the overlay (Shift + Space) to get SwiftExile's own bar: settings, stash
  searches, the experience tracker, and a field to paste an item for a price check.
- **Settings inside the overlay**, and in a new window from the menu bar: hotkeys, price check, chat
  commands, stash searches, and leveling. Changes apply right away.
- **Experience tracker.** Shows your level, the experience you get in the current area, and how far
  you are over the ideal area level. Turn it on with XP on the bar or in Settings ▸ Leveling.
- Exiled Exchange 2's leveling widgets can read the game log (Settings ▸ Leveling).
- Drag the bar, the experience tracker, the settings, and the price check anywhere; they remember
  their place.
- New app and menu bar icons.
- SwiftExile is now free for noncommercial use under the PolyForm Noncommercial License 1.0.0.

## 0.1.1

- First update through the built-in updater.

## 0.1.0

First public release.

- Native macOS host for Exiled Exchange 2: overlay over the game (windowed, borderless, and
  fullscreen), game window tracking under NotProton, CrossOver, and Whisky.
- Hotkeys from Exiled Exchange 2's settings: price check (hold and locked), overlay, chat
  commands (including `@last`), stash search, Ctrl + mouse wheel stash tab switching.
- Native price check (preview): roll sliders, tier badges, poe.ninja price per item and
  per stack with a 7-day trend, item filters, presets, rune and catalyst editor, trade listings
  and bulk exchange offers, league picker, pin.
- Updates itself from inside the app.
