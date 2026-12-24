CLASS ltc_stmt_case DEFINITION FINAL FOR TESTING RISK LEVEL HARMLESS DURATION SHORT.
  PRIVATE SECTION.
    DATA mo_cut TYPE REF TO zcl_stmt_case.
    METHODS setup.
    METHODS zero_is_none FOR TESTING.
    METHODS one_is_low FOR TESTING.
    METHODS two_is_low FOR TESTING.
    METHODS three_is_medium FOR TESTING.
    METHODS others_are_high FOR TESTING.
ENDCLASS.

CLASS ltc_stmt_case IMPLEMENTATION.
  METHOD setup.
    mo_cut = NEW #( ).
  ENDMETHOD.

  METHOD zero_is_none.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->grade( 0 ) exp = `none` ).
  ENDMETHOD.

  METHOD one_is_low.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->grade( 1 ) exp = `low` ).
  ENDMETHOD.

  METHOD two_is_low.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->grade( 2 ) exp = `low` ).
  ENDMETHOD.

  METHOD three_is_medium.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->grade( 3 ) exp = `medium` ).
  ENDMETHOD.

  METHOD others_are_high.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->grade( 4 ) exp = `high` ).
    cl_abap_unit_assert=>assert_equals( act = mo_cut->grade( -1 ) exp = `high` ).
  ENDMETHOD.
ENDCLASS.
