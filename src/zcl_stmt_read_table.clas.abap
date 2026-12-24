"! READ TABLE: reads a line by key or by index and checks sy-subrc.
"! Tests: line found and not found, by key (name_by_key, name_missing) and by value (index_by_value, index_missing).
CLASS zcl_stmt_read_table DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    TYPES: BEGIN OF ty_person,
             id   TYPE i,
             name TYPE string,
           END OF ty_person.
    TYPES ty_persons TYPE STANDARD TABLE OF ty_person WITH EMPTY KEY.
    TYPES ty_ints TYPE STANDARD TABLE OF i WITH EMPTY KEY.
    METHODS name_of IMPORTING it_persons TYPE ty_persons iv_id TYPE i RETURNING VALUE(rv) TYPE string.
    METHODS index_of IMPORTING it_values TYPE ty_ints iv_value TYPE i RETURNING VALUE(rv) TYPE i.
    METHODS value_at IMPORTING it_values TYPE ty_ints iv_index TYPE i RETURNING VALUE(rv) TYPE i.
ENDCLASS.

CLASS zcl_stmt_read_table IMPLEMENTATION.
  METHOD name_of.
    DATA ls_person TYPE ty_person.
    READ TABLE it_persons INTO ls_person WITH KEY id = iv_id.
    IF sy-subrc = 0.
      rv = ls_person-name.
    ELSE.
      rv = `unknown`.
    ENDIF.
  ENDMETHOD.

  METHOD index_of.
    rv = -1.
    READ TABLE it_values WITH KEY table_line = iv_value TRANSPORTING NO FIELDS.
    IF sy-subrc = 0.
      rv = sy-tabix.
    ENDIF.
  ENDMETHOD.

  METHOD value_at.
    READ TABLE it_values INTO rv INDEX iv_index.
  ENDMETHOD.
ENDCLASS.
