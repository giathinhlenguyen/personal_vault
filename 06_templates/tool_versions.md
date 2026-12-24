# Tool and plugin version record

After a working installation is verified, record the Git commit or release tag
actually used. This file is a reference record, not a shell environment file;
do not place credentials or company-internal URLs here.

| Component | Repository or distribution | Verified ref | Date | Notes |
| --- | --- | --- | --- | --- |
| GNU Screen | Savannah Git |  |  |  |
| Git | git/git |  |  |  |
| Vim | vim/vim |  |  |  |
| bash-completion | scop/bash-completion |  |  |  |
| Universal Ctags | universal-ctags/ctags |  |  |  |
| Go | golang/go |  |  |  |
| Rust toolchain | rustup |  |  |  |
| fzf | junegunn/fzf |  |  |  |
| ripgrep | BurntSushi/ripgrep |  |  |  |
| Python | python/cpython |  |  |  |
| Verible | chipsalliance/verible |  |  |  |
| ShellCheck | koalaman/shellcheck |  |  |  |
| Vim plugins | Vundle-managed |  |  |  |

For a Git checkout, obtain the value with:

~~~bash
git -C "$TOOLS_HOME/<tool>/src/<source>" rev-parse HEAD
~~~
