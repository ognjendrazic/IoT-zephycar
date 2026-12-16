# IoT-zephycar - Architecture Plan

## 1. Scope

**Goal:** a 4WD RC car driven wirelessly from a standard gaming controller. All four wheels have their own motor, and the front wheels steer like a normal car. The car stops by itself if it loses the connection to the controller. The car is also the first test of the software design: building it shows how the software should be split up, and which parts can be reused in later vehicles.

**In scope:** connecting a gaming controller, turning driving on and off, stopping when the connection is lost, car-style steering, choosing which wheels are driven (all four, rear only or front only), four drive motors and one steering servo.

**Out of scope for this version:** motion sensor, distance sensor, battery level, sending data back from the car, wheel speed sensors, automatic speed control, wireless firmware updates and data recording. Each of these comes later as its own step.

## 2. Overview

### Systems

| System | What it does |
|---|---|
| **Remote Control System** | Reads the gaming controller and turns it into a drive command |
| **Safety and Protection System** | Decides whether the car is allowed to move |
| **Drivetrain System** | Turns throttle and steering into a steering angle and a speed for each wheel |
| **Motor and Propulsion System** | Runs the motors and the steering servo |

### How the systems work together

- Each system is a separate part of the software with one job.
- The drive command looks the same whichever controller or connection is used.
- Only the newest command is used; older ones are dropped.
- The Safety, Drivetrain and Motor systems update together, many times per second.

### Hardware

- The LiPo battery powers the board; the AA pack powers the motors and servo. Both share a ground connection.
- Available parts: Feather ESP32-S3, DRV8833 motor drivers, TT gear motors, 65 mm wheels, MG90S servos.
- The chassis and most other parts will be 3D printed. The wheels and bought mechanical parts, such as motors, servo and screws, are not.

## 3. Remote Control System

- Connects to a gaming controller and creates the drive command.
- The ESP32-S3 only supports **Bluetooth Low Energy**, not classic Bluetooth. Recent Xbox controllers can connect this way; PlayStation controllers can't.
- Planned controller: **PlayStation 5 controller**. It uses classic Bluetooth, so it can't connect straight to the car. It needs to go through a phone or PC, or through a separate receiver board.
- Ways to connect to look into:
  - **Direct:** the controller connects straight to the car.
  - **Through a phone or PC:** works with more controllers, but needs an extra device.
  - **Through a separate receiver board:** works with more controllers, but needs extra hardware.
- This choice only affects this system.
- A controller that turns off or goes to sleep counts as a lost connection.
- Driving mostly with the joysticks.
- Controls needed: steering, forward, reverse, brake, driving on, driving off and choosing driven wheels.

## 4. Safety and Protection System

- The car is always in one of three states: **driving off**, **driving on** or **connection lost**.
- The car always starts with driving off.
- Driving can only be turned on with the throttle released.
- If the connection is lost for longer than a set time, the car stops.
- With driving off or the connection lost, the motors stop and the steering returns to centre.
- Which wheels are driven can only be changed with the throttle released.
- A hardware switch that turns all motors off is worth considering.

## 5. Drivetrain System

- **Steering:** the servo turns the front wheels through small rods that connect the servo arm to each front wheel.
- **Front motors:** they need to turn together with the front wheels, for example by mounting them on the parts that turn when steering.
- **Wheel speeds:** start with all driven wheels at the same speed. Letting the outer wheels spin faster than the inner wheels in turns can come later.
- **Driven wheels:** all four, rear only or front only.
- Steering stops at how far the wheels can physically turn, so the servo never strains.

## 6. Motor and Propulsion System

- Runs each of the four motors forwards and in reverse at any speed.
- Turns the steering servo to the angle the Drivetrain System asks for, never past the steering limits.
- Each motor's direction is set in software, not by swapping wires.
- When the throttle is released, the car rolls.
- A brake button stops the car.
- When reverse is pressed while driving forward, the car brakes first, then goes into reverse.
- Motor settings, such as the slowest speed that still turns the wheels, are decided during testing.
- Check that the board has enough outputs for four motors and a servo.

## 7. Chassis and 3D Printed Parts

### What is printed

- **Chassis:** the base plate that everything mounts to.
- **Motor mounts:** hold the rear motors in place, and hold the front motors on the parts that turn when steering.
- **Front steering parts:** the parts each front wheel and motor turn on, and the steering rods if printed parts are strong enough.
- **Servo mount:** holds the steering servo at the front, between the front wheels.
- **Electronics mounts:** hold the Feather board and the two motor drivers.
- **Battery holders:** hold the LiPo battery and the AA pack.
- **Cover (optional):** protects the electronics from bumps and dust.

### Not printed

- Wheels.
- Bought mechanical parts: motors, servo, screws and similar parts.

### Layout

- One motor at each corner, with the front pair turning with the steering.
- The steering servo at the front, centred between the front wheels.
- The AA pack low and near the middle, so the car stays balanced and doesn't tip in turns.
- The Feather board placed so its USB port and buttons can be reached without taking the car apart.
- Wires run along the chassis and are held in place, away from the wheels and the moving steering parts.
- Room left for parts that come later, such as the motion sensor and distance sensor.

### Design approach

- Built from several smaller parts joined together, rather than one large print. A broken or changed part can be reprinted on its own.
- The front steering parts are their own parts, so the steering can be redesigned without reprinting the whole chassis.
- How parts are joined, such as screws, glue or printed clips, is decided while building.
- Small test prints first, to check how well parts and motors fit before printing the full parts.
- The direction a part is printed in affects how strong it is. Parts under load, such as the steering parts and motor mounts, are printed in their strongest direction.

## 8. Testing on the bench (wheels off the ground)

1. Steering: centre and both limits, without the servo straining.
2. Each motor on its own, forwards and in reverse.
3. Steering with the front motors mounted, standing still and on the ground.
4. Each driven-wheel choice powers the right wheels.
5. Lost connection: turn off the controller while driving. The motors stop and the steering centres.
6. Driving can't be turned on while the throttle is pressed.
7. Hard acceleration, reversing and steering on low batteries don't restart the board or make the servo twitch.

## 9. Risks

1. Front motors turning with the steering: servo strength, sturdiness and wiring.
2. Connecting the gaming controller directly.
3. Enough outputs on the board.
4. Motors and servo sharing one battery.
5. Printed steering parts wearing or getting loose over time.

## 10. Open decisions

| # | Decision | Current choice |
|---|---|---|
| 1 | Controller and how to connect | PlayStation 5 controller, through a phone or PC, or a separate receiver board |
| 2 | Which button does what | Mostly joysticks for driving |
| 3 | Which pins go where | Not decided |
| 4 | How the steering rods connect the servo to the front wheels | Not decided |
| 5 | Same speed on all wheels, or faster outer wheels in turns | Not decided |
| 6 | When the throttle is released | Car rolls; separate brake button |
| 7 | Reverse | Brake first, then reverse |
| 8 | How long a lost connection lasts before the car stops, and how often the systems update | Not decided |
| 9 | Separate battery for the servo | Extra batteries available; decided while building |
| 10 | Printing material | PLA |
| 11 | Size of the car: distance between front and rear wheels, and between left and right wheels | Not decided |
| 12 | Steering rods printed or bought | Test print first |
| 13 | How parts are joined: screws, glue or printed clips | Not decided |

## 11. Development approach

The project follows an iterative and incremental development approach based on agile principles. This architecture plan provides the overall direction, scope and responsibilities of the systems.

Features are developed and tested in smaller increments. Detailed design decisions are made as each feature is approached, based on research, practical testing and experience gained throughout development.

Both the software and mechanical design may evolve as new challenges and limitations are discovered. The architecture plan is updated when significant design decisions change.
