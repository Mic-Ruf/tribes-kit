# Sandbox

A small program that finds errors in your pack. It does not tell how good your strategy is, and it is not meant for tuning it: the results of real runs do that.

Download the archive for your system from this repository's [Releases](https://github.com/Mic-Ruf/tribes-kit/releases) page and unpack it into `sandbox/bin/`. It needs no installation. The programs are not signed, the [README](../README.md#installing-the-test-program) explains how to start them on macOS and Windows.

```
sandbox/bin/tribes-sandbox validate my-pack
sandbox/bin/tribes-sandbox test my-pack
```

- `validate` checks manifest and syntax and calls every module in a few made-up situations.
- `test` lets the pack live on a small fixed map with ponds, trees, rocks, a cave and some ore, next to a dummy tribe that wanders, talks nonsense, gives, grabs and sometimes hits. It prints script errors, the CPU use, modules that were never chosen, a list of actions that worked at least once, and the last lines of your log.

Options for `test`:

| Option | Meaning |
|---|---|
| `--log FILE` | Saves your complete log |
| `--seed N` | Other random numbers on the same map |
| `--seeds N` | Looks for errors with N seeds at once |
| `--hard yes` | Fewer bushes and fewer memory slots |
| `--ticks N` | Stops earlier |

Exit code 0 means no script errors. A rejected memory ("memory full") counts as an error.

The program is not a copy of the real game. Stop testing when there are no errors and your actions do what they should.
