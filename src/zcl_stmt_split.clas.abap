"! SPLIT: splits a text at a separator into a table or into variables.
"! Tests: several parts (split_into_table, split_into_fields), text without a separator (no_separator).
CLASS zcl_stmt_split DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    TYPES ty_strings TYPE STANDARD TABLE OF string WITH EMPTY KEY.
    METHODS fields IMPORTING iv_csv TYPE string RETURNING VALUE(rt) TYPE ty_strings.
    METHODS domain_of IMPORTING iv_mail TYPE string RETURNING VALUE(rv) TYPE string.
ENDCLASS.

CLASS zcl_stmt_split IMPLEMENTATION.
  METHOD fields.
    SPLIT iv_csv AT `;` INTO TABLE rt.
  ENDMETHOD.

  METHOD domain_of.
    DATA lv_user TYPE string.
    SPLIT iv_mail AT `@` INTO lv_user rv.
  ENDMETHOD.
ENDCLASS.
