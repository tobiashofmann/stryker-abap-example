CLASS ltc_stmt_cond DEFINITION FINAL FOR TESTING RISK LEVEL HARMLESS DURATION SHORT.
  PRIVATE SECTION.
    DATA mo_cut TYPE REF TO zcl_stmt_cond.
    METHODS setup.
    METHODS minor_until_17 FOR TESTING.
    METHODS adult_from_18 FOR TESTING.
    METHODS status_active FOR TESTING.
    METHODS status_locked FOR TESTING.
    METHODS status_unknown FOR TESTING.
    METHODS even_value FOR TESTING.
    METHODS odd_value FOR TESTING.
ENDCLASS.

CLASS ltc_stmt_cond IMPLEMENTATION.
  METHOD setup.
    mo_cut = NEW #( ).
  ENDMETHOD.

  METHOD minor_until_17.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->age_group( 17 ) exp = `minor` ).
  ENDMETHOD.

  METHOD adult_from_18.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->age_group( 18 ) exp = `adult` ).
  ENDMETHOD.

  METHOD status_active.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->status_text( `A` ) exp = `active` ).
  ENDMETHOD.

  METHOD status_locked.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->status_text( `L` ) exp = `locked` ).
  ENDMETHOD.

  METHOD status_unknown.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->status_text( `?` ) exp = `unknown` ).
  ENDMETHOD.

  METHOD even_value.
    cl_abap_unit_assert=>assert_true( mo_cut->is_even( 4 ) ).
  ENDMETHOD.

  METHOD odd_value.
    cl_abap_unit_assert=>assert_false( mo_cut->is_even( 3 ) ).
  ENDMETHOD.
ENDCLASS.
