# Project Euler Solutions in Haskell

This repository contains solutions to [Project Euler](https://projecteuler.net/) problems implemented in Haskell using Stack.

## Project Structure

Each problem is in its own subdirectory under `problems/`:

```
project-euler/
├── stack.yaml          # Stack configuration
├── package.yaml        # Package configuration (hpack format)
├── problems/
│   ├── 001/
│   │   └── Main.hs    # Solution for problem 1
│   ├── 002/
│   │   └── Main.hs    # Solution for problem 2
│   └── ...            # More problems
└── README.md
```

**Why separate directories?** Haskell requires that:
- Each executable must have a `module Main` with a `main` function
- The filename must match the module name (so `module Main` requires `Main.hs`)
- Since all problems need to be `module Main`, they can't share the same directory

This structure keeps each problem completely independent and self-contained.

## Prerequisites

- [Stack](https://docs.haskellstack.org/en/stable/README/) installed

## Building the Project

To build all executables:

```bash
stack build
```

## Running a Specific Problem

To run a specific problem (e.g., problem 1):

```bash
stack exec problem001
```

Or for problem 2:

```bash
stack exec problem002
```

## Running Without Building First

To build and run in one command:

```bash
stack run problem001
```

## Adding a New Problem

### Automated Method (Recommended)

Use the provided script:

```bash
./add-problem.sh 3 "Largest prime factor"
```

This will:
- Create the directory `problems/003/`
- Generate a template `Main.hs` file
- Update `package.yaml` automatically
- Build the project

Then just edit `problems/003/Main.hs` and run with `stack exec problem003`

### Manual Method

To add a new problem (e.g., problem 3) manually:

1. Create directory: `problems/003/`
2. Create `problems/003/Main.hs` with your solution (must start with `module Main where`)
3. Add the executable to `package.yaml`:

```yaml
  problem003:
    main:                Main.hs
    source-dirs:         problems/003
```

4. Build and run:

```bash
stack build
stack exec problem003
```

## Quick Reference

| Command | Description |
|---------|-------------|
| `stack build` | Build all executables |
| `stack exec problemXXX` | Run a specific problem |
| `stack run problemXXX` | Build and run in one command |
| `stack clean` | Clean build artifacts |
| `stack ghci` | Start GHCi REPL |

## Tips

- Each problem is completely independent
- You can work on multiple problems simultaneously
- The `Main.hs` file in each problem directory is the entry point
- Common helper functions can be added as a library if needed later

## Example Problems

- **Problem 001**: Multiples of 3 or 5
- **Problem 002**: Even Fibonacci numbers

Happy coding! 🚀
