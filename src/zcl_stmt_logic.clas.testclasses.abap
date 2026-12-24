CLASS ltc_stmt_logic DEFINITION FINAL FOR TESTING RISK LEVEL HARMLESS DURATION SHORT.
  PRIVATE SECTION.
    DATA mo_cut TYPE REF TO zcl_stmt_logic.
    METHODS setup.
    METHODS member_from_100 FOR TESTING.
    METHODS member_below_100 FOR TESTING.
    METHODS guest_from_100 FOR TESTING.
    METHODS guest_below_100 FOR TESTING.
ENDCLASS.

CLASS ltc_stmt_logic IMPLEMENTATION.
  METHOD setup.
    mo_cut = NEW #( ).
  ENDMETHOD.

  METHOD member_from_100.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->discount( iv_total = 100 iv_member = abap_true ) exp = 20 ).
  ENDMETHOD.

  METHOD member_below_100.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->discount( iv_total = 99 iv_member = abap_true ) exp = 10 ).
  ENDMETHOD.

  METHOD guest_from_100.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->discount( iv_total = 100 iv_member = abap_false ) exp = 10 ).
  ENDMETHOD.

  METHOD guest_below_100.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->discount( iv_total = 99 iv_member = abap_false ) exp = 0 ).
  ENDMETHOD.
ENDCLASS.
