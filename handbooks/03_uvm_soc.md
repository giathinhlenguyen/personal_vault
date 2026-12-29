# UVM SoC Integration

Mục tiêu là tái sử dụng block UVC nhưng vẫn kiểm tra end-to-end ở SoC.

| Thành phần | Câu hỏi cần trả lời |
| --- | --- |
| Agent / VIP | Active hay passive? Ai sở hữu clock/reset và virtual interface? |
| Config | Config object nào được set qua config_db, ở scope nào? |
| RAL | Frontdoor/backdoor, adapter, predictor và reset value đã thống nhất chưa? |
| Scoreboard | Input, output, ordering, latency và reference model là gì? |
| Analysis | Transaction nào cần fan-out tới coverage, checker và scoreboard? |
| SVA bind | Assertion gắn vào DUT qua proxy nào, sample clock/reset nào? |

Checklist:

- [ ] Không tạo second driver cho interface đã do subsystem khác điều khiển.
- [ ] Agent passive vẫn thu transaction cho end-to-end coverage.
- [ ] Register prediction, mirror value và reset behavior được kiểm tra.
- [ ] Scoreboard có policy rõ cho out-of-order, drop, retry và timeout.
- [ ] Bound proxy/SVA không tạo direct UVM-to-DUT dependency ngoài ý muốn.
- [ ] Factory override và config path được log khi test bắt đầu.

Template khởi đầu: [soc_agent_cfg.svh](../06_templates/03_uvm_soc/soc_agent_cfg.svh)
và [soc_scoreboard.svh](../06_templates/03_uvm_soc/soc_scoreboard.svh). Chúng
không thay thế transaction, interface, RAL adapter hay reference model thực tế
của dự án.
