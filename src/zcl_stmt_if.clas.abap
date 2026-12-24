"! IF and ELSE: returns the greater of two numbers.
"! Tests: greater value first and last (max_first, max_last), the boundary of equal values (same_values).
CLASS zcl_stmt_if DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    METHODS max IMPORTING iv_a TYPE i iv_b TYPE i RETURNING VALUE(rv) TYPE i.
ENDCLASS.

CLASS zcl_stmt_if IMPLEMENTATION.
  METHOD max.
    IF iv_a > iv_b.
      rv = iv_a.
    ELSE.
      rv = iv_b.
    ENDIF.
  ENDMETHOD.
ENDCLASS.
