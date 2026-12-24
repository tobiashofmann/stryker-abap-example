CLASS ltc_stmt_read_table DEFINITION FINAL FOR TESTING RISK LEVEL HARMLESS DURATION SHORT.
  PRIVATE SECTION.
    DATA mo_cut TYPE REF TO zcl_stmt_read_table.
    METHODS setup.
    METHODS name_by_key FOR TESTING.
    METHODS name_missing FOR TESTING.
    METHODS index_by_value FOR TESTING.
    METHODS index_missing FOR TESTING.
    METHODS value_by_index FOR TESTING.
ENDCLASS.

CLASS ltc_stmt_read_table IMPLEMENTATION.
  METHOD setup.
    mo_cut = NEW #( ).
  ENDMETHOD.

  METHOD name_by_key.
    cl_abap_unit_assert=>assert_equals(
      act = mo_cut->name_of( it_persons = VALUE #( ( id = 1 name = `Ada` ) ( id = 2 name = `Grace` ) ) iv_id = 2 )
      exp = `Grace` ).
  ENDMETHOD.

  METHOD name_missing.
    cl_abap_unit_assert=>assert_equals(
      act = mo_cut->name_of( it_persons = VALUE #( ( id = 1 name = `Ada` ) ) iv_id = 3 )
      exp = `unknown` ).
  ENDMETHOD.

  METHOD index_by_value.
    cl_abap_unit_assert=>assert_equals(
      act = mo_cut->index_of( it_values = VALUE #( ( 10 ) ( 20 ) ( 30 ) ) iv_value = 30 )
      exp = 3 ).
  ENDMETHOD.

  METHOD index_missing.
    cl_abap_unit_assert=>assert_equals(
      act = mo_cut->index_of( it_values = VALUE #( ( 10 ) ( 20 ) ) iv_value = 99 )
      exp = -1 ).
  ENDMETHOD.

  METHOD value_by_index.
    cl_abap_unit_assert=>assert_equals(
      act = mo_cut->value_at( it_values = VALUE #( ( 10 ) ( 20 ) ( 30 ) ) iv_index = 2 )
      exp = 20 ).
  ENDMETHOD.
ENDCLASS.
