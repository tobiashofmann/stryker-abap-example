CLASS ltc_stmt_move DEFINITION FINAL FOR TESTING RISK LEVEL HARMLESS DURATION SHORT.
  PRIVATE SECTION.
    DATA mo_cut TYPE REF TO zcl_stmt_move.
    METHODS setup.
    METHODS long_text_truncated FOR TESTING.
    METHODS short_text_kept FOR TESTING.
    METHODS corresponding_fields FOR TESTING.
ENDCLASS.

CLASS ltc_stmt_move IMPLEMENTATION.
  METHOD setup.
    mo_cut = NEW #( ).
  ENDMETHOD.

  METHOD long_text_truncated.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->shorten( `abcdef` ) exp = `abc` ).
  ENDMETHOD.

  METHOD short_text_kept.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->shorten( `ab` ) exp = `ab` ).
  ENDMETHOD.

  METHOD corresponding_fields.
    cl_abap_unit_assert=>assert_equals(
      act = mo_cut->to_target( VALUE #( id = 7 name = `seven` extra = `ignored` ) )
      exp = VALUE zcl_stmt_move=>ty_target( id = 7 name = `seven` flag = abap_true ) ).
  ENDMETHOD.
ENDCLASS.
