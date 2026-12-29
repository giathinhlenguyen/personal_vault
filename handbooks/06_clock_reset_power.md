# Clock, Reset và Power-Aware Verification

| Domain | Clock / reset | Power state | Retention / isolation | Entry condition | Exit condition | Checker |
| --- | --- | --- | --- | --- | --- | --- |
|  |  | on/off/retention |  |  |  |  |

Checklist:

- [ ] Reset assertion/deassertion được test ở từng clock domain và random phase.
- [ ] POR, warm reset, subsystem reset và reset during transaction có expected state.
- [ ] CDC/RDC tool report được review; waiver có owner và justification.
- [ ] UPF power state, isolation, retention, level shifter và power sequence được test.
- [ ] Power-off access, wake-up interrupt và restoration state có assertion/coverage.
- [ ] Không dùng generic template thay cho UPF, library và signoff flow chính thức của dự án.
