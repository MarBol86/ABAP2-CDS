@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Capa de proyeccion'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_CDS_58_MB
  provider contract transactional_query
  as projection on ZI_CDS_57_MB
{
  key     TravelId,
  key     BookingId,
          BookingDate,
          CustomerId,
          CarrierId,
          ConnectionId,
          FlightDate,
          @Semantics.amount.currencyCode: 'CurrencyCode'
          FlightPrice,
          @EndUserText.label: 'Price with Discount'
          @Semantics.amount.currencyCode: 'CurrencyCode'
          @ObjectModel.virtualElementCalculatedBy: 'ABAP:ZCL_VIRTUAL_ELEM_MB'
          // nombre del campo : tipo del campo
  virtual DiscountedPrice : abap.curr( 16, 2 ),
          CurrencyCode
}
