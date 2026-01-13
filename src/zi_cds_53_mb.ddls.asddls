@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: '3.5.Scalar Function–Uso en entidades CDS'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_CDS_53_MB
  as select from /dmo/carrier
{
  key carrier_id                                     as CarrierId,
      name                                           as Name,
      currency_code                                  as CurrencyCode,
      //Nombre de la definición | Con Shif + Enter podemos ingresar la firm
      ZSF_01_VAT_AIRLINE_MB( pAirline => carrier_id) as VAT
}
