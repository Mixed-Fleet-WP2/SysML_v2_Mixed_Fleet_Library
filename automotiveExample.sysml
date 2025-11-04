package CarEmergencyBraking {
    private import ScalarValues::*;
    private import SI::*;
    private import ISQ::*;

    //////////////////////////////////////////////////////
    // Part Definitions
    //////////////////////////////////////////////////////
    part def Car {
        attribute id: String;
        attribute speed :> ISQ::volumeVelocity;       // current speed of the car
        attribute obstacleDistance :> ISQ::length;    // distance to the nearest obstacle
    }

    //////////////////////////////////////////////////////
    // Requirement Definitions
    //////////////////////////////////////////////////////
    requirement def ObstacleDetectionAndBraking {
        subject sys : Car;

        doc /*The car shall stop whenever an obstacle is detected at a distance less than or equal to 5 meters.*/

        assume constraint positiveDistance {
            sys.obstacleDistance > 0.0[m]
        }

        require constraint stopIfClose {
            (sys.obstacleDistance <= 5.0[m]) implies (sys.speed == 0.0[m/s])
        }
    }
}
