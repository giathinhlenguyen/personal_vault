# SoC DV Handbook Index

Các handbook này biến workflow SoC DV thành checklist và template có thể tái sử
dụng. Điền thông tin dự án vào bản copy nằm ngoài vault hoặc trong repository
của dự án; không đưa path nội bộ, license, token, RTL hay testbench công ty vào
đây.

1. [SoC testplan](01_soc_testplan.md)
2. [HW/SW co-verification](02_hw_sw_cove.md)
3. [UVM SoC integration](03_uvm_soc.md)
4. [Address map và connectivity](04_connectivity.md)
5. [Multi-core và cache](05_multicore_cache.md)
6. [Clock, reset và power](06_clock_reset_power.md)
7. [Stimulus và negative testing](07_stimulus_negative.md)
8. [Coverage, debug và closure](08_coverage_debug_closure.md)
9. [Emulation, FPGA và performance](09_platform.md)
10. [DV runbook hằng ngày](10_dv_runbook.md)
11. [Quality gates](11_quality_gates.md)

Kiến trúc UVM bound proxy/SVA tham khảo nằm ở
[06_templates](../06_templates/soc_uvm_bound_example.drawio). Nội dung được
đối chiếu từ
[ChipVerify SoC Verification Tutorial](https://chipverify.com/soc-verification/soc-verification-tutorial).

Asset code trung tính:

- [SVA bound template](../06_templates/02_sva_bind)
- [UVM config và scoreboard skeleton](../06_templates/03_uvm_soc)
- [Regression summary tool](../04_scripts/regr_summary.py)
- [EditorConfig baseline](../.editorconfig)
