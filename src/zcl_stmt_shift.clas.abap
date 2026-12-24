"! SHIFT: moves a text to the left, by deleting characters or by a number of places.
"! Tests: zeros at the start are removed (leading_zeros_removed), other zeros stay (inner_zeros_kept).
CLASS zcl_stmt_shift DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    METHODS strip_zeros IMPORTING iv_text TYPE string RETURNING VALUE(rv) TYPE string.
    METHODS drop_prefix IMPORTING iv_text TYPE string iv_count TYPE i RETURNING VALUE(rv) TYPE string.
ENDCLASS.

CLASS zcl_stmt_shift IMPLEMENTATION.
  METHOD strip_zeros.
    rv = iv_text.
    SHIFT rv LEFT DELETING LEADING '0'.
  ENDMETHOD.

  METHOD drop_prefix.
    rv = iv_text.
    SHIFT rv BY iv_count PLACES LEFT.
  ENDMETHOD.
ENDCLASS.
