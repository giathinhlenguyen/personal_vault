# Address Map, Connectivity, DMA và Interrupt

Tạo một matrix cho từng initiator-to-target path trước khi viết test.

| Initiator | Address range | Target | Access type | Expected response | Protection / privilege | Coverage |
| --- | --- | --- | --- | --- | --- | --- |
| CPU / DMA / debug |  | peripheral / memory | R/W/atomic | OK / error | secure / non-secure |  |

Checklist:

- [ ] Base, size, alignment, hole và alias address được kiểm tra.
- [ ] Decode overlap và unmapped access trả về response mong đợi.
- [ ] Mỗi interconnect path có backpressure, error và reset test.
- [ ] DMA kiểm tra descriptor, burst boundary, memory protection và interrupt.
- [ ] Interrupt kiểm tra source, masking, priority, routing, clear/EOI và retrigger.
- [ ] End-to-end scoreboard quan sát được request, response và side effect.
