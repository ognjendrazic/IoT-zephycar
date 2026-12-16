# Parts Research

Technical overview, specifications, and official documentation links for the components in [inventory.md](./inventory.md), including items still awaiting delivery.

## Controller & Power

| # | Part | What It Is | Key Specs | Datasheet / Docs |
| :--- | :--- | :--- | :--- | :--- |
| 1 | **Adafruit ESP32-S3 Feather (5477)** | Dual-core Wi-Fi + BLE MCU dev board in Feather form factor (no TFT) | ESP32-S3 dual-core Xtensa LX7 @ 240 MHz; 4 MB Flash, 2 MB PSRAM, 512 KB SRAM; 2.4 GHz Wi-Fi + BLE 5 (no BT Classic); USB-C; JST-PH LiPo charger + **MAX17048** I2C fuel gauge; STEMMA QT I2C; NeoPixel; 3.3 V logic; ~100 µA deep sleep; 52.3 × 22.7 × 7.2 mm | [Product 5477](https://www.adafruit.com/product/5477) · [Learn Guide](https://learn.adafruit.com/adafruit-esp32-s3-feather) · [ESP32-S3 Datasheet (PDF)](https://www.espressif.com/sites/default/files/documentation/esp32-s3_datasheet_en.pdf) |
| 2 | **LiPo 103450, 3.7 V 2000 mAh** | Single-cell (1S) prismatic rechargeable LiPo battery (10 × 34 × 50 mm) | 3.7 V nominal (4.2 V full, ~2.75–3.0 V cutoff); 2000 mAh (~7.4 Wh); 0.2C–0.5C charge; ~1C–2C max continuous discharge (2–4 A); built-in PCM (overcharge/discharge/short protection); ~35–40 g | Generic cell; reference: [DNK 103450 Spec](https://www.dnkpower.com/103450-lipo-battery/) |
| 3 | **4×AA battery holder, 6 V** | Series 4-cell AA battery sled with flying leads | 6.0 V nominal (alkaline, 4×1.5 V) or 4.8 V (NiMH, 4×1.2 V); ~2000–2800 mAh; dedicated motor/servo power rail (tie GND to ESP32-S3) | Passive mechanical part |

## Motors & Actuators

| # | Part | What It Is | Key Specs | Datasheet / Docs |
| :--- | :--- | :--- | :--- | :--- |
| 4 | **TT gear motor, 3–6 V (with cable)** | Brushed DC hobby motor with integrated plastic gearbox (commonly 1:48) | 3–6 V DC; ~90–120 RPM @ 3 V, ~200–250 RPM @ 6 V (no-load); ~150–160 mA no-load, **1.1–1.5 A stall**; ~0.8 kg·cm stall torque @ 6 V; open-loop (no encoder); ~70 × 22 × 18 mm, ~30 g | Generic hobby motor; reference: [Adafruit PID 3777](https://www.adafruit.com/product/3777) |
| 5 | **65 mm wheels** | Rubber-tread plastic wheels keyed to TT motor dual-flat D-shaft | 65 mm outer diameter (~204 mm circumference), ~26 mm width; direct press-fit onto TT motor shaft | Passive mechanical part |
| 6 | **8520 coreless micro motor, 3.7 V** | Ultra-light high-RPM brushed coreless DC motor (8.5 × 20 mm) for micro drones/airboats | 3.0–3.7 V DC (1S LiPo, tolerates 4.2 V); ~46,000–55,000 RPM no-load @ 3.7 V; ~0.22–0.26 A no-load, ~0.8–1.8 A loaded, **~5 A stall**; 1.0–1.2 mm shaft; ~5 g | Generic micro drone motor |
| 7 | **Twin RC boat motor kit (2 motors)** | Pair of small brushed DC motors (typically 130/180-size) with shafts & propellers | Typically 3–6 V DC; ~10,000–20,000 RPM no-load; ~0.3–0.5 A no-load, ~1.5–3 A stall (measure before choosing DRV8833 vs. AO3400A) | Generic hobby kit |
| 8 | **MG90S servo** | 9 g-class metal-gear micro positional servo (180°) | 4.8–6.6 V; 1.8 kg·cm @ 4.8 V / 2.2 kg·cm @ 6.0 V; 0.10 s/60° @ 4.8 V; 50 Hz PWM (500–2400 µs, 1500 µs center); ~500–900 mA stall; 22.8 × 12.2 × 28.5 mm, 13.4 g | [TowerPro MG90S](https://www.towerpro.com.tw/product/mg90s-3/) |
| 9 | **SG90 servo, 180°** | Lightweight 9 g plastic-gear (POM) micro positional servo | 4.8–6.0 V (best at 4.8–5.0 V); 1.8 kg·cm @ 4.8 V; 0.12 s/60°; 50 Hz PWM (500–2400 µs, 1500 µs center); ~500–700 mA stall; 23.0 × 12.2 × 29.0 mm, ~9 g | [TowerPro SG90](https://www.towerpro.com.tw/product/sg90-7/) |

## Drivers & Switching

| # | Part | What It Is | Key Specs | Datasheet / Docs |
| :--- | :--- | :--- | :--- | :--- |
| 10 | **DRV8833 motor driver** | TI dual H-bridge brushed DC / stepper motor driver IC (on breakout module) | 2.7–10.8 V $V_M$; **1.5 A RMS / 2 A peak per bridge** (3 A RMS / 4 A peak paralleled); ~360 mΩ $R_{DS(on)}$ (HS+LS); 3.3 V & 5 V logic inputs; OCP, UVLO, thermal shutdown, sleep mode, `nFAULT` | [TI DRV8833 Datasheet (PDF)](https://www.ti.com/lit/ds/symlink/drv8833.pdf) |
| 11 | **AO3400A MOSFET (SOT-23)** | Logic-level N-channel enhancement-mode power MOSFET | $V_{DS}$ 30 V; $V_{GS}$ ±12 V; $I_D$ **5.7 A** continuous (25 A pulsed); $V_{GS(th)}$ 0.65–1.45 V (1.05 V typ); **$R_{DS(on)}$ ≤48 mΩ @ 2.5 V / ≤32 mΩ @ 4.5 V** (3.3 V GPIO friendly); 1.4 W max | [AOS AO3400A](https://www.aosmd.com/products/mosfets/n-channel/ao3400a) |
| 12 | **SOT-23 → DIP adapter** | PCB breakout adapting 3-pin SMD SOT-23 to 2.54 mm breadboard pins | 3-pin SOT-23 footprint to 2.54 mm pitch DIP header pads | Passive PCB adapter |
| 13 | **1N5822 Schottky diode** | 3 A, 40 V axial power Schottky barrier rectifier (DO-201AD) | $V_{RRM}$ 40 V; $I_{F(AV)}$ **3.0 A** (80 A surge); $V_F \le 0.525\text{ V}$ @ 3 A; fast switching — ideal for motor flyback/freewheeling & reverse-polarity protection | [ST 1N5822](https://www.st.com/en/diodes-and-rectifiers/1n5822.html) · [onsemi 1N5822](https://www.onsemi.com/products/discrete-power-modules/schottky-diodes-schottky-rectifiers/1n5822) |

## Sensors

| # | Part | What It Is | Key Specs | Datasheet / Docs |
| :--- | :--- | :--- | :--- | :--- |
| 14 | **LSM6DSOX 6-DoF IMU** | ST 3-axis accelerometer + 3-axis gyroscope with onboard Machine Learning Core (MLC) & FSM | Accel ±2/±4/±8/±16 g (≤6.7 kHz); Gyro ±125–±2000 dps (≤6.7 kHz); 1.71–3.6 V chip (breakout 3.3–5 V); ~0.55 mA high-perf; 9 KB FIFO; I2C (`0x6A`/`0x6B`) & SPI; Zephyr `st,lsm6dso` | [ST LSM6DSOX](https://www.st.com/en/mems-and-sensors/lsm6dsox.html) · [Adafruit Guide](https://learn.adafruit.com/lsm6dsox-and-ism330dhc-6-dof-imu) |
| 15 | **VL53L0X ToF distance sensor (GY-530)** | ST 940 nm Class-1 laser Time-of-Flight ranging sensor on GY-530 breakout | Range ~30–**2000 mm** (1 mm res, <30 ms); 940 nm eye-safe VCSEL; GY-530 has 2.8 V LDO + level shifter (2.8–5 V VCC, 3.3/5 V logic); ~20 mA active, ≤5 µA standby; I2C (`0x29`, `XSHUT`, `GPIO1`); Zephyr `st,vl53l0x` | [ST VL53L0X](https://www.st.com/en/imaging-and-photonics-solutions/vl53l0x.html) |
| 16 | **STEMMA QT cable, 10 cm** | 4-pin JST-SH (1.0 mm pitch) solderless I2C cable (Qwiic-compatible) | 10 cm length; Black = GND, Red = 3.3 V, Blue = SDA, Yellow = SCL | [Adafruit STEMMA QT](https://learn.adafruit.com/introducing-adafruit-stemma-qt) |

## Prototyping

| # | Part | What It Is | Key Specs | Datasheet / Docs |
| :--- | :--- | :--- | :--- | :--- |
| 17 | **400-point breadboard** | Half-size solderless prototyping board | 400 tie-points (30 rows + 2 dual power rails), 2.54 mm pitch; keep sustained motor currents (>1 A) off breadboard rails | Passive prototyping hardware |
| 18 | **Dupont wire, M-M, 10 cm** | Male-to-male 2.54 mm jumper wires | 10 cm length, ~26–28 AWG; suitable for logic/I2C/PWM (use thicker gauge for motor power) | Passive prototyping hardware |
| 19 | **5 mm LEDs** | Standard through-hole indicator LEDs | $V_F$ ~1.8–2.2 V (R/Y/G) or ~3.0–3.3 V (B/W); 20 mA max (use 100–330 Ω resistor on 3.3 V GPIO) | Standard discrete LEDs |
| 20 | **ELEGOO component kit** | Assorted passive & basic discrete electronics kit | Resistors (LEDs, MOSFET gate pull-downs), capacitors (motor decoupling), buttons, potentiometers, transistors, buzzer | [ELEGOO Downloads](https://www.elegoo.com/pages/download) |
| 21 | **M2–M5 hex screws (1060 pcs)** | Metric socket-head hex screw & nut assortment | M2, M3, M4, M5 fasteners for chassis, motor mounts, Feather standoffs, drivers, and servos | Mechanical hardware |
| 22 | **SD adapter (no card)** | SPI SD / microSD card breakout module | 4-wire SPI (CS, SCK, MOSI, MISO); Zephyr `zephyr,sdhc-spi-slot` + FATFS; verify whether module expects 3.3 V or 5 V VCC | Generic SPI SD breakout |
