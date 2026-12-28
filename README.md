# dartask

A fast, lightweight CLI and interactive REPL task manager written in Dart for Linux.

## Features

- **Dual Mode:** Run single commands directly from your shell or launch an interactive REPL session.
- **Persistent Storage:** Automatically saves tasks locally in JSON format.
- **Task Management:** Add, list, edit, and remove tasks with customizable priorities and statuses (`pending`, `in-progress`, `done`).
- **Fixed Task IDs:** Task IDs remain permanent even after deleting other tasks.

## Installation

### Arch Linux (Pre-built Release)

Download the latest `.pkg.tar.zst` archive from the [GitHub Releases](https://github.com/Lahanig/dartask/releases) page and install it via `pacman`:

```bash
sudo pacman -U dartask-*.pkg.tar.zst
```

### Arch Linux (Build via PKGBUILD)

Clone the repository and use the provided build script to package and install `dt`:

```bash
git clone https://github.com/Lahanig/dartask.git
cd dartask
./build_pkg.sh
```

### Build from Source

Compile the native executable directly using the Dart SDK:

```bash
git clone https://github.com/Lahanig/dartask.git
cd dartask
./build_bin.sh
```

The compiled binary will be available at `./build/dt`.

## Usage

You can run `dt` with subcommands directly from your terminal or enter the interactive REPL by running `dt` without arguments (or with `-i` / `--interactive`).

### Commands

- **Add a task:**
  ```bash
  dt add "Finish CLI parser" -p 10
  ```
- **List all tasks:**
  ```bash
  dt ls
  ```
- **Edit a task** (update text, priority, or status):
  ```bash
  dt edit 1 "Refactor TodoService" -p 20 -s in-progress
  dt edit 1 -s done
  ```
  *Supported statuses:* `pending`, `in-progress` (or `inProgress`), `done`.
- **Remove a task:**
  ```bash
  dt rm 1
  ```

### Interactive REPL

Launch the interactive shell:

```bash
dt
```

Inside the REPL, omit the `dt` prefix:

```text
[dartask]$ add "Write unit tests" -p 5
[dartask]$ edit 2 -s in-progress
[dartask]$ ls
[dartask]$ exit
```

## License

This project is licensed under the [GNU General Public License v3.0](LICENSE).
