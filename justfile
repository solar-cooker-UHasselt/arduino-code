set shell := ["bash", "-euo", "pipefail", "-c"]

# PlatformIO Core, from the PATH or from the VS Code extension
pio := `command -v pio || echo "$HOME/.platformio/penv/bin/pio"`

# List the recipes
[private]
default:
    @just --list

# Build one environment, such as BME680, main without a name
build env="main":
    {{ pio }} run -e {{ env }}

# Build and flash the board over USB, main without a name
upload env="main":
    {{ pio }} run -e {{ env }} -t upload

# Show the serial output of the board
monitor:
    {{ pio }} device monitor

# Build every environment, as CI does
check:
    {{ pio }} run
