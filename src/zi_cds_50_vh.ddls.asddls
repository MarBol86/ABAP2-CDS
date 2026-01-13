@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: '2.6. CDS Ayuda de búsqueda – Definición'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #A,
    sizeCategory: #S,
    dataClass: #MASTER
}
@ObjectModel.representativeKey: 'Country'
@ObjectModel.dataCategory: #VALUE_HELP
@Search.searchable: true
@Consumption.ranked: true //ayuda en la parte del consumo
@VDM.viewType: #BASIC
define view entity ZI_CDS_50_VH
  as select from ZI_CDS_49_COUNTRY
{
      @Search.defaultSearchElement: true
      @Search.fuzzinessThreshold: 0.8
      @Search.ranking: #HIGH
  key Country,
      @Search.defaultSearchElement: true
      @Semantics.text: true
      @Search.ranking: #LOW
      @UI.hidden: true                 //Ocultamos el campo
      @Consumption.filter.hidden: true //Ocultamos el filtro
      _Text[1: Spras = $session.system_language ].CountryName as Description,
      @Search.defaultSearchElement: true
      CountryLetterISOCode,
      @Search.defaultSearchElement: true
      CountryDigitISOCode,
      /* Associations */
      _Text
}
