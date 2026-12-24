"! MODIFY: changes lines of a table by index or by condition.
"! Tests: index beyond the last line (index_out_of_range), quantities below, at and above 0 (negatives_cleared).
CLASS zcl_stmt_modify DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    TYPES: BEGIN OF ty_stock,
             item     TYPE string,
             quantity TYPE i,
           END OF ty_stock.
    TYPES ty_stocks TYPE STANDARD TABLE OF ty_stock WITH EMPTY KEY.
    TYPES ty_ints TYPE STANDARD TABLE OF i WITH EMPTY KEY.
    METHODS replace_at IMPORTING it_values TYPE ty_ints iv_index TYPE i iv_value TYPE i
                       RETURNING VALUE(rt) TYPE ty_ints.
    METHODS clear_negative IMPORTING it_stocks TYPE ty_stocks RETURNING VALUE(rt) TYPE ty_stocks.
ENDCLASS.

CLASS zcl_stmt_modify IMPLEMENTATION.
  METHOD replace_at.
    rt = it_values.
    MODIFY rt FROM iv_value INDEX iv_index.
  ENDMETHOD.

  METHOD clear_negative.
    DATA ls_zero TYPE ty_stock.
    rt = it_stocks.
    ls_zero-quantity = 0.
    MODIFY rt FROM ls_zero TRANSPORTING quantity WHERE quantity < 0.
  ENDMETHOD.
ENDCLASS.
