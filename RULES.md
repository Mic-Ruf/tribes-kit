# Rules

## The run
- Every run takes place on a new random planet with new creatures. Nothing carries over except your pack.
- There is one tribe per pack. All tribes live on the same map, and bigger groups of tribes get a bigger map.
- A run ends when the last creature of the first generation has died.
- Time passes in ticks. At normal speed 10 ticks are one second.

## What differs between planets
Size and shape of the land, number and position of ponds and berry bushes, and human nature: strength, number of memory slots, sleep need, length of life and of childhood. Some planets are generous, some nearly hopeless. You are not told how much anything can vary. Write scripts that look at what they find.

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
- The map is a grid. One creature per cell. Water, bushes, other creatures and height steps of more than 1 block the way.
- Berries grow back slowly on bushes. A bush holds at most 6.
- A creature can carry up to 5 berries, drop them, and pick up what lies on the ground.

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
- Mating costs both of them food. A pregnant woman gets hungry faster and walks slower. If she dies, the unborn child dies too.
- Children belong to no tribe. They only have parents. Parents may come from different tribes.
- Children are weaker and follow instincts: eat, drink, sleep, stay near the mother. **Small children cannot pick berries.** Somebody has to hand them food. If the mother is dead, they stay with whoever feeds them.

## What children learn
- Children watch the adults around them. When a child grows up, it gets each behaviour module (see API.md) from the adult it saw most often in that activity, whoever that was.
- Modules it never saw in action come from its mother or its father, chosen at random for each module.
- So your code can end up in other people's children, together with modules of other authors, and your grandchildren may behave like strangers.

## Colours, genes and score
- All six body parts of a founder have the colour of its tribe. A child gets three parts from each parent.
- **The score counts genes, not behaviour.** A child has half of its genes from each parent. For every living descendant at the end of the run your tribe gets its share of your genes (1/2, 1/4, ...) times its age as a fraction of a normal life span, at most 1. Older descendants count more.
- Founders themselves do not count.

## Series
Several runs in a row, each on a different planet. Between two runs an optional `learn` script can adjust the pack's own numbers. See API.md.
