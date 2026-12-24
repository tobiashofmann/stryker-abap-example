CLASS ltc_stmt_append DEFINITION FINAL FOR TESTING RISK LEVEL HARMLESS DURATION SHORT.
  PRIVATE SECTION.
    DATA mo_cut TYPE REF TO zcl_stmt_append.
    METHODS setup.
    METHODS three_squares FOR TESTING.
    METHODS no_squares FOR TESTING.
    METHODS merge_tables FOR TESTING.
ENDCLASS.

CLASS ltc_stmt_append IMPLEMENTATION.
  METHOD setup.
    mo_cut = NEW #( ).
  ENDMETHOD.

  METHOD three_squares.
    cl_abap_unit_assert=>assert_equals(
      act = mo_cut->squares( 3 )
      exp = VALUE zcl_stmt_append=>ty_ints( ( 1 ) ( 4 ) ( 9 ) ) ).
  ENDMETHOD.

  METHOD no_squares.
    cl_abap_unit_assert=>assert_initial( mo_cut->squares( 0 ) ).
  ENDMETHOD.

  METHOD merge_tables.
    cl_abap_unit_assert=>assert_equals(
      act = mo_cut->merge( it_first = VALUE #( ( 1 ) ( 2 ) ) it_second = VALUE #( ( 3 ) ) )
      exp = VALUE zcl_stmt_append=>ty_ints( ( 1 ) ( 2 ) ( 3 ) ) ).
  ENDMETHOD.
ENDCLASS.
