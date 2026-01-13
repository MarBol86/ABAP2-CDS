CLASS zcl_amdp_tf DEFINITION PUBLIC  FINAL  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_amdp_marker_hdb. "Interfaz obligatoria, indica que la clase es del mismo tipo de la interfaz
* "En encapsulación pública como método estático
    CLASS-METHODS get_customer_bookings FOR TABLE FUNCTION zi_tf_01. "La firma del método no tiene parámetros, los parámetos se indican en el TF
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_AMDP_TF IMPLEMENTATION.


  METHOD get_customer_bookings BY DATABASE FUNCTION FOR HDB LANGUAGE SQLSCRIPT
                               OPTIONS READ-ONLY
                               USING /dmo/booking /dmo/customer .
* Estamos en el contenedor de la BD | No se permite escribir "/"
* Los campos tienen que devuelve tienen que tener el mismo nombre o solucionarlo con el uso de alias
   RETURN SELECT b.client,
           b.travel_id as TraverId,
           b.Booking_id,
           b.customer_id,
           c.first_name,
           c.last_name,
           b.booking_date,
           b.carrier_id,
           b.connection_id,
           b.flight_date,
           b.flight_price,
           b.currency_code
        from "/DMO/BOOKING" as b
        inner join "/DMO/CUSTOMER" as c
                on b.client = c.client
               and b.customer_id = c.customer_id
        where c.country_code = :pCountryCode
        ORDER BY b.booking_date DESC;

  ENDMETHOD.
ENDCLASS.
