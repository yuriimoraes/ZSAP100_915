@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Booking Supplement Entity'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity Y915_I_Bookingsup_m
  as select from z915_booking_sup
  association        to parent Y915_I_BOOKING_M   as _Booking        on $projection.booking_id = _Booking.booking_id
                                                                      and $projection.travel_id = _Booking.travel_id
                                                                      
  association [1..1] to Y915_I_TRAVEL_M       as _Travel        on $projection.travel_id = _Travel.travel_id
  association [1..1] to /DMO/I_Supplement     as _Product        on $projection.supplement_id = _Product.SupplementID
  association [1..*] to /DMO/I_SupplementText as _SupplementText on $projection.supplement_id = _SupplementText.SupplementID
{
  key travel_id,
  key booking_id,
  key booking_supplement_id,
      supplement_id,
      @Semantics.amount.currencyCode: 'currency_code'
      price,
      currency_code,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      last_changed_at,

      // Association
      _Travel,
      _Booking,
      _Product,
      _SupplementText
}
