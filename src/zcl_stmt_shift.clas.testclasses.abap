CLASS ltc_stmt_shift DEFINITION FINAL FOR TESTING RISK LEVEL HARMLESS DURATION SHORT.
  PRIVATE SECTION.
    DATA mo_cut TYPE REF TO zcl_stmt_shift.
    METHODS setup.
    METHODS leading_zeros_removed FOR TESTING.
    METHODS inner_zeros_kept FOR TESTING.
    METHODS prefix_dropped FOR TESTING.
ENDCLASS.

CLASS ltc_stmt_shift IMPLEMENTATION.
  METHOD setup.
    mo_cut = NEW #( ).
  ENDMETHOD.

  METHOD leading_zeros_removed.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->strip_zeros( `000123` ) exp = `123` ).
  ENDMETHOD.

  METHOD inner_zeros_kept.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->strip_zeros( `1020` ) exp = `1020` ).
  ENDMETHOD.

  METHOD prefix_dropped.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->drop_prefix( iv_text = `abcdef` iv_count = 2 ) exp = `cdef` ).
  ENDMETHOD.
ENDCLASS.
