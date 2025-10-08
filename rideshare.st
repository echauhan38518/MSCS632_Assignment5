"================ RIDE SHARING SYSTEM (GNU Smalltalk Version) ================"

Object subclass: Ride [
    | rideID pickupLocation dropoffLocation distance fareAmount rider |

    Ride class >> newRideID: id pickup: pickup dropoff: dropoff distance: dist rider: aRider [
        ^ self new
            initializeRideID: id
            pickup: pickup
            dropoff: dropoff
            distance: dist
            rider: aRider
    ]

    Ride >> initializeRideID: id pickup: pickup dropoff: dropoff distance: dist rider: aRider [
        rideID := id.
        pickupLocation := pickup.
        dropoffLocation := dropoff.
        distance := dist.
        fareAmount := 0.
        rider := aRider.
    ]

    Ride >> fare [
        self subclassResponsibility.
    ]

    Ride >> rideDetails [
        Transcript show: 'Ride ID: ', rideID; cr.
        Transcript show: 'Pickup: ', pickupLocation; cr.
        Transcript show: 'Dropoff: ', dropoffLocation; cr.
        Transcript show: 'Distance: ', distance printString, ' miles'; cr.
        Transcript show: 'Rider: ', rider name; cr.
    ]
]

Ride subclass: StandardRide [
    StandardRide >> fare [
        fareAmount := distance * 1.5.
        ^ fareAmount.
    ]

    StandardRide >> rideDetails [
        Transcript show: '=== Standard Ride ==='; cr.
        super rideDetails.
        Transcript show: 'Fare: $', fareAmount printString; cr.
    ]
]

Ride subclass: PremiumRide [
    PremiumRide >> fare [
        fareAmount := (distance * 3.0) + 5.0.
        ^ fareAmount.
    ]

    PremiumRide >> rideDetails [
        Transcript show: '=== Premium Ride ==='; cr.
        super rideDetails.
        Transcript show: 'Fare: $', fareAmount printString, ' (includes premium fee)'; cr.
    ]
]

Object subclass: Driver [
    | driverID name rating assignedRides |

    Driver class >> newDriverID: id name: aName rating: aRating [
        ^ self new initializeDriverID: id name: aName rating: aRating
    ]

    Driver >> initializeDriverID: id name: aName rating: aRating [
        driverID := id.
        name := aName.
        rating := aRating.
        assignedRides := OrderedCollection new.
    ]

    Driver >> addRide: aRide [
        assignedRides add: aRide.
    ]

    Driver >> getDriverInfo [
        Transcript show: '=== Driver Info ==='; cr.
        Transcript show: 'Driver ID: ', driverID; cr.
        Transcript show: 'Name: ', name; cr.
        Transcript show: 'Rating: ', rating printString; cr.
        Transcript show: 'Total Rides: ', assignedRides size printString; cr.
    ]
]

Object subclass: Rider [
    | riderID name requestedRides |

    Rider class >> newRiderID: id name: aName [
        ^ self new initializeRiderID: id name: aName
    ]

    Rider >> initializeRiderID: id name: aName [
        riderID := id.
        name := aName.
        requestedRides := OrderedCollection new.
    ]

    Rider >> requestRide: aRide [
        requestedRides add: aRide.
    ]

    Rider >> viewRides [
        Transcript show: '=== Ride History for ', name, ' ==='; cr.
        requestedRides do: [:ride |
            ride rideDetails.
            Transcript show: '------------------------'; cr.
        ].
    ]

    Rider >> name [
        ^ name.
    ]
]

"================ MAIN INTERACTIVE SECTION ================"

| riderName riderID driverName driverID ratingStr rating rideType pickup dropoff distanceStr distance ride driver rider |

Transcript show: 'Enter Rider Name: '; flush.
riderName := FileStream stdin nextLine.

Transcript show: 'Enter Rider ID: '; flush.
riderID := FileStream stdin nextLine.

rider := Rider newRiderID: riderID name: riderName.

Transcript show: 'Enter Driver Name: '; flush.
driverName := FileStream stdin nextLine.

Transcript show: 'Enter Driver ID: '; flush.
driverID := FileStream stdin nextLine.

Transcript show: 'Enter Driver Rating (0-5): '; flush.
ratingStr := FileStream stdin nextLine.
rating := ratingStr asNumber.
driver := Driver newDriverID: driverID name: driverName rating: rating.

Transcript show: 'Enter Ride Type (standard/premium): '; flush.
rideType := FileStream stdin nextLine.

Transcript show: 'Enter Pickup Location: '; flush.
pickup := FileStream stdin nextLine.

Transcript show: 'Enter Dropoff Location: '; flush.
dropoff := FileStream stdin nextLine.

Transcript show: 'Enter Distance (miles): '; flush.
distanceStr := FileStream stdin nextLine.
distance := distanceStr asNumber.

ride := (rideType asLowercase = 'premium')
    ifTrue: [ PremiumRide newRideID: 'R002' pickup: pickup dropoff: dropoff distance: distance rider: rider ]
    ifFalse: [ StandardRide newRideID: 'R001' pickup: pickup dropoff: dropoff distance: distance rider: rider ].

ride fare.
driver addRide: ride.
rider requestRide: ride.

Transcript show: ''; cr.
driver getDriverInfo.
rider viewRides.
