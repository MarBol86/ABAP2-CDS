@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: '2.7. CDS Ayuda de búsqueda – Uso'
@Metadata.ignorePropagatedAnnotations: true
@Search.searchable: true
define root view entity ZI_CDS_52_MB
  provider contract transactional_query
  as projection on ZI_CDS_51_MB
{
  key CustomerId,
      FirstName,
      LastName,
      Title,
      Street,
      PostalCode,
      City,
      @ObjectModel.text.element: [ 'CountryName' ]
      @Search.defaultSearchElement: true
      @Consumption.valueHelpDefinition: [{ entity: {name: 'ZI_CDS_50_VH',
                                                    element: 'Country'},
                                            useForValidation: true,
                                            additionalBinding: [{ localElement: 'City', //Referencia adicional
                                                                  element: 'CityElement'}]
                                              }]
      CountryCode,
      // Agregamos el texto del country
      _Country._Text.CountryName as CountryName : localized,
      PhoneNumber,
      EmailAddress,
      /* Associations */
      _Country
}
