# Rules

## The run
- Every run takes place on a new random planet with new creatures. Nothing carries over except your pack.
- There is one tribe per pack. All tribes live on the same map, and bigger groups of tribes get a bigger map.
- A run ends when the last creature of the first generation has died. Whoever starts the game can also let it go on until nobody of the second, third or a later generation is left. A child is always one generation further than its younger parent.
- Time passes in ticks. At normal speed 10 ticks are one second.

## What differs between planets
Size and shape of the land, how warm it is near the equator and at the poles, where it is dry or wet, number and position of ponds, lakes, rivers, berry bushes, forests and rocks, caves, how deep the earth and the water below ground are, which kinds of wood, stone and ore exist and what they are good for, climate and how often each kind of weather comes, the length of day and night, how fast food spoils, how filling berries and meat are, how many animals there are, and human nature: strength, number of memory slots, sleep need, length of life and of childhood. Some planets are generous, some nearly hopeless. You are not told how much anything can vary. Write scripts that look at what they find.

## Creatures
- Each tribe starts with 6 unrelated adults: 3 women and 3 men. They differ in strength, memory slots and sleep need, but every tribe gets exactly the same 6 profiles.
- Needs: hunger, thirst and energy. Health drops while hunger or thirst is at its maximum and recovers while both are below half.
- At zero energy a creature falls asleep on the spot.
- Causes of death: starvation, thirst, cold, heat, illness, injury, animals, lightning, collapse, old age.
- A creature knows its own age, can see whether somebody looks starved, and recognises its own parents and children on sight.
- Every creature has a permanent ID that everyone who sees it can recognise. It is a random number and says nothing about tribe, age or family. IDs and tribe colours are different in every run.

## Perception
- A creature knows only what it sees, hears or remembers. By day it sees 8 cells far, in complete darkness only 3, except near a fire. It always hears 12 cells far. Fires can be seen from 8 cells away even at night.
- **Nobody sees through ground, hills, walls and closed doors,** only through windows. A creature whose head is higher than an obstacle sees over it. Hearing goes through everything.
- Between two decisions it notices what others do: gifts, grabs, attacks, words, poses, courtship, births, deaths.
- Sleepers notice nothing. A theft from a sleeper stays unknown to it. An attack wakes it up.
- Whoever is robbed or attacked while awake and only resting is interrupted and can decide at once. It knows who did it. What happens then is up to its scripts: nothing happens by itself. It could take the food back, run after the thief, strike, call others, remember the ID, warn its family, lock its door, or forgive.

## The world
- The planet is round. Its surface consists of six square faces, like a blown up cube: four around the equator and one around each pole. All cells have about the same size. Whoever walks on in one direction comes back to the start.
- It is day on one side of the planet while it is night on the other. How warm the poles are differs between planets. There are deserts, grassland, forests, jungles and ice.
- **Cells are stacks of levels,** each solid or empty. The height of a place is the number `z`: open land lies at 0 or higher, and caves, cellars and wells can lie below 0. A cell can have several places above each other, for example a cave below a meadow, or two floors of a house. Whoever ignores `z` can live on the surface.
- A creature needs three free levels to stand. Its hands reach two levels up and down, and into neighbouring cells unless something is in between.
- One creature per place. Water, bushes, trees, rocks, walls and other creatures block the way.
- Walking and running manage one level up or down. Climbing manages two levels and is tiring. Whoever walks somewhere climbs by itself where there is no other way nearby. Jumping crosses one cell, for example a ditch or a strip of water. Running is a sprint: it is very exhausting, and whoever is nearly out of energy can only walk. Jumping is tiring, too.
- Walking leads around obstacles that the creature has seen. In narrow places two creatures squeeze past each other, but not past sleepers, guards and animals. Whoever sleeps in a corridor or behind a door blocks it.
- Some planets have lakes and rivers. Rivers have fords, gaps where one can walk through. No tribe starts far from water.
- **Lakes, ponds and rivers can be drunk empty.** Often a cell holds just a single drink. Then it falls dry and can be walked on, until rain slowly fills it again. It stays dry if somebody has dug a pit right next to it meanwhile. Water below ground never ends, see below.
- Berries grow back slowly on bushes. A bush holds at most 6.
- A creature can carry up to 5 berries, drop them, and pick up what lies on the ground.

## Weather and warmth
- Nights are dark and colder. The time of day depends on where you are, so some tribes start in the morning and others at night. The climate is about the same for all of them.
- Rain comes and goes. When it is cold it snows instead. Snow stays for a while, makes walking slow, and berries grow slower.
- Wind cools you. Anything solid on the side it comes from helps. In a storm walking is slower, and light roofs can break.
- Lightning strikes high places. It sets trees and wooden roofs on fire and badly hurts whoever stands there without a roof.
- In a heat wave you get thirsty faster. In a drought berries grow much slower. In fog you do not see far.
- A body cools down or overheats when it feels colder or warmer than is comfortable for a while. If that goes on, it takes damage. Otherwise it recovers.
- **A closed room** keeps cold, heat, wind and wet out: walls, doors or steep ground on all four sides of every cell, and a roof or rock above. Light material insulates better, heavy material withstands storms better. Rooms may have up to 40 cells.
- A roof alone keeps rain off. Each solid thing or high step around it helps a little.
- **Below ground** there is no weather, and it is neither hot in summer nor cold in winter. But further than 3 cells from the entrance it is dark, so you see little without a fire.
- A fire warms everything within 2 cells.

## Fire
- To light a fire you need a raw piece of wood, which it uses up, and something made of stone to strike sparks. It burns on a free cell next to you. More wood keeps it going. Harder wood burns longer.
- In the rain a fire can only be lit under a roof, and rain soon puts out fires in the open.
- Fire can jump to trees and wooden walls and roofs next to it. How easily depends on the wood. Stone does not burn. Earth placed on a fire puts it out.

## Food
- Berries and meat spoil once they are picked or lie around. Berries on the bush stay fresh.
- Cooking next to a fire makes food more filling, keeps it fresh longer, and makes meat safe. Drying needs daylight without rain, and keeps food fresh longest.
- How much hunger a berry or a piece of meat takes away differs from planet to planet. Creatures can see it on the food they carry.
- **In a cellar food keeps three times as long.** That is any place below ground, or a pit with a roof on top. But not close to a fire. Wild grazers do not go below ground.
- Raw meat makes ill sometimes, spoiled food often. Illness costs health for a while and passes.

## Clean water
- Bladders fill up. Creatures should relieve themselves in time, otherwise it happens wherever they are.
- This soils the ground, and next to water mostly the water. Dirt spreads through connected water, rain washes it in from the banks, and it fades with time. Drinking dirty water can make ill. You can see how dirty water is.

## Water below ground and buckets
- There is water below ground everywhere: close to lakes just below the surface, further away deeper, in deserts deepest. Whatever is dug out below that height fills with water and stays like that. That is a **well**. Everybody next to it can drink, and **it never ends**. Some caves have lakes, which are the same.
- From a few levels above the water you can tell that there is some below.
- A **bucket** is hollowed out of a raw piece of wood. That takes something with a point or an edge that is at least as hard. It takes the place of an item and holds a single drink. Fill it at any water, carry it, put it down. Whoever carries it and the close family next to it can drink from it. From a bucket on the ground everybody can. Drinking from the bucket of a stranger counts as theft.

## Animals
- **Grazers** do not hurt anybody and run away from hunters and from anybody awake who comes close. Now and then they want berries: from a bush, from the ground, or out of somebody's hands. So they come closer to somebody who holds berries, unless they were hit a short while ago. Feed them in time, or they snatch one and run. Sleepers and unguarded stores are easy prey for them.
- **Hunters** hunt because they are hungry: creatures and grazers, wild or tame. They notice grazers from afar at any time, creatures from afar only at night and by day only when these come very close.
- A hunter is faster than somebody who walks and slower than an adult who runs. If it does not get a bite for a while it gives up and rests. After a kill it is full and leaves everybody alone for a long time. You can see whether an animal is hungry.
- Hunters stay away from fires and flee when badly hurt. They cannot pass walls and doors, do not climb and do not dig. But they come into every cave, tunnel and house that is open, up and down stairs and around corners. Some of them live in caves.
- Their hide protects both well against bare hands. With a good weapon hunting takes only a fraction of the blows. A wounded wild animal runs, and it heals with time. Killed, animals leave meat and a fur, young ones less meat and no fur.
- New wild animals appear out of sight as long as the land can feed them.

### Taming, keeping and breeding
- **Taming:** feed an animal again and again, a grazer with berries, a hunter with meat. After each piece it is full for a while. Once it trusts you enough it is yours: it follows you, no longer flees, not even when it is hit, and can pass doors that are not locked or guarded against you. Wild hunters sometimes bite the hand that feeds them.
- Trust fades without food, and it is gone at once if you hit the animal. An animal belongs to whoever it trusts most, so somebody else can win it over with food.
- **Commands:** you and your close family can tell an animal to stay where it is or to follow again. Walls keep it in, and walls and doors keep wild hunters out.
- **Breeding:** two adult tame animals of the same kind, female and male, that were fed not long ago and stand close together have young. The young one belongs to the owner of its mother. It has to grow up before it gives anything or has young itself. A very large herd has no more young.
- **Grazers** give more than meat: females can be **milked** every now and then, which stills hunger and thirst. Only those that were fed not long ago have milk. All can be **shorn** with something that has an edge, which yields a fur each time.
- Every adult tame animal **carries** up to 4 items for you.
- **Tame hunters** protect their owner and its close family. They go for whoever attacks them or takes something out of their hands, and for wild hunters nearby.
- Anybody can milk, shear, unload or kill a tame animal it can reach. That counts as theft or is noticed like an attack.

## Material, tools and building
- Trees and rocks can be broken down into pieces of wood and stone. Some pieces lie around from the start. Digging yields earth, stone or ore.
- A creature can carry up to 3 items besides berries.
- Every material has a hardness, weight, sharpness and toughness. **They are different on every planet, and so are the names.** `stone1` on one planet has nothing to do with `stone1` on another. Creatures see the properties of every piece in sight.
- **There are no recipes.** Up to 4 pieces can be combined in any arrangement. Each piece can stay raw or be worked into a point or an edge, for which you need another item at least as hard. Each further piece continues the item (`along`), sits across its end (`across`), or lies beside the last piece (`beside`).
- What an item can do follows only from the materials, forms and positions of its pieces:
  - Hard and sharp material makes good points and edges. Dull material cannot be worked at all.
  - Weight helps where something is meant to smash. Hard, heavy points and raw pieces work on stone, edges on wood.
  - Across the end, an edge or point strikes with a swing. Along the item, a point stabs, but only at the very end.
  - The further a piece is from the hand, the harder it hits. Wood pieces are longer than stone pieces. Long items reach creatures two cells away.
  - Tough material lasts longer. Heads across the end wear out faster, a piece beside them supports them.
  - Tools wear out: the last piece comes off.
- You can read off what a finished item can do.
- Every blow loses some of its power to the hardness of the material. Against something too hard, a weak tool or bare hands do nothing at all.
- A raw piece can be placed in several ways:
  - **thin wall**: on the edge between two cells. Both cells stay free.
  - **door**: a thin wall that creatures can walk through, but no wild animal. Closed for wind, cold and hands.
  - **window**: an opening in a thin wall, in one of three sizes that you choose. One sees through it in both directions, through a small one only from close by. Nobody can climb or reach through. The larger it is, the more warmth gets out and the more wind comes in.
  - **floor**: how warm it is depends on the material. Light wood keeps the cold of the ground out, stone is even colder than bare earth. One sleeps better on a warm floor and worse on a cold one.
  - **carpet**: fur, laid like a floor. Very warm. It can lie on any floor or on the bare ground.
  - **plate**: fills one level. It is a roof, a ceiling, the floor of an upper storey or a bridge, all the same: one can stand on it and under it. Laid as a `roof` it lies three levels above the ground, laid as a `floor` where there is no ground, it lies level with your feet.
  - **block**: one solid level. A step, or part of a pillar.
  - **wall**: fills a whole cell, three levels high. Insulates better than a thin wall and lasts longer.
  - **ground**: one level higher. In water it makes land.
- Diagonal steps need a corner without any thin walls.
- **Locks**: a door can be locked with a word of 1 to 4 sounds. Whoever knows the word gets through or can unlock it. Words can be told, overheard and written down. A locked door cannot get a new word before it is unlocked. Children slip through every door.
- **Guards**: whoever stands guard next to a door lets nobody through except close family and those it names, not even with the right word.
- Walls and doors keep creatures out, or in. They can be torn down like trees. You cannot touch, build, dig, light or read anything behind them. Two walls or steep rocks that touch at a corner leave no gap either, two trees do.

## Digging
- You always dig into one of the four neighbouring cells, and the result can be walked right away: one level **down**, **level** with you, or one level **up**. Again and again down makes a staircase. One cannot dig through a thin wall, but below it.
- Earth can be dug with bare hands, slowly. Below it there is stone, which needs a tool. How deep the earth goes differs from place to place. At some depth nobody gets further.
- Every level that is dug away leaves one piece of its material in the new hole.
- **Ore** lies in veins in the rock. In the walls of caves you can see it. It is hard, sharp and tough at the same time, which no stone is, and needs a good pickaxe. You can use a piece as it is. To work it into a point or an edge, there has to be a fire right next to you. Unlike stone it takes no other item.
- **Caves** lie in steep hillsides or at the end of ramps that lead down from flat land. Some are long systems with chambers and lakes.

## Collapse
- Whatever hangs freely must be held: by a wall, door, block, tree or rock right below, or by something next to it that is held, at the same height or one level off. From there earth reaches 1 cell far, wood 2, stone and ore 3. This is true for plates and for the ground above caves and tunnels.
- Without support nothing can be placed (`no_support`). If support is taken away, everything that hung on it comes down at once.
- Whoever is right below, without another floor in between, is badly hurt. Healthy adults survive one collapse, small and weak ones may not. Whoever stood on top falls. A fall of three levels or more hurts.
- Before you dig you can see whether everything above will hold (`safe_down`, `safe_level`, `safe_up`). Natural caves hold as long as nobody digs there.

## Writing
- With a point or an edge that is hard enough you can carve 1 to 8 sounds into items, trees, rocks, walls and roofs. The text stays. Everyone can see that something is written there, and read it from close by. What it means is up to the reader.

## Living together
- **Give** a berry to somebody next to you.
- **Grab** a berry from somebody next to you. The chance is your strength divided by the strength of both together. It always works on sleepers.
- **Attack** somebody next to you. The damage grows with strength. About 8 hits kill a healthy creature.
- **Say** a word of 1 to 4 sounds. There are 16 sounds, the same for everyone and without any built-in meaning. Everyone in hearing range hears it, strangers included.
- **Point** at somebody in sight, or at yourself, while saying a word. Those who see both of you know whom the word is about. So creatures can give each other names, introduce themselves or talk about somebody. What a word means is up to those who use it.
- **Emote**: up to 4 poses in a row, also without built-in meaning.
- The dead drop what they carried.
- There are no laws, no money and no teams. The engine does not reward peace or war.

## Family
- A woman and a man, both adults, can mate if both choose each other. Not possible: direct ancestors or descendants, siblings and half siblings, or while the woman is pregnant.
- One of them courts and waits a moment. If the other one courts back during that time, it works. Being noticed is enough, they do not have to start together.
- Mating costs both of them food. Pregnancy lasts 2400 ticks. Fertility does not end with age. A pregnant woman gets hungry faster and walks slower. If she dies, the unborn child dies too.
- Children belong to no tribe. They only have parents. Parents may come from different tribes.
- Children are weaker and follow instincts: flee from wild hunters and from whoever hurts them, if possible towards a parent, eat, drink, sleep, stay near the mother. Without anybody in sight they wander about and look for others. **In the first part of childhood they cannot pick berries.** Somebody has to hand them food. They eat what they are given and drink by themselves when water is near. If the mother is dead, they stay with whoever feeds them.
- **Children cannot save themselves.** In the first part of childhood they only toddle, later they run, but a hunter is always faster. A bite is far worse for a small child than for an adult. A child that is alone when a hunter finds it is usually lost, so somebody has to be near, carry it, keep hunters away, or offer it fire or walls.
- **Carrying:** an adult with empty hands can take a child next to it into its arms, also that of somebody else. Everyone in sight notices. Meanwhile it can only walk, stand, sit and put the child down. Whoever does something else, falls asleep or dies lets go of the child, if there is a free cell for it.
- A carried child rests, sleeps, eats what it holds, and learns from what it sees. Hunters go for the adult, not for the child in its arms.
- **Nursing:** a mother can feed her own child while she carries it, also when there are no berries. It costs her food and water.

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
