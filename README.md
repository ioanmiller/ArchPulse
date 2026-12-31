# ArchPulse
ArchPulse is a lightweight system monitoring tool developed in Bash for Arch Linux.

# Reason for the project?

As an Arch Linux user, I wanted to develop my own system monitoring tool to understand Bash and develop my skills which allowed me to develop my knowledge of Bash scripting, Linux administration and automation.

# Features 

- Real time CPU, memory and disk untillsation 
- Resource usage threshold indicators
- System uptime and hostname
- Dedicated terminal window 
- Monochrome minimal interface

## Installation

Install the required packages:

```bash
sudo pacman -S --needed git kitty bash procps-ng coreutils gawk
```

Clone the repository:

```bash
git clone https://github.com/ioanmiller/ArchPulse.git
cd ArchPulse
chmod +x monitor.sh launch.sh
```

## Usage

Launch in a dedicated Kitty terminal window:

```bash
./launch.sh
```

Alternatively, run in your existing terminal:

```bash
./monitor.sh
```

Press **Q** to exit.

## Version History

| Version | Description |
|---------|-------------|
| v1.0.0 | Initial system monitoring dashboard |
| v1.1.0 | Dedicated Kitty terminal launcher |
