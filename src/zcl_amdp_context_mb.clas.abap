CLASS zcl_amdp_context_mb DEFINITION  PUBLIC FINAL CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_amdp_marker_hdb.
    TYPES: BEGIN OF ty_bookings,
             TraverId   TYPE /dmo/travel_id,
             Bookingid  TYPE /dmo/booking_id,
             customerid TYPE /dmo/customer_id,
             first_name TYPE /dmo/first_name,
             last_name  TYPE /dmo/last_name,
             carrierid  TYPE /dmo/carrier_id,
           END OF ty_bookings,
           tyt_bookings TYPE TABLE OF ty_bookings,
           BEGIN OF zland,
             land TYPE c LENGTH 3,
           END OF zland.

    CLASS-METHODS read_cds AMDP OPTIONS CDS SESSION CLIENT DEPENDENT  "Otra opción para el READ-ONLY
      IMPORTING VALUE(iv_country) TYPE zland-land
      EXPORTING VALUE(et_return)  TYPE tyt_bookings.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_AMDP_CONTEXT_MB IMPLEMENTATION.


  METHOD read_cds BY DATABASE PROCEDURE FOR HDB LANGUAGE SQLSCRIPT
                  OPTIONS READ-ONLY
                  USING /dmo/customer zi_cds_47_mb.

    et_return = select top 10
                  cds.TravelId as TraverId,
                  cds.Bookingid ,
                  cds.customerid,
                  customer.first_name,
                  customer.last_name,
                  cds.carrierid
                  from "/DMO/CUSTOMER" as customer
                  inner join ZI_CDS_47_MB as cds
                   on customer.customer_id = cds.CustomerId;

  ENDMETHOD.
ENDCLASS.
