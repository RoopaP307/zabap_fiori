@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'FLIGHT FOR THE CARRIERS'
@Metadata.ignorePropagatedAnnotations: true
define view entity zdmo_FLIGHT as select from /dmo/flight
association[1] to zdmo_carrier as _carrier on $projection.CarrierId = _carrier.CarrierId
{
    @UI.lineItem: [{ position: 10, label: 'CARRIER' }]
    @ObjectModel.text.association: '_carrier'
    key carrier_id as CarrierId,
    @UI.lineItem: [{ position: 20, label: 'CONNECTION-ID' }]
    key connection_id as ConnectionId,
    @UI.lineItem: [{ position: 30, label: 'FLIGHTDATE' }]
    key flight_date as FlightDate,
    @UI.lineItem: [{ position: 40, label: 'PRICE' }]
    @Semantics.amount.currencyCode: 'CurrencyCode'
    price as Price,
    @UI.lineItem: [{ position: 50, label: 'CURRENCYCODE' }]
    currency_code as CurrencyCode,
    @UI.lineItem: [{ position: 60, label: 'PLANE-TYPE' }]
    plane_type_id as PlaneTypeId,
    @UI.lineItem: [{ position: 70, label: 'SEATS-MAX' }]
    seats_max as SeatsMax,
    @UI.lineItem: [{ position: 80, label: 'SEATS-OCCUPIED' }]
    seats_occupied as SeatsOccupied,
    _carrier
}
