# SoC Testplan và Traceability

Mỗi feature cần một dòng traceability, không chỉ một danh sách test.

| Requirement / feature | Risk | Stimulus / test | Checker / SVA | Functional coverage | Code coverage | Owner | Status |
| --- | --- | --- | --- | --- | --- | --- | --- |
|  | Low / Med / High | directed / random / SW | scoreboard / assertion | coverpoint / cross | line / toggle / FSM |  | planned |

Checklist:

- [ ] Requirement, address map, reset/power behavior và security impact đã đọc.
- [ ] Xác định observable outcome, reference model và assertion cần có.
- [ ] Có test nominal, boundary, illegal/error và reset-interrupt scenario.
- [ ] Coverage bin liên kết ngược tới requirement; exclusions có lý do và owner.
- [ ] Mỗi item có trạng thái: planned, running, blocked, waived hoặc closed.
- [ ] Signoff review ghi simulator/configuration và commit đã dùng.
