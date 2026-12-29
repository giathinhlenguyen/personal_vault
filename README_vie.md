# Personal Vault — cài thủ công cho SoC Design Verification

[English](README_eng.md)

Đây là vault cấu hình và công cụ cá nhân. Nó hỗ trợ soạn thảo, tìm kiếm,
ctags, terminal và SystemVerilog; nó **không** phải một môi trường xác minh
SoC hoàn chỉnh.

## Phạm vi vault

Vault có:

- Cấu hình Bash, Readline, GNU Screen và Git.
- Cấu hình Vim: Vundle, SystemVerilog highlighting, ctags/Taglist, tìm file,
  folding, và syntax riêng cho trace/transcript log.
- Cấu hình Windows Terminal và PowerShell profile.
- Cấu hình VS Code/VSCodeVim và snippet SystemVerilog.
- Một số helper, gồm `04_scripts/split_sv_classes.py` và
  `04_scripts/vim_open.sh` để mở file qua Vim.

Vault không có:

- RTL, testbench, UVM library, compile/file list, script build/regr và project
  workspace.
- Simulator, license và debug/coverage tool: VCS, Xcelium, Questa, Verdi…
- Quyền Git/Perforce, VPN/SSO, license server hay module/environment nội bộ.
- Tool/lệnh nội bộ mà `.bashrc` có tham chiếu, như `vl`, `p4`, `bsub`,
  `verdicov`, hoặc các script cũ dưới `$PROJECTS_HOME/01scripts`.

Vì vậy vault này đủ làm lớp tooling cá nhân cho SoC DV sau khi môi trường dự
án đã sẵn sàng, nhưng không thể tự compile/chạy UVM regression. Cài simulator,
license và project flow thủ công theo hướng dẫn của dự án/công ty; không lưu
token, SSH private key, license hoặc thông tin đăng nhập vào vault.

Các thư mục cấp gốc được đánh số theo thứ tự setup: `01_bash`,
`02_dotfiles`, `03_vim`, `04_scripts`, `05_terminal`, `06_templates`,
`07_vscode`.
Thư mục runtime bắt buộc của Vim bên dưới `.vim` như `syntax`, `ftplugin` và
`after` không được đánh số, vì Vim nạp chúng theo đúng tên chuẩn đó.

Nếu dùng VS Code song song với Vim, xem
[07_vscode/README.md](07_vscode/README.md) để chuyển các shortcut chỉnh sửa
phổ biến từ `.vimrc` bằng VSCodeVim.

## SoC DV handbooks

[handbooks/00_overview.md](handbooks/00_overview.md) tập hợp 11 template/checklist
cho testplan, HW/SW co-verification, UVM SoC, connectivity, multi-core, power,
stimulus, closure và platform handoff. Các file này là tài liệu trung tính;
copy chúng vào project documentation trước khi điền thông tin nội bộ.

## 0. Clone vault

Trên máy mới, dùng Git có sẵn do hệ điều hành hoặc công ty cung cấp để
bootstrap bước này. Bản Git user-local ở phần 2 sẽ thay thế nó trên
<code>PATH</code> sau khi build. Clone vault vào vị trí mặc định của
<code>PROJECTS_HOME</code>:

~~~bash
mkdir -p "$HOME/projects"
git clone https://github.com/giathinhlenguyen/personal_vault.git \
  "$HOME/projects/personal_vault"
cd "$HOME/projects/personal_vault"
~~~

Nếu đã chọn <code>PROJECTS_HOME</code> khác, thay <code>$HOME/projects</code>
trong ba lệnh trên bằng path đó. Các bước còn lại trong tài liệu được chạy từ
root của bản clone này.

## 1. Thiết lập các thư mục cá nhân trước tiên

Trước khi cài bất kỳ tool nào, chọn và thiết lập các biến này ở đầu `.bashrc`:

- `SCRIPTS_HOME`: nơi chứa script cá nhân, gồm `vim_open.sh` nếu dùng
  function `openVim`.
- `TOOLS_HOME`: thư mục duy nhất chứa mọi tool tự cài của user, không dùng
  `/usr`, `/usr/local`, `~/.local`, `~/.cargo` hoặc `~/go`.

Mặc định là `PROJECTS_HOME=$HOME/projects` (ngoại lệ không có index),
`TOOLS_HOME=$HOME/01_tools`, `SCRIPTS_HOME=$HOME/02_scripts`,
`SCRATCH_HOME=$HOME/03_scratch`, và `DOWNLOADS_HOME=$HOME/04_downloads`.
Nếu phù hợp, giữ nguyên; nếu không, thay phần bên phải của các dòng sau:

```bash
export PROJECTS_HOME="${PROJECTS_HOME:-$HOME/projects}"
export SCRIPTS_HOME="${SCRIPTS_HOME:-$HOME/02_scripts}"

export TOOLS_HOME="${TOOLS_HOME:-$HOME/01_tools}"
export CARGO_HOME="${CARGO_HOME:-$TOOLS_HOME/rust}"
export RUSTUP_HOME="${RUSTUP_HOME:-$TOOLS_HOME/rust/lib/rustup}"
export GOPATH="${GOPATH:-$TOOLS_HOME/go}"
export SCRATCH_HOME="${SCRATCH_HOME:-$HOME/03_scratch}"
export DOWNLOADS_HOME="${DOWNLOADS_HOME:-$HOME/04_downloads}"
```

Từ root của vault, chạy script để tạo tất cả parent directory cần thiết. Script
tôn trọng các biến `*_HOME` đã export; nếu chưa export thì dùng các mặc định ở
trên:

```bash
bash 04_scripts/make_dirs.sh
printf 'tools: %s\nscripts: %s\ndownloads: %s\n' \
  "${TOOLS_HOME:-$HOME/01_tools}" \
  "${SCRIPTS_HOME:-$HOME/02_scripts}" \
  "${DOWNLOADS_HOME:-$HOME/04_downloads}"
```

Chỉ chạy `source ~/.bashrc` sau khi đã chép cấu hình vào home ở phần 3.

Mỗi tool có thư mục độc lập theo mẫu `$TOOLS_HOME/<tool>/{bin,lib,src}`.
`.bashrc` chỉ thêm các `bin` riêng này vào `PATH`. Khi build một tool từ source,
tải/unpack source vào `$TOOLS_HOME/<tool>/src` và dùng thư mục tool làm prefix:

```bash
./configure --prefix="$TOOLS_HOME/<tool>"
make
make install
```

Không dùng `sudo`. Nếu một tool cần compiler, header, library hoặc package hệ
thống mà máy không có, dùng module/toolchain được công ty cấp hoặc xin admin
cài dependency đó; không cài lẫn tool mới vào home directory khác.

Vim plugin là ngoại lệ có chủ đích: Vundle lưu plugin dưới `~/.vim/bundle`,
vì đây là dữ liệu cấu hình của Vim, không phải executable/toolchain độc lập.

### Company profile cục bộ

Vault tự nạp `~/.config/personal-vault/company_env.sh` khi file này tồn tại.
Tạo file local từ template sau khi nhận project path và tool setup của công ty:

```bash
mkdir -p "$HOME/.config/personal-vault"
cp 06_templates/company_env.sh.example "$HOME/.config/personal-vault/company_env.sh"
vim "$HOME/.config/personal-vault/company_env.sh"
```

File local này nằm ngoài vault để không commit path nội bộ, token hay thông tin
company. Chỉ source script environment đã được công ty phê duyệt.

## 2. Tool nền cần cài thủ công

Phần Linux/WSL yêu cầu [GNU Bash](https://git.savannah.gnu.org/git/bash.git)
4+ và terminal hỗ trợ UTF-8/256 màu.

Tool cần cài theo thứ tự ưu tiên:

1. [**GNU Screen**](https://git.savannah.gnu.org/git/screen.git) — workflow
   terminal chính; dùng cấu hình `~/.screenrc`.
2. [**Git**](https://github.com/git/git) — cần cho Vundle, plugin Vim và
   source tool.
3. [**Vim**](https://github.com/vim/vim) 8.2+ — cần `+terminal` nếu dùng
   mapping mở terminal trong Vim.
4. [**bash-completion**](https://github.com/scop/bash-completion) — completion
   cho command, Git và tool CLI.
5. [**Universal Ctags**](https://github.com/universal-ctags/ctags) — không dùng
   Exuberant Ctags cũ.
6. [**Go**](https://github.com/golang/go) — cần khi build `fzf` từ source.
7. [**rustup**](https://github.com/rust-lang/rustup),
   [Rust](https://github.com/rust-lang/rust) và
   [Cargo](https://github.com/rust-lang/cargo) — cần khi build `ripgrep` và
   tool Rust khác.
8. [**fzf**](https://github.com/junegunn/fzf) — tìm file và chọn kết quả tương
   tác.
9. [**ripgrep**](https://github.com/BurntSushi/ripgrep) (`rg`) — tìm nội dung,
   dùng bởi `:Rg` trong Vim.
10. [**Python**](https://github.com/python/cpython) 3 — chạy helper script.

Tool bổ sung:

- [eza](https://github.com/eza-community/eza) — không có thì alias tự fallback
  về `ls`.
- [fd](https://github.com/sharkdp/fd),
  [GNU coreutils](https://git.savannah.gnu.org/git/coreutils.git) (`realpath`),
  [findutils](https://git.savannah.gnu.org/git/findutils.git),
  [sed](https://git.savannah.gnu.org/git/sed.git),
  [grep](https://git.savannah.gnu.org/git/grep.git),
  [tar](https://git.savannah.gnu.org/git/tar.git), và
  [gzip](https://git.savannah.gnu.org/git/gzip.git).
- [Verible](https://github.com/chipsalliance/verible) — formatter/linter
  SystemVerilog tùy chọn; không thay thế lint chính thức của dự án.
- [ShellCheck](https://github.com/koalaman/shellcheck) — kiểm tra helper Bash
  trước khi đưa vào workflow hằng ngày.

### Build các tool cốt lõi từ Git

### Bootstrap prerequisite do hệ điều hành hoặc công ty cấp

Trước lần build đầu tiên, cần một Git bootstrap, <code>curl</code>, C compiler,
<code>make</code>, <code>autoconf</code>, <code>automake</code>,
<code>pkg-config</code>, và OpenSSH client. Tùy tool, còn cần development
header cho ncurses, OpenSSL, curl, expat, zlib, libffi và sqlite. Verible cần
Bazel; ShellCheck build từ source cần Stack hoặc Cabal. Các dependency này là
system/module dependency, không tự được vault cài và không cần <code>sudo</code>:
dùng module/toolchain của công ty hoặc nhờ IT cấp.

Vault dùng <code>tree</code> mặc định của hệ điều hành cho <code>tt</code> và
<code>pick_file.sh</code>; không cài tree riêng trong <code>TOOLS_HOME</code>.

Các lệnh dưới đây cài binary vào thư mục riêng của từng tool. Cần có Git để
bootstrap; nếu máy chưa có Git, dùng Git do công ty cấp hoặc tải source archive
chính thức vào `$DOWNLOADS_HOME` trước khi build Git user-local.

#### GNU Screen

```bash
git clone https://git.savannah.gnu.org/git/screen.git "$TOOLS_HOME/screen/src/screen"
cd "$TOOLS_HOME/screen/src/screen"
./autogen.sh
./configure --prefix="$TOOLS_HOME/screen"
make
make install
```

#### Git

```bash
git clone https://github.com/git/git.git "$TOOLS_HOME/git/src/git"
cd "$TOOLS_HOME/git/src/git"
make configure
./configure --prefix="$TOOLS_HOME/git"
make all
make install
```

Git cần các development library như OpenSSL, curl, expat và zlib. Dùng module
hoặc dependency do công ty cung cấp nếu configure báo thiếu chúng.

#### Universal Ctags

```bash
git clone https://github.com/universal-ctags/ctags.git "$TOOLS_HOME/ctags/src/ctags"
cd "$TOOLS_HOME/ctags/src/ctags"
./autogen.sh
./configure --prefix="$TOOLS_HOME/ctags"
make
make install
```

#### Go

Go cần một Go compiler bootstrap tương thích để tự build từ Git. Dùng Go do
công ty cấp/module có sẵn cho lần build đầu, đặt `GOROOT_BOOTSTRAP` trỏ vào
root của nó, rồi clone source chính thức:

```bash
git clone https://github.com/golang/go.git "$TOOLS_HOME/go/src/go"
cd "$TOOLS_HOME/go/src/go/src"
GOROOT_BOOTSTRAP=/path/to/company-go ./make.bash
ln -sf ../src/go/bin/go "$TOOLS_HOME/go/bin/go"
ln -sf ../src/go/bin/gofmt "$TOOLS_HOME/go/bin/gofmt"
```

Hai symlink giữ executable ở `$TOOLS_HOME/go/bin`, còn source tree đồng thời là
`GOROOT` của bản tự build. Nếu công ty không cấp Go bootstrap, dùng Go binary
archive chính thức chỉ để bootstrap hoặc hỏi IT; không có cách build Go đầu tiên
từ source mà không có Go compiler sẵn có.

#### fzf

`fzf` build từ source cần Go compiler. Khi `go` đã có trong `PATH`:

```bash
git clone https://github.com/junegunn/fzf.git "$TOOLS_HOME/fzf/src/fzf"
cd "$TOOLS_HOME/fzf/src/fzf"
make
cp bin/fzf "$TOOLS_HOME/fzf/bin/fzf"
```

#### ripgrep

Sau khi hoàn thành phần Rust/Cargo bên dưới:

```bash
git clone https://github.com/BurntSushi/ripgrep.git "$TOOLS_HOME/ripgrep/src/ripgrep"
cargo install --path "$TOOLS_HOME/ripgrep/src/ripgrep" --root "$TOOLS_HOME/ripgrep"
```

#### Python 3

```bash
git clone https://github.com/python/cpython.git "$TOOLS_HOME/python/src/cpython"
cd "$TOOLS_HOME/python/src/cpython"
./configure --prefix="$TOOLS_HOME/python"
make
make install
```

Python cần OpenSSL, zlib, libffi và sqlite development headers để có đầy đủ
module chuẩn. Nếu không có các header này, dùng Python/toolchain công ty cấp.

#### Verible và ShellCheck

Verible là kiểm tra cục bộ tùy chọn cho SystemVerilog. Sau khi công ty đã cấp
Bazel, có thể build formatter/linter vào thư mục tool riêng:

~~~bash
git clone https://github.com/chipsalliance/verible.git "$TOOLS_HOME/verible/src/verible"
cd "$TOOLS_HOME/verible/src/verible"
bazel build //verilog/tools/formatter:verible-verilog-format \
  //verilog/tools/lint:verible-verilog-lint
cp bazel-bin/verilog/tools/formatter/verible-verilog-format "$TOOLS_HOME/verible/bin/"
cp bazel-bin/verilog/tools/lint/verible-verilog-lint "$TOOLS_HOME/verible/bin/"
~~~

Clone ShellCheck từ repository chính thức vào
<code>$TOOLS_HOME/shellcheck/src/shellcheck</code>. Build theo hướng dẫn
upstream với Stack/Cabal do công ty cấp, rồi đặt executable
<code>shellcheck</code> vào <code>$TOOLS_HOME/shellcheck/bin</code>. Không cần
ShellCheck để chạy vault, nhưng nên có trước khi sửa helper Bash.

### Build Vim từ Git vào `TOOLS_HOME`

Không dùng Vim mặc định của hệ điều hành. Clone và build bản Vim chính thức vào
`$TOOLS_HOME/vim`; `$TOOLS_HOME/vim/bin` đã được đưa lên trước system `PATH` trong
`.bashrc`:

```bash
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
```

`command -v vim` phải trả về `$TOOLS_HOME/vim/bin/vim`. Việc build cần compiler C,
`make`, `pkg-config` và development headers của `ncurses`; dùng toolchain/module
do công ty cấp nếu chúng chưa có. Không dùng `sudo`. Sau khi build xong mới cài
Vundle và plugin Vim ở phần dưới.

### Cài bash-completion không cần quyền root

Cấu hình Bash chỉ nạp bản `bash-completion` đã cài dưới
`$TOOLS_HOME/bash_completion`. Cài từ
repository chính thức vào `~/01_tools` như sau:

```bash
git clone https://github.com/scop/bash-completion.git "$TOOLS_HOME/bash_completion/src/bash-completion"
cd "$TOOLS_HOME/bash_completion/src/bash-completion"
autoreconf -fi
./configure --prefix="$TOOLS_HOME/bash_completion"
make
make install
source ~/.bashrc
```

Lệnh build cần `autoconf`, `automake`, `make` và compiler C đã có sẵn trong
môi trường user hoặc module do công ty cấp. Không dùng `sudo`. Kiểm tra bằng:

```bash
type _init_completion
complete -p git
```

Nếu `type _init_completion` trả về `function`, `bash-completion` đã được nạp.

### Cài Rust, rustup và Cargo không cần quyền root

Rust không phải dependency bắt buộc của vault, nhưng có thể cài hoàn toàn trong
`$TOOLS_HOME/rust` bằng `rustup`. Đảm bảo đã làm phần 1 trước: installer sẽ tạo
`$RUSTUP_HOME` và `$CARGO_HOME`, không ghi vào thư mục hệ thống và không cần
`sudo`.

```bash
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs \
  -o "$TOOLS_HOME/rust/src/rustup-init.sh"
CARGO_HOME="$CARGO_HOME" RUSTUP_HOME="$RUSTUP_HOME" \
  sh "$TOOLS_HOME/rust/src/rustup-init.sh" -y --profile default
```

Lệnh trên chọn stable toolchain. Sau đó mở shell mới, hoặc nạp môi trường hiện
tại:

```bash
hash -r
rustup --version
rustc --version
cargo --version
```

`.bashrc` trong vault đã thêm `$CARGO_HOME/bin` vào `PATH`; không source file
`$CARGO_HOME/env` do `rustup` tạo vì một số bản của file đó mặc định thêm
`~/.cargo/bin`. Cập nhật toolchain user-local bằng `rustup update`. Khi cài
Rust CLI bằng Cargo, luôn chỉ định root để executable đi vào
`$TOOLS_HOME/rust/bin`:

```bash
cargo install --root "$TOOLS_HOME/rust" <ten-crate>
```

Nếu một crate cần C compiler/linker, hãy dùng compiler đã có sẵn hoặc
module/toolchain do công ty cấp; `rustup` không thay thế system dependency đó.

### Ghi lại version đã kiểm chứng

Sau khi setup chạy ổn, điền tag/release hoặc Git commit thực tế vào
<code>06_templates/tool_versions.md</code>. Không clone ở HEAD một lần nữa nếu
cần tái lập chính xác laptop hoặc debug khác biệt giữa hai máy.

## 3. Chép cấu hình vào home directory

Sao lưu dotfile hiện có trước khi chép thủ công:

| File/thư mục trong vault | Đích cài đặt |
| --- | --- |
| `01_bash/.bashrc` | `~/.bashrc` |
| `01_bash/.bash_profile` | `~/.bash_profile` |
| `01_bash/.inputrc` | `~/.inputrc` |
| `03_vim/.vimrc` | `~/.vimrc` |
| `03_vim/.vim/` | `~/.vim/` |
| `02_dotfiles/.ctags` | `~/.ctags` |
| `02_dotfiles/.gitconfig` | `~/.gitconfig` |
| `02_dotfiles/.screenrc` | `~/.screenrc` |

Tại root của vault, chép thủ công từng nhóm sau khi đã backup dotfile cũ:

```bash
cp 01_bash/.bashrc 01_bash/.bash_profile 01_bash/.inputrc "$HOME/"
cp 03_vim/.vimrc "$HOME/"
cp -a 03_vim/.vim "$HOME/"
cp 02_dotfiles/.ctags 02_dotfiles/.gitconfig 02_dotfiles/.screenrc "$HOME/"
source "$HOME/.bashrc"

mkdir -p "$SCRIPTS_HOME"
cp -a 04_scripts/. "$SCRIPTS_HOME/"
```

Lệnh trên là thao tác copy thủ công, không phải installer. `cp -a` giữ quyền
thực thi của helper shell script. Mở shell mới hoặc chạy `source ~/.bashrc` sau
khi chép xong.

`~/.bashrc` chỉ giữ biến môi trường, `PATH`, history, function và alias.
`~/.inputrc` là nơi duy nhất giữ Readline completion và key binding; không
thêm lại các lệnh `bind` tương đương vào `.bashrc`.

Vim plugin được quản lý bởi Vundle. Chỉ sau khi `.vimrc` đã ở `~/.vimrc`, cài
Vundle rồi chạy `:PluginInstall`:

```bash
git clone https://github.com/VundleVim/Vundle.vim.git ~/.vim/bundle/Vundle.vim
vim +PluginInstall +qall
```

Danh sách plugin không khóa phiên bản. Máy mới có thể cài upstream version khác
máy cũ; nếu cần tái lập chính xác, hãy ghi lại commit plugin đang hoạt động
trước khi nâng cấp. Sau đó mở Vim và dùng `:scriptnames` để xác nhận `.vimrc`
cùng các plugin mong muốn đã được nạp.

Nếu không muốn dùng helper `openVim` hay binding `Ctrl-F`, có thể bỏ qua bước
chép `04_scripts/`; khi đó không gọi các shortcut đó.

## 4. Giá trị phải chỉnh theo máy/dự án

Chỉnh các home cá nhân ở đầu `.bashrc`:

- `PROJECTS_HOME`, `SCRIPTS_HOME` và `TOOLS_HOME`
- `CARGO_HOME`, `RUSTUP_HOME`, `GOPATH` chỉ khi bạn đặt toolchain ở vị trí khác

Đặt path dự án/công ty như `SQ_WORK_HOME`, `AVP_HOME`, `ISS_HOME`, `ACS_HOME`,
`MSC_COVERAGE_HOME`, `AEM_*` và các relative CPU path trong
`~/.config/personal-vault/company_env.sh`, không đặt vào vault. Template ở
`06_templates/company_env.sh.example` liệt kê các giá trị đã được các function
giữ lại tham chiếu.

Nhiều function phía sau trong `.bashrc` giữ lại tên/path của môi trường nội bộ
cũ. Chúng không tự chạy lúc mở shell, nhưng sẽ không hoạt động nếu chưa có
project checkout và tool tương ứng. Các lệnh dùng `vl`, `p4`, `bsub` hoặc
`$PROJECTS_HOME/01scripts/...` cần được điều chỉnh hoặc không dùng.

Path tool, <code>PATH</code> và <code>company_env.sh</code> được nạp trước
interactive-shell guard. Vì vậy login/batch shell có source <code>.bashrc</code>
cũng nhận môi trường này. Giữ script company source từ template an toàn cho
non-interactive shell; các lệnh UI chỉ dành cho interactive shell phải được
guard trong file local đó.

Function `openVim` gọi `$SCRIPTS_HOME/vim_open.sh`. Binding `Ctrl-F` trong
`.inputrc` source `$SCRIPTS_HOME/pick_file.sh`; cả hai file phải nằm
trong scripts directory đã chọn.

## 5. Hỗ trợ SoC DV từ Vim

`.vimrc` nhận `.sv`, `.svh`, `.v` và một số file backup là
`verilog_systemverilog`. Cấu hình có navigation SystemVerilog, snippet
`begin/end`, `case`, tên UVM thường dùng và ctags integration. `.ctags` định
nghĩa tag cho module, interface, package, class, task, function, typedef và
macro SystemVerilog.

Đây là tiện ích phía editor. Nó không thay thế file list compile, lệnh
simulator, chọn UVM test, waveform database, coverage merge hay regression
scheduler của dự án.

Kiểm tra cơ bản sau khi cài thủ công:

```bash
command -v screen git vim fzf rg ctags python3
screen --version
vim --version
ctags --version
fzf --version
rg --version
bash -n ~/.bashrc
```

Trong Vim, mở một file `.sv`/`.svh`, kiểm tra `:set filetype?`, thử `:Tags`,
và xác nhận ctags là Universal Ctags. Sau đó chạy smoke test chính thức của dự
án để kiểm chứng simulator, license và môi trường.

Không cần project nội bộ để test nhanh editor/ctags/linter. Dùng sample ở
<code>06_templates/01_sv_smoke/sv_smoke.sv</code>:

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

### Pre-linter theo lowRISC

<code>04_scripts/sv_lint.py</code> áp dụng các rule có thể kiểm tra ổn định từ
[lowRISC Verilog Coding Style](https://github.com/lowRISC/style-guides/blob/master/VerilogCodingStyle.md):
ASCII và LF, newline cuối file, tối đa 100 ký tự, không tab/trailing whitespace,
indent bội số của hai, directive nhánh ở cột đầu, macro ALL_CAPS, khoảng trắng
sau comma/control keyword, không <code>.*</code>, và cảnh báo các construct
<code>always @</code>, <code>casex</code>, <code>reg</code>, wildcard import,
<code>end</code>/<code>else</code> tách dòng và tên module không khớp file.

~~~bash
python3 "$SCRIPTS_HOME/sv_lint.py" path/to/rtl
python3 "$SCRIPTS_HOME/sv_lint.py" --fail-on warning path/to/file.sv
python3 "$SCRIPTS_HOME/sv_lint.py" --format json path/to/rtl
~~~

Mặc định chỉ error làm lệnh trả exit code 1; <code>--fail-on warning</code>
phù hợp cho CI nghiêm hơn. Với ngoại lệ bắt buộc, đặt comment giải thích ngay
trên hoặc cùng dòng vi phạm:

~~~systemverilog
import local_pkg::*; // lowrisc-lint: waive=SVL018 package is IP-local
~~~

Đây là text/regex pre-linter, không hiểu đầy đủ preprocessor, type, width hay
ngữ nghĩa SystemVerilog. Verible và linter/simulator chính thức của dự án vẫn
là kết quả có thẩm quyền.

Mở <code>sv_smoke.sv</code> trong Vim, thử <code>:Tags</code>, và xác nhận tag
cho macro, package, class, function, task, interface và module xuất hiện.

## 6. Windows Terminal và PowerShell

`05_terminal/terminal_settings.json` dành cho Windows Terminal. Hãy backup rồi
merge profile/scheme cần thiết, không ghi đè toàn bộ settings. Default-profile
GUID, profile WSL `AlmaLinux-10` và keybinding trong file là của máy cũ.
Cài `ComicShannsMono Nerd Font` hoặc đổi sang font sẵn có để tránh mất glyph.

`05_terminal/window_profile.ps1` không chứa host cũ. Trước khi thêm vào
PowerShell `$PROFILE`, đặt biến <code>$remoteServer</code> thành
<code>user@host</code> và thay <code>$remoteHome</code> nếu cần. Alias là
<code>copyfromserver</code>, <code>copytoserver</code> và
<code>connectserver</code>, không dùng underscore.

### SumatraPDF

Cài [SumatraPDF](https://www.sumatrapdfreader.org/) thủ công trên Windows, mở
ứng dụng một lần, rồi vào **Settings → Advanced Options**. SumatraPDF sẽ mở
đúng file settings mà phiên bản cài trên máy đang dùng; backup file đó trước
khi thay thế hoặc merge nội dung từ `05_terminal/SumatraPDF-settings.txt`, sau đó
khởi động lại SumatraPDF. Với bản portable, file settings thường nằm cạnh file
`SumatraPDF.exe`.

`SumatraPDF-settings.txt` trong vault đã được làm sạch: không chứa
`FileStates` hay `SessionData`, nên không mang document history/path cũ. Vẫn
merge có chọn lọc các phần giao diện, zoom và shortcut thay vì ghi đè file do
phiên bản SumatraPDF mới tạo.

## 7. Lưu ý an toàn và helper

- Rà soát `02_dotfiles/.gitconfig`: file có identity cá nhân và alias
  `git reset-hard`, gọi `git reset --hard`.
- `04_scripts/vim_open.sh` cần Vim hỗ trợ client/server để remote-open, hoặc
  Neovim terminal/TAPI tương thích.
- `04_scripts/pick_file.sh` cần `fzf`, `eza`, `tree`, `openVim` và biến workspace
  như `MAIN`, `is_git`.
- `04_scripts/split_sv_classes.py` ghi file theo tên class. Dùng
  `-o` với output directory mới để tránh ghi đè source; đây là helper dựa trên
  text/regex, không phải SystemVerilog parser đầy đủ.
- `.screenrc` là cấu hình cho GNU Screen, terminal multiplexer duy nhất của
  vault.
- `04_scripts/sv_lint.py` là linter text/regex theo
  [lowRISC Verilog Coding Style](https://github.com/lowRISC/style-guides/blob/master/VerilogCodingStyle.md).
  Nó kiểm tra ASCII/LF, 100 ký tự, tab, trailing whitespace, indent, macro,
  vài construct rủi ro và port connection. Dùng Verible/project lint để phân
  tích ngữ nghĩa đầy đủ.
- `06_templates/soc_uvm_bound_example.drawio` và
  `06_templates/soc_uvm_color_palette.drawio` là source Draw.io; giữ chúng cùng
  diagram renderer phù hợp nếu dùng làm reference.
- Root `README.md` chỉ là landing page cho Git hosting; nội dung đầy đủ nằm ở
  `README_vie.md` và `README_eng.md`.

## 8. Checklist nhận môi trường công ty mới

Thực hiện theo thứ tự sau sau khi phần tooling cá nhân ở trên đã hoạt động:

1. Hoàn tất account công ty, MFA/SSO, VPN và quyền truy cập host/build farm theo
   hướng dẫn chính thức. Không lưu password, token, private key hay file license
   vào vault.
2. Lấy hướng dẫn setup đã được dự án phê duyệt, rồi source nó từ
   `company_env.sh`. Nó phải cung cấp module/tool environment, simulator,
   license và scheduler mà dự án chọn.
3. Thiết lập Git identity công ty và cơ chế xác thực do công ty yêu cầu; kiểm tra
   bằng cách clone một repository không nhạy cảm mà bạn được cấp quyền. Với
   Perforce, chỉ dùng `P4PORT`, `P4USER`, ticket/login flow do công ty cung cấp.
4. Clone workspace đúng branch/release, đồng bộ submodule/dependency nếu flow
   yêu cầu, và đọc README/flow của dự án trước khi dùng các function DV cũ.
5. Xác nhận command thật sự có mặt trong shell hiện tại, ví dụ `vl`, `p4`,
   `bsub`, simulator và debug tool nếu dự án dùng chúng. Việc một function có
   tên trong `.bashrc` không chứng minh tool hay quyền truy cập đã tồn tại.
6. Chạy compile hoặc smoke test nhỏ nhất do dự án chỉ định, sau đó một regression
   nhỏ. Xác nhận log, waveform, coverage và job scheduler theo đúng policy của
   team trước khi chạy job lớn.
7. Xác nhận yêu cầu Git LFS, SSH config, proxy/certificate và policy credential
   của công ty trước khi clone project lớn. Không copy private key hoặc token
   từ laptop cũ vào vault.
8. Chạy kiểm tra cục bộ: Bash syntax, ShellCheck nếu đã cài, cùng sample
   <code>sv_smoke.sv</code>/ctags/lowRISC linter/Verible. Ghi version đã kiểm
   chứng vào <code>06_templates/tool_versions.md</code>.
9. Chỉ copy phần PowerShell remote profile sau khi điền host mới; kiểm tra
   <code>copyfromserver</code>, <code>copytoserver</code> và
   <code>connectserver</code> với host được cấp quyền.

Chỉ các bước 1–9 cùng thành công mới có nghĩa máy đã sẵn sàng cho SoC DV; vault
chỉ hoàn tất phần cấu hình/tooling cá nhân.

## 9. Giới hạn hiện tại

Vault hiện không có `check_install.sh`, installer tự động hay Neovim
`init.vim`. Cách dùng được hỗ trợ là cài tool và chép cấu hình thủ công như
trên; phần project/EDA phải theo flow chính thức của dự án.
