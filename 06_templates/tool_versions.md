# Tool source clone map and version record

Run these commands manually after setting <code>TOOLS_HOME</code> and
<code>PROJECTS_HOME</code>. They clone every user-local tool source into the
layout <code>$TOOLS_HOME/&lt;tool&gt;/src/&lt;repository&gt;</code>. They do not
build or install anything.

Do not clone again when the destination already exists. Inspect it with
<code>git -C &lt;destination&gt; status</code>, then fetch or switch ref deliberately.
Keep company repositories, internal URLs, credentials, and license files out
of this document.

## 0. Create source parents

~~~bash
mkdir -p \
  "$TOOLS_HOME/screen/src" \
  "$TOOLS_HOME/git/src" \
  "$TOOLS_HOME/vim/src" \
  "$TOOLS_HOME/bash_completion/src" \
  "$TOOLS_HOME/ctags/src" \
  "$TOOLS_HOME/go/src" \
  "$TOOLS_HOME/fzf/src" \
  "$TOOLS_HOME/ripgrep/src" \
  "$TOOLS_HOME/python/src" \
  "$TOOLS_HOME/verible/src" \
  "$TOOLS_HOME/shellcheck/src" \
  "$TOOLS_HOME/eza/src" \
  "$TOOLS_HOME/fd/src"
~~~

## 1. Clone the vault itself

Run this only before this file is available locally:

~~~bash
mkdir -p "$PROJECTS_HOME"
git clone https://github.com/giathinhlenguyen/personal_vault.git \
  "$PROJECTS_HOME/personal_vault"
cd "$PROJECTS_HOME/personal_vault"
~~~

## 2. Clone every user-local tool source

~~~bash
# 1. GNU Screen
git clone https://git.savannah.gnu.org/git/screen.git \
  "$TOOLS_HOME/screen/src/screen"

# 2. Git
git clone https://github.com/git/git.git \
  "$TOOLS_HOME/git/src/git"

# 3. Vim
git clone https://github.com/vim/vim.git \
  "$TOOLS_HOME/vim/src/vim"

# 4. bash-completion
git clone https://github.com/scop/bash-completion.git \
  "$TOOLS_HOME/bash_completion/src/bash-completion"

# 5. Universal Ctags
git clone https://github.com/universal-ctags/ctags.git \
  "$TOOLS_HOME/ctags/src/ctags"

# 6. Go
git clone https://github.com/golang/go.git \
  "$TOOLS_HOME/go/src/go"

# 7. fzf
git clone https://github.com/junegunn/fzf.git \
  "$TOOLS_HOME/fzf/src/fzf"

# 8. ripgrep
git clone https://github.com/BurntSushi/ripgrep.git \
  "$TOOLS_HOME/ripgrep/src/ripgrep"

# 9. Python
git clone https://github.com/python/cpython.git \
  "$TOOLS_HOME/python/src/cpython"

# 10. Verible
git clone https://github.com/chipsalliance/verible.git \
  "$TOOLS_HOME/verible/src/verible"

# 11. ShellCheck
git clone https://github.com/koalaman/shellcheck.git \
  "$TOOLS_HOME/shellcheck/src/shellcheck"

# 12. eza
git clone https://github.com/eza-community/eza.git \
  "$TOOLS_HOME/eza/src/eza"

# 13. fd
git clone https://github.com/sharkdp/fd.git \
  "$TOOLS_HOME/fd/src/fd"
~~~

## 3. Vim plugin manager

Vim plugins are configuration data, so Vundle is intentionally outside
<code>TOOLS_HOME</code>. Let Vundle clone the plugins declared in
<code>03_vim/.vimrc</code>; do not manually clone a second copy of every
plugin.

~~~bash
mkdir -p "$HOME/.vim/bundle"
git clone https://github.com/VundleVim/Vundle.vim.git \
  "$HOME/.vim/bundle/Vundle.vim"
vim +PluginInstall +qall
~~~

## 4. Tools that are not installed by Git clone

- Rust, Cargo, and rustup: use the user-local rustup procedure in the README;
  its installer is placed under <code>$TOOLS_HOME/rust/src</code>.
- GNU Bash, compilers, build libraries, Bazel, Stack/Cabal, and core Unix
  tools: use the operating system or a company-provided module/toolchain.
  They are prerequisites, not vault-managed Git clones.
- Simulator, debug, coverage, and lint tools: install only through the
  company-approved project flow.

## 5. Pin and record verified revisions

Choose a release tag or commit before building. Run the exact command for the
tool that you are pinning; replace <code>&lt;ref&gt;</code> with the selected tag
or commit.

~~~bash
git -C "$TOOLS_HOME/screen/src/screen" checkout <ref>
git -C "$TOOLS_HOME/git/src/git" checkout <ref>
git -C "$TOOLS_HOME/vim/src/vim" checkout <ref>
git -C "$TOOLS_HOME/bash_completion/src/bash-completion" checkout <ref>
git -C "$TOOLS_HOME/ctags/src/ctags" checkout <ref>
git -C "$TOOLS_HOME/go/src/go" checkout <ref>
git -C "$TOOLS_HOME/fzf/src/fzf" checkout <ref>
git -C "$TOOLS_HOME/ripgrep/src/ripgrep" checkout <ref>
git -C "$TOOLS_HOME/python/src/cpython" checkout <ref>
git -C "$TOOLS_HOME/verible/src/verible" checkout <ref>
git -C "$TOOLS_HOME/shellcheck/src/shellcheck" checkout <ref>
git -C "$TOOLS_HOME/eza/src/eza" checkout <ref>
git -C "$TOOLS_HOME/fd/src/fd" checkout <ref>
~~~

After the build and smoke checks pass, record the exact checked-out commits:

~~~bash
git -C "$TOOLS_HOME/screen/src/screen" rev-parse HEAD
git -C "$TOOLS_HOME/git/src/git" rev-parse HEAD
git -C "$TOOLS_HOME/vim/src/vim" rev-parse HEAD
git -C "$TOOLS_HOME/bash_completion/src/bash-completion" rev-parse HEAD
git -C "$TOOLS_HOME/ctags/src/ctags" rev-parse HEAD
git -C "$TOOLS_HOME/go/src/go" rev-parse HEAD
git -C "$TOOLS_HOME/fzf/src/fzf" rev-parse HEAD
git -C "$TOOLS_HOME/ripgrep/src/ripgrep" rev-parse HEAD
git -C "$TOOLS_HOME/python/src/cpython" rev-parse HEAD
git -C "$TOOLS_HOME/verible/src/verible" rev-parse HEAD
git -C "$TOOLS_HOME/shellcheck/src/shellcheck" rev-parse HEAD
git -C "$TOOLS_HOME/eza/src/eza" rev-parse HEAD
git -C "$TOOLS_HOME/fd/src/fd" rev-parse HEAD
git -C "$HOME/.vim/bundle/Vundle.vim" rev-parse HEAD
~~~

| Component | Verified tag or commit | Date | Notes |
| --- | --- | --- | --- |
| GNU Screen |  |  |  |
| Git |  |  |  |
| Vim |  |  |  |
| bash-completion |  |  |  |
| Universal Ctags |  |  |  |
| Go |  |  |  |
| fzf |  |  |  |
| ripgrep |  |  |  |
| Python |  |  |  |
| Verible |  |  |  |
| ShellCheck |  |  |  |
| eza |  |  |  |
| fd |  |  |  |
| Vundle |  |  |  |
| Rust toolchain |  |  | <code>rustc -Vv</code> / <code>cargo -V</code> |
