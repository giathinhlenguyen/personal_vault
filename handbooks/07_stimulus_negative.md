# Stimulus, Assertions và Negative Testing

| Feature | Nominal | Boundary | Random constraint | Error injection | Assertion | Coverage |
| --- | --- | --- | --- | --- | --- | --- |
|  |  |  |  |  |  |  |

Checklist:

- [ ] Constraint có knob rõ ràng, seed được log và không over-constrain.
- [ ] Directed test khóa behavior quan trọng trước khi mở constrained random.
- [ ] Inject parity/ECC/protocol/address/timeout error chỉ qua hook được phê duyệt.
- [ ] Negative test kiểm tra recovery, error response, interrupt và không corrupt state.
- [ ] Assertion có clock, disable condition, severity và action rõ ràng.
- [ ] Cover property/covergroup chứng minh scenario đã thật sự xảy ra, không chỉ test pass.

SVA template generic nằm tại [02_sva_bind](../06_templates/02_sva_bind). Trước
khi dùng, thay response latency, reset semantics và signal path bằng contract
của protocol thực tế.
