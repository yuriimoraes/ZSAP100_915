@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection View Booking Entity'
@Metadata.ignorePropagatedAnnotations: true

@Search.searchable: true
@Metadata.allowExtensions: true
define view entity Y915_C_BOOKING_M
  as projection on Y915_I_BOOKING_M
{
      @Search.defaultSearchElement: true
  key travel_id                 as TravelID,

  key booking_id                as BookingID,

      booking_date              as BookingDate,
      @ObjectModel.text.element: [ 'CustomerName' ]
      customer_id               as CustomerID,
      _Customer.last_name       as CustomerName,
      @ObjectModel.text.element: [ 'CustomerName' ]
      carrier_id                as CarrierID,
      _Carrier.name             as CarrierName,


      connection_id             as ConnectionID,
      @Consumption.valueHelpDefinition: [{ entity: { name: '/DMO/I_Flight', element: 'ConnectionID' },
                                           additionalBinding: [{ localElement: 'FlightDate', element: 'FlightDate' },
                                                               { localElement: 'CarrierID', element: 'AirlineID' },
                                                               { localElement: 'FlightPrice', element: 'Price' },
                                                               { localElement: 'CurrencyCode', element: 'CurrencyCode' }]
        }]

      flight_date               as FlightDate,
      @Semantics.amount.currencyCode: 'CurrencyCode'

      flight_price              as FlightPrice,

      currency_code             as CurrencyCode,

      @ObjectModel.text.element: [ 'BookingStatusText' ]
      booking_status            as BookingStatus,
      @UI.hidden: true
      _BookingStatus._Text.Text as BookingStatusText : localized,

      @UI.hidden: true
      last_changed_at           as LastChangedAt,
      /* Associations */
      _Travel      : redirected to parent Y915_C_TRAVEL_M,
      _BookingSupp : redirected to composition child Y915_C_BOOKINGSUPP_M,

      _BookingStatus,
      _Carrier,
      _Connection,
      _Customer
}
