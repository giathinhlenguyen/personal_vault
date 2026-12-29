# HW/SW Co-Verification

SoC test không chỉ là UVM sequence: C/assembly có thể boot CPU và điều khiển
peripheral. Lưu runbook cho từng smoke test.

| Item | Giá trị cần ghi |
| --- | --- |
| Software commit và toolchain version |  |
| Target CPU/core, memory map và boot address |  |
| Linker script / ELF / image load method |  |
| Simulator command, test, seed và plusargs |  |
| Pass signature, UART log và exit mechanism |  |
| ISS/lockstep mode nếu có |  |

Checklist:

- [ ] C test build ra ELF đúng architecture/ABI.
- [ ] ELF, data và stack được đặt vào memory region đúng.
- [ ] Reset, boot vector và firmware load được quan sát trong waveform.
- [ ] Pass/fail do software báo về testbench một cách xác định.
- [ ] Timeout, watchdog, exception và interrupt path có test âm.
- [ ] Reproduce được bằng cùng ELF, seed, RTL commit và simulator version.
