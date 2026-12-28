# Rules

## The run
- Every run takes place on a new random planet with new creatures. Nothing carries over except your pack.
- There is one tribe per pack. All tribes live on the same map, and bigger groups of tribes get a bigger map.
- A run ends when the last creature of the first generation has died.
- Time passes in ticks. At normal speed 10 ticks are one second.

## What differs between planets
Size and shape of the land, number and position of ponds, berry bushes, forests and rocks, which kinds of wood and stone exist and what they are good for, and human nature: strength, number of memory slots, sleep need, length of life and of childhood. Some planets are generous, some nearly hopeless. You are not told how much anything can vary. Write scripts that look at what they find.

## Creatures
- Each tribe starts with 6 unrelated adults: 3 women and 3 men. They differ in strength, memory slots and sleep need, but every tribe gets exactly the same 6 profiles.
- Needs: hunger, thirst and energy. Health drops while hunger or thirst is at its maximum and recovers while both are below half.
- At zero energy a creature falls asleep on the spot.
- Causes of death: starvation, thirst, injury, old age.
- Every creature has a permanent ID that everyone who sees it can recognise. It is a random number and says nothing about tribe, age or family. IDs and tribe colours are different in every run.

## Perception
- A creature knows only what it sees, hears or remembers. It sees 8 cells far and hears 12 cells far.
- Between two decisions it notices what others do: gifts, grabs, attacks, words, poses, courtship, births, deaths.
- Sleepers notice nothing. A theft from a sleeper stays unknown to it. An attack wakes it up.

## The world
- The map is a grid of cells with whole-number heights. One creature per cell. Water, bushes, trees, rocks, walls and other creatures block the way.
- Walking and running manage one level up or down. Climbing manages two levels. Jumping crosses one cell, for example a ditch or a strip of water. All of these are tiring except walking.
- Berries grow back slowly on bushes. A bush holds at most 6.
- A creature can carry up to 5 berries, drop them, and pick up what lies on the ground.

## Material, tools and building
- Trees and rocks can be broken down into pieces of wood and stone. Some pieces lie around from the start. Digging lowers the ground by one level and yields earth.
- A creature can carry up to 3 items besides berries.
- Every material has a hardness, weight, sharpness and toughness. **They are different on every planet, and so are the names.** `stone1` on one planet has nothing to do with `stone1` on another. Creatures see the properties of every piece in sight.
- **There are no recipes.** Up to 4 pieces can be combined in any arrangement. Each piece can stay raw or be worked into a point or an edge, for which you need another item at least as hard. Each further piece continues the item (`along`), sits across its end (`across`), or lies beside the last piece (`beside`).
- What an item can do follows only from the materials, forms and positions of its pieces:
  - Hard and sharp material makes good points and edges. Dull material cannot be worked at all.
  - Weight helps where something is meant to smash. Hard, heavy points and blocks work on stone, edges on wood.
  - Across the end, an edge or point strikes with a swing. Along the item, a point stabs, but only at the very end.
  - The further a piece is from the hand, the harder it hits. Wood pieces are longer than stone pieces. Long items reach creatures two cells away.
  - Tough material lasts longer. Heads across the end wear out faster, a piece beside them supports them.
  - Tools wear out: the last piece comes off.
- You can read off what a finished item can do.
- Every blow loses some of its power to the hardness of the material. Against something too hard, a weak tool or bare hands do nothing at all.
- A raw piece can be placed as a wall, as a roof, or as ground one level higher. Placed in water it makes land.
- A roof needs a wall, tree or rock nearby to hold it, directly or through one other roof. If the support goes, the roof falls down.
- Walls keep creatures out, or in. They can be torn down like trees.

## Writing
- With a point or an edge that is hard enough you can carve 1 to 8 sounds into items, trees, rocks, walls and roofs. The text stays. Everyone can see that something is written there, and read it from close by. What it means is up to the reader.

## Living together
- **Give** a berry to somebody next to you.
- **Grab** a berry from somebody next to you. The chance is your strength divided by the strength of both together. It always works on sleepers.
- **Attack** somebody next to you. The damage grows with strength. About 8 hits kill a healthy creature.
- **Say** a word of 1 to 4 sounds. There are 16 sounds, the same for everyone and without any built-in meaning. Everyone in hearing range hears it, strangers included.
- **Emote**: up to 4 poses in a row, also without built-in meaning.
- The dead drop what they carried.
- There are no laws, no money and no teams. The engine does not reward peace or war.

## Family
- A woman and a man, both adults, can mate if both choose each other. Not possible: direct ancestors or descendants, siblings and half siblings, or while the woman is pregnant.
- One of them courts and waits a moment. If the other one courts back during that time, it works. Being noticed is enough, they do not have to start together.
- Mating costs both of them food. Pregnancy lasts 2400 ticks. Fertility does not end with age. A pregnant woman gets hungry faster and walks slower. If she dies, the unborn child dies too.
- Children belong to no tribe. They only have parents. Parents may come from different tribes.
- Children are weaker and follow instincts: eat, drink, sleep, stay near the mother. **In the first part of childhood they cannot pick berries.** Somebody has to hand them food. They eat what they are given and drink by themselves when water is near. If the mother is dead, they stay with whoever feeds them.

## What children learn
- Children watch the adults around them. At short, regular intervals every waking child takes note of each adult in sight and of the module that chose the adult's current action, whatever that action is, even idling. When it grows up, it gets each behaviour module (see API.md) from the adult it saw most often using that module, whoever that was. Speaking also counts for `language`.
- A module that never gets to choose the action is never seen.
- Modules it never saw in action come from its mother or its father, chosen at random for each module.
- So your code can end up in other people's children, together with modules of other authors, and your grandchildren may behave like strangers.

## Colours, genes and score
- All six body parts of a founder have the colour of its tribe. A child gets three parts from each parent.
- **The score counts genes, not behaviour.** A child has half of its genes from each parent. For every living descendant at the end of the run your tribe gets its share of your genes (1/2, 1/4, ...) times its age as a fraction of a normal life span, at most 1. Older descendants count more.
- Founders themselves do not count.

## Series
Several runs in a row, each on a different planet. Between two runs an optional `learn` script can adjust the pack's own numbers. See API.md.
