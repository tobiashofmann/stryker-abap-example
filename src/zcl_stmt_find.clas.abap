"! FIND: searches a text and returns sy-subrc, the number of matches or the offset.
"! Tests: with and without a match (found, not_found), first of two matches (offset_of_first).
CLASS zcl_stmt_find DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    METHODS contains IMPORTING iv_text TYPE string iv_needle TYPE string RETURNING VALUE(rv) TYPE abap_bool.
    METHODS occurrences IMPORTING iv_text TYPE string iv_needle TYPE string RETURNING VALUE(rv) TYPE i.
    METHODS position_of IMPORTING iv_text TYPE string iv_needle TYPE string RETURNING VALUE(rv) TYPE i.
ENDCLASS.

CLASS zcl_stmt_find IMPLEMENTATION.
  METHOD contains.
    FIND iv_needle IN iv_text.
    IF sy-subrc = 0.
      rv = abap_true.
    ENDIF.
  ENDMETHOD.

  METHOD occurrences.
    FIND ALL OCCURRENCES OF iv_needle IN iv_text MATCH COUNT rv.
  ENDMETHOD.

  METHOD position_of.
    rv = -1.
    FIND FIRST OCCURRENCE OF iv_needle IN iv_text MATCH OFFSET DATA(lv_offset).
    IF sy-subrc = 0.
      rv = lv_offset.
    ENDIF.
  ENDMETHOD.
ENDCLASS.
