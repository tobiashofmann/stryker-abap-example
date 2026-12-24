CLASS ltc_stmt_if DEFINITION FINAL FOR TESTING RISK LEVEL HARMLESS DURATION SHORT.
  PRIVATE SECTION.
    DATA mo_cut TYPE REF TO zcl_stmt_if.
    METHODS setup.
    METHODS max_first FOR TESTING.
    METHODS max_last FOR TESTING.
    METHODS same_values FOR TESTING.
ENDCLASS.

CLASS ltc_stmt_if IMPLEMENTATION.
  METHOD setup.
    mo_cut = NEW #( ).
  ENDMETHOD.

  METHOD max_first.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->max( iv_a = 5 iv_b = 3 ) exp = 5 ).
  ENDMETHOD.

  METHOD max_last.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->max( iv_a = 3 iv_b = 5 ) exp = 5 ).
  ENDMETHOD.

  METHOD same_values.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->max( iv_a = 5 iv_b = 5 ) exp = 5 ).
  ENDMETHOD.
ENDCLASS.
