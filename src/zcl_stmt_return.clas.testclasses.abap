CLASS ltc_stmt_return DEFINITION FINAL FOR TESTING RISK LEVEL HARMLESS DURATION SHORT.
  PRIVATE SECTION.
    DATA mo_cut TYPE REF TO zcl_stmt_return.
    METHODS setup.
    METHODS with_name FOR TESTING.
    METHODS without_name FOR TESTING.
    METHODS empty_words_skipped FOR TESTING.
ENDCLASS.

CLASS ltc_stmt_return IMPLEMENTATION.
  METHOD setup.
    mo_cut = NEW #( ).
  ENDMETHOD.

  METHOD with_name.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->greeting( `Ada` ) exp = `Hello Ada` ).
  ENDMETHOD.

  METHOD without_name.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->greeting( `` ) exp = `Hello guest` ).
  ENDMETHOD.

  METHOD empty_words_skipped.
    cl_abap_unit_assert=>assert_equals(
      act = mo_cut->count_filled( VALUE #( ( `a` ) ( `` ) ( `b` ) ( `c` ) ) )
      exp = 3 ).
  ENDMETHOD.
ENDCLASS.
