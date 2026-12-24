"! COLLECT: sums up numeric fields of lines with the same key.
"! Tests: one key twice and one key once (amounts_summed_per_category), empty table (no_sales).
CLASS zcl_stmt_collect DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    TYPES ty_category TYPE c LENGTH 1.
    TYPES: BEGIN OF ty_sale,
             category TYPE ty_category,
             amount   TYPE i,
           END OF ty_sale.
    TYPES ty_sales TYPE STANDARD TABLE OF ty_sale WITH EMPTY KEY.
    TYPES ty_totals TYPE STANDARD TABLE OF ty_sale WITH NON-UNIQUE KEY category.
    METHODS totals IMPORTING it_sales TYPE ty_sales RETURNING VALUE(rt) TYPE ty_totals.
ENDCLASS.

CLASS zcl_stmt_collect IMPLEMENTATION.
  METHOD totals.
    LOOP AT it_sales INTO DATA(ls_sale).
      COLLECT ls_sale INTO rt.
    ENDLOOP.
  ENDMETHOD.
ENDCLASS.
