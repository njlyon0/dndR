# dndR Version 3.1.2.900

_Changes TBD_

# dndR Version 3.1.2

AI assistance: Bug Fixes & Testing -- Claude Code (Fable 5.2 for planning, Opus 5.5 for execution)

## Bug Fixes

- `probability_plot()` rolls the dice exactly `roll_num` times and uses a default color for dice that are not in its palette
- `monster_stats()` returns the row of the supplied `cr` for all challenge ratings
- `cr_convert()` returns the Dungeon Master's Guide XP values for challenge ratings less than 1
- `encounter_creator()` does not change the random seed of the session
- `encounter_creator()` returns a clear error when the XP pool is too small for an encounter
- `roll()` returns an error for dice that it cannot read (e.g., "1d20+5") and supports dice with more than 999 faces
- `xp_cost()`, `xp_pool()`, `pc_level_calc()` and `monster_creator()` return a clear error for values that are too low, too high, or not whole numbers
- `party_diagram()` returns an error when an ability score is left blank
- `race_mods()` message for a random race says "race"

## Testing

- Unit tests check output values and condition messages for all functions

## Documentation

- Clarifies contributing guidelines (esp. with respect to AI use and declaration)

# dndR Version 3.1.1

## Documentation

- Updates maintainer email

# dndR Version 3.1.0

## New Features

- `npc_creator()` also returns first and last names for NPCs (in addition to race/species and a job)

## Documentation

- Updates relevant unit tests for `ggplot2` version `4.0.0`

# dndR Version 3.0.0

## New Features

- Updates for 2024 version of fifth edition Dungeons & Dragons:
    - With the 2024 release of an updated fifth edition, many functions needed to be updated so users could specify which version they were using. In all cases this was added as a `ver` argument
    - Creature and spell query functions (`spell_text()`, `spell_list()`, `creature_text()`, and `creature_list()`) use 2014 information and will return a warning if 2024 is specified as the desired version
    - Encounter balancing rules have changed so `xp_cost()` will likewise return a warning if the `ver = "2024"`
    - All other functions with a `ver` argument will behave as appropriate for the specified version
- `encounter_creator()` supports a `try` argument that defines how many attempts are made to maximize encounter XP while remaining beneath the allowable XP threshold
- `encounter_creator()` supports a `max_creatures` parameter that allows users to specify the maximum number of creatures they want to include in a given encounter

## Bug Fixes

- Removes all non-ASCII characters from spell and creature information data tables

## Documentation

- Namespaces all internal function examples
- Adds unit tests to most functions in the package. Some small changes have resulted (e.g., new warnings for edge cases, more informative messages, etc.)

# dndR Version 2.0.0

## New Features

- `encounter_creator()` picks a set of creature experience point (XP) values that constitute a balanced encounter of specified difficulty and given party composition information
- `creature_list()` identifies Dungeons & Dragons creatures based on user specifications of various criteria (e.g., creature type, experience point value, size, etc.)
- `creature_text()` retrieves full description text of creature(s) specified by user
- `roll()` supports re-rolling of 1s in its result
- `roll()` rolls dice with any number (integer) of faces (e.g., "2d57", "d13", etc.)
- `spell_list()` and `spell_text()` include 5 more spells (Antagonize, Gate Seal, Spirit of Death, Spray of Cards, and Warp Sense)

## Documentation

- Restructures vignettes into thematic categories

# dndR Version 1.3.1

## Bug Fixes

- Fixes non-ASCII apostrophes in spell names (causes failure to find spell with `spell_text()` and `spell_list()`)

# dndR Version 1.3.0

## New Features

- `spell_list()` identifies official Dungeons & Dragons spells based on user specifications of various criteria (e.g., school of magic, which character class list has the spell, casting time, etc.)
- `spell_text()` retrieves full description text of spell(s) specified by user
- `probability_plot()` makes plot of frequency of dice outcome for specified dice number/type and number of rolls
- `mod_calc()` identifies roll modifier for a specified ability score

## Documentation

- Clarifies and expands `roll()` description
- Adds specific contributing instructions (see `CONTRIBUTING.md`)
- Adds function contributor names to the description fields of existing contributed functions (`pc_level_calc()` and `party_diagram()`) per `CONTRIBUTING.md` guidelines

# dndR Version 1.1.0

## New Features

- Adds a supported class: Artificer (Source: "Eberron")
- Adds supported races: Bugbear, Changeling, Goblin, Hobgoblin, Kalashtar, Orc, Shifter, and Warforged (Source: "Eberron")
- `npc_creator()` picks race and job of some number of non-player characters
- `pc_level_calc()` identifies player level based on earned XP
- `roll()` supports three-sided dice (i.e., "d3")
- `roll()` includes a `show_dice` parameter that accepts either `TRUE` or `FALSE` (the default). If `show_dice = TRUE` (and more than one die is rolled), the individual die results will be returned as a message in addition to the sum of their results. Note that the behavior of "2d20" is unchanged and both values are returned as a two-column, one-row dataframe

# dndR Version 1.0.0

First fully functioning version of the package.
