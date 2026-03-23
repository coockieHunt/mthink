# mthink

A simple wrapper script for [thinkmorse](https://sr.ht/~fijarom/thinkmorse/) by ~fijarom.  
Adds repeat mode and console logging to the original tool.

## Requirements

- [thinkmorse](https://sr.ht/~fijarom/thinkmorse/) must be installed first
- ThinkPad with lid LED
- `sudo` access

## Installation
```bash
git clone https://github.com/coockieHunt/mthink
cd mthink
sudo ln -s $(pwd)/mthink.sh /usr/local/bin/mthink
sudo chmod +x mthink.sh
```

## Usage
```bash
mthink "HELLO"           # Run once
mthink -r "HELLO"        # Loop until Ctrl+C
mthink -r "HELLO" 20     # Loop at 20 WPM
```

## Options

| Flag | Description |
|------|-------------|
| `-r` | Repeat in loop until Ctrl+C |
| `MESSAGE` | Any text (auto-converted to uppercase) |
| `WPM` | Speed in Words Per Minute (default: 12) |

## License

GPL-3.0-or-later same as [thinkmorse](https://sr.ht/~fijarom/thinkmorse/)