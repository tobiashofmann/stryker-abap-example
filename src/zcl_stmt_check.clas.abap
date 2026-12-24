"! CHECK: skips a loop pass or leaves a method if the condition is not met.
"! Tests: odd and even values in one table (only_even_values_summed), divisor 0 (divide_by_zero).
CLASS zcl_stmt_check DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    TYPES ty_ints TYPE STANDARD TABLE OF i WITH EMPTY KEY.
    METHODS sum_even IMPORTING it_values TYPE ty_ints RETURNING VALUE(rv) TYPE i.
    METHODS safe_divide IMPORTING iv_dividend TYPE i iv_divisor TYPE i RETURNING VALUE(rv) TYPE i.
ENDCLASS.

CLASS zcl_stmt_check IMPLEMENTATION.
  METHOD sum_even.
    LOOP AT it_values INTO DATA(lv_value).
      CHECK lv_value MOD 2 = 0.
      rv = rv + lv_value.
    ENDLOOP.
  ENDMETHOD.

  METHOD safe_divide.
    rv = -1.
    CHECK iv_divisor <> 0.
    rv = iv_dividend DIV iv_divisor.
  ENDMETHOD.
ENDCLASS.
