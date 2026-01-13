@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: '3.6.Scalar Function c/ Tipo Referenciado'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_CDS_54_MB
  as select from /dmo/booking  as Booking
    inner join   /dmo/customer as _Customer on _Customer.customer_id = Booking.customer_id
{
  key Booking.travel_id                                               as TravelId,
  key Booking.booking_id                                              as BookingId,
      _Customer.country_code                                          as CountryCode,
      Booking.booking_date                                            as BookingDate,
      Booking.customer_id                                             as CustomerId,
      Booking.carrier_id                                              as CarrierId,
      Booking.connection_id                                           as ConnectionId,
      Booking.flight_date                                             as FlightDate,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      ZSF_02_price_country_mb( pCountryCode =>  _Customer.country_code,
                              pBookingPrice => Booking.flight_price ) as Price,
      //flight_price  as FlightPrice,
      Booking.currency_code                                           as CurrencyCode
}
