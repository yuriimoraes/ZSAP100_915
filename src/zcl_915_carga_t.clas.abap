CLASS zcl_915_carga_t DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_915_CARGA_T IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    INSERT z915_travel FROM ( SELECT * FROM /dmo/travel_m ).
    Commit work and wait.
    INSERT z915_booking_m FROM ( SELECT * FROM /dmo/booking_m ).
    Commit work and wait.
    INSERT z915_booking_sup FROM ( SELECT * FROM /dmo/booksuppl_m ).
    Commit work and wait.


  ENDMETHOD.
ENDCLASS.
