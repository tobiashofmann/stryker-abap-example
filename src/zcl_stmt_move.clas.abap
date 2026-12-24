"! MOVE and MOVE-CORRESPONDING: assigns values and fields of the same name.
"! Tests: longer and shorter than 3 characters (long_text_truncated, short_text_kept), fields (corresponding_fields).
CLASS zcl_stmt_move DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    TYPES: BEGIN OF ty_source,
             id    TYPE i,
             name  TYPE string,
             extra TYPE string,
           END OF ty_source.
    TYPES: BEGIN OF ty_target,
             id   TYPE i,
             name TYPE string,
             flag TYPE abap_bool,
           END OF ty_target.
    METHODS shorten IMPORTING iv_text TYPE string RETURNING VALUE(rv) TYPE string.
    METHODS to_target IMPORTING is_source TYPE ty_source RETURNING VALUE(rs) TYPE ty_target.
ENDCLASS.

CLASS zcl_stmt_move IMPLEMENTATION.
  METHOD shorten.
    DATA lv_short TYPE c LENGTH 3.
    MOVE iv_text TO lv_short.
    MOVE lv_short TO rv.
  ENDMETHOD.

  METHOD to_target.
    MOVE-CORRESPONDING is_source TO rs.
    rs-flag = abap_true.
  ENDMETHOD.
ENDCLASS.
