@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Country Text'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #A, // Para volumen transaccional
    sizeCategory: #S,
    dataClass: #MASTER // Son datos maestros
}
@ObjectModel.dataCategory: #TEXT
@ObjectModel.representativeKey: 'Country' //Aspecto de negocio, clave representativa
@ObjectModel.supportedCapabilities: [ #SQL_DATA_SOURCE, //Indicamos que es una fuente de datos
                                      #CDS_MODELING_DATA_SOURCE, //Modelado en otras fuentes de datos
                                      #CDS_MODELING_ASSOCIATION_TARGET, //Se puede utilizar cómo asocionación en otro modelo}
                                      #LANGUAGE_DEPENDENT_TEXT] //Textos que dependen del idioma
@VDM.viewType: #BASIC
@Search.searchable: true //Habilitamos la búsqueda, es anotación nos obliga a marcar al menos un campo como de búsqueda que normalmente es de texto
define view entity ZI_CDS_48_COUNTRY_TEXT_MB
  as select from zcountry_t_mb //Tabla de textos
  association [0..1] to I_Language        as _Language on _Language.Language = $projection.Spras
  association [0..1] to ZI_CDS_49_COUNTRY as _Country  on _Country.Country = $projection.Country
{
      @ObjectModel.foreignKey.association: '_Country'
  key land1   as Country,
      @Semantics.language: true //Indicamos cual es el capo del idioma
      @ObjectModel.foreignKey.association: '_Language'
  key spras   as Spras,
      @Search.fuzzinessThreshold: 0.8 // Valor de 0 a 1 | 1 Busca Valor Exacto por palabra
      @Search.ranking: #HIGH //Importancia dentro del criterio de búsqueda
      @Search.defaultSearchElement: true
      @Semantics.text: true //Relacionado con @ObjectModel.dataCategory: #TEXT y  #LANGUAGE_DEPENDENT_TEXT
      landx50 as CountryName,
      natio   as NationalityName,
      natio50 as NationalityLongNam,
      landx   as CountryShortNam,
      _Language,
      _Country
}
