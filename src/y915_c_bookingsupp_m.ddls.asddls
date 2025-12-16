@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection View Booking Supp Entity'
@Metadata.ignorePropagatedAnnotations: true

@Metadata.allowExtensions: true
define view entity Y915_C_BOOKINGSUPP_M
  as projection on Y915_I_Bookingsup_m
{

      @Search.defaultSearchElement: true
  key travel_id                   as TravelID,
  key booking_id                  as BookingID,
  key booking_supplement_id       as BookingSupplementID,

      @UI.identification: [{ position: 20 }]
      @UI.lineItem: [{ position: 20, importance: #HIGH }]
      @Consumption.valueHelpDefinition: [{ entity: { name: '/DMO/I_Supplement', element: 'SupplementID' },
                                             additionalBinding: [{ localElement: 'Price', element: 'Price' },
                                                                 { localElement: 'CurrencyCode', element: 'CurrencyCode' }]
          }]
      @ObjectModel.text.element: [ 'SupplementDescription' ]
      supplement_id               as SupplementID,
      _SupplementText.Description as SupplementDescription : localized,

      @Semantics.amount.currencyCode: 'CurrencyCode'

      price                       as Price,

      currency_code               as CurrencyCode,
      @UI.hidden: true
      last_changed_at             as LastChangedAt,
      /* Associations */
      _Travel  : redirected to Y915_C_TRAVEL_M,
      _Booking : redirected to parent Y915_C_BOOKING_M,
      _Product,
      _SupplementText
}
