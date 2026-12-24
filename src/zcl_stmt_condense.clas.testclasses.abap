CLASS ltc_stmt_condense DEFINITION FINAL FOR TESTING RISK LEVEL HARMLESS DURATION SHORT.
  PRIVATE SECTION.
    DATA mo_cut TYPE REF TO zcl_stmt_condense.
    METHODS setup.
    METHODS single_blanks FOR TESTING.
    METHODS no_gaps FOR TESTING.
ENDCLASS.

CLASS ltc_stmt_condense IMPLEMENTATION.
  METHOD setup.
    mo_cut = NEW #( ).
  ENDMETHOD.

  METHOD single_blanks.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->normalize( `  unit   test  ` ) exp = `unit test` ).
  ENDMETHOD.

  METHOD no_gaps.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->remove_blanks( `  unit   test  ` ) exp = `unittest` ).
  ENDMETHOD.
ENDCLASS.
