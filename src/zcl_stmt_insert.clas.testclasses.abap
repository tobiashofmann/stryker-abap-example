CLASS ltc_stmt_insert DEFINITION FINAL FOR TESTING RISK LEVEL HARMLESS DURATION SHORT.
  PRIVATE SECTION.
    DATA mo_cut TYPE REF TO zcl_stmt_insert.
    METHODS setup.
    METHODS insert_at_front FOR TESTING.
    METHODS insert_keeps_order FOR TESTING.
    METHODS duplicate_rejected FOR TESTING.
    METHODS new_value_accepted FOR TESTING.
ENDCLASS.

CLASS ltc_stmt_insert IMPLEMENTATION.
  METHOD setup.
    mo_cut = NEW #( ).
  ENDMETHOD.

  METHOD insert_at_front.
    cl_abap_unit_assert=>assert_equals(
      act = mo_cut->prepend( it_values = VALUE #( ( 2 ) ( 3 ) ) iv_value = 1 )
      exp = VALUE zcl_stmt_insert=>ty_ints( ( 1 ) ( 2 ) ( 3 ) ) ).
  ENDMETHOD.

  METHOD insert_keeps_order.
    cl_abap_unit_assert=>assert_equals(
      act = mo_cut->add_unique( it_values = VALUE #( ( 1 ) ( 5 ) ) iv_value = 3 )
      exp = VALUE zcl_stmt_insert=>ty_sorted( ( 1 ) ( 3 ) ( 5 ) ) ).
  ENDMETHOD.

  METHOD duplicate_rejected.
    cl_abap_unit_assert=>assert_false( mo_cut->was_inserted( it_values = VALUE #( ( 1 ) ( 5 ) ) iv_value = 5 ) ).
  ENDMETHOD.

  METHOD new_value_accepted.
    cl_abap_unit_assert=>assert_true( mo_cut->was_inserted( it_values = VALUE #( ( 1 ) ( 5 ) ) iv_value = 4 ) ).
  ENDMETHOD.
ENDCLASS.
