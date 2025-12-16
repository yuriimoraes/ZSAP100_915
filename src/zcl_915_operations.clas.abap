CLASS zcl_915_operations DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_915_operations IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.
    DATA: lv_result TYPE i.

    " read entidade simples
*    READ ENTITY y915_i_travel_m
*     FROM VALUE #( ( %key-travel_id = '00000005'
*                      %control = VALUE #( agency_id   = if_abap_behv=>mk-on
*                                          customer_id = if_abap_behv=>mk-on ) ) )
*     RESULT DATA(lt_travel)
*     FAILED DATA(lt_fail)
*     REPORTED DATA(lt_report).
*
*    out->write( data = lt_travel ).
*    IF lt_fail IS NOT INITIAL OR lt_report IS NOT INITIAL.
*      out->write( 'Errors or Warnings occurred during read of entidade simples' ).
*      out->write( data = lt_fail ).
*      out->write( data = lt_report ).
*    ENDIF.

*    " READ entidades
*    READ ENTITIES of y915_i_travel_m
*      entity  y915_i_travel_m
*      ALL FIELDS
*      WITH VALUE #( ( %key-travel_id = '00000005' ) )
*     RESULT DATA(lt_travel)
*      entity y915_i_booking_m
*      all FIELDS WITH VALUE #( ( %key-travel_id  = '00000005'
*                                 %key-booking_id = '0002' ) )
*      RESULT DATA(lt_booking)
*      entity Y915_I_Bookingsup_m
*      all FIELDS WITH VALUE #( ( %key-travel_id  = '00000005'
*                                 %key-booking_id = '0002'
*                                 %key-booking_supplement_id = '01' ) )
*      RESULT DATA(lt_booking_sup)
*
*     FAILED DATA(lt_fail)
*     REPORTED DATA(lt_report).
*
**out->write( data = lt_result ).
*    IF lt_fail IS NOT INITIAL OR lt_report IS NOT INITIAL.
*      out->write( 'Errors or Warnings occurred during read of entidade simples' ).
*      out->write( data = lt_fail ).
*      out->write( data = lt_report ).
*    ENDIF.

    " create entidade simples
*    MODIFY ENTITY y915_i_travel_m
*      CREATE FROM VALUE #( ( %cid = 'cid'
*                             %data-begin_date = '20250327'
*                             %control-begin_date = if_abap_behv=>mk-on ) )
*                             FAILED DATA(lt_fail)
*                             REPORTED DATA(lt_report)
*                             MAPPED DATA(lt_mapped).
*      IF lt_fail IS INITIAL AND lt_report IS INITIAL.
*        COMMIT ENTITIES.
*        out->write( 'Create successful' ).
*        out->write( data = lt_mapped ).
*      ELSE.
*        out->write( 'Errors or Warnings occurred during create of entidade simples' ).
*        out->write( data = lt_fail ).
*        out->write( data = lt_report ).
*      ENDIF.

    " update entidade simples
*    MODIFY ENTITIES OF y915_i_travel_m ENTITY y915_i_travel_m
*      CREATE FROM VALUE #( ( %cid = 'cid'
*                             %data-begin_date = '20250327'
*                             %control-begin_date = if_abap_behv=>mk-on ) )
*      CREATE BY \_Booking
*      FROM VALUE #( ( %cid_ref = 'cid'
*                      %target = value #(  (  %cid = 'cidb'
*                             %data-booking_date = '20250326'
*                             %control-booking_date = if_abap_behv=>mk-on ) ) ) )
*                             FAILED DATA(lt_fail)
*                             REPORTED DATA(lt_report)
*                             MAPPED DATA(lt_mapped).
*      IF lt_fail IS INITIAL AND lt_report IS INITIAL.
*        COMMIT ENTITIES.
*        out->write( 'Modify successful' ).
*        out->write( data = lt_mapped ).
*      ELSE.
*        out->write( 'Errors or Warnings occurred during create of entidade simples' ).
*        out->write( data = lt_fail ).
*        out->write( data = lt_report ).
*      ENDIF.

    " delete entidade simples
* MODIFY ENTITY y915_i_travel_m
*
*      DELETE FROM VALUE #( ( %key-travel_id = '00004590' ) )
*
*                             FAILED DATA(lt_fail)
*                             REPORTED DATA(lt_report)
*                             MAPPED DATA(lt_mapped).
*      IF lt_fail IS INITIAL AND lt_report IS INITIAL.
*        COMMIT ENTITIES.
*        out->write( 'Deleted successful' ).
*        out->write( data = lt_mapped ).
*      ELSE.
*        out->write( 'Errors or Warnings occurred during create of entidade simples' ).
*        out->write( data = lt_fail ).
*        out->write( data = lt_report ).
*      ENDIF.

    " update entidade simples
    MODIFY ENTITY y915_i_travel_m
          UPDATE SET FIELDS WITH VALUE #( ( %key-travel_id = '00004589'
                                 %data-begin_date = '20250601') )
                                 FAILED DATA(lt_fail)
                                 REPORTED DATA(lt_report)
                                 MAPPED DATA(lt_mapped).
    IF lt_fail IS INITIAL AND lt_report IS INITIAL.
      COMMIT ENTITIES.
      out->write( 'updated successful' ).
      out->write( data = lt_mapped ).
    ELSE.
      out->write( 'Errors or Warnings occurred during create of entidade simples' ).
      out->write( data = lt_fail ).
      out->write( data = lt_report ).
    ENDIF.


  ENDMETHOD.

ENDCLASS.
