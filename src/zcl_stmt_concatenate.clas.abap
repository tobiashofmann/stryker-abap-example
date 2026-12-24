"! CONCATENATE: joins strings or the lines of a table with a separator.
"! Tests: separator between the parts (join_lines), but none after a single part (join_single_line).
CLASS zcl_stmt_concatenate DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    TYPES ty_strings TYPE STANDARD TABLE OF string WITH EMPTY KEY.
    METHODS full_name IMPORTING iv_first TYPE string iv_last TYPE string RETURNING VALUE(rv) TYPE string.
    METHODS join IMPORTING it_parts TYPE ty_strings RETURNING VALUE(rv) TYPE string.
ENDCLASS.

CLASS zcl_stmt_concatenate IMPLEMENTATION.
  METHOD full_name.
    CONCATENATE iv_first iv_last INTO rv SEPARATED BY ` `.
  ENDMETHOD.

  METHOD join.
    CONCATENATE LINES OF it_parts INTO rv SEPARATED BY `,`.
  ENDMETHOD.
ENDCLASS.
