"! COND, SWITCH and xsdbool: conditional values without IF or CASE.
"! Tests: both sides of the age limit (minor_until_17, adult_from_18), every status and the ELSE value, even and odd.
CLASS zcl_stmt_cond DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    METHODS age_group IMPORTING iv_age TYPE i RETURNING VALUE(rv) TYPE string.
    METHODS status_text IMPORTING iv_status TYPE string RETURNING VALUE(rv) TYPE string.
    METHODS is_even IMPORTING iv_value TYPE i RETURNING VALUE(rv) TYPE abap_bool.
ENDCLASS.

CLASS zcl_stmt_cond IMPLEMENTATION.
  METHOD age_group.
    rv = COND #( WHEN iv_age < 18 THEN `minor` ELSE `adult` ).
  ENDMETHOD.

  METHOD status_text.
    rv = SWITCH #( iv_status
                   WHEN `A` THEN `active`
                   WHEN `L` THEN `locked`
                   ELSE `unknown` ).
  ENDMETHOD.

  METHOD is_even.
    rv = xsdbool( iv_value MOD 2 = 0 ).
  ENDMETHOD.
ENDCLASS.
