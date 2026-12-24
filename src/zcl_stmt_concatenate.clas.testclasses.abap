CLASS ltc_stmt_concatenate DEFINITION FINAL FOR TESTING RISK LEVEL HARMLESS DURATION SHORT.
  PRIVATE SECTION.
    DATA mo_cut TYPE REF TO zcl_stmt_concatenate.
    METHODS setup.
    METHODS first_and_last_name FOR TESTING.
    METHODS join_lines FOR TESTING.
    METHODS join_single_line FOR TESTING.
ENDCLASS.

CLASS ltc_stmt_concatenate IMPLEMENTATION.
  METHOD setup.
    mo_cut = NEW #( ).
  ENDMETHOD.

  METHOD first_and_last_name.
    cl_abap_unit_assert=>assert_equals(
      act = mo_cut->full_name( iv_first = `Ada` iv_last = `Lovelace` )
      exp = `Ada Lovelace` ).
  ENDMETHOD.

  METHOD join_lines.
    cl_abap_unit_assert=>assert_equals(
      act = mo_cut->join( VALUE #( ( `a` ) ( `b` ) ( `c` ) ) )
      exp = `a,b,c` ).
  ENDMETHOD.

  METHOD join_single_line.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->join( VALUE #( ( `a` ) ) ) exp = `a` ).
  ENDMETHOD.
ENDCLASS.
