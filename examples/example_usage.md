# Example Usage of ArduCopter Auto Speed Control

## Overview
This document provides instructions on how to use the `auto_speed_from_ch2.lua` script for ArduCopter. The script allows you to dynamically map RC input (default CH2) to the WPNAV_SPEED parameter while in AUTO mode, enabling real-time speed adjustments based on user input.

## Setup Instructions

1. **Prerequisites**:
   - Ensure you have ArduCopter firmware installed on your vehicle.
   - Have access to a compatible RC transmitter and receiver.

2. **Upload the Script**:
   - Place the `auto_speed_from_ch2.lua` script in the `scripts` directory of your ArduCopter installation.

3. **Configure RC Input**:
   - Connect your RC transmitter and ensure that Channel 2 (CH2) is configured to send PWM signals between 1000 and 2000 microseconds.

4. **Load the Script**:
   - Start your ArduCopter and load the script using the appropriate command in the ground control software.

## Example Scenarios

### Scenario 1: Basic Speed Control
- **Objective**: Adjust the speed of the ArduCopter in AUTO mode using the RC transmitter.
- **Steps**:
  1. Switch the ArduCopter to AUTO mode.
  2. Use the throttle control on your RC transmitter (CH2) to set the desired speed.
  3. Observe the changes in speed as you adjust the throttle.

### Scenario 2: Speed Limiting
- **Objective**: Limit the maximum speed to ensure safe operation.
- **Steps**:
  1. Modify the `MAX_MPS` variable in the `auto_speed_from_ch2.lua` script to set a new maximum speed.
  2. Reload the script and switch to AUTO mode.
  3. Test the speed adjustments to confirm that the maximum speed is respected.

## Troubleshooting
- If the script does not seem to respond to RC input:
  - Ensure that the RC transmitter is properly bound to the receiver.
  - Check that the PWM signal is within the expected range (1000-2000 µs).
  - Verify that the ArduCopter is in AUTO mode.

## Conclusion
The `auto_speed_from_ch2.lua` script provides a flexible way to control the speed of your ArduCopter based on real-time RC input. By following the setup instructions and example scenarios, you can effectively utilize this script for various flight operations.