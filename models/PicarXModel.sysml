package PicarXModel {

    package Items {
        item def ForwardCmd;
        item def BackwardCmd;
        item def TurnRightCmd;
        item def TurnLeftCmd;
    }

    package Behavior {
        private import ISQ::LengthValue;
        private import ScalarValues::Boolean;
        private import Items::*;

        calc def AddPosition {
            in attribute initialPosition : LengthValue;
            in attribute positionUnits : LengthValue;
            out attribute finalPosition : LengthValue;
        }

        state def PicarXOperationalStates {
            state waiting;
            state movingForward;
            state movingBackward;
            state turningRight;
            state turningLeft;

            transition first start then waiting;
            transition first waiting accept ForwardCmd then movingForward {
                @DiagramLayout::Route { points = (364, 183, 263, 62); }
            }
            transition first movingForward then waiting;
            transition first waiting accept BackwardCmd then movingBackward;
            transition first movingBackward then waiting;
            transition first waiting accept TurnRightCmd then turningRight;
            transition first turningRight then waiting;
            transition first waiting accept TurnLeftCmd then turningLeft;
            transition first turningLeft then waiting;

        }
    }

    package Structure {
        private import Behavior::PicarXOperationalStates;
        part def PicarX {
            exhibit state picarXStates : PicarXOperationalStates;
        }

    }

    
}