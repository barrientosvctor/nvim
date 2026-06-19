# Victor's Neovim configuration

## Must-have requeriments

* [Neovim](https://neovim.io/) >= **0.12.3** version.
* [Fzf](https://github.com/junegunn/fzf) > **0.25** version.
* [tree-sitter-cli](https://github.com/tree-sitter/tree-sitter/blob/master/crates/cli/README.md) >= **0.26.1**. (installed via your package manager, not **npm**)

## Suggested requeriments

* [Python3](https://www.python.org/downloads/).
* [git-scm](https://git-scm.com/) >= **2.19.0** version.
* `tar` and `curl` commands in path for [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter).
* a C compiler: this is necessary for [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) (the compiler should be in path).

## Installation

**1.** Clone the repository.

> Unix, Linux

```shell
$ git clone --depth=1 https://github.com/barrientosvctor/nvim.git ~/.config/nvim
```

> Windows Powershell

```powershell
$ git clone --depth=1 https://github.com/barrientosvctor/nvim.git "$env:LOCALAPPDATA\nvim"
```

**2.** Open Neovim.

**Note:** Because I'm using `mason-lspconfig`, it's not necessary enabling each
individual LSP manually. Once you install a LSP from Mason, automatically loads
it when you open a file.
