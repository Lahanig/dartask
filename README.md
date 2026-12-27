# dartask

A fast, lightweight CLI and interactive REPL task manager written in Dart for Linux.

## Features

- **CLI & Interactive REPL**: Run single commands directly from your shell or launch an interactive session.
- **Persistent JSON Storage**: Automatically saves your tasks locally.
- **Task Management**: Create, list, edit (title, priority, completion status), and delete tasks by ID.
- **Native Binary**: Compiles to a standalone executable (`dt`) with no runtime dependencies required.

## Installation

### Arch Linux (Pre-built Package)

Download the latest `.pkg.tar.zst` package from the [Releases](https://github.com/Lahanig/dartask/releases) page and install it via `pacman`:

```bash
wget https://github.com/Lahanig/dartask/releases/download/v0.3.0/dartask-0.3.0-1-x86_64.pkg.tar.zst
sudo pacman -U dartask-0.3.0-1-x86_64.pkg.tar.zst
```

### Build from Source

Requires the [Dart SDK](https://dart.dev/get-dart).

```bash
git clone https://github.com/Lahanig/dartask.git
cd dartask
dart pub get
```

#### Build Arch Linux Package (`PKGBUILD`)

```bash
./build_pkg.sh
```

#### Build Standalone Binary Only

```bash
./build_bin.sh
```

## Usage

### Interactive Mode (REPL)

Launch the interactive shell:

```bash
dt
```

Launch interactive mode and immediately execute an initial command:

```bash
dt -i ls
```

Inside the REPL, type commands without the `dt` prefix (type `exit` or press `Ctrl+C` to quit):

```text
Welcome to CLI!
$ add Buy groceries -p 2
$ ls
$ edit 1 -s true
$ exit
```

### Commands

| Command | Arguments & Options | Description |
| :--- | :--- | :--- |
| `add` | `<text> [-p <priority>]` | Add a new task with an optional priority |
| `ls` | — | List all tasks in a formatted table |
| `edit` | `<id> [text] [-p <priority>] [-s <true\|false>]` | Update task text, priority, or status |
| `rm` | `<id>` | Remove a task by its ID |
| `help` | `[command]` | Show help information |

### Examples

```bash
# Add a new task
dt add "Finish README update" -p 1

# List all tasks
dt ls

# Edit task text, priority, and status
dt edit 1 "Update docs for v0.3.0" -p 2 -s true

# Update only priority or completion status
dt edit 1 -p 3
dt edit 1 -s false

# Remove a task
dt rm 1
```

## License

This project is licensed under the **GNU General Public License v3.0** — see the [LICENSE](LICENSE) file for details.
