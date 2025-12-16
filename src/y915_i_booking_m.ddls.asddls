@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Booking Entity'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}

define view entity Y915_I_BOOKING_M
  as select from z915_booking_m

  association        to parent Y915_I_TRAVEL_M   as _Travel        on $projection.travel_id = _Travel.travel_id
  composition [0..*] of Y915_I_Bookingsup_m      as _BookingSupp

  association [1..1] to /dmo/customer            as _Customer      on $projection.customer_id = _Customer.customer_id
  association [1..1] to /dmo/carrier             as _Carrier       on $projection.carrier_id = _Carrier.carrier_id
  association [1..1] to /dmo/connection          as _Connection    on $projection.connection_id = _Connection.connection_id
  association [1..1] to /DMO/I_Booking_Status_VH as _BookingStatus on $projection.booking_status = _BookingStatus.BookingStatus
{
  key travel_id,
  key booking_id,
      booking_date,
      customer_id,
      carrier_id,
      connection_id,
      flight_date,
      @Semantics.amount.currencyCode: 'currency_code'
      flight_price,
      currency_code,
      booking_status,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      last_changed_at,

      //Associations
      _Travel,
      _BookingSupp,
      _Customer,
      _Carrier,
      _Connection,
      _BookingStatus
}
