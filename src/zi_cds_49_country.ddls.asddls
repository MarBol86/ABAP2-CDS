@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: '2.4.Object Model–Clave foránea por Asoc'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #A,
    sizeCategory: #S,
    dataClass: #MASTER
}
@ObjectModel.representativeKey: 'Country'
@ObjectModel.supportedCapabilities: [ #SQL_DATA_SOURCE,
                                      #CDS_MODELING_DATA_SOURCE,
                                      #CDS_MODELING_ASSOCIATION_TARGET]
@Search.searchable: true
define view entity ZI_CDS_49_COUNTRY
  as select from zcountry_mb
  association [0..*] to ZI_CDS_48_COUNTRY_TEXT_MB as _Text on _Text.Country = $projection.Country
{
      @Search.fuzzinessThreshold: 0.8
      @Search.defaultSearchElement: true
      @ObjectModel.text.association: '_Text'
  key land1  as Country,
      intca3 as CountryLetterISOCode,
      intcn3 as CountryDigitISOCode,
      intca  as CountryISOCode,
      xegl   as IsEuropeanMember,
      ''     as CityElement,
      _Text
}
