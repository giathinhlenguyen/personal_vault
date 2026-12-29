# Personal Vault — manual setup for SoC Design Verification

[Tiếng Việt](README_vie.md)

This is a personal configuration and tooling vault. It supports editing,
searching, ctags, terminal work, and SystemVerilog; it is <strong>not</strong> a
complete SoC verification environment.

## Vault scope

The vault includes:

- Bash, Readline, GNU Screen, and Git configuration.
- Vim configuration: Vundle, SystemVerilog highlighting, ctags/Taglist, file
  search, folding, and custom syntax for trace/transcript logs.
- Windows Terminal and PowerShell profile configuration.
- VS Code/VSCodeVim configuration and SystemVerilog snippets.
- A few helpers, including <code>04_scripts/split_sv_classes.py</code> and
  <code>04_scripts/vim_open.sh</code> for opening files through Vim.

The vault does not include:

- RTL, testbenches, UVM libraries, compile/file lists, build/regression
  scripts, or a project workspace.
- Simulators, licenses, or debug/coverage tools: VCS, Xcelium, Questa, Verdi,
  and so on.
- Git/Perforce permissions, VPN/SSO, a license server, or internal
  modules/environment.
- Internal tools or commands referenced by <code>.bashrc</code>, such as
  <code>vl</code>, <code>p4</code>, <code>bsub</code>, <code>verdicov</code>, or
  legacy scripts below <code>$PROJECTS_HOME/01scripts</code>.

Therefore, the vault is sufficient as the personal tooling layer for SoC DV
once the project environment is ready, but it cannot compile or run a UVM
regression by itself. Install simulators, licenses, and the project flow
manually according to company/project documentation. Do not store tokens, SSH
private keys, licenses, or credentials in this vault.

Top-level directories are numbered in setup order: <code>01_bash</code>,
<code>02_dotfiles</code>, <code>03_vim</code>, <code>04_scripts</code>,
<code>05_terminal</code>, <code>06_templates</code>, and
<code>07_vscode</code>. Required Vim runtime
directories below <code>.vim</code>, including <code>syntax</code>,
<code>ftplugin</code>, and <code>after</code>, are not numbered because Vim
loads them by their standard names.

If you use VS Code alongside Vim, see
[07_vscode/README.md](07_vscode/README.md) to port the common editing shortcuts
from <code>.vimrc</code> through VSCodeVim.

## SoC DV handbooks

[handbooks/00_overview.md](handbooks/00_overview.md) collects 11 neutral
templates and checklists for test planning, HW/SW co-verification, UVM SoC,
connectivity, multi-core, power, stimulus, closure, and platform handoff.
Copy a template into project documentation before adding internal information.

## 0. Clone the vault

On a new machine, use Git already supplied by the operating system or company
to bootstrap this step. The user-local Git built in section 2 will take its
place on <code>PATH</code> afterwards. Clone the vault under the default
<code>PROJECTS_HOME</code> location:

~~~bash
mkdir -p "$HOME/projects"
git clone https://github.com/giathinhlenguyen/personal_vault.git \
  "$HOME/projects/personal_vault"
cd "$HOME/projects/personal_vault"
~~~

If you have selected another <code>PROJECTS_HOME</code>, replace
<code>$HOME/projects</code> in those three commands with that path. Run the
remaining steps in this document from the root of this clone.

## 1. Set up personal directories first

Before installing any tool, choose and set these variables near the top of
<code>.bashrc</code>:

- <code>SCRIPTS_HOME</code>: personal-script location; it contains
  <code>vim_open.sh</code> when the <code>openVim</code> function is used.
- <code>TOOLS_HOME</code>: the only directory holding user-installed tools. Do
  not use <code>/usr</code>, <code>/usr/local</code>, <code>~/.local</code>,
  <code>~/.cargo</code>, or <code>~/go</code>.

Defaults are <code>PROJECTS_HOME=$HOME/projects</code> (the one intentional
exception without an index), <code>TOOLS_HOME=$HOME/01_tools</code>,
<code>SCRIPTS_HOME=$HOME/02_scripts</code>,
<code>SCRATCH_HOME=$HOME/03_scratch</code>, and
<code>DOWNLOADS_HOME=$HOME/04_downloads</code>. Keep them if suitable;
otherwise, change the right-hand side of these lines:

~~~bash
export PROJECTS_HOME="${PROJECTS_HOME:-$HOME/projects}"
export SCRIPTS_HOME="${SCRIPTS_HOME:-$HOME/02_scripts}"

export TOOLS_HOME="${TOOLS_HOME:-$HOME/01_tools}"
export CARGO_HOME="${CARGO_HOME:-$TOOLS_HOME/rust}"
export RUSTUP_HOME="${RUSTUP_HOME:-$TOOLS_HOME/rust/lib/rustup}"
export GOPATH="${GOPATH:-$TOOLS_HOME/go}"
export SCRATCH_HOME="${SCRATCH_HOME:-$HOME/03_scratch}"
export DOWNLOADS_HOME="${DOWNLOADS_HOME:-$HOME/04_downloads}"
~~~

From the vault root, run this script to create every required parent directory.
It honours exported <code>*_HOME</code> variables; when they are not exported,
it uses the defaults above:

~~~bash
bash 04_scripts/make_dirs.sh
printf 'tools: %s\nscripts: %s\ndownloads: %s\n' \
  "${TOOLS_HOME:-$HOME/01_tools}" \
  "${SCRIPTS_HOME:-$HOME/02_scripts}" \
  "${DOWNLOADS_HOME:-$HOME/04_downloads}"
~~~

Run <code>source ~/.bashrc</code> only after copying the configuration into the
home directory in section 3.

Every tool has an independent directory following
<code>$TOOLS_HOME/&lt;tool&gt;/{bin,lib,src}</code>. <code>.bashrc</code> adds
only those individual <code>bin</code> directories to <code>PATH</code>. When
building a tool from source, download or unpack the source under
<code>$TOOLS_HOME/&lt;tool&gt;/src</code> and use the tool directory as its
prefix:

~~~bash
./configure --prefix="$TOOLS_HOME/<tool>"
make
make install
~~~

Do not use <code>sudo</code>. If a tool needs a compiler, header, library, or
system package that is absent, use a company-provided module/toolchain or ask
an administrator to provide that dependency. Do not install unrelated tools in
another home-directory location.

Vim plugins are an intentional exception: Vundle stores them in
<code>~/.vim/bundle</code> because they are Vim configuration data, not
standalone executables or a toolchain.

### Local company profile

The vault loads <code>~/.config/personal-vault/company_env.sh</code> when it
exists. Create the local file from the template after receiving the project
paths and company tool setup:

~~~bash
mkdir -p "$HOME/.config/personal-vault"
cp 06_templates/company_env.sh.example "$HOME/.config/personal-vault/company_env.sh"
vim "$HOME/.config/personal-vault/company_env.sh"
~~~

This local file stays outside the vault so internal paths, tokens, and company
information are not committed. Source only an environment script approved by
the company.

## 2. Base tools to install manually

The Linux/WSL side requires [GNU Bash](https://git.savannah.gnu.org/git/bash.git)
4+ and a terminal with UTF-8/256-colour support.

Install tools in this priority order:

1. [<strong>GNU Screen</strong>](https://git.savannah.gnu.org/git/screen.git) —
   primary terminal workflow; uses <code>~/.screenrc</code>.
2. [<strong>Git</strong>](https://github.com/git/git) — required for Vundle, Vim
   plugins, and tool source.
3. [<strong>Vim</strong>](https://github.com/vim/vim) 8.2+ — requires
   <code>+terminal</code> when using mappings that open a terminal in Vim.
4. [<strong>bash-completion</strong>](https://github.com/scop/bash-completion) —
   completion for commands, Git, and CLI tools.
5. [<strong>Universal Ctags</strong>](https://github.com/universal-ctags/ctags) —
   do not use obsolete Exuberant Ctags.
6. [<strong>Go</strong>](https://github.com/golang/go) — needed to build
   <code>fzf</code> from source.
7. [<strong>rustup</strong>](https://github.com/rust-lang/rustup),
   [Rust](https://github.com/rust-lang/rust), and
   [Cargo](https://github.com/rust-lang/cargo) — needed to build
   <code>ripgrep</code> and other Rust tools.
8. [<strong>fzf</strong>](https://github.com/junegunn/fzf) — interactive file
   and result selection.
9. [<strong>ripgrep</strong>](https://github.com/BurntSushi/ripgrep)
   (<code>rg</code>) — content search, used by <code>:Rg</code> in Vim.
10. [<strong>Python</strong>](https://github.com/python/cpython) 3 — runs helper
    scripts.

Additional tools:

- [eza](https://github.com/eza-community/eza) — aliases fall back to
  <code>ls</code> when it is unavailable.
- [fd](https://github.com/sharkdp/fd),
  [GNU coreutils](https://git.savannah.gnu.org/git/coreutils.git)
  (<code>realpath</code>),
  [findutils](https://git.savannah.gnu.org/git/findutils.git),
  [sed](https://git.savannah.gnu.org/git/sed.git),
  [grep](https://git.savannah.gnu.org/git/grep.git),
  [tar](https://git.savannah.gnu.org/git/tar.git), and
  [gzip](https://git.savannah.gnu.org/git/gzip.git).
- [Verible](https://github.com/chipsalliance/verible) — an optional
  SystemVerilog formatter/linter; it does not replace the official project lint.
- [ShellCheck](https://github.com/koalaman/shellcheck) — checks Bash helpers
  before they enter daily workflow.

### Build core tools from Git

### Bootstrap prerequisites from the operating system or company

Before the first build, obtain bootstrap Git, <code>curl</code>, a C compiler,
<code>make</code>, <code>autoconf</code>, <code>automake</code>,
<code>pkg-config</code>, and an OpenSSH client. Individual tools also need
development headers for ncurses, OpenSSL, curl, expat, zlib, libffi, and sqlite.
Verible requires Bazel; building ShellCheck from source requires Stack or Cabal.
These are system/module dependencies: the vault does not install them and no
<code>sudo</code> is needed. Use a company module/toolchain or ask IT to
provide them.

The vault uses the operating system's default <code>tree</code> for
<code>tt</code> and <code>pick_file.sh</code>; it does not install a separate
tree under <code>TOOLS_HOME</code>.

The commands below install binaries into each tool's own directory. Git is
needed for bootstrap; if the machine does not have Git yet, use Git supplied by
the company or download an official source archive into
<code>$DOWNLOADS_HOME</code> before building Git user-locally.

#### GNU Screen

~~~bash
git clone https://git.savannah.gnu.org/git/screen.git "$TOOLS_HOME/screen/src/screen"
cd "$TOOLS_HOME/screen/src/screen"
./autogen.sh
./configure --prefix="$TOOLS_HOME/screen"
make
make install
~~~

#### Git

~~~bash
git clone https://github.com/git/git.git "$TOOLS_HOME/git/src/git"
cd "$TOOLS_HOME/git/src/git"
make configure
./configure --prefix="$TOOLS_HOME/git"
make all
make install
~~~

Git needs development libraries such as OpenSSL, curl, expat, and zlib. Use a
module or dependencies provided by the company when configure reports one as
missing.

#### Universal Ctags

~~~bash
git clone https://github.com/universal-ctags/ctags.git "$TOOLS_HOME/ctags/src/ctags"
cd "$TOOLS_HOME/ctags/src/ctags"
./autogen.sh
./configure --prefix="$TOOLS_HOME/ctags"
make
make install
~~~

#### Go

Go needs a compatible bootstrap Go compiler in order to build itself from Git.
For the first build, use a Go module/toolchain supplied by the company, point
<code>GOROOT_BOOTSTRAP</code> to its root, then clone the official source:

~~~bash
git clone https://github.com/golang/go.git "$TOOLS_HOME/go/src/go"
cd "$TOOLS_HOME/go/src/go/src"
GOROOT_BOOTSTRAP=/path/to/company-go ./make.bash
ln -sf ../src/go/bin/go "$TOOLS_HOME/go/bin/go"
ln -sf ../src/go/bin/gofmt "$TOOLS_HOME/go/bin/gofmt"
~~~

The two symlinks keep executables under <code>$TOOLS_HOME/go/bin</code>, while
the source tree is also the <code>GOROOT</code> of the self-built Go. If the
company cannot provide a bootstrap Go, use an official Go binary archive only
for bootstrapping or ask IT; the first Go cannot be built from source without
an existing Go compiler.

#### fzf

Building <code>fzf</code> from source needs a Go compiler. Once
<code>go</code> is on <code>PATH</code>:

~~~bash
git clone https://github.com/junegunn/fzf.git "$TOOLS_HOME/fzf/src/fzf"
cd "$TOOLS_HOME/fzf/src/fzf"
make
cp bin/fzf "$TOOLS_HOME/fzf/bin/fzf"
~~~

#### ripgrep

After completing the Rust/Cargo section below:

~~~bash
git clone https://github.com/BurntSushi/ripgrep.git "$TOOLS_HOME/ripgrep/src/ripgrep"
cargo install --path "$TOOLS_HOME/ripgrep/src/ripgrep" --root "$TOOLS_HOME/ripgrep"
~~~

#### Python 3

~~~bash
git clone https://github.com/python/cpython.git "$TOOLS_HOME/python/src/cpython"
cd "$TOOLS_HOME/python/src/cpython"
./configure --prefix="$TOOLS_HOME/python"
make
make install
~~~

Python needs OpenSSL, zlib, libffi, and sqlite development headers to provide
the full standard library. If those headers are unavailable, use a Python or
toolchain supplied by the company.

#### Verible and ShellCheck

Verible is an optional local SystemVerilog check. After the company provides
Bazel, build its formatter and linter into their separate tool directory:

~~~bash
git clone https://github.com/chipsalliance/verible.git "$TOOLS_HOME/verible/src/verible"
cd "$TOOLS_HOME/verible/src/verible"
bazel build //verilog/tools/formatter:verible-verilog-format \
  //verilog/tools/lint:verible-verilog-lint
cp bazel-bin/verilog/tools/formatter/verible-verilog-format "$TOOLS_HOME/verible/bin/"
cp bazel-bin/verilog/tools/lint/verible-verilog-lint "$TOOLS_HOME/verible/bin/"
~~~

Clone ShellCheck from its official repository into
<code>$TOOLS_HOME/shellcheck/src/shellcheck</code>. Follow its upstream build
instructions using company-provided Stack/Cabal, then place the
<code>shellcheck</code> executable in <code>$TOOLS_HOME/shellcheck/bin</code>.
ShellCheck is not required to run the vault, but it is recommended before
editing Bash helpers.

### Build Vim from Git under <code>TOOLS_HOME</code>

Do not use the operating system's default Vim. Clone and build the official Vim
under <code>$TOOLS_HOME/vim</code>; <code>$TOOLS_HOME/vim/bin</code> is placed
ahead of the system <code>PATH</code> by <code>.bashrc</code>:

~~~bash
git clone https://github.com/vim/vim.git "$TOOLS_HOME/vim/src/vim"
cd "$TOOLS_HOME/vim/src/vim"
./configure \
  --prefix="$TOOLS_HOME/vim" \
  --with-features=huge \
  --enable-multibyte \
  --enable-terminal
make -j"$(getconf _NPROCESSORS_ONLN 2>/dev/null || echo 2)"
make install
hash -r
command -v vim
vim --version
~~~

<code>command -v vim</code> must return
<code>$TOOLS_HOME/vim/bin/vim</code>. Building requires a C compiler,
<code>make</code>, <code>pkg-config</code>, and <code>ncurses</code>
development headers. Use the company toolchain/module when they are not
available. Do not use <code>sudo</code>. Install Vundle and Vim plugins only
after the build has completed.

### Install bash-completion without root access

The Bash configuration loads only the <code>bash-completion</code> copy
installed under <code>$TOOLS_HOME/bash_completion</code>. Install it from the
official repository into <code>~/01_tools</code>:

~~~bash
git clone https://github.com/scop/bash-completion.git "$TOOLS_HOME/bash_completion/src/bash-completion"
cd "$TOOLS_HOME/bash_completion/src/bash-completion"
autoreconf -fi
./configure --prefix="$TOOLS_HOME/bash_completion"
make
make install
source ~/.bashrc
~~~

Building requires <code>autoconf</code>, <code>automake</code>, <code>make</code>,
and a C compiler available in the user environment or a company-provided
module. Do not use <code>sudo</code>. Verify with:

~~~bash
type _init_completion
complete -p git
~~~

If <code>type _init_completion</code> returns <code>function</code>,
<code>bash-completion</code> has loaded.

### Install Rust, rustup, and Cargo without root access

Rust is not a mandatory vault dependency, but rustup can install it entirely
under <code>$TOOLS_HOME/rust</code>. Complete section 1 first: the installer
will create <code>$RUSTUP_HOME</code> and <code>$CARGO_HOME</code>, does not
write to system directories, and needs no <code>sudo</code>.

~~~bash
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs \
  -o "$TOOLS_HOME/rust/src/rustup-init.sh"
CARGO_HOME="$CARGO_HOME" RUSTUP_HOME="$RUSTUP_HOME" \
  sh "$TOOLS_HOME/rust/src/rustup-init.sh" -y --profile default
~~~

The command selects the stable toolchain. Then open a new shell or refresh the
current command lookup:

~~~bash
hash -r
rustup --version
rustc --version
cargo --version
~~~

The vault's <code>.bashrc</code> already adds <code>$CARGO_HOME/bin</code> to
<code>PATH</code>. Do not source the <code>$CARGO_HOME/env</code> file written
by rustup because some versions add <code>~/.cargo/bin</code> by default.
Update the user-local toolchain with <code>rustup update</code>. When installing
a Rust CLI through Cargo, always set its root so executables go under
<code>$TOOLS_HOME/rust/bin</code>:

~~~bash
cargo install --root "$TOOLS_HOME/rust" <crate-name>
~~~

If a crate needs a C compiler or linker, use the available compiler or a
company-provided module/toolchain; rustup does not replace that system
dependency.

### Record verified versions

Once setup works, record the actual tag, release, or Git commit in
<code>06_templates/tool_versions.md</code>. Do not clone HEAD again when exact
laptop reproduction or debugging a difference between machines matters.

## 3. Copy configuration into the home directory

Back up any existing dotfiles before copying manually:

| File/directory in the vault | Installation destination |
| --- | --- |
| <code>01_bash/.bashrc</code> | <code>~/.bashrc</code> |
| <code>01_bash/.bash_profile</code> | <code>~/.bash_profile</code> |
| <code>01_bash/.inputrc</code> | <code>~/.inputrc</code> |
| <code>03_vim/.vimrc</code> | <code>~/.vimrc</code> |
| <code>03_vim/.vim/</code> | <code>~/.vim/</code> |
| <code>02_dotfiles/.ctags</code> | <code>~/.ctags</code> |
| <code>02_dotfiles/.gitconfig</code> | <code>~/.gitconfig</code> |
| <code>02_dotfiles/.screenrc</code> | <code>~/.screenrc</code> |

At the vault root, manually copy each group after backing up the existing
dotfiles:

~~~bash
cp 01_bash/.bashrc 01_bash/.bash_profile 01_bash/.inputrc "$HOME/"
cp 03_vim/.vimrc "$HOME/"
cp -a 03_vim/.vim "$HOME/"
cp 02_dotfiles/.ctags 02_dotfiles/.gitconfig 02_dotfiles/.screenrc "$HOME/"
source "$HOME/.bashrc"

mkdir -p "$SCRIPTS_HOME"
cp -a 04_scripts/. "$SCRIPTS_HOME/"
~~~

These are manual copy operations, not an installer. <code>cp -a</code> retains
the executable bit of shell helpers. Open a new shell or run
<code>source ~/.bashrc</code> after copying.

<code>~/.bashrc</code> owns environment variables, <code>PATH</code>, history,
functions, and aliases. <code>~/.inputrc</code> is the single source for
Readline completion and key bindings; do not duplicate equivalent
<code>bind</code> commands in <code>.bashrc</code>.

Vim plugins are managed by Vundle. Only after <code>.vimrc</code> is present at
<code>~/.vimrc</code>, install Vundle and run <code>:PluginInstall</code>:

~~~bash
git clone https://github.com/VundleVim/Vundle.vim.git ~/.vim/bundle/Vundle.vim
vim +PluginInstall +qall
~~~

The plugin list does not pin versions. A new machine can install a different
upstream version from the previous one; if exact reproduction matters, record
the working plugin commits before upgrading. Then open Vim and use
<code>:scriptnames</code> to confirm that <code>.vimrc</code> and the intended
plugins are loaded.

If you do not want the <code>openVim</code> helper or the <code>Ctrl-F</code>
binding, skip copying <code>04_scripts/</code> and do not use those shortcuts.

## 4. Values to adjust per machine or project

Set personal home variables near the top of <code>.bashrc</code>:

- <code>PROJECTS_HOME</code>, <code>SCRIPTS_HOME</code>, and
  <code>TOOLS_HOME</code>.
- <code>CARGO_HOME</code>, <code>RUSTUP_HOME</code>, and <code>GOPATH</code>
  only when the toolchain lives elsewhere.

Put project/company paths such as <code>SQ_WORK_HOME</code>, <code>AVP_HOME</code>,
<code>ISS_HOME</code>, <code>ACS_HOME</code>, <code>MSC_COVERAGE_HOME</code>,
<code>AEM_*</code>, and relative CPU paths in
<code>~/.config/personal-vault/company_env.sh</code>, not in the vault. The
template <code>06_templates/company_env.sh.example</code> lists values
referenced by the retained functions.

Several later functions in <code>.bashrc</code> retain names and paths from an
older internal environment. They do not run when the shell starts, but they
will not work until the relevant project checkout and tool are available.
Commands using <code>vl</code>, <code>p4</code>, <code>bsub</code>, or
<code>$PROJECTS_HOME/01scripts/...</code> need adjustment or should not be
used.

Tool paths, <code>PATH</code>, and <code>company_env.sh</code> load before the
interactive-shell guard. A login or batch shell that sources <code>.bashrc</code>
therefore receives this environment too. Keep the company setup script from the
template safe for non-interactive shells; guard any UI-only command inside that
local file.

The <code>openVim</code> function invokes <code>$SCRIPTS_HOME/vim_open.sh</code>.
The <code>Ctrl-F</code> binding in <code>.inputrc</code> sources
<code>$SCRIPTS_HOME/pick_file.sh</code>; both files must exist in the chosen
scripts directory.

## 5. SoC DV support in Vim

<code>.vimrc</code> treats <code>.sv</code>, <code>.svh</code>, <code>.v</code>,
and a few backup-file patterns as <code>verilog_systemverilog</code>. The
configuration provides SystemVerilog navigation, <code>begin/end</code> and
<code>case</code> snippets, common UVM names, and ctags integration.
<code>.ctags</code> defines tags for SystemVerilog modules, interfaces,
packages, classes, tasks, functions, typedefs, and macros.

These are editor conveniences. They do not replace a project's compile file
list, simulator command, UVM test selection, waveform database, coverage
merge, or regression scheduler.

Basic verification after manual installation:

~~~bash
command -v screen git vim fzf rg ctags python3
screen --version
vim --version
ctags --version
fzf --version
rg --version
bash -n ~/.bashrc
~~~

In Vim, open an <code>.sv</code> or <code>.svh</code> file, check
<code>:set filetype?</code>, try <code>:Tags</code>, and confirm that ctags is
Universal Ctags. Then run the official project smoke test to verify the
simulator, license, and environment.

An internal project is not needed for a quick editor, ctags, and linter check.
Use the sample at <code>06_templates/01_sv_smoke/sv_smoke.sv</code>:

~~~bash
mkdir -p "$SCRATCH_HOME/sv_smoke"
cp 06_templates/01_sv_smoke/sv_smoke.sv "$SCRATCH_HOME/sv_smoke/"
cd "$SCRATCH_HOME/sv_smoke"
ctags -f tags sv_smoke.sv
rg "pv_smoke_packet|PV_SMOKE_WIDTH" sv_smoke.sv
python3 "$SCRIPTS_HOME/sv_lint.py" --fail-on warning sv_smoke.sv
command -v shellcheck >/dev/null && shellcheck "$SCRIPTS_HOME"/*.sh
command -v verible-verilog-lint >/dev/null && verible-verilog-lint sv_smoke.sv
~~~

### lowRISC pre-linter

<code>04_scripts/sv_lint.py</code> implements stable text-checkable rules from
the [lowRISC Verilog Coding Style](https://github.com/lowRISC/style-guides/blob/master/VerilogCodingStyle.md):
ASCII and LF, a final newline, at most 100 columns, no tabs or trailing
whitespace, two-space indentation, left-aligned branching directives, ALL_CAPS
macros, spacing after commas/control keywords, no <code>.*</code>, and warnings
for <code>always @</code>, <code>casex</code>, <code>reg</code>, wildcard
imports, split <code>end</code>/<code>else</code>, and module/file-name mismatch.

~~~bash
python3 "$SCRIPTS_HOME/sv_lint.py" path/to/rtl
python3 "$SCRIPTS_HOME/sv_lint.py" --fail-on warning path/to/file.sv
python3 "$SCRIPTS_HOME/sv_lint.py" --format json path/to/rtl
~~~

By default, only errors produce exit status 1; <code>--fail-on warning</code>
is suitable for stricter CI. When an exception is necessary, put its explanation
on the violating line or immediately above it:

~~~systemverilog
import local_pkg::*; // lowrisc-lint: waive=SVL018 package is IP-local
~~~

This is a text/regex pre-linter: it does not fully understand the preprocessor,
types, widths, or SystemVerilog semantics. Verible and the project's official
linter/simulator remain authoritative.

Open <code>sv_smoke.sv</code> in Vim, try <code>:Tags</code>, and confirm that
tags for the macro, package, class, function, task, interface, and module are
present.

## 6. Windows Terminal and PowerShell

<code>05_terminal/terminal_settings.json</code> is for Windows Terminal. Back
up your settings and merge only the needed profile/scheme; do not overwrite the
whole settings file. The default-profile GUID, the <code>AlmaLinux-10</code> WSL
profile, and the key bindings are from the old machine. Install
<code>ComicShannsMono Nerd Font</code> or select an available font to avoid
missing glyphs.

<code>05_terminal/window_profile.ps1</code> contains no old host. Before adding
it to PowerShell <code>$PROFILE</code>, set <code>$remoteServer</code> to
<code>user@host</code> and change <code>$remoteHome</code> when needed. Its
aliases are <code>copyfromserver</code>, <code>copytoserver</code>, and
<code>connectserver</code>; they contain no underscores.

### SumatraPDF

Install [SumatraPDF](https://www.sumatrapdfreader.org/) manually on Windows,
open it once, then choose <strong>Settings → Advanced Options</strong>.
SumatraPDF opens the correct settings file for the installed version; back that
file up before replacing or selectively merging content from
<code>05_terminal/SumatraPDF-settings.txt</code>, then restart SumatraPDF. In
the portable version, the settings file is usually beside <code>SumatraPDF.exe</code>.

The vault's <code>SumatraPDF-settings.txt</code> is sanitised: it contains no
<code>FileStates</code> or <code>SessionData</code>, so it does not carry old
document history or paths. Still merge UI, zoom, and shortcut settings
selectively instead of overwriting a file created by a newer SumatraPDF version.

## 7. Safety notes and helpers

- Review <code>02_dotfiles/.gitconfig</code>: it contains a personal identity
  and a <code>git reset-hard</code> alias that runs <code>git reset --hard</code>.
- <code>04_scripts/vim_open.sh</code> requires Vim client/server support for
  remote opening, or a compatible Neovim terminal/TAPI.
- <code>04_scripts/pick_file.sh</code> requires <code>fzf</code>,
  <code>eza</code>, <code>tree</code>, <code>openVim</code>, and workspace
  variables such as <code>MAIN</code> and <code>is_git</code>.
- <code>04_scripts/split_sv_classes.py</code> writes files named after classes.
  Use <code>-o</code> with a new output directory to avoid overwriting source;
  it is a text/regex helper, not a complete SystemVerilog parser.
- <code>.screenrc</code> is the configuration for GNU Screen, the vault's sole
  terminal multiplexer.
- <code>04_scripts/sv_lint.py</code> is a text/regex linter based on the
  [lowRISC Verilog Coding Style](https://github.com/lowRISC/style-guides/blob/master/VerilogCodingStyle.md).
  It checks ASCII/LF, 100 columns, tabs, trailing whitespace, indentation,
  macros, selected risky constructs, and port connections. Use Verible or the
  project lint for complete semantic analysis.
- <code>06_templates/soc_uvm_bound_example.drawio</code> and
  <code>06_templates/soc_uvm_color_palette.drawio</code> are Draw.io sources;
  retain a suitable diagram renderer when using them as reference.
- Root <code>README.md</code> is only a Git-hosting landing page; the full
  documents are <code>README_vie.md</code> and <code>README_eng.md</code>.

## 8. New-company environment checklist

Complete these steps in order after the personal tooling above works:

1. Complete company-account, MFA/SSO, VPN, and host/build-farm access according
   to official guidance. Do not store passwords, tokens, private keys, or
   license files in the vault.
2. Obtain the project-approved setup guidance, then source it from
   <code>company_env.sh</code>. It must provide the module/tool environment,
   simulator, license, and scheduler selected by the project.
3. Set the company Git identity and required authentication, then verify it by
   cloning a non-sensitive repository that you are allowed to access. For
   Perforce, use only the <code>P4PORT</code>, <code>P4USER</code>, ticket, and
   login flow provided by the company.
4. Clone the correct workspace branch/release, synchronise submodules or
   dependencies when required, and read the project README/flow before using
   any legacy DV function.
5. Confirm that actual commands exist in the current shell: for example,
   <code>vl</code>, <code>p4</code>, <code>bsub</code>, the simulator, and
   debug tools used by the project. A function name in <code>.bashrc</code> is
   not evidence that the tool or permission exists.
6. Run the smallest compile or smoke test specified by the project, then a
   small regression. Confirm logs, waveforms, coverage, and the job scheduler
   follow team policy before running large jobs.
7. Confirm Git LFS, SSH config, proxy/certificate, and credential policy before
   cloning a large project. Do not copy a private key or token from the old
   laptop into the vault.
8. Run local checks: Bash syntax, ShellCheck when installed, and the
   <code>sv_smoke.sv</code> sample with ctags, the lowRISC linter, and Verible.
   Record verified versions in <code>06_templates/tool_versions.md</code>.
9. Copy the PowerShell remote profile only after filling in the new host; test
   <code>copyfromserver</code>, <code>copytoserver</code>, and
   <code>connectserver</code> against an authorised host.

The machine is ready for SoC DV only when all nine steps succeed; the vault
completes only the personal configuration/tooling portion.

## 9. Current limitations

The vault does not contain <code>check_install.sh</code>, an automated
installer, or a Neovim <code>init.vim</code>. The supported approach is to
install tools and copy configuration manually as described above; project and
EDA setup must follow the official project flow.
