"! APPEND: adds single lines and the lines of another table to an internal table.
"! Tests: three lines (three_squares), the boundary of no line at all (no_squares), order of the lines (merge_tables).
CLASS zcl_stmt_append DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    TYPES ty_ints TYPE STANDARD TABLE OF i WITH EMPTY KEY.
    METHODS squares IMPORTING iv_count TYPE i RETURNING VALUE(rt) TYPE ty_ints.
    METHODS merge IMPORTING it_first TYPE ty_ints it_second TYPE ty_ints RETURNING VALUE(rt) TYPE ty_ints.
ENDCLASS.

CLASS zcl_stmt_append IMPLEMENTATION.
  METHOD squares.
    DATA lv_square TYPE i.
    DO iv_count TIMES.
      lv_square = sy-index * sy-index.
      APPEND lv_square TO rt.
    ENDDO.
  ENDMETHOD.

  METHOD merge.
    rt = it_first.
    APPEND LINES OF it_second TO rt.
  ENDMETHOD.
ENDCLASS.
