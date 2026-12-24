CLASS ltc_stmt_sort DEFINITION FINAL FOR TESTING RISK LEVEL HARMLESS DURATION SHORT.
  PRIVATE SECTION.
    DATA mo_cut TYPE REF TO zcl_stmt_sort.
    METHODS setup.
    METHODS sort_ascending FOR TESTING.
    METHODS sort_descending FOR TESTING.
    METHODS sort_by_two_fields FOR TESTING.
ENDCLASS.

CLASS ltc_stmt_sort IMPLEMENTATION.
  METHOD setup.
    mo_cut = NEW #( ).
  ENDMETHOD.

  METHOD sort_ascending.
    cl_abap_unit_assert=>assert_equals(
      act = mo_cut->ascending( VALUE #( ( 3 ) ( 1 ) ( 2 ) ) )
      exp = VALUE zcl_stmt_sort=>ty_ints( ( 1 ) ( 2 ) ( 3 ) ) ).
  ENDMETHOD.

  METHOD sort_descending.
    cl_abap_unit_assert=>assert_equals(
      act = mo_cut->descending( VALUE #( ( 3 ) ( 1 ) ( 2 ) ) )
      exp = VALUE zcl_stmt_sort=>ty_ints( ( 3 ) ( 2 ) ( 1 ) ) ).
  ENDMETHOD.

  METHOD sort_by_two_fields.
    cl_abap_unit_assert=>assert_equals(
      act = mo_cut->ranking( VALUE #( ( team = `b` points = 1 )
                                      ( team = `c` points = 3 )
                                      ( team = `a` points = 3 ) ) )
      exp = VALUE zcl_stmt_sort=>ty_scores( ( team = `a` points = 3 )
                                            ( team = `c` points = 3 )
                                            ( team = `b` points = 1 ) ) ).
  ENDMETHOD.
ENDCLASS.
