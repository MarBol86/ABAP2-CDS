@AccessControl.authorizationCheck: #NOT_ALLOWED //IMPORTANTE EL NOT_ALLOWED
@EndUserText.label: '1.3. Transient View Entity'
@ObjectModel.modelingPattern: #ANALYTICAL_QUERY
@ObjectModel.supportedCapabilities: [#ANALYTICAL_QUERY]
define transient view entity ZI_CDS_32_MB
  provider contract analytical_query
  as projection on ZI_CDS_31_MB //Fuente de CUBE!!!!
{
          @AnalyticsDetails.query.axis: #FREE //Le indicamos que los ejes son libres, el usuario tiene la opción de incorporarlos o no
          CarrierId, //No se permiten el uso de claves en este tipo de proyección
          @AnalyticsDetails.query.axis: #ROWS //Indicamos que es una fila
          ConnectionId,
          FlightDate,
          @AnalyticsDetails.query.axis: #COLUMNS
          Price,
          @ObjectModel.text.element: [ 'CurrencyDescription' ]
          CurrencyCode,
          _Currency._Text.CurrencyName    as CurrencyDescription : localized, //Inserta automaticamente el idioma requerido
          //Aplicar descuento del 5%
          @Aggregation.default: #FORMULA //Indicamos que lo próximo es una fórmula
          abap.decfloat34'0.05'           as Discount, //Casteo
          @Aggregation.default: #FORMULA
          cast('0.05' as abap.decfloat34) as Discount2, //Otra forma de castear

          //Creamos un elemento Virtual
  virtual AmPerQuanUnit : dd_cds_calculated_unit, //es un char de 50 Podemos asignarlo para un campos de unidad de medida

          PlaneTypeId,
          SeatsMax,
          SeatsOccupied,
          /* Associations */
          _Currency
}
