@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CONNECTION FLIGHTS'
@Metadata.ignorePropagatedAnnotations: true
@UI.headerInfo: {
    typeName: 'AIRLINE CONNECTION',
    typeNamePlural: 'AIRLINE CONNETIONS'
}
define root view entity zdmo_connection1 as select from /dmo/connection
association[1..*] to zdmo_FLIGHT as _flight on $projection.CarrierId = _flight.CarrierId
and $projection.ConnectionId = _flight.ConnectionId
association[1] to zdmo_carrier as _carrier on $projection.CarrierId = _carrier.CarrierId
{   
    @UI.facet: [{ id: 'CONNECTION',
        purpose: #STANDARD,
        position: 10,
        label: 'CONNECTION DETAIL',
        type:#IDENTIFICATION_REFERENCE
    },
    { id: 'Flight',
        purpose: #STANDARD,
        position: 20,
        label: 'Flight Connection Details',
        type:#LINEITEM_REFERENCE,
        targetElement: '_flight'
        }] 
    @UI.lineItem: [{ position: 10, label: 'CARRIER' }]
    @UI.identification: [{ position: 10, label: 'CARRIER' }]
    @ObjectModel.text.association: '_carrier'
    key carrier_id as CarrierId,
    @UI.lineItem: [{ position: 20, label: 'CONNECTION-ID' }]
    @UI.identification: [{ position: 20, label: 'CONNECTION-ID' }]
    key connection_id as ConnectionId,
    @UI.lineItem: [{ position: 30, label: 'FROM-AIRPORT' }]
    @UI.identification: [{ position: 30, label: 'FROM-AIRPORT' }]
    @UI.selectionField: [{ position: 10 }]
    @Consumption.valueHelpDefinition: [{ entity: {
        name: 'ZDMO_AIRPORT1',
        element: 'AirportId'
    } }]
    airport_from_id as AirportFromId,
    @UI.lineItem: [{ position: 40, label: 'TO-AIRPORT' }]
    @UI.identification: [{ position: 40, label: 'TO-AIRPORT' }]
    airport_to_id as AirportToId,
    @UI.lineItem: [{ position: 50, label: 'DEPARTURE' }]
    @UI.identification: [{ position: 50, label: 'DEPARTURE' }]
    departure_time as DepartureTime,
    @UI.lineItem: [{ position: 60, label: 'ARRIVAL' }]
    @UI.identification: [{ position: 60, label: 'ARRIVAL' }]
    arrival_time as ArrivalTime,
    @UI.lineItem: [{ position: 70, label: 'DISTANCE' }]
    @UI.identification: [{ position: 70, label: 'DISTANCE' }]
    distance as Distance,
    @UI.lineItem: [{ position: 80, label: 'DISTANCEUNIT' }]
    @UI.identification: [{ position: 80, label: 'DISTANCEUNIT' }]
    distance_unit as DistanceUnit,
 
    
    _flight,
    _carrier
}
