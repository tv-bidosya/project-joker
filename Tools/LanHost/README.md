# Joker LAN Host for Android LAN Preview 0.6.21

A separate Godot 4.5 project for the private 2–6 seat trial. For players see
[START-RU.txt](START-RU.txt). It needs a new test profile, not production data.
No connection opens on startup. Start rechecks a selected local RFC 1918 address;
multiple candidates require manual selection. Private IP does not imply trusted
network: select the home adapter only. No public fallback, automatic firewall
change or UPnP. TCP 8765 on loopback guards against two local profile writers;
clients use ENet UDP 8765 on the selected interface only. Lobby counts exclude
clients browsing the directory. The isolated server subclass forces casual mode
even for classic. Base server, protocol, APK, rankings and existing data stay as-is.

## Reproduce from the repository root

Use Python 3.9+, the official Godot 4.5 stable editor and matching Windows
export templates. Give each stage a **new path outside this checkout**.
The host directory has a .gdignore so the game does not import it. The staging
script copies only allowlisted modules, two sound name manifests and the UI.
Never distribute the test directory (it includes the test client).

    python3 Tools/LanHost/stage.py ../host-check --test
    godot --headless --path ../host-check --import
    godot --headless --path ../host-check --script tests/Probe.gd
    python3 Tools/LanHost/stage.py ../host-only
    godot --headless --path ../host-only --import
    godot --headless --path ../host-only --export-release "Windows LAN Host" ../JokerLANHost.exe

Expect HOST_PREVIEW_PASS with no script errors. Use a local test machine with
TCP and UDP 8765 free. The probe uses a test-only loopback adapter and a unique
test profile. It exercises Godot controls, client connections, a private Turbo
duel, stop confirmation, restart and rejoin. Also check the packaged .pck
with the matching Godot runtime. Ship .exe, .pck, START-RU.txt and Godot
engine/third-party notices together. No account or test database belongs in
the artifact. On-device acceptance is separate: test on Windows x64 with two
phones on the same trusted network before declaring the LAN milestone complete.
