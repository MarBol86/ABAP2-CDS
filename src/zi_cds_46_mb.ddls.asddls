@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: '1.4. Table Function - Consumo en CDS'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_CDS_46_MB
  as select from /dmo/travel as Travel
  association [0..*] to ZI_TF_01 as _BookingsByCustomer on _BookingsByCustomer.TraverId = $projection.TravelId
{
  key travel_id                                          as TravelId,
      agency_id                                          as AgencyId,
      customer_id                                        as CustomerId,
      begin_date                                         as BeginDate,
      end_date                                           as EndDate,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      booking_fee                                        as BookingFee,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      total_price                                        as TotalPrice,
      currency_code                                      as CurrencyCode,
      description                                        as Description,
      status                                             as Status,
      _BookingsByCustomer(pCountryCode : 'US').last_name as LastName
}
