@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: '1.6. Consumo CDS en AMDP'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_CDS_47_MB
  with parameters
    PCountryCode : land1 //Acá si puedo usar el land1
  as select from /dmo/booking
  association [0..*] to ZI_TF_01 as _BooByCus on _BooByCus.TraverId = $projection.TravelId
{
  key travel_id                                                     as TravelId,
  key booking_id                                                    as BookingId,
      booking_date                                                  as BookingDate,
      carrier_id                                                    as CarrierId,
      connection_id                                                 as ConnectionId,
      flight_date                                                   as FlightDate,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      flight_price                                                  as FlightPrice,
      currency_code                                                 as CurrencyCode,
      _BooByCus(pCountryCode: $parameters.PCountryCode).customer_id as CustomerId
}
