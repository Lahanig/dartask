# dartask

Minimalist Linux command-line and interactive REPL task manager with local JSON persistence, powered by Dart.

## Features

- **Dual Mode:** Run commands directly from your terminal (`dt add ...`) or launch an interactive shell (`dt`).
- **Zero-Dependency Native Binary:** Compiles into a single standalone Linux executable (`dt`) via `dart compile exe`.
- **Local JSON Storage:** Automatically saves and loads tasks from `~/.local/share/dartask/tasks.json`.
- **Formatted Table Output:** Clean terminal tables powered by `dart_console`.

## Installation

### Arch Linux (PKGBUILD)

Clone the repository and build/install the package using the provided script (builds cleanly in `/tmp` without cluttering the source directory):

```bash
git clone https://github.com/Lahanig/dartask
cd dartask
./build_pkg.sh
```

Or build manually with `makepkg`:

```bash
makepkg -si
```

### Build from Source

Requires the [Dart SDK](https://dart.dev).

```bash
git clone https://github.com/Lahanig/dartask
cd dartask
dart pub get
./build_bin.sh
```

Install the compiled binary to your `PATH`:

```bash
install -Dm755 build/dt ~/.local/bin/dt
```

## Usage

### Direct CLI Mode

```bash
# Add a new task with an optional priority (default: 1)
dt add "Grab coffee" 2

# List all tasks
dt ls

# Show help
dt --help
```

### Interactive REPL Mode

Run `dt` without arguments to enter the interactive shell:

```text
dt
$ add "Write unit tests" 1
$ ls
$ exit
```

## Testing

Run the unit test suite:

```bash
dart test
```

## License

This project is licensed under the [GNU General Public License v3.0](LICENSE).

