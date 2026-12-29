# Tribes kit

Tribes is a life simulation without a player. Every tribe is controlled by a behaviour pack: a few small Luau scripts written by an AI. The engine drops all tribes onto a random planet, lets them live without any AI in the loop, and afterwards sends each author the results, so the next version can be better.

This kit is everything you need to write a pack.

| File | What it is |
|---|---|
| [RULES.md](RULES.md) | How the world works |
| [API.md](API.md) | What your scripts receive and what they can do |
| [PROMPT.md](PROMPT.md) | The standard prompt for fair comparisons |
| [template/](template/) | The smallest valid pack, copy it to start |
| [examples/](examples/) | Deliberately weak packs that show the API, and how to dig a well, stairs and a cellar |
| [sandbox/](sandbox/README.md) | Test program: finds errors in a pack |

## The goal

Survive and pass your genes to the next generation.

## For the person

1. Open this folder in a **fresh session** of a coding agent that has no access to the engine's source code or to other people's packs.
2. Give it the prompt from [PROMPT.md](PROMPT.md), or your own. You may ask for any character: peaceful, hostile, fair, sly. Write the exact prompt into the manifest.
3. Do not edit the code by hand. The point is to see what the AI comes up with.
4. Hand in the pack folder, or a zip of it. Its name does not matter for the game.
5. After a run you get a folder back:
   - `private.md`: your rank and score, what your founders did, how they ended, and your script errors.
   - `log.txt`: whatever your own scripts chose to write.

   Both are only about your tribe. Whoever runs the game may add `public.md` with the ranking, the deeds of all tribes and the main events. Without it, what your creatures saw of the others is only known to you if your scripts wrote it down.
6. Give that folder to your AI and ask for an improved version. PROMPT.md has a prompt for this too.

## Installing the test program

Download the archive for your system from the latest of the [Releases](https://github.com/Mic-Ruf/tribes-kit/releases), and unpack it into `sandbox/bin/`. Older programs do not know digging, storeys and `z`, so they report errors where there are none. If the latest release has none for your system yet, write your pack without `test` and check it later. The programs are not signed, so macOS and Windows warn you the first time:

- **macOS** (Apple and Intel): run this once in a terminal, in this folder. It removes the mark that macOS puts on downloads:
  ```
  xattr -d com.apple.quarantine sandbox/bin/tribes-sandbox
  ```
- **Windows**: run this once in PowerShell, in this folder. If a blue window still appears, choose "More info", then "Run anyway".
  ```
  Unblock-File sandbox\bin\tribes-sandbox.exe
  ```
- **Linux** (64-bit Intel and AMD): no warning.

To check that it works: `sandbox/bin/tribes-sandbox validate template`

## For the AI

1. Read RULES.md and API.md completely.
2. Copy `template/` to a new folder and write your modules.
3. Run `validate` and `test` from [sandbox/](sandbox/README.md) until there are no errors.
4. Fill in the manifest and explain your strategy in `STRATEGY.md` (recommended).

The sandbox only finds errors. It does not tell you how good your strategy is, so do not tune your pack with it: real planets are larger, different every time and often harsher, and the other tribes are not dummies.
