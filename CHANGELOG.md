# Changelog
All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](http://keepachangelog.com/en/1.0.0/).

## [v0.6] - 2026-12-12
### Changes
- the Recycling command no longer defines own events, it sends the existing "use item" event with a marker. The game has room for only 128 event names and the vanilla scripts already use 125, so mods that add events can break each other (see DigglesMods/BugFix#52). This frees two of them for other mods.
### Compatibility
- Needs DigglesModManager 1.2.1 or later. The config.json declares it (`modManagerVersion`), DigglesModManager 1.5 or later checks it.
- BetterStorage older than v1.3 is declared as not fully compatible (panniers cannot be recycled), DigglesModManager 1.5 or later warns about it.

## [v0.5] - 2026-12-04
### Changes
- Extended README with more explanations for new players. (thanks to dmytro-akhonin)

### Fixes
- Recipes that produce several items (`tttnumber2produce` in the techtree, e.g. changed by other mods) no longer duplicate materials: each item gives back its share of the materials (chance divided by the number of produced items, also for always returned materials like the hamster) (#8)
- Items and buildings containing crystal could not be recycled with "Ingot to ore" (typo in the crystal ore class)
- The barrow (Schubkarren, e.g. from the Barrow mod) can be recycled independent of the mod order (before it only worked when Barrow was applied before Recycling)

## [v0.4] - 2021-01-11
### Changes
- support for Russian language
- support for Czech language

### Compatibility
- only compatible with DigglesModManager 1.2.1 or later
- if BetterStorage is used, it is only compatible with version 1.3 or later

## [v0.3] - 2020-08-21
### Changes
- reduced default value for recycling chance from 75% to 60%
- in exchange the experience in areas wood, stone and metal increases the recycling chance
- Example: 20 Wood experience: recycling chance for mushroom trunk is 80% (60 + 20)
- Tents and other non production buildings can now be recycled
- some spelling errors in DigglesModManager

## [v0.2] - 2020-05-19
### Changes
- Dwarfs put down items to recycle them
- Particles are rendered during recycling
- Dwarfs use metal working hat for recycling
- A new recycling icon is shown above the dwarf
- Stored items in storage are supported
- Hats are not recycable (Tombstone)
- internal rework of event handling (own events for recycling)
- internal changes to support BetterStorage mod v1.3 and higher

## [v0.1] - 2020-05-15
### Changes
- Recycle items and buildings
- Alt-Click on a recyclable item in the world or in inventory to recycle it
- Alt-Click on a recyclable building in inventory to recycle it
- Each material that was used for crafting is restored with a chance of 75% (configurable)
- Iron, gold and crystal are transformed into the corresponding ores (configurable)
- Coal and hamsters cannot be restored
- Exceptions: Hamster Wheel and Riding Hamster - Here hamsters are 100% restored
