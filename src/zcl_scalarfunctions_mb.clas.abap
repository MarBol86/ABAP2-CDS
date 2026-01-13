CLASS zcl_scalarfunctions_mb DEFINITION PUBLIC FINAL CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES: if_amdp_marker_hdb.
    CLASS-METHODS booking_price_by_country FOR SCALAR FUNCTION ZSF_02_price_country_mb.
    CLASS-METHODS vat_by_airline FOR SCALAR FUNCTION zsf_01_vat_airline_mb.
*    CLASS-METHODS amoun_qty_determination FOR SCALAR FUNCTION ZSF_03_amount_qty_det_mb.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.

CLASS zcl_scalarfunctions_mb IMPLEMENTATION.
  METHOD vat_by_airline BY DATABASE FUNCTION
                        FOR HDB LANGUAGE SQLSCRIPT
                        OPTIONS READ-ONLY.

    IF pAirline = 'AA' THEN
        result = 21.00;
    else
        result = 24.00;
    end if;

  endmethod.

  METHOD booking_price_by_country BY DATABASE FUNCTION
                        FOR HDB LANGUAGE SQLSCRIPT
                        OPTIONS READ-ONLY.
    IF pCountryCode = 'US' then
       result = pBookingPrice * 0.9;
    else
       result = pBookingPrice;
    end if;
  endmethod.

ENDCLASS.






