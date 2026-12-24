CLASS ltc_stmt_while DEFINITION FINAL FOR TESTING RISK LEVEL HARMLESS DURATION SHORT.
  PRIVATE SECTION.
    DATA mo_cut TYPE REF TO zcl_stmt_while.
    METHODS setup.
    METHODS zero_has_one_digit FOR TESTING.
    METHODS nine_has_one_digit FOR TESTING.
    METHODS ten_has_two_digits FOR TESTING.
    METHODS large_number FOR TESTING.
    METHODS negative_number FOR TESTING.
ENDCLASS.

CLASS ltc_stmt_while IMPLEMENTATION.
  METHOD setup.
    mo_cut = NEW #( ).
  ENDMETHOD.

  METHOD zero_has_one_digit.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->digit_count( 0 ) exp = 1 ).
  ENDMETHOD.

  METHOD nine_has_one_digit.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->digit_count( 9 ) exp = 1 ).
  ENDMETHOD.

  METHOD ten_has_two_digits.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->digit_count( 10 ) exp = 2 ).
  ENDMETHOD.

  METHOD large_number.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->digit_count( 12345 ) exp = 5 ).
  ENDMETHOD.

  METHOD negative_number.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->digit_count( -99 ) exp = 2 ).
  ENDMETHOD.
ENDCLASS.
