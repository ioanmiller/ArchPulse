# ArchPulse
ArchPulse is a lightweight system monitoring tool developed in Bash for Arch Linux.



## Dashboard Preview

# Classic 
<img width="457" height="700" alt="image" src="https://github.com/user-attachments/assets/81dfd167-04c6-4279-a60d-e9f268efaf9a" />


# Fancy
<img width="519" height="656" alt="image" src="https://github.com/user-attachments/assets/50133276-1653-4f01-9cf1-73f8edec7dbf" />



# Reason for the project?

As an Arch Linux user, I wanted to develop my own system monitoring tool to understand Bash and develop my skills which allowed me to develop my knowledge of Bash scripting, Linux administration and automation.

# Features 

- Real time CPU, memory and disk untillsation 
- Resource usage threshold indicators
- System uptime and hostname
- Dedicated terminal window 
- Monochrome minimal interface
- Battery percentage and charging status
- CPU temperature monitoring
- SSD temperature monitoring
- Wi-Fi temperature monitoring
- Improved dashboard alignment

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
| v1.2.0 | Hardware monitoring and dashboard improvements |
