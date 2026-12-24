"! SORT: sorts a table ascending, descending or by several fields.
"! Tests: unsorted input for both directions, two teams with equal points for the second field (sort_by_two_fields).
CLASS zcl_stmt_sort DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    TYPES: BEGIN OF ty_score,
             team   TYPE string,
             points TYPE i,
           END OF ty_score.
    TYPES ty_scores TYPE STANDARD TABLE OF ty_score WITH EMPTY KEY.
    TYPES ty_ints TYPE STANDARD TABLE OF i WITH EMPTY KEY.
    METHODS ascending IMPORTING it_values TYPE ty_ints RETURNING VALUE(rt) TYPE ty_ints.
    METHODS descending IMPORTING it_values TYPE ty_ints RETURNING VALUE(rt) TYPE ty_ints.
    METHODS ranking IMPORTING it_scores TYPE ty_scores RETURNING VALUE(rt) TYPE ty_scores.
ENDCLASS.

CLASS zcl_stmt_sort IMPLEMENTATION.
  METHOD ascending.
    rt = it_values.
    SORT rt BY table_line ASCENDING.
  ENDMETHOD.

  METHOD descending.
    rt = it_values.
    SORT rt BY table_line DESCENDING.
  ENDMETHOD.

  METHOD ranking.
    rt = it_scores.
    SORT rt BY points DESCENDING team ASCENDING.
  ENDMETHOD.
ENDCLASS.
