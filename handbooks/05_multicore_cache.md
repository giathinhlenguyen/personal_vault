# Multi-Core, Cache và Lockstep

| Chủ đề | Scenario tối thiểu |
| --- | --- |
| Boot | Từng core boot, hold/release và reset độc lập |
| Coherency | Read-share, write-invalidate, eviction, snoop và ordering |
| Synchronization | Atomic, lock, barrier, interrupt/IPI |
| Cache | Hit/miss, refill, writeback, flush/invalidate, error injection |
| Lockstep | So sánh architectural state, instruction stream và exception |

Checklist:

- [ ] Test ít nhất hai core truy cập cùng cache line với thứ tự thay đổi.
- [ ] Reproduce mismatch bằng software commit, ELF, seed, core mask và ISS mode.
- [ ] Coverage cross core-id, access type, cache state, coherency response và reset.
- [ ] Timeout/heartbeat phân biệt deadlock, livelock và slow simulation.
- [ ] Mọi waiver lockstep/coherency có symptom, root cause, owner và expiry.
