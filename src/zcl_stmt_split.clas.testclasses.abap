CLASS ltc_stmt_split DEFINITION FINAL FOR TESTING RISK LEVEL HARMLESS DURATION SHORT.
  PRIVATE SECTION.
    DATA mo_cut TYPE REF TO zcl_stmt_split.
    METHODS setup.
    METHODS split_into_table FOR TESTING.
    METHODS split_into_fields FOR TESTING.
    METHODS no_separator FOR TESTING.
ENDCLASS.

CLASS ltc_stmt_split IMPLEMENTATION.
  METHOD setup.
    mo_cut = NEW #( ).
  ENDMETHOD.

  METHOD split_into_table.
    cl_abap_unit_assert=>assert_equals(
      act = mo_cut->fields( `a;bb;ccc` )
      exp = VALUE zcl_stmt_split=>ty_strings( ( `a` ) ( `bb` ) ( `ccc` ) ) ).
  ENDMETHOD.

  METHOD split_into_fields.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->domain_of( `ada@example.org` ) exp = `example.org` ).
  ENDMETHOD.

  METHOD no_separator.
    cl_abap_unit_assert=>assert_initial( mo_cut->domain_of( `nobody` ) ).
  ENDMETHOD.
ENDCLASS.
