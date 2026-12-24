CLASS ltc_stmt_delete DEFINITION FINAL FOR TESTING RISK LEVEL HARMLESS DURATION SHORT.
  PRIVATE SECTION.
    DATA mo_cut TYPE REF TO zcl_stmt_delete.
    METHODS setup.
    METHODS all_matches_removed FOR TESTING.
    METHODS first_line_removed FOR TESTING.
    METHODS duplicates_removed FOR TESTING.
ENDCLASS.

CLASS ltc_stmt_delete IMPLEMENTATION.
  METHOD setup.
    mo_cut = NEW #( ).
  ENDMETHOD.

  METHOD all_matches_removed.
    cl_abap_unit_assert=>assert_equals(
      act = mo_cut->remove_value( it_values = VALUE #( ( 1 ) ( 2 ) ( 1 ) ( 3 ) ) iv_value = 1 )
      exp = VALUE zcl_stmt_delete=>ty_ints( ( 2 ) ( 3 ) ) ).
  ENDMETHOD.

  METHOD first_line_removed.
    cl_abap_unit_assert=>assert_equals(
      act = mo_cut->remove_first( VALUE #( ( 7 ) ( 8 ) ) )
      exp = VALUE zcl_stmt_delete=>ty_ints( ( 8 ) ) ).
  ENDMETHOD.

  METHOD duplicates_removed.
    cl_abap_unit_assert=>assert_equals(
      act = mo_cut->distinct( VALUE #( ( 3 ) ( 1 ) ( 3 ) ( 2 ) ( 1 ) ) )
      exp = VALUE zcl_stmt_delete=>ty_ints( ( 1 ) ( 2 ) ( 3 ) ) ).
  ENDMETHOD.
ENDCLASS.
