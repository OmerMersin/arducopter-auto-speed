# ArduCopter Auto Speed Control

A Lua script for ArduCopter that dynamically maps RC input to WPNAV_SPEED in AUTO mode, allowing for real-time speed adjustments based on user input. This project includes example usage and documentation to help users implement and utilize the script effectively.

## Overview

The `auto_speed_from_ch2.lua` script allows users to control the speed of their ArduCopter in AUTO mode by mapping the PWM input from the RC transmitter (default channel CH2) to the WPNAV_SPEED parameter. This enables pilots to make real-time adjustments to the speed of the drone during flight.

## Features

- Maps RC input to WPNAV_SPEED in AUTO mode.
- Supports speed adjustments from 0.1 m/s to 10.0 m/s.
- Implements a deadband to prevent unnecessary updates.
- Provides feedback through the ground control station (GCS).

## Installation

1. Clone the repository to your local machine:
   ```
   git clone https://github.com/OmerMersin/arducopter-auto-speed.git
   ```

2. Navigate to the project directory:
   ```
   cd arducopter-auto-speed
   ```

3. Copy the `src/auto_speed_from_ch2.lua` script to your ArduCopter's Lua scripts directory.

## Usage

To use the script, ensure that your ArduCopter is in AUTO mode and that the RC transmitter is properly configured. The script will automatically map the PWM input from channel CH2 to the WPNAV_SPEED parameter.

For detailed usage examples and scenarios, refer to the `examples/example_usage.md` file.

## License

This project is licensed under the MIT License. See the LICENSE file for more details.

## Contributing

Contributions are welcome! Please feel free to submit a pull request or open an issue for any suggestions or improvements.