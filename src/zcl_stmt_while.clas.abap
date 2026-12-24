"! WHILE: repeats a block as long as a condition is met.
"! Tests: both sides of the boundary of 10 (nine_has_one_digit, ten_has_two_digits), 0 and a negative number.
CLASS zcl_stmt_while DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    METHODS digit_count IMPORTING iv_value TYPE i RETURNING VALUE(rv) TYPE i.
ENDCLASS.

CLASS zcl_stmt_while IMPLEMENTATION.
  METHOD digit_count.
    DATA(lv_rest) = abs( iv_value ).
    rv = 1.
    WHILE lv_rest >= 10.
      lv_rest = lv_rest DIV 10.
      rv = rv + 1.
    ENDWHILE.
  ENDMETHOD.
ENDCLASS.
