# AlienVim

AlienVim is a custom Neovim configuration based on NvChad as its main framework.

This repository uses NvChad as a foundation and imports its modules to extend functionality without modifying the core.

---

## Project base

This project relies on:

- NvChad as the main configuration framework
- Direct import of its modules:
    - `require "nvchad.options"`
    - `require "nvchad.mappings"`
- A modular architecture designed to keep the configuration clean and extensible

---

## Installation

### Automatic installation (recommended)

```
curl -L https://raw.githubusercontent.com/Alien0Dev/AlienVim/main/install.sh | bash
```

---

### Manual installation

```
git clone https://github.com/Alien0Dev/AlienVim ~/.config/nvimnvim
```

---

## Git note

If you clone the repository manually, you may remove the local Git history if you only want to use it as a configuration:

```
rm -rf ~/.config/nvim/.git
```

This turns the repository into a standalone local configuration.

---

## NvChad-based structure

AlienVim does not replace NvChad; it extends it.

It preserves the standard NvChad structure while allowing custom additions on top.

---

## Goal

- Maintain a clean and maintainable configuration
- Reduce setup time on new machines
- Improve portability across systems
- Extend NvChad without modifying its core
