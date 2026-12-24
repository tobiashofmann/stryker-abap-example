CLASS ltc_stmt_do DEFINITION FINAL FOR TESTING RISK LEVEL HARMLESS DURATION SHORT.
  PRIVATE SECTION.
    DATA mo_cut TYPE REF TO zcl_stmt_do.
    METHODS setup.
    METHODS factorial_of_zero FOR TESTING.
    METHODS factorial_of_five FOR TESTING.
    METHODS square_above_limit FOR TESTING.
    METHODS square_equal_to_limit FOR TESTING.
ENDCLASS.

CLASS ltc_stmt_do IMPLEMENTATION.
  METHOD setup.
    mo_cut = NEW #( ).
  ENDMETHOD.

  METHOD factorial_of_zero.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->factorial( 0 ) exp = 1 ).
  ENDMETHOD.

  METHOD factorial_of_five.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->factorial( 5 ) exp = 120 ).
  ENDMETHOD.

  METHOD square_above_limit.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->first_square_above( 10 ) exp = 16 ).
  ENDMETHOD.

  METHOD square_equal_to_limit.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->first_square_above( 9 ) exp = 16 ).
  ENDMETHOD.
ENDCLASS.
