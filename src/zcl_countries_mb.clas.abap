CLASS zcl_countries_mb DEFINITION PUBLIC FINAL CREATE PUBLIC .
  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_COUNTRIES_MB IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    DELETE FROM zcountry_mb.
    MODIFY zcountry_mb FROM ( SELECT Country AS land1,
                                     CountryThreeLetterISOCode AS intca3,
                                     CountryThreeDigitISOCode  AS   intcn3,
                                     CountryISOCode            AS   intca,
                                     IsEuropeanUnionMember     AS   xegl
                                FROM I_Country ).

    out->write( |Countries.... { sy-dbcnt } rows inserted| ).

    DELETE FROM zcountry_t_mb.
    MODIFY zcountry_t_mb FROM ( SELECT Language             AS spras,
                                       Country              AS land1,
                                       CountryShortName     AS landx    ,
                                       NationalityName      AS natio    ,
                                       NationalityLongName  AS landx50  ,
                                       CountryName          AS natio50
                         FROM I_CountryText ).
    out->write( |Texts.... { sy-dbcnt } rows inserted| ).

  ENDMETHOD.
ENDCLASS.
