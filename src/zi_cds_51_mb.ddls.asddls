@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: '2.7. CDS Ayuda de búsqueda – Uso'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_CDS_51_MB
  as select from /dmo/customer
  association [1..1] to ZI_CDS_49_COUNTRY as _Country on _Country.Country = $projection.CountryCode

{
  key customer_id   as CustomerId,
      first_name    as FirstName,
      last_name     as LastName,
      title         as Title,
      street        as Street,
      postal_code   as PostalCode,
      city          as City,
      country_code  as CountryCode,
      phone_number  as PhoneNumber,
      email_address as EmailAddress,
      _Country
}
