CLASS ltc_stmt_translate DEFINITION FINAL FOR TESTING RISK LEVEL HARMLESS DURATION SHORT.
  PRIVATE SECTION.
    DATA mo_cut TYPE REF TO zcl_stmt_translate.
    METHODS setup.
    METHODS upper_case FOR TESTING.
    METHODS lower_case FOR TESTING.
    METHODS vowels_masked FOR TESTING.
ENDCLASS.

CLASS ltc_stmt_translate IMPLEMENTATION.
  METHOD setup.
    mo_cut = NEW #( ).
  ENDMETHOD.

  METHOD upper_case.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->to_upper( `Abap 7.5` ) exp = `ABAP 7.5` ).
  ENDMETHOD.

  METHOD lower_case.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->to_lower( `Abap 7.5` ) exp = `abap 7.5` ).
  ENDMETHOD.

  METHOD vowels_masked.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->mask_vowels( `mutation` ) exp = `m*t*t**n` ).
  ENDMETHOD.
ENDCLASS.
