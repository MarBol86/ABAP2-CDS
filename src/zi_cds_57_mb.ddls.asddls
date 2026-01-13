@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: '4.1. Object Model – Elemento Virtual'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_CDS_57_MB
  as select from /dmo/booking
{
  key travel_id         as TravelId,
  key booking_id        as BookingId,
      booking_date      as BookingDate,
      customer_id       as CustomerId,
      carrier_id        as CarrierId,
      connection_id     as ConnectionId,
      flight_date       as FlightDate,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      flight_price      as FlightPrice,
      currency_code     as CurrencyCode,
      //Nombre de tipo + "." + #Referencia
      ZEN_01_MB.#Posted as InvoiceStatus
}
