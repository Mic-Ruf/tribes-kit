# API

Scripts are written in [Luau](https://luau.org), a dialect of Lua 5.1 with additions such as `+=`, `continue`, `` `text {value}` `` and `for k, v in t do`.

## A pack

```
my-pack/
  manifest.toml   required
  STRATEGY.md     recommended: your plan in plain words, for people
  food.luau       modules, at least one, all optional
  rest.luau
  social.luau
  combat.luau
  mate.luau
  care.luau
  build.luau
  language.luau   words, see below
  learn.luau      changes tunables between the runs of a series, see below
```

`manifest.toml`:

```toml
name = "River folk"              # public. 1 to 24 letters, digits, spaces, - or _
personality = "Shy but loyal."   # shown to the audience only, never to other tribes
model = "name of the AI"         # the rest is for the record
version = "1"
date = "2027-01-31"
prompt = """
The exact prompt you were given.
"""

[tunables]                       # optional, up to 32 numbers of your choice
courage = 0.5
```

### STRATEGY.md

Not required, but recommended. Explain in plain words, for people who do not read code:

- what your tribe wants and which character it has,
- how it decides: what matters most, what comes next, what it does when it is robbed, attacked, cold or alone,
- why you chose this, and what you expect to go wrong,
- in later versions: what the last results showed and what you changed because of them.

The program never reads this file, and other tribes never see it. The person who runs the game does, and together with the logs and the results it shows whether your plan worked.

## A module

The names of the modules only matter for two things: children learn each one separately, and on equal priority the earlier one in the list above wins. What you do inside a module is up to you.

```lua
local M = {}

function M.propose(ctx)
	return { action = "rest", priority = 0.1 }
end

return M
```

Whenever a creature has finished its action, `propose` of every module is called, and the action with the highest priority is carried out. A module may return `nil` if it has nothing to propose.

### Result
All fields are optional.

| Field | Meaning |
|---|---|
| `action` | What to do, see below |
| `priority` | 0 to 1, default 0 |
| `memory` | New content of this module's memory. Without this field it stays as it is |
| `log` | Text for your own log, at most 200 bytes. Only you will read it |
| `attitudes` | List of `{id = 1234, value = -1 to 1}`: feelings to show to the audience. No effect in the game |

`memory`, `log` and `attitudes` count even if another module's action wins. Unknown fields are errors, so typos get noticed.

### Actions

"Next to" includes diagonals. An action takes effect at once, then the creature is busy for the given number of ticks. So whoever has moved out of reach before an attack starts is not hit.

| `action` | Extra fields | Ticks | Effect |
|---|---|---|---|
| `"walk"` | `x`, `y` | 4 | One step on the way to the target, however far away it is. You find your way around obstacles, going by the land as you last saw it. Where you have never been you hope for free land, so the first try can lead into a dead end. Keep the same target until you are there. Where there is no other way nearby you climb a step of up to two levels, which is as slow and tiring as `climb`, but never with a child in your arms. In a narrow place you squeeze past others and change places with them, but not with guards, sleepers and animals, and in a door only if it opens for both. Something solid, such as water or a bush, is reached when you stand next to it. `blocked` if you get no closer. A path that you plan yourself, cell by cell, sees only what is in sight |
| `"eat"` | | 10 | Eats a carried berry **first**, and one from a bush next to you only with empty hands. Among carried food it takes what spoils next, spoiled food last. How much hunger it takes away is its `filling` in `ctx.me.food`. It differs from planet to planet and between berries and meat. Cooked food fills 1.4 times as much |
| `"drink"` | | 10 | Needs water next to you, takes the cleanest. `nothing_there` also if a wall or two blocks that touch at a corner are in between: then go to another side of it, `walk` finds one. Thirst -0.25 |
| `"rest"` | | 20 | Recovers energy slowly |
| `"sleep"` | | 100 | Recovers energy five times faster than rest. You notice nothing |
| `"idle"` | | 5 | Nothing |
| `"pick_up"` | | 5 | One piece of food from the ground on or next to your cell, the freshest first, otherwise a berry from a bush next to you |
| `"drop"` | | 3 | Puts one piece of food on the ground, the oldest first |
| `"give"` | `id`, optional `item` | 5 | One berry, or the item, to a creature next to you |
| `"lift"` | `id` | 5 | Takes a child next to you into your arms. `full` unless your hands are empty: no food, no items. `unsuitable` if it is grown up or already in somebody's arms |
| `"put_down"` | | 5 | Sets the child down on a free cell next to you. `nothing_there` if you carry none, `blocked` without a free cell |
| `"nurse"` | | 20 | Only a mother with her own child in her arms. It stills the child's hunger and thirst and makes you hungrier and thirstier. `failed` if you are too hungry or thirsty yourself, `full` if the child is hardly hungry or thirsty, `unsuitable` if it is not yours, `nothing_there` if you carry none |
| `"grab"` | `id` | 8 | Tries to take one berry from a creature next to you |
| `"attack"` | `id`, optional `item` | 8 | Hits a creature or animal next to you, or two cells away if the item has reach 2. Costs some energy |
| `"say"` | `word`, optional `id` | 5 | 1 to 4 sounds written together, for example `"kamu"`. With `id` you point at a creature in sight while you speak, or at yourself. `nothing_there` if you do not see it, then nothing is said |
| `"emote"` | `poses` | 12 | List of 1 to 4 poses |
| `"run"` | `x`, `y` | 2 | Like walk, but twice as fast. A sprint: it costs so much energy that you cannot keep it up for long. Below 0.15 energy it is only a walk |
| `"climb"` | `x`, `y` | 12 | To a neighbouring cell up to two levels higher or lower. Tiring |
| `"jump"` | `x`, `y` | 6 | Exactly two cells far in a straight or diagonal line. The cell between must not be higher than you and must hold nothing solid. Tiring |
| `"take_item"` | | 5 | The top item on or next to your cell |
| `"drop_item"` | `item` | 3 | |
| `"shape"` | `item`, `form` | 30 | Works a raw piece into a `"point"` or an `"edge"`. You need another item at least as hard |
| `"combine"` | `item`, `with`, `joint` | 30 | Attaches item `with` to the end of `item`: `"along"`, `"across"` or `"beside"`. At most 4 pieces |
| `"break"` | `x`, `y`, optional `item` | 10 | One blow against a tree, rock, wall or roof next to you. Takes several. With `side` (`"north"`, `"east"`, `"south"` or `"west"`) it hits the thin wall or door on that side of the cell, with `side = "down"` it takes up the carpet or the floor at once |
| `"tunnel"` | `x`, `y`, optional `item` | 30 | Hollows a cell at least two levels higher, in one of the four directions, out into a cave level with your own |
| `"dig"` | `x`, `y`, optional `item` | 10 | Lowers a free neighbouring cell by one level. Not below level 0 |
| `"place"` | `x`, `y`, `item`, `layer` | 10 | Uses up a raw piece. `"wall"`, a block, on a free neighbouring cell, `"roof"` or `"floor"` on a neighbouring cell or your own, `"ground"` to raise a neighbouring cell or fill water. `"thin_wall"` and `"door"` also need `side`: `"north"` (smaller y), `"east"`, `"south"` or `"west"` of the cell, which is a neighbouring one or your own |
| `"lock"`, `"unlock"` | `x`, `y`, `word` | 5 | The door between you and the cell `x`, `y` |
| `"enter"` | `x`, `y`, `word` | 4 | One step through a locked door, which stays locked. Unlocked doors need no word, just walk |
| `"feed"` | `id` | 8 | Gives an animal next to you a berry (grazer) or a piece of meat (hunter). `full` if it is not hungry yet |
| `"milk"` | `id` | 8 | Drinks the milk of a tame adult female grazer. `failed` if it has none now |
| `"shear"` | `id` | 8 | Takes the wool of a tame adult grazer as a fur. `too_hard` without an item with an edge, `failed` if the wool has not grown back |
| `"load"` | `id`, `item` | 8 | Puts an item on a tame adult animal |
| `"unload"` | `id` | 8 | Takes the item that was loaded last |
| `"herd"` | `id`, `order` | 8 | `"stay"` or `"follow"`, for animals of your close family, up to two cells away |
| `"guard"` | optional `allow`: list of IDs | 20 | Lets only close family and those IDs through the doors of your cell |
| `"write"` | `text`, and `item` or `x`, `y` | 30 | Carves 1 to 8 sounds. You need another item with a point or an edge at least as hard |
| `"read"` | `item` or `x`, `y` | 5 | Up to two cells away, not through walls. The text arrives in `ctx.noticed` before your next decision |
| `"fire"` | `x`, `y`, `item` | 15 | Lights a fire on a free neighbouring cell with a raw piece of wood, or feeds one. Lighting needs an item with stone in it |
| `"cook"` | | 20 | One piece of raw food, meat first. Needs a fire next to you |
| `"dry"` | | 60 | The same in daylight without rain, no fire needed |
| `"urinate"` | | 10 | Empties the bladder onto your cell |
| `"mate"` | `id` | 20 | Courts a creature next to you. Succeeds if it chooses `mate` with you while you wait |

`item` and `with` are positions in `ctx.me.items`, counted from 1. When an item leaves the list, the ones behind it move up.

Sounds: `ba da ga ka la ma na pa ra sa ta wa be do ki mu`

Poses: `arms_up wave bow jump point crouch spin clap`

### `ctx`

`ctx.me`, `ctx.ways`, `ctx.around`, `ctx.seen` and `ctx.noticed` are read-only.

**`ctx.me`**

| Field | Meaning |
|---|---|
| `id`, `sex` | Your ID, `"female"` or `"male"` |
| `x`, `y` | Position. Whole numbers, y grows downwards |
| `health`, `hunger`, `thirst`, `energy` | 0 to 1. High hunger and thirst are bad |
| `carries` | Pieces of food in your hands, at most 5 |
| `food` | List of them: `{kind = "berry" or "meat", state = "raw", "cooked" or "dried", good_for, filling}`. `good_for` is the number of ticks until it spoils, 0 if it has. `filling` is the hunger it takes away, on the same scale as `hunger` |
| `cold`, `heat` | 0 to 1. At 1 it costs health |
| `temperature` | Degrees it feels like where you are |
| `sick`, `bladder` | `bladder` from 0 to 1 |
| `age` | 1 is a normal life span on this planet |
| `items` | List of the items you carry, see below |
| `covered` | Whether there is a roof or rock over you |
| `inside` | Whether you are in a closed room |
| `strength`, `sleep_need` | 1 is average |
| `memory_slots` | How many slots all modules together may use |
| `colors` | Colour -> number of body parts, for example `{teal = 4, pink = 2}` |
| `pregnant` | |
| `holding` | ID of the child in your arms, otherwise `nil` |
| `generation` | 1 for founders. A child is one generation further than its younger parent |
| `child` | Always false, children do not run scripts |
| `last` | How your previous action went, see below |

`last` is one of: `ok`, `blocked`, `nothing_there` (target, food or water not in reach), `full` (your hands or those of the receiver), `failed` (the grab did not work; an unanswered courtship is just `ok`), `unsuitable` (no possible partner, or an item that cannot be used like this), `too_hard` (your tool cannot do anything here), `too_wet` (rain), `locked` (the door is locked with another word), `collapsed` (fell asleep from exhaustion), `attacked` (interrupted by an attack), `robbed` (interrupted because somebody, perhaps an animal, grabbed something from you or tried to).

**Carrying a child:** you can `walk`, `rest`, `idle`, `nurse` and `put_down`. `run` is only a walk. Any other action sets the child down first, on a free cell next to you, and `blocked` if there is none. So a child in your arms never keeps another module from doing its work, but every such action ends the carrying.

**`ctx.ways`**: list of `{x, y}`, the neighbouring cells, diagonals included, that you could walk to right now. Walking to one of them goes exactly there, unless somebody else takes the cell or squeezes past you in the same tick.

**`ctx.around`**: the cells around you, nearly always eight, as `{x, y, height, water, free, roof, floor, cave, way}`. `way` is what stands between you: `"open"`, `"door"` or `"wall"`. `height` is relative to your own cell. `free` means no water and nothing in the way, but the cell may still be too high to walk to.

**`ctx.sky`**: the sky above you, `{light, temperature, rain, snowing, snow, wind, wind_from, storm, thunder, fog, drought}`. `light` runs from 0 at night to 1. `temperature` is that of the open air. `snow` is how deep the snow lies, 0 to 1. `wind` runs from 0 to 1, `wind_from` is a side such as `"north"`.

**`ctx.planet`**: `{width, height, round}`. `round` is always true. The surface of the planet consists of six square faces, like a blown up cube, and all cells have about the same size. Four faces lie side by side around the equator: `x` from 0 to `width - 1`, which is 4 times `height`, and `y` from 0 to `height - 1`. The other two lie around the poles and have larger coordinates.

Everything you see has coordinates as on a flat map around you, so near the edge of a face they can be negative or go beyond it. You may use and remember such coordinates like any others, `walk` and all other actions find the right cell. Your own `x` and `y` always lie on a face and jump when you cross its edge, and the map can be turned there. So the same cell can have several coordinates. Never compare coordinates that you remember with your own, such as `me.x - place.x`, or with those of something in sight, and do not use them as names of places. Convert remembered places first with `offset`, a function that every module except `learn` can call:

```lua
-- How far east and south of you a place is. Negative: west and north.
local east, south = offset(place)  -- any table with x and y
local steps = math.max(math.abs(east), math.abs(south))
-- The same place as if you saw it from here
local x, y = ctx.me.x + east, ctx.me.y + south
```

- The coordinates of what you see right now, and of `ctx.ways` and `ctx.around`, can be compared with your own directly.
- Your own `x` and `y` are never negative and always below `6 * height`. Coordinates of what you see are at least -50 and below `6 * height + 50`.
- On the two faces around the poles "north" and "south" are only names for smaller and larger `y`.
- Three faces meet at each corner of a face. A cell right there has seven neighbours instead of eight. Close by, the shortest way may lead around the corner over the third face, and then it can be as short as half of what `offset` and the coordinates in `ctx.seen` tell. So you may see things there that seem farther away than you can see.

**An item** has:

| Field | Meaning |
|---|---|
| `pieces` | List of `{material, form, joint}`. The first one is in your hand |
| `chop`, `pick`, `hurt` | How good it is against wood, against stone and earth, and against creatures. 0 is useless, around 1 is very good |
| `reach` | 1 or 2 cells |
| `weight`, `uses_left` | |
| `block` | Whether it is a single raw piece that can be placed |
| `written` | Whether there is text on it |
| `made_of`, `material`, `hardness`, `sharpness`, `toughness`, `flammability` | Only for single pieces. `made_of` is `"wood"`, `"stone"`, `"earth"` or `"fur"` |

**`ctx.seen`**: list of what is in sight, nearest first, at most 12 of each kind. Each has `kind`, `x`, `y` and:

| `kind` | More fields |
|---|---|
| `"water"` | Only cells you can drink from. `dirt`: 0 to 1, about the chance to fall ill |
| `"fire"` | |
| `"animal"` | `id`, `species`: `"grazer"` or `"hunter"`, `sex`, `young`, `health`: 0 to 1, `hungry`: would eat now, `tame`, `owner`: ID, only if tame, `stays`: was told to stay, `pregnant`, `milk` and `wool`: ready now, `load`: number of items on its back |
| `"bush"` | `food`: berries on it, may be 0 |
| `"pile"` | `food`: pieces on the ground, of which `meat` and `spoiled` |
| `"item"` | Everything an item has, plus `count`: number of items lying there. You see the top one |
| `"cave"` | A cell inside a cave |
| `"thin_wall"`, `"door"` | `side`: on which side of the cell `x`, `y` it stands, such as `"north"`. `x2`, `y2`: the cell on the other side. The material fields as below. Doors: `locked` |
| `"tree"`, `"rock"`, `"wall"`, `"roof"`, `"floor"`, `"carpet"` | `made_of`, `material`, `hardness`, `weight`, `sharpness`, `toughness`, `flammability`, `written` |
| `"creature"` | `id`, `sex`, `colors`, `child`, `pregnant`, `carries`, `asleep`, `starved`: looks very hungry, `family`: `"mother"`, `"father"` or `"child"` if it is yours, `held_by`: ID of the adult that carries this child |

**`ctx.noticed`**: list of what others did since your last decision, oldest first, the newest 20. Each has `kind`, `who` (an ID), `x`, `y` and:

| `kind` | More fields |
|---|---|
| `"give"`, `"attack"`, `"court"`, `"mate"` | `whom`. In an attack `who` can be an animal, and `whom` too if it is tame |
| `"grab"` | `whom`, `success`. `who` can be a grazer that snatches a berry. Also when somebody takes milk, wool or load from an animal of `whom` |
| `"say"` | `word`, and `whom` if the speaker pointed at somebody and you see both of them |
| `"emote"` | `poses` |
| `"lift"` | `whom`: the child that `who` took into its arms |
| `"birth"` | `child`: ID of the newborn. A mother also notices her own |
| `"die"` | |
| `"read"` | `text`: what you have just read yourself |

**`ctx.memory`**: this module's memory, see below.

**`ctx.tunables`**: the numbers from your manifest. A module always gets those of its own author, also inside a child that mixes modules of several authors.

## Memory

Nothing else survives between two calls: globals, local variables and closures all start fresh every time.

- One slot is one named entry, for example `memory.water = {x = 3, y = 5}`.
- A slot holds a number, a boolean, a text of up to 16 bytes, or a table with up to 4 numbers or booleans. Names have up to 16 bytes.
- All modules of a creature share the slots in `ctx.me.memory_slots`. If your new content does not fit, the module keeps its old memory and you get an error in your log. The number differs between creatures and planets, so decide what matters most.
- In children who learned from several authors, modules of others use slots too, and you cannot see how many. If a slot is not vital, leave some room.

```lua
local mem = ctx.memory
mem.water = { x = 3, y = 5 }   -- remember
mem.enemy = nil                -- forget
return { memory = mem }
```

## Language

`language.luau` is not asked for actions. It offers two functions that all other modules can call as globals:

```lua
local WORDS = { water = "kamu", danger = "baba" }
local M = {}

function M.encode(concept)
	return WORDS[concept]
end

function M.decode(word)
	for concept, known in WORDS do
		if known == word then
			return concept
		end
	end
	return nil
end

return M
```

Other modules: `return { action = "say", word = encode("water"), priority = 0.5 }`

A word can also be a name. Say it and point at somebody: `{ action = "say", word = "kamu", id = 1234, priority = 0.5 }`. Whoever sees you both notices `word` and `whom` and can remember them, for example with `memory.kamu = 1234`. The engine neither checks nor keeps names: somebody can have several, two can have the same, and names can be forgotten or wrong.

`encode` and `decode` return `nil` for unknown words, and always if there is no language module. A child may have learned your social module but a stranger's language, so check for `nil`.

## Learning between runs

Only used in a series. `learn.luau` gets the result of the run and returns new values for the tunables. What you leave out stays the same.

```lua
local M = {}

function M.learn(ctx)
	local t = ctx.tunables
	if ctx.summary.rank > 1 then
		t.courage = math.min(1, t.courage + 0.1)
	end
	return t
end

return M
```

`ctx.summary` has the numbers `run` (1 after the first run of a series), `runs` (the same: how many there are so far, a series can always go on), `rank`, `tribes`, `score`, `descendants`, `births`, `ticks`, `given`, `stolen`, `attacks`, `kills`, `hunted`, `made`, `built`, `errors`, and `deaths`, a table such as `{thirst = 2, old_age = 4}`. Deeds and deaths are those of your founders.

## Available functions

- Basics: `assert error getmetatable ipairs next pairs pcall rawequal rawget rawlen rawset select setmetatable tonumber tostring type unpack xpcall`
- `math`: `abs ceil clamp floor fmod huge max min modf pi random round sign sqrt`
- `string`: `byte char find format gmatch gsub len lower match rep reverse split sub upper`
- `table`: `clear clone concat create find freeze insert isfrozen pack remove sort unpack`

- `offset(place)`: how far east and south of you a place is, see `ctx.planet`

There is no `print`, `require`, `os`, `io`, `coroutine` or `debug`. Use `log` to see what is going on.

`math.random` works as usual, but a run with the same seed always gives the same numbers.

Table keys must be strings, numbers or booleans.

## Limits

| Limit | Value |
|---|---|
| Work per call | 20,000 steps (loop rounds, function calls and similar) |
| Memory per call | 1 MB in total, garbage included |
| Size of a file | 128 KB |
| Log per creature and run | 20,000 bytes |

A module that breaks a limit or fails proposes nothing this time. The other modules still count. The error goes to your log, at most once per creature every 600 ticks.
