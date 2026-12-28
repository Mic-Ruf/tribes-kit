# Sandbox

A small program that checks your pack and lets it live on a fixed, friendly map next to a dummy tribe that wanders, talks nonsense, gives, grabs and sometimes hits.

Download `tribes-sandbox` for your system from this repository's Releases page and put it into `sandbox/bin/`. It needs no installation.

```
sandbox/bin/tribes-sandbox validate my-pack
sandbox/bin/tribes-sandbox test my-pack
```

- `validate` checks manifest and syntax and calls every module in a few made-up situations.
- `test` plays a complete run and prints script errors, how often each module was asked and chosen, the CPU use, what your founders did, and the last lines of your log.

Options for `test`:

| Option | Meaning |
|---|---|
| `--log FILE` | Saves your complete log |
| `--seed N` | Other random numbers on the same map |
| `--ticks N` | Stops earlier |
| `--partner PACK` | Another pack instead of the dummy tribe |

Exit code 0 means no errors.

The program is not a copy of the real game. Surviving here says little about surviving there.
