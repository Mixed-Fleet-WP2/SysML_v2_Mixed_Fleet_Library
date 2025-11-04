library package ActionsSpace{

    private import ScalarValues::*;

    private import StructuralElements::*; 
    private import RequirementsSpace::*;
    private import Verefication::*;
  
    action def operationalAction{
        in environement:Environment;
        assert constraint references environmentIsOperational {
            :>> operationalStatus = environement.operationalStatus;
        }
        assert constraint references safetyLevelAcceptable{
            :>> safetyLevel = environement.safetyLevel;
        }
    }
    // S.1 - Unload
    action def S_Unload specializes operationalAction{
        in vehicleId: String; 
        in itemId: String;
        in fromPlatformId: String;
        in toLocation: Coordinate;
        out status: ActionResponse;
    }

    // S.2 - Move
    action def S_Move {
        in vehicleId: String; 
        in itemId: String;
        in fromLocation: Coordinate;
        in toLocation: Coordinate;
        out status: ActionResponse;

        assert constraint references destinationIsDifferentFromSource{
            :>> source = fromLocation;
            :>> destination = toLocation;
        }
    }

    action def S_Shuffle {
        in vehicleId: String;
        in areaLocation: Coordinate;
        out status: ActionResponse;
    }
   
    action def S_Load {
        in vehicleId: String;
        in itemId: String;
        in fromLocation: Coordinate;
        out status: ActionResponse;
    }

    // Ground Vehicle Actions
    action def G_Navigate specializes operationalAction {
        in vehicleId: String;
        in targetLocation: Coordinate;
        in speed: ISQ::CartesianVelocity3dVector;
        in speedLimit: ISQ::CartesianVelocity3dVector;
        out status: ActionResponse;
        
        
    }

    action def G_Dock specializes operationalAction {
        in vehicleId: String;
        in dockingPoint: Coordinate;
        in approachSpeed: Real;
        out status: ActionResponse;
    }

    // Aerial Vehicle Actions
    action def A_TakeOff specializes operationalAction {
        in vehicleId: String;
        in targetAltitude: Real;
        in climbRate: Real;
        out status: ActionResponse;
    }

    action def A_Land specializes operationalAction {
        in vehicleId: String;
        in landingPoint: Coordinate;
        in descentRate: Real;
        out status: ActionResponse;
    }

    action def A_Hover specializes operationalAction {
        in vehicleId: String;
        in hoverPoint: Coordinate;
        in duration: Real;
        out status: ActionResponse;
    }

    // Inspection Actions
    action def I_Scan specializes operationalAction {
        in vehicleId: String;
        in scanArea: Coordinate;
        in scanResolution: Real;
        out status: ActionResponse;
    }

    action def I_Monitor specializes operationalAction {
        in vehicleId: String;
        in targetId: String;
        in monitorDuration: Real;
        out status: ActionResponse;
    }

    // Emergency Actions
    action def E_Stop {
        in vehicleId: String;
        out status: ActionResponse;
    }

    action def E_ReturnToHome specializes operationalAction {
        in vehicleId: String;
        in homeLocation: Coordinate;
        out status: ActionResponse;
    }

    // Multi-Vehicle Coordination
    action def M_FormationMove specializes operationalAction {
        in leaderVehicleId: String;
        in followerVehicleIds: String[*];
        in targetLocation: Coordinate;
        out status: ActionResponse;
    }

    action def M_Handover {
        in sourceVehicleId: String;
        in targetVehicleId: String;
        in handoverPoint: Coordinate;
        out status: ActionResponse;
    }
       

    action def S_Search {
        in vehicleId: String;
        in itemId: String;
        in lastKnownLocation: Coordinate;
        out status: ActionResponse;
    }

    action def S_Inspect {
        in safetyAgentId: String;
        in itemId: String;
        out status: ActionResponse;
    }
}