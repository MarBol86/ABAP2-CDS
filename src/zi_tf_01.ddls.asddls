@EndUserText.label: '1.1. Table Function – Definición'
@ClientHandling.type: #CLIENT_DEPENDENT
@ClientHandling.algorithm: #SESSION_VARIABLE
@AccessControl.authorizationCheck: #NOT_REQUIRED
define table function ZI_TF_01
  with parameters
//    @Environment.systemField: #CLIENT
//    pClient      : abap.clnt,
    pCountryCode : abap.char( 3 )
returns
{ //Devuelve la firma de los elementos
  key Client        : abap.clnt;
  key TraverId      : /dmo/travel_id;
  key Booking_id    : /dmo/booking_id;
  key customer_id   : /dmo/customer_id;
      first_name    : /dmo/first_name;
      last_name     : /dmo/last_name;
      booking_date  : /dmo/booking_date;
      carrier_id    : /dmo/carrier_id;
      connection_id : /dmo/connection_id;
      flight_date   : /dmo/flight_date;
      @Semantics.amount.currencyCode : 'currency_code'
      flight_price  : /dmo/flight_price;
      currency_code : /dmo/currency_code;
}
implemented by method
  zcl_amdp_tf=>get_customer_bookings; //Aunque el método no existe no hay errores de compilación