"! TRANSLATE: changes upper and lower case or replaces single characters.
"! Tests: mixed-case text for both directions (upper_case, lower_case), replaced characters (vowels_masked).
CLASS zcl_stmt_translate DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    METHODS to_upper IMPORTING iv_text TYPE string RETURNING VALUE(rv) TYPE string.
    METHODS to_lower IMPORTING iv_text TYPE string RETURNING VALUE(rv) TYPE string.
    METHODS mask_vowels IMPORTING iv_text TYPE string RETURNING VALUE(rv) TYPE string.
ENDCLASS.

CLASS zcl_stmt_translate IMPLEMENTATION.
  METHOD to_upper.
    rv = iv_text.
    TRANSLATE rv TO UPPER CASE.
  ENDMETHOD.

  METHOD to_lower.
    rv = iv_text.
    TRANSLATE rv TO LOWER CASE.
  ENDMETHOD.

  METHOD mask_vowels.
    rv = iv_text.
    TRANSLATE rv USING 'a*e*i*o*u*'.
  ENDMETHOD.
ENDCLASS.
