"! LOOP: processes the lines of a table, with WHERE or with IF in the loop.
"! Tests: 0 and a negative value (sum_skips_non_positive), a value equal to the limit (count_strictly_greater).
CLASS zcl_stmt_loop DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    TYPES ty_ints TYPE STANDARD TABLE OF i WITH EMPTY KEY.
    METHODS sum_positive IMPORTING it_values TYPE ty_ints RETURNING VALUE(rv) TYPE i.
    METHODS count_greater IMPORTING it_values TYPE ty_ints iv_limit TYPE i RETURNING VALUE(rv) TYPE i.
ENDCLASS.

CLASS zcl_stmt_loop IMPLEMENTATION.
  METHOD sum_positive.
    LOOP AT it_values INTO DATA(lv_value) WHERE table_line > 0.
      rv = rv + lv_value.
    ENDLOOP.
  ENDMETHOD.

  METHOD count_greater.
    LOOP AT it_values INTO DATA(lv_value).
      IF lv_value > iv_limit.
        rv = rv + 1.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.
ENDCLASS.
