CLASS zcl_virtual_elem_mb DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES: if_sadl_exit_calc_element_read.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_virtual_elem_mb IMPLEMENTATION.

  METHOD if_sadl_exit_calc_element_read~get_calculation_info.
* Primer método que se llama
* Obtenemos la información que necesitamos para hacer el cálculo
    CASE iv_entity. "Nombre de la entidad, la CDS

      WHEN 'ZI_CDS_56_MB' OR 'ZI_CDS_58_MB'. "CDS or Proyection

        LOOP AT it_requested_calc_elements INTO DATA(ls_reg_cal_elem)." Tabla interna
          IF ls_reg_cal_elem = 'DISCOUNTEDPRICE'. "Alias en proyección en Mayusc.

            "Append con la colUmna que queremos solicitar
            APPEND 'FLIGHTPRICE' TO et_requested_orig_elements."Estructura de retorno

          ENDIF.
        ENDLOOP.

    ENDCASE.

  ENDMETHOD.

  METHOD if_sadl_exit_calc_element_read~calculate.
* Segundo método que se llama
* En base a la info solicitada aplicamos el cálculo
    DATA: lt_original_data TYPE STANDARD TABLE OF zi_cds_56_mb WITH DEFAULT KEY.

    lt_original_data = CORRESPONDING #( it_original_data ). "Datos del CDS

    LOOP AT lt_original_data ASSIGNING FIELD-SYMBOL(<lfs_original_data>).

      <lfs_original_data>-DiscountedPrice = <lfs_original_data>-FlightPrice * '0.9'."Valor que antes se solicitó

    ENDLOOP.

    "Devolvemos al framework los datos modificados.
    ct_calculated_data = CORRESPONDING #( lt_original_data ).

  ENDMETHOD.



ENDCLASS.
