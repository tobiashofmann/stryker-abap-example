CLASS ltc_stmt_try DEFINITION FINAL FOR TESTING RISK LEVEL HARMLESS DURATION SHORT.
  PRIVATE SECTION.
    DATA mo_cut TYPE REF TO zcl_stmt_try.
    METHODS setup.
    METHODS average_of_values FOR TESTING RAISING cx_sy_range_out_of_bounds.
    METHODS zero_count_is_caught FOR TESTING RAISING cx_sy_range_out_of_bounds.
    METHODS negative_count_raises FOR TESTING.
ENDCLASS.

CLASS ltc_stmt_try IMPLEMENTATION.
  METHOD setup.
    mo_cut = NEW #( ).
  ENDMETHOD.

  METHOD average_of_values.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->average( iv_sum = 12 iv_count = 3 ) exp = 4 ).
  ENDMETHOD.

  METHOD zero_count_is_caught.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->average( iv_sum = 12 iv_count = 0 ) exp = -1 ).
  ENDMETHOD.

  METHOD negative_count_raises.
    TRY.
        mo_cut->average( iv_sum = 12 iv_count = -1 ).
        cl_abap_unit_assert=>fail( `exception expected` ).
      CATCH cx_sy_range_out_of_bounds.
        RETURN.
    ENDTRY.
  ENDMETHOD.
ENDCLASS.
