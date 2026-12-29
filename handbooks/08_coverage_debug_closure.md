# Coverage, Debug và Regression Closure

| Failure / coverage hole | Test / seed | RTL + SW commit | Reproduce command | Log / wave / VDB | Owner | Disposition |
| --- | --- | --- | --- | --- | --- | --- |
|  |  |  |  |  |  | fix / waive / duplicate |

Checklist:

- [ ] Regression summary giữ test, seed, elapsed time, host class và first error.
- [ ] Failure được phân loại: DUT, TB, VIP, software, infrastructure hoặc flaky.
- [ ] Debug bắt đầu từ first divergence và transaction trace, không chỉ cuối log.
- [ ] Functional, code, assertion và cross coverage được review cùng nhau.
- [ ] Coverage exclusion có requirement link, rationale, reviewer và expiry.
- [ ] Closure snapshot ghi commit, tool version, testlist/configuration và date.

[regr_summary.py](../04_scripts/regr_summary.py) nhận CSV hoặc JSON chuẩn hóa,
không parse log nội bộ. Mỗi record cần `test` và `status`;
có thể thêm `seed`, `runtime_s`, `config`,
`commit`, `log`, `wave`, `job_id`.

~~~bash
python3 04_scripts/regr_summary.py results.json
python3 04_scripts/regr_summary.py --format json results.csv
~~~
