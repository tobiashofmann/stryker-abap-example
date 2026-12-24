"! DELETE: removes lines by condition, by index, or adjacent duplicates.
"! Tests: several matching lines (all_matches_removed), unsorted duplicates (duplicates_removed).
CLASS zcl_stmt_delete DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    TYPES ty_ints TYPE STANDARD TABLE OF i WITH EMPTY KEY.
    METHODS remove_value IMPORTING it_values TYPE ty_ints iv_value TYPE i RETURNING VALUE(rt) TYPE ty_ints.
    METHODS remove_first IMPORTING it_values TYPE ty_ints RETURNING VALUE(rt) TYPE ty_ints.
    METHODS distinct IMPORTING it_values TYPE ty_ints RETURNING VALUE(rt) TYPE ty_ints.
ENDCLASS.

CLASS zcl_stmt_delete IMPLEMENTATION.
  METHOD remove_value.
    rt = it_values.
    DELETE rt WHERE table_line = iv_value.
  ENDMETHOD.

  METHOD remove_first.
    rt = it_values.
    DELETE rt INDEX 1.
  ENDMETHOD.

  METHOD distinct.
    rt = it_values.
    SORT rt BY table_line.
    DELETE ADJACENT DUPLICATES FROM rt COMPARING table_line.
  ENDMETHOD.
ENDCLASS.
