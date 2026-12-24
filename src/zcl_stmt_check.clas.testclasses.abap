CLASS ltc_stmt_check DEFINITION FINAL FOR TESTING RISK LEVEL HARMLESS DURATION SHORT.
  PRIVATE SECTION.
    DATA mo_cut TYPE REF TO zcl_stmt_check.
    METHODS setup.
    METHODS only_even_values_summed FOR TESTING.
    METHODS divide FOR TESTING.
    METHODS divide_by_zero FOR TESTING.
ENDCLASS.

CLASS ltc_stmt_check IMPLEMENTATION.
  METHOD setup.
    mo_cut = NEW #( ).
  ENDMETHOD.

  METHOD only_even_values_summed.
    cl_abap_unit_assert=>assert_equals(
      act = mo_cut->sum_even( VALUE #( ( 1 ) ( 2 ) ( 3 ) ( 4 ) ( 7 ) ) )
      exp = 6 ).
  ENDMETHOD.

  METHOD divide.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->safe_divide( iv_dividend = 19 iv_divisor = 5 ) exp = 3 ).
  ENDMETHOD.

  METHOD divide_by_zero.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->safe_divide( iv_dividend = 17 iv_divisor = 0 ) exp = -1 ).
  ENDMETHOD.
ENDCLASS.
