library package StructuralElements {
    private import ScalarValues::*;
    private import ActionsSpace::*;
    private import RequirementsSpace::*;

     // Abstract base class for all Stackholders
    part def Person {
        ref item parent[2] : Person;
        ref item mother : Person[1..1] subsets parent;
        attribute numberOfChildren : Natural;
        ref item children[0..numberOfChildren] : Person;

        
    }

    // Items: class of identifiable objects that may be acted on over time, but do not necessarily perform actions themselves.
    item def Shipment {

    }

    item def Container {
        attribute id : String;
        attribute contentType : String;
        attribute weight : ISQ::MassValue;
        attribute dimensions : Dimensions;
        attribute currentLocation : Coordinate;
    }


    // Parts: modular units of structure, such as systems, system components, or external entities
    part def Environment {
        attribute name : String; // e.g., "HarborArea1"
        attribute coordinateType : String; // e.g., "Cartesian", "LocalCoordinate"
        attribute safetyLevel : Percentage; // 1 | 2 | 3 : how safe the environment is
        attribute isIndoor : Boolean; // true if it's inside a structure (e.g., warehouse)
        attribute trafficDensity : Percentage; // e.g., high traffic area might impact operations
        attribute visibilityLevel : Percentage; // to describe fog, lighting, etc.
        attribute operationalStatus : Number; // e.g., 1 when operational and 0 when restricted
        attribute shoreLocation : Coordinate;
        attribute storageArea : Coordinate;
    }

    part def Vehicle {
        attribute id : String; // Unique identifier for the vehicle
        attribute autonomyLevel: Real; // 0 = manual, 1 = assisted, 2 = fully autonomous
        attribute currentLocation: Coordinate;
        attribute operationalStatus: OperationalStatus;
        attribute batteryLevel: Percentage;
        attribute maintenanceStatus: MaintenanceStatus;
        attribute maxSpeed: ISQ::SpeedValue;
        attribute weight: ISQ::MassValue;
        attribute dimensions: Dimensions;
    }

    // Ground Vehicles
    part def GroundVehicle specializes Vehicle {
        attribute wheelConfiguration: WheelConfiguration;
        attribute groundClearance: ISQ::LengthValue;
        attribute turningRadius: ISQ::LengthValue;
        attribute terrainCapability: TerrainType[*];
    }

    part def Agv specializes GroundVehicle {
       attribute liftingCapacity: ISQ::MassValue;
       attribute navigationSystem: NavigationType;
       attribute obstacleDetectionRange: ISQ::LengthValue;
       attribute loadingMechanism: LoadingMechanismType;
       attribute chargingStatus: ChargingStatus;
    }

    part def Forklift specializes GroundVehicle {
        attribute liftingCapacity: ISQ::MassValue;
        attribute forkHeight: ISQ::LengthValue;
        attribute tiltAngle: ISQ::AngularImpulseValue;
        attribute stabilityIndicator: Real;
        attribute loadSensor: Boolean;
        action shuffle_containers: S_Shuffle;
        action load_container: S_Load;
    }

    part def Truck specializes GroundVehicle {
        attribute maxLoad: ISQ::MassValue;
        attribute cargoType: CargoType[*];
        attribute axleCount: Integer;
        attribute fuelType: FuelType;
        attribute trailerConfiguration: TrailerType;
    }

    // Aerial Vehicles
    part def AerialVehicle specializes Vehicle {
        attribute maxAltitude: ISQ::LengthValue;
        attribute flightTime: ISQ::TimeValue;
        attribute weatherTolerance: WeatherCondition;
        attribute stabilizationSystem: StabilizationType;
    }

    part def Uav specializes AerialVehicle {
        attribute scanRange: ISQ::LengthValue;
        attribute payloadCapacity: ISQ::MassValue;
        attribute propulsionType: PropulsionType;
        attribute communicationRange: ISQ::LengthValue;
        attribute emergencyProtocols: EmergencyProtocol[*];
    }

    part def InspectionDrone specializes Uav {
        attribute cameraResolution: Resolution;
        attribute thermalImaging: Boolean;
        attribute zoomCapability: ScalarValues::Rational;
        attribute lightingSystem: Boolean;
    }

    part def CargoUav specializes Uav {
        attribute cargoCompartmentVolume: ISQ::VolumeValue;
        attribute loadingMechanism: LoadingMechanismType;
        attribute balancingSystem: Boolean;
    }

    // Heavy Equipment
    part def HeavyEquipment specializes Vehicle {
        attribute powerOutput: ISQ::PowerValue;
        attribute operatorCertificationLevel: CertificationLevel;
        attribute stabilizationSystem: Boolean;
    }

    part def Crane specializes HeavyEquipment {
        attribute liftingCapacity: ISQ::MassValue;
        attribute reachLength: ISQ::LengthValue;
        attribute boomAngle: ISQ::AngularImpulseValue;
        attribute counterWeight: ISQ::MassValue;
        attribute stabilizersExtended: Boolean;
        action unload_container: S_Unload;
    }

    part def Ship specializes Vehicle {
        attribute dockedLocation: Coordinate;
        attribute capacity: Integer;
        attribute vesselType: VesselType;
        attribute draft: ISQ::LengthValue;
        attribute propulsionType: MarinePropulsionType;
        attribute navigationEquipment: NavigationEquipmentType[*];
    }

    // Additional enums for vehicle attributes
    enum def OperationalStatus {
        Active;
        Standby;
        Maintenance;
        OutOfService;
        Emergency;
    }

    enum def MaintenanceStatus {
        UpToDate;
        DueSoon;
        Overdue;
        InMaintenance;
    }

    enum def WheelConfiguration {
        FourWheel;
        SixWheel;
        EightWheel;
        TrackedVehicle;
    }

    enum def TerrainType {
        Paved;
        Gravel;
        Sand;
        Mud;
        Snow;
        Indoor;
    }

    enum def LoadingMechanismType {
        Fork;
        Crane;
        Conveyor;
        RoboticArm;
        Vacuum;
    }

    enum def ChargingStatus {
        Charging;
        Complete;
        WaitingForCharge;
        LowBattery;
    }

    enum def CargoType {
        Container;
        BulkMaterial;
        LiquidCargo;
        BreakBulk;
        RoRo;
    }

    enum def FuelType {
        Diesel;
        Electric;
        Hybrid;
        Hydrogen;
        Gasoline;
    }

    enum def TrailerType {
        FlatBed;
        Container;
        Refrigerated;
        Tanker;
        MultiAxle;
    }

    enum def WeatherCondition {
        Clear;
        LightRain;
        HeavyRain;
        Wind;
        Storm;
    }

    enum def StabilizationType {
        GPS;
        INS;
        Visual;
        Hybrid;
    }

    enum def PropulsionType {
        Multirotor;
        FixedWing;
        VTOL;
        Helicopter;
    }

    enum def EmergencyProtocol {
        ReturnToHome;
        ControlledLanding;
        Hover;
        SafeShutdown;
    }

    enum def CertificationLevel {
        Basic;
        Intermediate;
        Advanced;
        Expert;
        Specialist;
    }

    enum def VesselType {
        Container;
        Tanker;
        BulkCarrier;
        RoRo;
        PassengerVessel;
    }

    enum def MarinePropulsionType {
        Diesel;
        Nuclear;
        Hybrid;
        Electric;
        Steam;
    }

    enum def NavigationEquipmentType {
        Radar;
        GPS;
        AIS;
        Sonar;
        WeatherSystem;
    }


    // Data types definitions
    attribute def Coordinate {
        attribute X : Real ;
        attribute Y : Real ;
        attribute Z : Real ;
    }

    attribute def Dimensions {
        attribute length : ISQ::LengthValue;
        attribute width : ISQ::LengthValue;
        attribute height : ISQ::LengthValue;
    }

    attribute def Percentage {
        attribute value: Integer; // 0 to 100
    }
    
    // Robotic Components
    part def RoboticJoint {
        attribute jointType: JointType;
        attribute position: Real;
        attribute velocity: Real;
        attribute acceleration: Real;
        attribute torque: ISQ::TorqueValue;
        attribute jointLimits: JointLimits;
    }

    part def RoboticLink {
        attribute length: ISQ::LengthValue;
        attribute mass: ISQ::MassValue;
        attribute inertia: InertiaMatrix;
        attribute material: String;
    }

    part def EndEffector {
        attribute type: EndEffectorType;
        attribute payload: ISQ::MassValue;
        attribute graspForce: ISQ::ForceValue;
        attribute workspace: Dimensions;
    }

    // Sensor Systems
    part def Sensor {
        attribute sensorType: SensorType;
        attribute accuracy: Real;
        attribute updateRate: Real;
        attribute range: ISQ::LengthValue;
    }

    part def Camera specializes Sensor {
        attribute resolution: Resolution;
        attribute fieldOfView: Real;
        attribute frameRate: Real;
    }

    part def Lidar specializes Sensor {
        attribute pointDensity: Real;
        attribute scanningAngle: Real;
        attribute numberOfLayers: Integer;
    }

    part def IMU specializes Sensor {
        attribute gyroRange: Real;
        attribute accelRange: Real;
        attribute driftRate: Real;
    }

    // Control Systems
    part def ControlSystem {
        attribute controlType: ControlType;
        attribute samplingRate: Real;
        attribute controlGains: ControlGains;
    }

    // Common Robotic Platforms
    part def ManipulatorRobot specializes Vehicle {
        attribute numberOfJoints: Integer;
        attribute payload: ISQ::MassValue;
        attribute workspace: Dimensions;
        attribute repeatability: ISQ::LengthValue;
        attribute accuracy: ISQ::LengthValue;
    }

    part def MobileRobot specializes Vehicle {
        attribute locomotionType: LocomotionType;
        attribute maxSpeed: ISQ::CartesianVelocity3dVector;
        attribute batteryLife: ISQ::TimeValue;
        attribute navigationSystem: NavigationType;
    }

    // Data types for robotics
    enum def JointType {
        Revolute;
        Prismatic;
        Spherical;
        Universal;
        Fixed;
    }

    enum def EndEffectorType {
        Gripper;
        Tool;
        Probe;
        Vacuum;
        Magnetic;
    }

    enum def SensorType {
        Vision;
        Range;
        Force;
        Position;
        Orientation;
        Temperature;
    }

    enum def ControlType {
        PID;
        Adaptive;
        Robust;
        ModelPredictive;
        FuzzyLogic;
    }

    enum def LocomotionType {
        Wheeled;
        Tracked;
        Legged;
        Hybrid;
    }

    enum def NavigationType {
        GPS;
        SLAM;
        VisualOdometry;
        DeadReckoning;
        Hybrid;
    }

    attribute def JointLimits {
        attribute minPosition: Real;
        attribute maxPosition: Real;
        attribute maxVelocity: Real;
        attribute maxAcceleration: Real;
        attribute maxTorque: Real;
    }

    attribute def InertiaMatrix {
        attribute Ixx: Real;
        attribute Iyy: Real;
        attribute Izz: Real;
        attribute Ixy: Real;
        attribute Ixz: Real;
        attribute Iyz: Real;
    }

    attribute def Resolution {
        attribute width: Integer;
        attribute height: Integer;
    }

    attribute def ControlGains {
        attribute Kp: Real;
        attribute Ki: Real;
        attribute Kd: Real;
    }

    // enum
    enum def ActionResponse {
        Success;
        Failed;
        Timeout;
        Interrupted;
    }
}
