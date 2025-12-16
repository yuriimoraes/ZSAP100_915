@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection View Travel Entity'
@Metadata.ignorePropagatedAnnotations: true

@Search.searchable: true

@Metadata.allowExtensions: true
define root view entity Y915_C_TRAVEL_M
  provider contract transactional_query
  as projection on Y915_I_TRAVEL_M
{



      @Search.defaultSearchElement: true
  key travel_id                 as TravelID,
      @ObjectModel.text.element: ['AgencyName']
      agency_id                 as AgencyID,
      _Agency.Name              as AgencyName,
      @ObjectModel.text.element: ['CustomerName']
      customer_id               as CustomerID,
      _Customer.LastName        as CustomerName,

      begin_date                as BeginDate,
      end_date                  as EndDate,

      @Semantics.amount.currencyCode: 'CurrencyCode'
      booking_fee               as BookingFee,

      @Semantics.amount.currencyCode: 'CurrencyCode'
      total_price               as TotalPrice,

      currency_code             as CurrencyCode,

      @ObjectModel.text.element: ['OverallStatusText']
      overall_status            as OverallStatus,
      _OverallStatus._Text.Text as OverallStatusText : localized,


      @UI.identification: [{ position: 46 }]
      description               as Description,
      @UI.hidden: true
      last_changed_at           as LastChangedAt,

      /* Associations */
      _Agency,
      _Booking : redirected to composition child Y915_C_BOOKING_M,
      _Currency,
      _Customer,
      _OverallStatus

}
