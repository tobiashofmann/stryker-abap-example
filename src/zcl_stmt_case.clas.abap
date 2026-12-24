"! CASE: picks a branch by value, with OR and WHEN OTHERS.
"! Tests: every value of every WHEN, and the values next to them, -1 and 4, for WHEN OTHERS (others_are_high).
CLASS zcl_stmt_case DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    METHODS grade IMPORTING iv_points TYPE i RETURNING VALUE(rv) TYPE string.
ENDCLASS.

CLASS zcl_stmt_case IMPLEMENTATION.
  METHOD grade.
    CASE iv_points.
      WHEN 0.
        rv = `none`.
      WHEN 1 OR 2.
        rv = `low`.
      WHEN 3.
        rv = `medium`.
      WHEN OTHERS.
        rv = `high`.
    ENDCASE.
  ENDMETHOD.
ENDCLASS.
