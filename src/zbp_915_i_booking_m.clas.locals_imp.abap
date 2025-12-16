CLASS lhc_y915_i_booking_m DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS earlynumbering_cba_Bookingsupp FOR NUMBERING
      IMPORTING entities FOR CREATE Y915_I_BOOKING_M\_Bookingsupp.

ENDCLASS.

CLASS lhc_y915_i_booking_m IMPLEMENTATION.

  METHOD earlynumbering_cba_Bookingsupp.

    DATA max_booking_suppl_id TYPE /dmo/booking_supplement_id.

    READ ENTITIES OF y915_i_travel_m IN LOCAL MODE
      ENTITY  y915_i_booking_m BY \_BookingSupp
      FROM CORRESPONDING #( entities )
      LINK DATA(booking_supplements).

    LOOP AT entities ASSIGNING FIELD-SYMBOL(<entity>) GROUP BY <entity>-%tky.

      max_booking_suppl_id = REDUCE #( INIT lv_maximo = CONV /dmo/booking_supplement_id( '0' )
                              FOR ls_linked_data IN booking_supplements WHERE ( source-travel_id = <entity>-travel_id
                                                                            AND source-booking_id = <entity>-booking_id )
                              NEXT lv_maximo = COND /dmo/booking_supplement_id( WHEN lv_maximo < ls_linked_data-target-booking_supplement_id
                                                                               THEN ls_linked_data-target-booking_supplement_id
                                                                               ELSE max_booking_suppl_id ) ) .

      LOOP AT entities ASSIGNING FIELD-SYMBOL(<entity_mapp>) USING KEY entity WHERE travel_id  = <entity>-travel_id
                                                                                AND booking_id = <entity>-booking_id.
        LOOP AT <entity_mapp>-%target ASSIGNING FIELD-SYMBOL(<booking_wo_numbers>).
          APPEND CORRESPONDING #( <booking_wo_numbers> ) TO mapped-y915_i_bookingsup_m ASSIGNING FIELD-SYMBOL(<mapp>).
          IF <mapp> IS ASSIGNED AND <mapp>-booking_supplement_id IS INITIAL.
            <mapp>-booking_supplement_id = max_booking_suppl_id + 1.
          ENDIF.
        ENDLOOP.

      ENDLOOP.
    ENDLOOP.


  ENDMETHOD.

ENDCLASS.

*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations
