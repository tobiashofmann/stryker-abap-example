CLASS ltc_stmt_replace DEFINITION FINAL FOR TESTING RISK LEVEL HARMLESS DURATION SHORT.
  PRIVATE SECTION.
    DATA mo_cut TYPE REF TO zcl_stmt_replace.
    METHODS setup.
    METHODS all_occurrences FOR TESTING.
    METHODS first_occurrence FOR TESTING.
    METHODS replacement_count FOR TESTING.
ENDCLASS.

CLASS ltc_stmt_replace IMPLEMENTATION.
  METHOD setup.
    mo_cut = NEW #( ).
  ENDMETHOD.

  METHOD all_occurrences.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->dashes_to_underscores( `a-b-c` ) exp = `a_b_c` ).
  ENDMETHOD.

  METHOD first_occurrence.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->first_dash_only( `a-b-c` ) exp = `a_b-c` ).
  ENDMETHOD.

  METHOD replacement_count.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->count_replaced( `x-y-z-` ) exp = 3 ).
  ENDMETHOD.
ENDCLASS.
