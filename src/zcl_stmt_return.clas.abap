"! RETURN, CONTINUE and IS INITIAL: leaves a method or skips a loop pass early.
"! Tests: with and without a name (with_name, without_name), an empty word between others (empty_words_skipped).
CLASS zcl_stmt_return DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    TYPES ty_strings TYPE STANDARD TABLE OF string WITH EMPTY KEY.
    METHODS greeting IMPORTING iv_name TYPE string RETURNING VALUE(rv) TYPE string.
    METHODS count_filled IMPORTING it_words TYPE ty_strings RETURNING VALUE(rv) TYPE i.
ENDCLASS.

CLASS zcl_stmt_return IMPLEMENTATION.
  METHOD greeting.
    IF iv_name IS INITIAL.
      rv = `Hello guest`.
      RETURN.
    ENDIF.
    rv = |Hello { iv_name }|.
  ENDMETHOD.

  METHOD count_filled.
    LOOP AT it_words INTO DATA(lv_word).
      IF lv_word IS INITIAL.
        CONTINUE.
      ENDIF.
      rv = rv + 1.
    ENDLOOP.
  ENDMETHOD.
ENDCLASS.
