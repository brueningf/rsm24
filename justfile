default:
  @just --list

# Watch/run Toit entrypoint on connected device via Jaguar
dev file="module-tester/main.toit":
  jag watch {{file}}

# Run once on device
build file="module-tester/main.toit":
  jag run {{file}}

# Monitor serial output
monitor port="/dev/ttyUSB0":
  jag monitor -p {{port}}

# Setup tmux monitor layout
monitors:
  ./setup_monitors.sh

# Run tests
test:
  @echo "Add Toit test command for this project"

# Sync Toit packages
lint:
  jag pkg sync

# Format code
fmt:
  @echo "Add formatter if configured"

# Remove build artifacts
clean:
  rm -rf build
