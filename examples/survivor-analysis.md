# Surviving mutants: analysis

Report: reports/mutation/mutation.json (2026-12-16, 20:27) · 5 survived, 0 without coverage, of 217
Result: 0 killable by a test, 1 by a code change, 4 equivalent (Stryker comment), 0 unclear

| # | Mutant | Status | Mutator | Location | Tests | Killable | Solution | Hint |
|---|---|---|---|---|---|---|---|---|
| 1 | 3045e4c0385f | Survived | EqualityOperator.GreaterThanBoundary | ZCL_STMT_IF=>MAX, zcl_stmt_if.clas.abap:10 | ltc_stmt_if->max_first (+2) | no, equivalent | Stryker comment | For iv_a = iv_b both branches return the same value |
| 2 | a22e6735dc32 | Survived | EqualityOperator.GreaterThanBoundary | ZCL_STMT_LOOP=>SUM_POSITIVE, zcl_stmt_loop.clas.abap:12 | ltc_stmt_loop->sum_skips_non_positive (+1) | no, equivalent | Stryker comment | Adding 0 does not change the sum |
| 3 | 2303bcd31426 | Survived | EqualityOperator.LessThanBoundary | ZCL_STMT_MODIFY=>CLEAR_NEGATIVE, zcl_stmt_modify.clas.abap:26 | ltc_stmt_modify->negatives_cleared | no, equivalent | Stryker comment | Setting quantity 0 to 0 changes nothing |
| 4 | d331b2287f2d | Survived | AbapNumericLiteral.ZeroToOne | ZCL_STMT_MODIFY=>CLEAR_NEGATIVE, zcl_stmt_modify.clas.abap:26 | ltc_stmt_modify->negatives_cleared | no, equivalent | Stryker comment | quantity is TYPE i: `< 1` is the same as `<= 0`, see 3 |
| 5 | 50e4f751a915 | Survived | StringLiteral.FilledStringToEmpty | ZCL_STMT_REPLACE=>COUNT_REPLACED, zcl_stmt_replace.clas.abap:23 | ltc_stmt_replace->replacement_count | no, equivalent | Code | Replaced text is never read; FIND … MATCH COUNT instead of REPLACE |

## Details

### 1. 3045e4c0385f – EqualityOperator.GreaterThanBoundary in ZCL_STMT_IF=>MAX
- Change: `IF iv_a > iv_b.` → `IF iv_a >= iv_b.` (zcl_stmt_if.clas.abap:10)
- Why it survives: for equal values the THEN branch returns iv_a and the ELSE branch iv_b, which is the same value.
  The test `same_values` (5, 5) checks exactly this case and still cannot tell them apart.
- Action: insert before line 10
  `" Stryker disable next-line EqualityOperator.GreaterThanBoundary: for equal values the maximum is the same`

### 2. a22e6735dc32 – EqualityOperator.GreaterThanBoundary in ZCL_STMT_LOOP=>SUM_POSITIVE
- Change: `WHERE table_line > 0` → `WHERE table_line >= 0` (zcl_stmt_loop.clas.abap:12)
- Why it survives: the loop additionally processes only rows with the value 0, and `rv + 0` does not change the sum.
  The test already contains the 0.
- Action: insert before line 12
  `" Stryker disable next-line EqualityOperator.GreaterThanBoundary: adding 0 does not change the sum`

### 3. + 4. 2303bcd31426, d331b2287f2d – CLEAR_NEGATIVE, one statement, one cause
- Changes: `WHERE quantity < 0` → `WHERE quantity <= 0` (3) and → `WHERE quantity < 1` (4)
  (zcl_stmt_modify.clas.abap:26)
- Why they survive: both mutants additionally match only rows with quantity = 0 (quantity is TYPE i, so there is no
  value between 0 and 1). These rows are set to 0, which they already are. The test already contains the row `b`
  with 0.
- Action: insert before line 26
  `" Stryker disable next-line EqualityOperator.LessThanBoundary,AbapNumericLiteral.ZeroToOne: quantity 0 is set to 0`

### 5. 50e4f751a915 – StringLiteral.FilledStringToEmpty in ZCL_STMT_REPLACE=>COUNT_REPLACED
- Change: `` WITH `_` `` → `` WITH `` `` (zcl_stmt_replace.clas.abap:23)
- Why it survives: the method returns only the count; the replaced text in `lv_text` is never read. The replacement
  text therefore has no effect, and no test can see it.
- Action (code, the redundancy is real): replace lines 22–23 with
  `` FIND ALL OCCURRENCES OF `-` IN iv_text MATCH COUNT rv. ``
  This removes the helper variable and the mutant; `replacement_count` must still return 3. If the method is meant to
  show REPLACE (teaching example), insert before line 23 instead:
  `" Stryker disable next-line StringLiteral.FilledStringToEmpty: the replaced text is not used`
