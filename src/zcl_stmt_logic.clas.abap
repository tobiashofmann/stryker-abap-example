"! ELSEIF, AND and OR: combines two conditions.
"! Tests: all four combinations of member or guest with a total of 99 or 100, right at the boundary.
CLASS zcl_stmt_logic DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    METHODS discount IMPORTING iv_total TYPE i iv_member TYPE abap_bool RETURNING VALUE(rv) TYPE i.
ENDCLASS.

CLASS zcl_stmt_logic IMPLEMENTATION.
  METHOD discount.
    IF iv_total >= 100 AND iv_member = abap_true.
      rv = 20.
    ELSEIF iv_total >= 100 OR iv_member = abap_true.
      rv = 10.
    ENDIF.
  ENDMETHOD.
ENDCLASS.
