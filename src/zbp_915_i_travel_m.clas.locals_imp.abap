CLASS lhc_Y915_I_TRAVEL_M DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR y915_i_travel_m RESULT result.
    METHODS copia FOR MODIFY
      IMPORTING keys FOR ACTION y915_i_travel_m~copia.
    METHODS earlynumbering_cba_booking FOR NUMBERING
      IMPORTING entities FOR CREATE y915_i_travel_m\_booking.
    METHODS earlynumbering_create FOR NUMBERING
      IMPORTING entities FOR CREATE y915_i_travel_m.


ENDCLASS.

CLASS lhc_Y915_I_TRAVEL_M IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD earlynumbering_create.

    TRY.
        cl_numberrange_runtime=>number_get(
          EXPORTING
            nr_range_nr       = '01'
            object            = '/DMO/TRV_M'
            quantity          = 1
          IMPORTING
           number            = DATA(lv_last_number)
            returned_quantity = DATA(lv_quantity)
        ).
      CATCH cx_nr_object_not_found INTO DATA(lo_not_found).

        LOOP AT entities ASSIGNING FIELD-SYMBOL(<ls_entity>).
          APPEND VALUE #( %cid      = <ls_entity>-%cid
                          %key      = <ls_entity>-%key ) TO failed-y915_i_travel_m.
          APPEND VALUE #( %cid      = <ls_entity>-%cid
          %key      = <ls_entity>-%key
          %msg      = lo_not_found ) TO reported-y915_i_travel_m.
        ENDLOOP.

      CATCH cx_number_ranges INTO DATA(lo_number).
        LOOP AT entities ASSIGNING <ls_entity>.

          APPEND VALUE #( %cid      = <ls_entity>-%cid
                          %key      = <ls_entity>-%key  ) TO failed-y915_i_travel_m.
          APPEND VALUE #( %cid      = <ls_entity>-%cid
                          %key      = <ls_entity>-%key
                          %msg      = lo_number ) TO reported-y915_i_travel_m.
        ENDLOOP.
    ENDTRY.

    LOOP AT entities ASSIGNING <ls_entity>.

      APPEND VALUE #( %cid      = <ls_entity>-%cid
                      travel_id = lv_last_number ) TO mapped-y915_i_travel_m.

    ENDLOOP.

  ENDMETHOD.

  METHOD earlynumbering_cba_Booking.

    DATA lv_quantity TYPE /dmo/booking_id.

    READ ENTITIES OF y915_i_travel_m IN LOCAL MODE
      ENTITY  y915_i_travel_m BY \_Booking
      FROM CORRESPONDING #( entities )
      LINK DATA(lt_linked_data).

    LOOP AT entities ASSIGNING FIELD-SYMBOL(<entity>) GROUP BY <entity>-travel_id.

      lv_quantity = REDUCE #( INIT lv_maximo = CONV /dmo/booking_id( '0' )
                              FOR ls_linked_data IN lt_linked_data WHERE ( source-travel_id = <entity>-travel_id )
                              NEXT lv_maximo = COND /dmo/booking_id( WHEN lv_maximo < ls_linked_data-target-booking_id
                               THEN ls_linked_data-target-booking_id
                               ELSE lv_quantity ) ) .

      LOOP AT entities ASSIGNING FIELD-SYMBOL(<entity_mapp>) USING KEY entity WHERE travel_id = <entity>-travel_id.
        LOOP AT <entity_mapp>-%target ASSIGNING FIELD-SYMBOL(<booking>).
          APPEND CORRESPONDING #( <booking> ) TO mapped-y915_i_booking_m ASSIGNING FIELD-SYMBOL(<mapp>).
          IF <mapp> IS ASSIGNED AND <mapp>-booking_id IS INITIAL.
            <mapp>-booking_id = lv_quantity + 1.
          ENDIF.
        ENDLOOP.

      ENDLOOP.
    ENDLOOP.


  ENDMETHOD.

  METHOD copia.

    DATA lt_travel TYPE TABLE FOR CREATE y915_i_travel_m.
    DATA lt_booking TYPE TABLE FOR CREATE y915_i_travel_m\_Booking.
    DATA lt_booking_supp TYPE TABLE FOR CREATE y915_i_booking_m\_BookingSupp.

    READ ENTITIES OF y915_i_travel_m IN LOCAL MODE
      ENTITY  y915_i_travel_m
      ALL FIELDS
      WITH CORRESPONDING #( keys )
      RESULT DATA(lt_travel_read)
      FAILED DATA(lt_travel_failed).

    READ ENTITIES OF y915_i_travel_m IN LOCAL MODE
    ENTITY  y915_i_travel_m BY \_Booking
      ALL FIELDS
      WITH CORRESPONDING #( lt_travel_read )
      RESULT DATA(lt_booking_read)
      FAILED DATA(lt_booking_failed).

    READ ENTITIES OF y915_i_travel_m IN LOCAL MODE
     ENTITY  y915_i_booking_m BY \_BookingSupp
       ALL FIELDS
       WITH CORRESPONDING #( lt_booking_read )
       RESULT DATA(lt_booking_supp_read)
       FAILED DATA(lt_booking_supp_failed).

    LOOP AT lt_travel_read ASSIGNING FIELD-SYMBOL(<ls_travel_read>) USING KEY entity.
      APPEND VALUE #( %cid      = keys[ travel_id = <ls_travel_read>-travel_id ]-%cid
                      %data     = CORRESPONDING #( <ls_travel_read> EXCEPT Travel_id )  ) TO lt_travel ASSIGNING FIELD-SYMBOL(<ls_travel_c>).

      APPEND VALUE #( %cid_ref = <ls_travel_c>-%cid ) TO lt_booking ASSIGNING FIELD-SYMBOL(<ls_booking_c>).

      LOOP AT lt_booking_read ASSIGNING FIELD-SYMBOL(<ls_booking_read>)
      USING KEY entity
      WHERE travel_id = <ls_travel_read>-travel_id.
        APPEND VALUE #( %cid      = <ls_travel_read>-travel_id && <ls_booking_read>-booking_id
                        %data     = CORRESPONDING #( <ls_booking_read> EXCEPT travel_id )  ) TO <ls_booking_c>-%target ASSIGNING FIELD-SYMBOL(<ls_booking_cc>).

        APPEND VALUE #( %cid_ref = <ls_booking_cc>-%cid ) TO lt_booking_supp ASSIGNING FIELD-SYMBOL(<ls_booking_supp_c>).

        LOOP AT lt_booking_supp_read ASSIGNING FIELD-SYMBOL(<ls_booking_supp_read>) USING KEY entity  WHERE travel_id = <ls_travel_read>-travel_id
                                                                                     AND booking_id = <ls_booking_read>-booking_id.
          APPEND VALUE #( %cid      = <ls_travel_read>-travel_id && <ls_booking_read>-booking_id && <ls_booking_supp_read>-supplement_id
                          %data     = CORRESPONDING #( <ls_booking_supp_read> EXCEPT travel_id booking_id )  ) TO <ls_booking_supp_c>-%target.
        ENDLOOP.
      ENDLOOP.


    ENDLOOP.

    "update data ddic
    MODIFY ENTITIES OF y915_i_travel_m in local mode
      ENTITY y915_i_travel_m
        CREATE FIELDS (  agency_id customer_id begin_date end_date booking_fee total_price currency_code overall_status description )
        WITH   lt_travel
      ENTITY y915_i_travel_m CREATE BY \_Booking
       FIELDS ( booking_id  booking_date customer_id carrier_id connection_id flight_date flight_price currency_code booking_status  )
        WITH lt_booking
        ENTITY y915_i_booking_m CREATE BY \_BookingSupp
        FIELDS ( booking_supplement_id  supplement_id price currency_code )
        WITH lt_booking_supp
      MAPPED DATA(it_mapp).

    mapped-y915_i_travel_m = it_mapp-y915_i_travel_m.



  ENDMETHOD.

ENDCLASS.
