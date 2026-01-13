CLASS zcl_priviledge_only DEFINITION PUBLIC FINAL CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_PRIVILEDGE_ONLY IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    SELECT FROM zi_cds_38_mb WITH PRIVILEGED ACCESS
    FIELDS *
    INTO TABLE @DATA(lv_results)
    UP TO 5 ROWS.

    IF  sy-subrc EQ 0.
      out->write( lv_results ).
    ELSE.
      out->write( 'No se ejecutó' ).
    ENDIF.

  ENDMETHOD.
ENDCLASS.
