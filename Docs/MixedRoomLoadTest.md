# Mixed-room acceptance probe

Run with exact Godot 4.5 from the project folder after a normal asset import:

```sh
godot --headless --path . --script Tests/RemoteMixedRoomLoadTestProbe.gd
```

The standalone probe uses one localhost ENet server with temporary test
accounts and match files, four invitation-only rooms (2-player Standard,
3-player Turbo, 5-player Standard, 6-player Turbo), and sixteen independently
authenticated clients. It runs at least three deals for each format and
asserts that requests only revise the room to which each player belongs,
private snapshots contain no foreign opponents, two wider rooms can pause
for reconnect without pausing the smaller rooms, and those players resume
with the same account, session token and seat. The probe does not enable any LAN or production features for ordinary users.

This is a mixed-room isolation and concurrency smoke test on one computer,
not production capacity certification. Before public release: repeat with
physical Android clients (network transitions, touch usability and long
names), a larger number of simultaneous rooms under measured network/load
conditions, deployment monitoring, and real active-player data before
enabling format-specific rankings. No rankings are enabled by this test.

Optional tighter disconnect burst:

```sh
godot --headless --path . --script Tests/RemoteMixedRoomLoadTestProbe.gd -- --same-frame-disconnects
```

Before the server send guard, this burst reproduced an ENet diagnostic
(`Unable to send packet on channel 0, max channels: 0`): the first disconnect's
directory broadcast could target a second transport which had already closed,
but whose disconnect notification had not yet been handled. The server now
checks the individual ENet connection and available channel before queueing.
This does not suppress errors for an otherwise connected peer or change the
room's reconnect game rules.
