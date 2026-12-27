package PicarXModel {

    package Items {
        private import ISQ::LengthValue;
        private import USCustomaryUnits::*;

        package Signals {
            item def ForwardCmd;
            item def BackwardCmd;
            item def TurnRightCmd;
            item def TurnLeftCmd;
        }

        item def PositionalThing {
            attribute x : LengthValue = 0 ['ft'];
            attribute y : LengthValue = 0 ['ft'];
        }
        
    }

    package Behavior {
        private import ISQ::LengthValue;
        private import ScalarValues::Boolean;
        private import Items::Signals::*;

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

    package Mission {
        private import Items::PositionalThing;
        private import Structure::PicarX;
        part def PicarXMission {
            part picarX : PicarX, PositionalThing;
            part coordinateFrame :  {
                
            }

        }

        // what mission does the robot need to complete? 
        // what kind of mission is it? 
        // - search and rescue? 
        //   - has no arms so can't rescue
        //   - can search
        // I use the grocery store retrieval scenario all the time
        // maybe go to the grocery store
        // check if certain item is there
        // mission: correctly identify user-selected item in X minutes

        /*
         * For this specific task—known in robotics as Image-Goal Navigation (ImageNav) paired with Visual Instance Re-Identification (Re-ID)—I would use a two-part metric setup: Success Rate (SR) for the end-to-end mission, and Recall@1 (Rank-1 Accuracy) combined with Precision/Recall at a similarity threshold for the visual matching step itself.
Because the robot is given a reference image rather than a text label, standard class-based detection (mAP on fixed categories) is no longer enough—the robot has to match a specific visual instance from a new angle or lighting condition.

1. Visual Matching Metrics (Isolating the Recognition Step)

Once the robot reaches the predetermined coordinates and looks at the scene, evaluate its ability to match the input reference image against candidate objects in its camera view:
• Recall@1 (Rank-1 Identification Rate): Among all objects visible at the destination, how often does the true matching object receive the highest visual similarity score from the robot's encoder. [1] (https://arxiv.org/pdf/2502.15682)
• Precision-Recall & F1-Score (Thresholded Re-ID): Because the target object might be missing, moved, or occluded when the robot arrives, the robot must decide whether its top match is actually the target. Pairing a reference image with live camera crops and scoring them over a similarity threshold (such as cosine similarity) lets you measure False Positives (claiming a distractor is the target) and False Negatives (failing to recognize the target when it is right there). [1] (https://openaccess.thecvf.com/content/ICCV2023/papers/Krantz_Navigating_to_Objects_Specified_by_Images_ICCV_2023_paper.pdf), [2] (https://roboflow.com/blog/object-detection-metrics)
• Localization-Aware Match Accuracy (Acc@IoU≥0.5): If the robot must pinpoint where in the camera frame the matching object sits (e.g., to point a sensor or arm at it), count a match as correct only if the top-ranked bounding box overlaps the ground-truth object by at least 50% IoU. [1] (https://roboflow.com/blog/object-detection-metrics), [2] (https://voxel51.com/guides/model-evaluation)

2. End-to-End Navigation + Identification Metrics

If you are evaluating the whole pipeline—from starting point to navigating to coordinates and confirming the object—robotics benchmarks use:
• Task Success Rate (SR): The percentage of trials where the robot reaches within a set radius (e.g., 1.0 m) of the target's coordinates and correctly identifies the target object (or triggers STOP facing it).
• SPL (Success weighted by Path Length): Measures both whether the robot succeeded and how efficiently it navigated compared to the shortest possible path:
\(\text{SPL}=\frac{1}{N}\sum _{i=1}^{N}S_{i}\frac{l_{i}}{\max (p_{i},l_{i})}\)
(where \(S_i \in \{0,1\}\) is success, \(l_{i}\) is the shortest path distance, and \(p_{i}\) is the path distance actually traveled). [1] (https://arxiv.org/html/2507.01667v1), [2] (https://dl.acm.org/doi/10.1145/3788731.3788744)

Summary of What to Measure


Pipeline Stage	Recommended Metric	What It Catches
Visual Match (Target Present)	Recall@1 (with IoU ≥ 0.5)	Confusing the target with visually similar distractors nearby
Visual Match (Target Absent / Occluded)	Precision & False Positive Rate	Hallucinating a match when the object was moved or blocked
Full Navigation + ID Mission	Success Rate (SR) & SPL	Navigation drift preventing the camera from ever framing the object

Summary of What to MeasureExport to Sheets
If you tell me a bit more about your setup, I can help specify exact pass/fail thresholds or test scenarios:
• Input reference image (clean studio/catalog photo vs. casual photo taken from a different angle)
• Destination uncertainty (exact coordinates where the object is centered vs. general room/zone requiring active visual search)
• Failure mode (whether the target object might ever be missing from the expected spot)

         */
       
    }

    
}