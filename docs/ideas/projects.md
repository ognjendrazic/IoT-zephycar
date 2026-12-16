# Possible RC Projects

Candidate RC projects buildable from the components in [inventory.md](../hardware/inventory.md), powered by the **Adafruit ESP32-S3 Feather** running **Zephyr RTOS**.

## Ground Vehicles

| # | Project | Core Parts | Optional Upgrades |
| :--- | :--- | :--- | :--- |
| 1 | **4WD Skid-Steer / Tank-Drive RC Rover** | 4× TT gear motors, 4× 65 mm wheels, 2× DRV8833 (independent 4-wheel PWM), 4×AA (6 V) motor rail, 3.7 V LiPo for ESP32-S3 | LSM6DSOX yaw-rate PID for straight-line tracking & turn-to-angle; VL53L0X on SG90 servo for 180° sweeping obstacle scanner; 5 mm LEDs for headlights/brake/turn signals |
| 2 | **Ackermann-Steering RC Car (2WD / 4WD)** | 2× or 4× TT gear motors, 4× 65 mm wheels, 1× MG90S servo (front steering linkage), 1–2× DRV8833 | LSM6DSOX stability/drift control & crash/rollover detection via hardware FSM/MLC; VL53L0X forward automatic emergency braking (AEB) |
| 3 | **2WD Self-Balancing Robot** | 2× TT gear motors, 2× 65 mm wheels, 1× DRV8833, LSM6DSOX 6-DoF IMU | Complementary/Kalman tilt filter + high-rate PID loop in Zephyr; VL53L0X obstacle stop |
| 4 | **4WD Rover + Pan-Tilt Turret / Mini Arm** | 4× TT motors, 2× DRV8833, 2–4× MG90S/SG90 servos | 2-DoF pan-tilt VL53L0X laser scanner or lightweight 3-DoF arm/gripper |
| 5 | **4-Legged Quadruped / 6-Servo Walker** | 4× MG90S (load-bearing joints), 2× SG90, 4×AA (6 V) servo rail | LSM6DSOX body leveling; VL53L0X obstacle avoidance |

## Water & Air-Cushion Vehicles

| # | Project | Core Parts | Optional Upgrades |
| :--- | :--- | :--- | :--- |
| 6 | **Twin-Motor Differential-Thrust RC Boat** | Twin RC boat motor kit (2 motors), 1× DRV8833 (or 2× AO3400A + 1N5822 if unidirectional high-current) | LSM6DSOX heading-hold autopilot; MG90S rudder |
| 7 | **RC Hovercraft / Airboat** | 8520 coreless motors (or boat motors), AO3400A MOSFETs + 1N5822 flyback diodes (lift + thrust), MG90S/SG90 servos | Twin rudders / thrust vectoring; LSM6DSOX yaw stabilization |

## Aerial Vehicles

| # | Project | Core Parts | Notes / Requirements |
| :--- | :--- | :--- | :--- |
| 8 | **Brushed Micro Quadcopter ("Whoop"-style)** | 4× 8520 coreless motors, 4× AO3400A MOSFETs (on SOT-23→DIP adapters), 4× 1N5822 flyback diodes, LSM6DSOX | Add lightweight frame + 55–65 mm props; may need a high-C 1S LiPo if 103450 C-rating is too low; VL53L0X downward for <2 m altitude hold |
| 9 | **Micro RC Fixed-Wing / Glider** | 1–2× 8520 coreless motors (with AO3400A + 1N5822), 2× SG90 (9 g) servos | Rudder/elevator or elevon mixing; LSM6DSOX auto-leveling |

## Control, Telemetry & Software Capabilities (ESP32-S3 + Zephyr)

| Feature | Implementation |
| :--- | :--- |
| **Wireless Control** | Wi-Fi SoftAP + WebSocket/UDP web gamepad, BLE GATT controller, or ESP-NOW low-latency link |
| **Live Telemetry** | IMU orientation, ToF distance, and battery voltage/SoC (via onboard `MAX17048`) streamed over Wi-Fi/BLE |
| **Data Logging** | Black-box drive/flight telemetry to SPI SD adapter (`zephyr,sdhc-spi-slot` + FATFS) once a microSD card is added |

## Key Engineering Notes

| Topic | Recommendation |
| :--- | :--- |
| **Zephyr Board Target** | Inventory lists the **Adafruit ESP32-S3 Feather (PID 5477)** (no TFT), while the template defaults to `adafruit_feather_esp32s3_tft` (PID 5483). Switch to `adafruit_feather_esp32s3/esp32s3/procpu` when targeting PID 5477. |
| **Power Isolation** | Power ESP32-S3 + sensors from the **3.7 V 2000 mAh LiPo** (JST port) and motors/servos from the **4×AA (6 V)** pack with a **shared GND** to prevent brownouts. |
| **Driver Selection** | Use **DRV8833** for bidirectional motors ≤1.5 A RMS / 2 A peak per channel (TT gear motors). Use **AO3400A + 1N5822** for unidirectional high-current PWM loads (8520 coreless motors, ~5 A stall). |
