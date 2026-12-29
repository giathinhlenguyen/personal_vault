# DV Runbook Hằng Ngày

Khi bắt đầu một failure hoặc job quan trọng, ghi tối thiểu:

| Field | Giá trị |
| --- | --- |
| Project, branch và RTL commit |  |
| Software / testbench / VIP commit |  |
| Test, seed, configuration và plusargs |  |
| Simulator, version và license environment |  |
| Run directory, first error, log, wave và coverage DB |  |
| Host/scheduler job ID và elapsed time |  |
| Expected vs actual behavior |  |

Quy trình:

1. Reproduce một lần với exact command và artifact.
2. Tìm first error hoặc first mismatch, không bắt đầu từ symptom cuối.
3. Giảm testcase/seed khi có thể; bảo toàn commit và configuration.
4. Phân loại DUT, TB, VIP, software hay infrastructure.
5. Tạo bug hoặc waiver có owner, impact, evidence và next action.
