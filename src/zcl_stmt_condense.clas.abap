"! CONDENSE: reduces blanks in a text, or removes all of them with NO-GAPS.
"! Tests: the same text with leading, inner and trailing blanks for both variants (single_blanks, no_gaps).
CLASS zcl_stmt_condense DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    METHODS normalize IMPORTING iv_text TYPE string RETURNING VALUE(rv) TYPE string.
    METHODS remove_blanks IMPORTING iv_text TYPE string RETURNING VALUE(rv) TYPE string.
ENDCLASS.

CLASS zcl_stmt_condense IMPLEMENTATION.
  METHOD normalize.
    rv = iv_text.
    CONDENSE rv.
  ENDMETHOD.

  METHOD remove_blanks.
    rv = iv_text.
    CONDENSE rv NO-GAPS.
  ENDMETHOD.
ENDCLASS.
