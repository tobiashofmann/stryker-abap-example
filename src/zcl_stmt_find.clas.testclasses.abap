CLASS ltc_stmt_find DEFINITION FINAL FOR TESTING RISK LEVEL HARMLESS DURATION SHORT.
  PRIVATE SECTION.
    DATA mo_cut TYPE REF TO zcl_stmt_find.
    METHODS setup.
    METHODS found FOR TESTING.
    METHODS not_found FOR TESTING.
    METHODS count_all FOR TESTING.
    METHODS offset_of_first FOR TESTING.
    METHODS offset_when_missing FOR TESTING.
ENDCLASS.

CLASS ltc_stmt_find IMPLEMENTATION.
  METHOD setup.
    mo_cut = NEW #( ).
  ENDMETHOD.

  METHOD found.
    cl_abap_unit_assert=>assert_true( mo_cut->contains( iv_text = `mutation` iv_needle = `tat` ) ).
  ENDMETHOD.

  METHOD not_found.
    cl_abap_unit_assert=>assert_false( mo_cut->contains( iv_text = `mutation` iv_needle = `xyz` ) ).
  ENDMETHOD.

  METHOD count_all.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->occurrences( iv_text = `banana` iv_needle = `an` ) exp = 2 ).
  ENDMETHOD.

  METHOD offset_of_first.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->position_of( iv_text = `banana` iv_needle = `na` ) exp = 2 ).
  ENDMETHOD.

  METHOD offset_when_missing.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->position_of( iv_text = `banana` iv_needle = `x` ) exp = -1 ).
  ENDMETHOD.
ENDCLASS.
