# Sandbox

A small program that checks your pack and lets it live on a fixed, friendly map next to a dummy tribe that wanders, talks nonsense, gives, grabs and sometimes hits.

Download the archive for your system from this repository's [Releases](https://github.com/Mic-Ruf/tribes-kit/releases) page and unpack it into `sandbox/bin/`. It needs no installation. The programs are not signed, the [README](../README.md#installing-the-test-program) explains how to start them on macOS and Windows.

```
sandbox/bin/tribes-sandbox validate my-pack
sandbox/bin/tribes-sandbox test my-pack
```

- `validate` checks manifest and syntax and calls every module in a few made-up situations.
- `test` plays a complete run and prints script errors, how often each module was asked and chosen, the CPU use, what your founders and their descendants did and died of, and the last lines of your log. The module table counts your code in every creature that uses it, so modules that spread further have more calls.

Options for `test`:

| Option | Meaning |
|---|---|
| `--log FILE` | Saves your complete log |
| `--seed N` | Other random numbers on the same map |
| `--seeds N` | Runs N seeds at once and prints a table |
| `--hard yes` | Fewer bushes and fewer memory slots |
| `--ticks N` | Stops earlier |
| `--partner PACK` | Another pack instead of the dummy tribe |

Exit code 0 means no script errors. A rejected memory ("memory full") counts as an error.

The program is not a copy of the real game. Surviving here says little about surviving there.
