CLASS ltc_stmt_collect DEFINITION FINAL FOR TESTING RISK LEVEL HARMLESS DURATION SHORT.
  PRIVATE SECTION.
    DATA mo_cut TYPE REF TO zcl_stmt_collect.
    METHODS setup.
    METHODS amounts_summed_per_category FOR TESTING.
    METHODS no_sales FOR TESTING.
ENDCLASS.

CLASS ltc_stmt_collect IMPLEMENTATION.
  METHOD setup.
    mo_cut = NEW #( ).
  ENDMETHOD.

  METHOD amounts_summed_per_category.
    cl_abap_unit_assert=>assert_equals(
      act = mo_cut->totals( VALUE #( ( category = 'A' amount = 10 )
                                     ( category = 'B' amount = 5 )
                                     ( category = 'A' amount = 7 ) ) )
      exp = VALUE zcl_stmt_collect=>ty_totals( ( category = 'A' amount = 17 )
                                               ( category = 'B' amount = 5 ) ) ).
  ENDMETHOD.

  METHOD no_sales.
    cl_abap_unit_assert=>assert_initial( mo_cut->totals( VALUE #( ) ) ).
  ENDMETHOD.
ENDCLASS.
