@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: '1.1. VDM – Virtual Data Model'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
//Capabilidad de búsqueda
@Search.searchable: true
//Tipo de vista en la capa de virtualización que se utiliza para las herramientas analíticas
@VDM.viewType: #BASIC
//1- BASIC: Tienen el propósito de ir a la capa de peristencia para obtener la información y las diferentes relaciones
//2- COMPOSITE: Capa intermedia
//3- CONSUMPTION: Capa de consumo
//Estas son las típicas pero SAP agregó más capas
@Analytics.dataCategory: #DIMENSION //Tiene que ver con las medidas
//CUBE: Representa la selección de múltiples otras fuentes de tipo dimención
define view entity ZI_CDS_29_MB
  as select from I_Currency
  association [0..*] to I_CurrencyText as _Text on _Text.Currency = $projection.Currency
{
  key Currency,
      @Search.defaultSearchElement: true  //
      @Search.ranking: #HIGH              //Indicamos la importancia
      @Search.fuzzinessThreshold: 0.8 //Umbral de tolerancia hacia el error, es entre 0.0 (MENOS EXACTA + entradas) y 1.0 | 1.0 =Exacto
      CurrencyISOCode,
      AlternativeCurrencyKey,
      IsPrimaryCurrencyForISOCrcy,
      /* Associations */
      _Text
}
