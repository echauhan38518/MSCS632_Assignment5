#include <iostream>
#include <vector>
#include <string>
using namespace std;

// -------------------- Base Class --------------------
class Ride {
protected:
    string rideID;
    string pickupLocation;
    string dropoffLocation;
    double distance;
    double fareAmount;
    string riderName;

public:
    Ride(string id, string pickup, string dropoff, double dist, string rider)
        : rideID(id), pickupLocation(pickup), dropoffLocation(dropoff),
          distance(dist), fareAmount(0.0), riderName(rider) {}

    virtual double fare() = 0;
    virtual void rideDetails() const {
        cout << "Ride ID: " << rideID
             << "\nPickup: " << pickupLocation
             << "\nDropoff: " << dropoffLocation
             << "\nDistance: " << distance << " miles"
             << "\nRider: " << riderName << endl;
    }

    virtual ~Ride() {}
};

// -------------------- Derived Class 1 --------------------
class StandardRide : public Ride {
public:
    StandardRide(string id, string pickup, string dropoff, double dist, string rider)
        : Ride(id, pickup, dropoff, dist, rider) {}

    double fare() override {
        fareAmount = distance * 1.5;
        return fareAmount;
    }

    void rideDetails() const override {
        cout << "\n=== Standard Ride Details ===" << endl;
        Ride::rideDetails();
        cout << "Fare: $" << fareAmount << endl;
    }
};

// -------------------- Derived Class 2 --------------------
class PremiumRide : public Ride {
public:
    PremiumRide(string id, string pickup, string dropoff, double dist, string rider)
        : Ride(id, pickup, dropoff, dist, rider) {}

    double fare() override {
        fareAmount = distance * 3.0 + 5.0;
        return fareAmount;
    }

    void rideDetails() const override {
        cout << "\n=== Premium Ride Details ===" << endl;
        Ride::rideDetails();
        cout << "Fare: $" << fareAmount << " (includes premium charge)" << endl;
    }
};

// -------------------- Driver Class --------------------
class Driver {
private:
    string driverID;
    string name;
    double rating;
    vector<Ride*> assignedRides;

public:
    Driver(string id, string name, double rating)
        : driverID(id), name(name), rating(rating) {}

    void addRide(Ride* ride) { assignedRides.push_back(ride); }

    void getDriverInfo() const {
        cout << "\n=== Driver Info ===" << endl;
        cout << "Driver ID: " << driverID
             << "\nName: " << name
             << "\nRating: " << rating
             << "\nAssigned Rides: " << assignedRides.size() << endl;
    }
};

// -------------------- Rider Class --------------------
class Rider {
private:
    string riderID;
    string name;
    vector<Ride*> requestedRides;

public:
    Rider(string id, string name) : riderID(id), name(name) {}

    void requestRide(Ride* ride) { requestedRides.push_back(ride); }

    void viewRides() const {
        cout << "\n=== Ride History for " << name << " ===" << endl;
        for (auto r : requestedRides) {
            r->rideDetails();
            cout << "---------------------------" << endl;
        }
    }

    string getName() const { return name; }
};

// -------------------- Main Program --------------------
int main() {
    string riderID, riderName, driverID, driverName;
    double driverRating;
    int choice;

    cout << "=== Welcome to Ride Sharing System ===\n";

    cout << "Enter Rider ID: ";
    getline(cin, riderID);
    cout << "Enter Rider Name: ";
    getline(cin, riderName);
    Rider rider1(riderID, riderName);

    cout << "Enter Driver ID: ";
    getline(cin, driverID);
    cout << "Enter Driver Name: ";
    getline(cin, driverName);
    cout << "Enter Driver Rating (0.0 - 5.0): ";
    cin >> driverRating;
    Driver driver1(driverID, driverName, driverRating);

    cout << "\nSelect Ride Type: \n1. Standard Ride\n2. Premium Ride\nChoice: ";
    cin >> choice;

    string rideID, pickup, dropoff;
    double distance;
    cin.ignore(); // clear newline
    cout << "Enter Ride ID: ";
    getline(cin, rideID);
    cout << "Pickup Location: ";
    getline(cin, pickup);
    cout << "Dropoff Location: ";
    getline(cin, dropoff);
    cout << "Distance (in miles): ";
    cin >> distance;

    Ride* ride = nullptr;
    if (choice == 1)
        ride = new StandardRide(rideID, pickup, dropoff, distance, riderName);
    else
        ride = new PremiumRide(rideID, pickup, dropoff, distance, riderName);

    ride->fare();
    driver1.addRide(ride);
    rider1.requestRide(ride);

    driver1.getDriverInfo();
    rider1.viewRides();

    delete ride;
    return 0;
}
