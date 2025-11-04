package ActionFlowExample {
    private import ScalarValues::*;
    private import StructuralElements::*;
    private import SI::*;
    
    action  Mission{

        part Forklift01 : Forklift {
            attribute :>> id = "FORK-001";
            attribute :>> autonomyLevel = 1;
            attribute :>> liftingCapacity = 5000.0 [kg];
            attribute :>> forkHeight = 6.0 [m] ;
            
            perform pickup ;
            perform move ;
            perform dropoff ;
            
        }
        
        part Drone01 : Uav {
            attribute :>> id = "DRONE-001";
            attribute :>> autonomyLevel = 2.0;
            attribute :>> scanRange = 1000.0[m];

            perform search;
        }

        action search {  
            out empty_location;
            out status;
        }

        action pickup{
            in pallet_number = 2;
            out status;
        }


        action move{
            in destination = search.empty_location;
            out status;
        }

        action dropoff {
            out status;
        }

        first start;
        then 
            perform search;
        then 
            perform pickup;
        then
            perform move;
        then
            perform dropoff;   
        then done;             

    }
}