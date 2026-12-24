"! Table expressions: reads lines without READ TABLE, with DEFAULT, lines and line_exists.
"! Tests: three different lines (first_line, last_line), empty table (default_if_empty), value found and missing.
CLASS zcl_stmt_table_expr DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    TYPES ty_ints TYPE STANDARD TABLE OF i WITH EMPTY KEY.
    METHODS first_or_default IMPORTING it_values TYPE ty_ints RETURNING VALUE(rv) TYPE i.
    METHODS last IMPORTING it_values TYPE ty_ints RETURNING VALUE(rv) TYPE i.
    METHODS contains IMPORTING it_values TYPE ty_ints iv_value TYPE i RETURNING VALUE(rv) TYPE abap_bool.
ENDCLASS.

CLASS zcl_stmt_table_expr IMPLEMENTATION.
  METHOD first_or_default.
    rv = VALUE #( it_values[ 1 ] DEFAULT -1 ).
  ENDMETHOD.

  METHOD last.
    rv = it_values[ lines( it_values ) ].
  ENDMETHOD.

  METHOD contains.
    rv = xsdbool( line_exists( it_values[ table_line = iv_value ] ) ).
  ENDMETHOD.
ENDCLASS.
