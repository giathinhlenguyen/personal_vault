# Personal Vault

## 1. Termial Alias

  copy file window_profile.ps1 và đặt nó vào termial của window thông qua

  ``` powershell
  code $PROFILE
  ```

## 2. Termial configuration

  File này chứa toàn bộ config của Window Terminal, bao gồm cả màu custom
  Copy terminal_settings.json to Terminal's settings.json

## 3. Checklist cài đặt cấu hình cá nhân trên máy Linux sạch

Tài liệu này được tạo từ lần quét các cấu hình trong thư mục này ngày 2026-12-10. Mục tiêu là dùng **Bash + Vim**, với cấu hình chính là `.bashrc` và `.vimrc`.

> Lưu ý: các file bắt đầu bằng `.` là file ẩn. Khi chép vào thư mục home, dùng `ls -la` để kiểm tra.

## 1. Yêu cầu cơ bản

- [ ] Linux có Bash 4+ và terminal hỗ trợ UTF-8/256 màu.
- [ ] Cài Vim (khuyến nghị Vim 8.2+; cần hỗ trợ `+terminal` nếu dùng các phím mở terminal trong Vim).
- [ ] Cài Git, vì plugin `vim-fugitive` và Vundle dùng Git.
- [ ] Cài **Universal Ctags** (`ctags`), không dùng Exuberant Ctags cũ. Nó được `auto-ctags`, Taglist và FZF dùng để tạo/tra cứu tags.
- [ ] Cài `fzf` và `ripgrep` (`rg`) để tìm file/nội dung bằng fzf. Cấu hình có map `<Leader>/` gọi lệnh `:Rg`.
- [ ] Cài `tree` nếu dùng biến `SCREEN_TREE_PANE=1`.
- [ ] Cài `eza` nếu muốn các alias `ls`, `la`, `lt`, `lx` có icon và màu; nếu không có, `ll` tự dùng `ls -la` và các alias còn lại dùng lệnh `ls` chuẩn.

Không dùng quyền quản trị: cài các dependency bằng toolchain/user environment đã được cấp, hoặc build chúng dưới `USER_TOOLS_DIR`. Script kiểm tra không gọi package manager và không tự nâng quyền.

Ví dụ build Vim và Screen user-local:

```bash
./check_install.sh --build-vim-screen
```

Lệnh build cần `git`, compiler C, `make`, `autoreconf` và ncurses headers đã có sẵn trong môi trường người dùng. Nếu thiếu, script chỉ báo lỗi và hướng dẫn cài user-local.

`screen` là tùy chọn: nó chỉ cần thiết khi bạn muốn dùng `.screenrc`.

## 2. Sao chép cấu hình

- [ ] Sao chép `.bashrc`, `.bash_profile`, `.vimrc`, `.screenrc`, `.gitconfig`, `.ctags`, `.inputrc` và toàn bộ thư mục `.vim/` vào `$HOME` của máy mới. Thư mục này chỉ chứa cấu hình tự viết; không kèm plugin đã cài.
- [ ] Cấu hình này đã loại bỏ lịch sử và trạng thái cá nhân; Bash/Vim sẽ tự tạo lại chúng khi dùng.
- [ ] Mở terminal mới hoặc chạy `source ~/.bashrc`.
- [ ] Kiểm tra Vim: `vim +'echo v:version' +q` và sau đó mở `vim`; chạy `:scriptnames` để xác nhận `.vimrc` được nạp.

Plugin không được kèm theo trong bản cấu hình. Cài chúng bằng Vundle theo phần 4 sau khi đã chép file.

Các file bổ sung được nạp tự động bởi công cụ tương ứng: `.screenrc` (GNU Screen), `.gitconfig` (Git), `.ctags` (Universal Ctags) và `.inputrc` (Bash/Readline).

## 3. Thiết lập đường dẫn dự án và tool (tùy chọn)

`.bashrc` không còn đường dẫn của máy cũ. Tất cả vị trí có thể thay đổi đã được gom ở đầu file.

`.bashrc` là nguồn duy nhất quản lý biến môi trường. Vim chỉ đọc các biến đã được Bash export (`PROJECTS_ROOT`, `PROJECT_SCRIPTS_DIR`, `AVP_ROOT`), không đặt giá trị mặc định riêng.

### `.bashrc`

- [ ] Đổi `PROJECTS_ROOT` nếu project không nằm ở `~/projects`.
- [ ] Đổi `PROJECT_SCRIPTS_DIR` nếu scripts không nằm ở `$PROJECTS_ROOT/scripts`.
- [ ] Đặt `AVP_ROOT` chỉ khi dùng các lệnh navigation AVP trong Vim.
- [ ] Đổi `USER_TOOLS_DIR` nếu tool tự cài không nằm ở `~/tools`; các tool cài bằng package manager không cần thêm `PATH`.
- [ ] Các shortcut project cũ cũng dùng các biến này: `SQ_WORK_ROOT`, `ARMVIP_WORK_ROOT`, `ACS_ROOT`, `ISS_ROOT`, `MSC_COVERAGE_DIR` và các biến `AEM_*`.
- [ ] Các lệnh dùng `vl`, `p4`, `bsub` hoặc tool nội bộ chỉ hoạt động khi các tool đó đã được cài/cấu hình; chúng không chạy lúc Bash khởi động.
- [ ] Hai hàm `path_prepend` và `path_append` chỉ thêm thư mục tồn tại và không thêm trùng lặp.

Các alias và hàm từ `~/.aliases.bash` đã được gộp trực tiếp vào `.bashrc`; không cần mang hay nạp file `.aliases.bash` riêng. Alias `rm` đã được đổi thành `rm -I` để tránh xóa hàng loạt ngoài ý muốn.

## 4. Cài/plugin Vim đang dùng

`.vimrc` sử dụng Vundle và khai báo 22 plugin. Cần có Git và Internet để cài plugin trên máy mới:

```bash
git clone https://github.com/VundleVim/Vundle.vim.git ~/.vim/bundle/Vundle.vim
vim +PluginInstall +qall
```

Sau đó mở Vim một lần để kiểm tra. Nếu fzf chưa có binary, chạy `:call fzf#install()` trong Vim hoặc cài gói `fzf` của hệ điều hành.

- [ ] Vundle.vim — quản lý plugin.
- [ ] fzf + fzf.vim — tìm file/text; yêu cầu binary `fzf`; `:Rg` cần `rg`.
- [ ] auto-ctags.vim + taglist — tạo và hiển thị tags; yêu cầu Universal Ctags.
- [ ] vim-fugitive — lệnh Git trong Vim; yêu cầu `git`.
- [ ] NERDTree, lightline, auto-pairs, vim-easy-align, vim-bookmarks, unite.vim, FastFold — tính năng giao diện/chỉnh sửa; không có dependency hệ thống bắt buộc.
- [ ] Solarized, rainbow, indentLine — màu sắc và thụt lề; cần terminal UTF-8/256 màu để hiển thị tốt.
- [ ] arm-syntax-vim, python-syntax, vim-cpp-enhanced-highlight, verilog_systemverilog.vim, vim-markdown, hl_matchit — hỗ trợ cú pháp; không cần tool ngoài.

## 5. Kiểm tra sau cài đặt

- [ ] Chạy `./check_install.sh` để kiểm tra tool, Vundle, file cấu hình và path; output được ghi vào `install_check.log`.
- [ ] Dùng `./check_install.sh --non-interactive` trong CI hoặc khi chỉ muốn báo cáo, không hỏi/sửa path.
- [ ] Để clean-build Vim và GNU Screen từ GitHub vào `USER_TOOLS_DIR`, chạy `./check_install.sh --build-vim-screen`; script hỏi thư mục cài tool trước khi build.
- [ ] Chạy `command -v vim git fzf rg ctags tree` và xác nhận các tool bắt buộc có đường dẫn.
- [ ] Chạy `ctags --version`; kết quả nên ghi **Universal Ctags**.
- [ ] Mở Vim rồi chạy `:PluginList`; không được có lỗi tải plugin.
- [ ] Trong Vim, chạy `:Files` để kiểm tra fzf và `:Rg tu_khoa` để kiểm tra ripgrep.
- [ ] Mở một project nhỏ, chạy `ctags -R`, rồi kiểm tra `:TlistToggle`/`:Tags`.
- [ ] Chạy `:checkhealth` nếu dùng Neovim (không phải lệnh Vim thường).

## 6. Các phần cấu hình không nên dùng làm entry point

- `.vim/init.vim` là cấu hình thay thế/đang tái cấu trúc, **không** được `.vimrc` nạp. Nó gọi `source ~/.vim/config/commands.vim`, nhưng file này hiện không tồn tại; không dùng file này làm `init.vim` của Neovim trước khi bổ sung file còn thiếu.
- `.bash_profile` chỉ là shim bắt buộc cho login shell để gọi `.bashrc`; không chứa cấu hình người dùng độc lập.

## 7. Khuyến nghị để bản cấu hình thật sự portable

- [ ] Đưa cấu hình vào Git, nhưng thêm lịch sử/trạng thái vào `.gitignore`.
- [ ] Chỉ thêm đường dẫn mới qua nhóm `Projects` hoặc `Tools` ở đầu `.bashrc`; Vim sẽ tự dùng các biến môi trường đó.
- [ ] Không thêm `LD_LIBRARY_PATH` toàn cục trừ khi một tool cụ thể thật sự yêu cầu.
- [ ] Nếu muốn dùng Neovim, tạo `~/.config/nvim/init.vim` rõ ràng thay vì dùng trực tiếp `.vim/init.vim` chưa hoàn thiện.
