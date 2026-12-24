# From a weak test to a strong one

All lines are covered, all tests are green, and the tests still miss a bug. This example shows how a surviving mutant
reveals that, and how a better choice of test values fixes it. The class is
[`zcl_stmt_cond`](../src/zcl_stmt_cond.clas.abap); `src/` contains the strong tests.

## The code

```abap
METHOD age_group.
  rv = COND #( WHEN iv_age < 18 THEN `minor` ELSE `adult` ).
ENDMETHOD.
```

## Before: the weak tests

```abap
METHOD minor_until_17.
  cl_abap_unit_assert=>assert_equals( act = mo_cut->age_group( 5 ) exp = `minor` ).
ENDMETHOD.

METHOD adult_from_18.
  cl_abap_unit_assert=>assert_equals( act = mo_cut->age_group( 40 ) exp = `adult` ).
ENDMETHOD.
```

Both branches run, both tests are green. But three mutants survive (`npx stryker-abap survivors`, shortened):

```diff
[Survived] EqualityOperator.LessThanBoundary in ZCL_STMT_COND=>AGE_GROUP
-       rv = COND #( WHEN iv_age < 18 THEN `minor` ELSE `adult` ).
+       rv = COND #( WHEN iv_age <= 18 THEN `minor` ELSE `adult` ).

[Survived] AbapNumericLiteral.NumberDecrement in ZCL_STMT_COND=>AGE_GROUP
-       rv = COND #( WHEN iv_age < 18 THEN `minor` ELSE `adult` ).
+       rv = COND #( WHEN iv_age < 17 THEN `minor` ELSE `adult` ).

[Survived] AbapNumericLiteral.NumberIncrement in ZCL_STMT_COND=>AGE_GROUP
-       rv = COND #( WHEN iv_age < 18 THEN `minor` ELSE `adult` ).
+       rv = COND #( WHEN iv_age < 19 THEN `minor` ELSE `adult` ).
```

## Why they survive

A test kills a mutant only if the original and the mutant return different results for its value:

| `iv_age` | original `< 18` | `<= 18` | `< 17` | `< 19` |
|---|---|---|---|---|
| 5 | minor | minor | minor | minor |
| **17** | minor | minor | **adult** | minor |
| **18** | adult | **minor** | adult | **minor** |
| 40 | adult | adult | adult | adult |

With 5 and 40 every column is the same. Only the values right at the boundary, 17 and 18, make a difference.

## After: the strong tests

The number of tests stays the same, only the values change:

```abap
METHOD minor_until_17.
  cl_abap_unit_assert=>assert_equals( act = mo_cut->age_group( 17 ) exp = `minor` ).
ENDMETHOD.

METHOD adult_from_18.
  cl_abap_unit_assert=>assert_equals( act = mo_cut->age_group( 18 ) exp = `adult` ).
ENDMETHOD.
```

| `zcl_stmt_cond` | Mutants | Killed | Survived | Score |
|---|---|---|---|---|
| before | 26 | 23 | 3 | 88.46 % |
| after | 26 | 26 | 0 | 100 % |

**Rule of thumb:** for every comparison, test the last value on one side of the boundary and the first value on the
other.

## Try it yourself

Change 17 to 5 and 18 to 40 in
[`zcl_stmt_cond.clas.testclasses.abap`](../src/zcl_stmt_cond.clas.testclasses.abap), then:

```sh
npx stryker-abap run
npx stryker-abap survivors
```

Not every survivor is a gap in the tests: some mutants cannot change the behaviour (equivalent mutants). Examples are in
[`survivor-analysis.md`](survivor-analysis.md).
