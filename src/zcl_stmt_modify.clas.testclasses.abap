CLASS ltc_stmt_modify DEFINITION FINAL FOR TESTING RISK LEVEL HARMLESS DURATION SHORT.
  PRIVATE SECTION.
    DATA mo_cut TYPE REF TO zcl_stmt_modify.
    METHODS setup.
    METHODS line_replaced FOR TESTING.
    METHODS index_out_of_range FOR TESTING.
    METHODS negatives_cleared FOR TESTING.
ENDCLASS.

CLASS ltc_stmt_modify IMPLEMENTATION.
  METHOD setup.
    mo_cut = NEW #( ).
  ENDMETHOD.

  METHOD line_replaced.
    cl_abap_unit_assert=>assert_equals(
      act = mo_cut->replace_at( it_values = VALUE #( ( 1 ) ( 2 ) ( 3 ) ) iv_index = 2 iv_value = 9 )
      exp = VALUE zcl_stmt_modify=>ty_ints( ( 1 ) ( 9 ) ( 3 ) ) ).
  ENDMETHOD.

  METHOD index_out_of_range.
    cl_abap_unit_assert=>assert_equals(
      act = mo_cut->replace_at( it_values = VALUE #( ( 1 ) ) iv_index = 5 iv_value = 9 )
      exp = VALUE zcl_stmt_modify=>ty_ints( ( 1 ) ) ).
  ENDMETHOD.

  METHOD negatives_cleared.
    cl_abap_unit_assert=>assert_equals(
      act = mo_cut->clear_negative( VALUE #( ( item = `a` quantity = -2 )
                                             ( item = `b` quantity = 0 )
                                             ( item = `c` quantity = 4 ) ) )
      exp = VALUE zcl_stmt_modify=>ty_stocks( ( item = `a` quantity = 0 )
                                              ( item = `b` quantity = 0 )
                                              ( item = `c` quantity = 4 ) ) ).
  ENDMETHOD.
ENDCLASS.
