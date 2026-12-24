"! REPLACE: replaces all occurrences or only the first one.
"! Tests: a text with several dashes, so that all and first differ (all_occurrences, first_occurrence).
CLASS zcl_stmt_replace DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    METHODS dashes_to_underscores IMPORTING iv_text TYPE string RETURNING VALUE(rv) TYPE string.
    METHODS first_dash_only IMPORTING iv_text TYPE string RETURNING VALUE(rv) TYPE string.
    METHODS count_replaced IMPORTING iv_text TYPE string RETURNING VALUE(rv) TYPE i.
ENDCLASS.

CLASS zcl_stmt_replace IMPLEMENTATION.
  METHOD dashes_to_underscores.
    rv = iv_text.
    REPLACE ALL OCCURRENCES OF `-` IN rv WITH `_`.
  ENDMETHOD.

  METHOD first_dash_only.
    rv = iv_text.
    REPLACE FIRST OCCURRENCE OF `-` IN rv WITH `_`.
  ENDMETHOD.

  METHOD count_replaced.
    DATA(lv_text) = iv_text.
    REPLACE ALL OCCURRENCES OF `-` IN lv_text WITH `_` REPLACEMENT COUNT rv.
  ENDMETHOD.
ENDCLASS.
