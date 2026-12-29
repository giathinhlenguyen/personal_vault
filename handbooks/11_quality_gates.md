# Quality Gates và Waiver Policy

Pre-commit hoặc CI cục bộ nên chạy các check không cần simulator:

~~~bash
bash -n 01_bash/.bashrc 04_scripts/*.sh
python3 04_scripts/sv_lint.py --fail-on warning path/to/rtl
shellcheck 01_bash/.bashrc 04_scripts/*.sh
verible-verilog-lint path/to/rtl
~~~

Checklist:

- [ ] [.editorconfig](../.editorconfig) được team chấp nhận trước khi áp dụng
  vào source đã tồn tại.
- [ ] Formatter/linter version được ghi trong <code>06_templates/tool_versions.md</code>.
- [ ] Không tự reformat code công ty nếu team chưa phê duyệt formatter/config.
- [ ] Waiver có rule ID, lý do, issue link, owner và ngày hết hạn.
- [ ] Warning mới không được chấp nhận chỉ vì baseline cũ đang có warning.
- [ ] CI của dự án luôn là kết quả có thẩm quyền; local check chỉ phản hồi sớm.
