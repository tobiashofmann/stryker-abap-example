"! TRY, CATCH and RAISE EXCEPTION: handles one exception and passes another one on.
"! Tests: count 0 is caught (zero_count_is_caught), count -1 reaches the caller (negative_count_raises).
CLASS zcl_stmt_try DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    METHODS average IMPORTING iv_sum TYPE i iv_count TYPE i RETURNING VALUE(rv) TYPE i
                    RAISING cx_sy_range_out_of_bounds.
ENDCLASS.

CLASS zcl_stmt_try IMPLEMENTATION.
  METHOD average.
    TRY.
        IF iv_count < 0.
          RAISE EXCEPTION TYPE cx_sy_range_out_of_bounds.
        ENDIF.
        rv = iv_sum / iv_count.
      CATCH cx_sy_zerodivide.
        rv = -1.
    ENDTRY.
  ENDMETHOD.
ENDCLASS.
