@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'cds view for the airport'
@Metadata.ignorePropagatedAnnotations: true
@Search.searchable: true
define view entity zdmo_airport1 as select from /dmo/airport
{
    @Search.defaultSearchElement: true
    key airport_id as AirportId,
    @Search.defaultSearchElement: true
    @Search.fuzzinessThreshold: 0.7
    name as Name,
    @Search.defaultSearchElement: true
    @Search.fuzzinessThreshold: 0.7
    city as City,
    @Search.defaultSearchElement: true
    country as Country
}
