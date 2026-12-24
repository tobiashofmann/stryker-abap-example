CLASS ltc_stmt_table_expr DEFINITION FINAL FOR TESTING RISK LEVEL HARMLESS DURATION SHORT.
  PRIVATE SECTION.
    DATA mo_cut TYPE REF TO zcl_stmt_table_expr.
    METHODS setup.
    METHODS first_line FOR TESTING.
    METHODS default_if_empty FOR TESTING.
    METHODS last_line FOR TESTING.
    METHODS value_found FOR TESTING.
    METHODS value_missing FOR TESTING.
ENDCLASS.

CLASS ltc_stmt_table_expr IMPLEMENTATION.
  METHOD setup.
    mo_cut = NEW #( ).
  ENDMETHOD.

  METHOD first_line.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->first_or_default( VALUE #( ( 10 ) ( 20 ) ( 30 ) ) ) exp = 10 ).
  ENDMETHOD.

  METHOD default_if_empty.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->first_or_default( VALUE #( ) ) exp = -1 ).
  ENDMETHOD.

  METHOD last_line.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->last( VALUE #( ( 10 ) ( 20 ) ( 30 ) ) ) exp = 30 ).
  ENDMETHOD.

  METHOD value_found.
    cl_abap_unit_assert=>assert_true( mo_cut->contains( it_values = VALUE #( ( 10 ) ( 20 ) ( 30 ) ) iv_value = 20 ) ).
  ENDMETHOD.

  METHOD value_missing.
    cl_abap_unit_assert=>assert_false( mo_cut->contains( it_values = VALUE #( ( 10 ) ( 20 ) ( 30 ) ) iv_value = 99 ) ).
  ENDMETHOD.
ENDCLASS.
