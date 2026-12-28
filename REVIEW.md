# What to look for

Important:
- The server trusts something the client sent. Every RemoteEvent or RemoteFunction argument is type and range checked.
- A client can trigger a reward faster, farther or more often than the rules allow.
- DataStore calls without pcall, or writes that can overwrite newer data (prefer UpdateAsync).
- Connections or per-player tables that are not cleaned up when the player leaves.
- A rule changed without a matching test.

Skip formatting and lint points: `scripts/check.sh` covers them.
