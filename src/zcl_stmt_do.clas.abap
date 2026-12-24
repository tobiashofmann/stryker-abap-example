"! DO: repeats a block n times, or until EXIT.
"! Tests: no pass at all (factorial_of_zero), limit exactly on a square number (square_equal_to_limit).
CLASS zcl_stmt_do DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    METHODS factorial IMPORTING iv_n TYPE i RETURNING VALUE(rv) TYPE i.
    METHODS first_square_above IMPORTING iv_limit TYPE i RETURNING VALUE(rv) TYPE i.
ENDCLASS.

CLASS zcl_stmt_do IMPLEMENTATION.
  METHOD factorial.
    rv = 1.
    DO iv_n TIMES.
      rv = rv * sy-index.
    ENDDO.
  ENDMETHOD.

  METHOD first_square_above.
    DO.
      rv = sy-index * sy-index.
      IF rv > iv_limit.
        EXIT.
      ENDIF.
    ENDDO.
  ENDMETHOD.
ENDCLASS.
