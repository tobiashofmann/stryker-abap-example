CLASS ltc_stmt_loop DEFINITION FINAL FOR TESTING RISK LEVEL HARMLESS DURATION SHORT.
  PRIVATE SECTION.
    DATA mo_cut TYPE REF TO zcl_stmt_loop.
    METHODS setup.
    METHODS sum_skips_non_positive FOR TESTING.
    METHODS sum_of_empty_table FOR TESTING.
    METHODS count_strictly_greater FOR TESTING.
ENDCLASS.

CLASS ltc_stmt_loop IMPLEMENTATION.
  METHOD setup.
    mo_cut = NEW #( ).
  ENDMETHOD.

  METHOD sum_skips_non_positive.
    cl_abap_unit_assert=>assert_equals(
      act = mo_cut->sum_positive( VALUE #( ( 3 ) ( -2 ) ( 0 ) ( 4 ) ( 1 ) ) )
      exp = 8 ).
  ENDMETHOD.

  METHOD sum_of_empty_table.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->sum_positive( VALUE #( ) ) exp = 0 ).
  ENDMETHOD.

  METHOD count_strictly_greater.
    cl_abap_unit_assert=>assert_equals(
      act = mo_cut->count_greater( it_values = VALUE #( ( 1 ) ( 5 ) ( 6 ) ( 9 ) ( 12 ) ) iv_limit = 5 )
      exp = 3 ).
  ENDMETHOD.
ENDCLASS.
