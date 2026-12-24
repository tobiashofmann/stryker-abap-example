"! INSERT: adds a line at an index or by table key.
"! Tests: position (insert_at_front, insert_keeps_order), existing and new key (duplicate_rejected, new_value_accepted).
CLASS zcl_stmt_insert DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    TYPES ty_ints TYPE STANDARD TABLE OF i WITH EMPTY KEY.
    TYPES ty_sorted TYPE SORTED TABLE OF i WITH UNIQUE KEY table_line.
    METHODS prepend IMPORTING it_values TYPE ty_ints iv_value TYPE i RETURNING VALUE(rt) TYPE ty_ints.
    METHODS add_unique IMPORTING it_values TYPE ty_sorted iv_value TYPE i RETURNING VALUE(rt) TYPE ty_sorted.
    METHODS was_inserted IMPORTING it_values TYPE ty_sorted iv_value TYPE i RETURNING VALUE(rv) TYPE abap_bool.
ENDCLASS.

CLASS zcl_stmt_insert IMPLEMENTATION.
  METHOD prepend.
    rt = it_values.
    INSERT iv_value INTO rt INDEX 1.
  ENDMETHOD.

  METHOD add_unique.
    rt = it_values.
    INSERT iv_value INTO TABLE rt.
  ENDMETHOD.

  METHOD was_inserted.
    DATA(lt_values) = it_values.
    INSERT iv_value INTO TABLE lt_values.
    IF sy-subrc = 0.
      rv = abap_true.
    ENDIF.
  ENDMETHOD.
ENDCLASS.
