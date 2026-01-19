# commandbox-6.3-test-site-bindings
This project demonstrates that the `server.json` bindings do not work as expected on multi-site CommandBox 6.3 servers.

## To reproduce the issue
1. Clone this repository.
2. Create a `.env` file based on the provided `.env.example` file.
3. Run `docker compose up -d --pull always` to pull the latest CommandBox 6.3 image and start the server.
4. Access `http://localhost:8080` in your web browser.
5. Navigate through the site links to observe whether the HTTP binding works as expected.

## What happens
These are the site bindings configured in the `server.json`:
| Site | Type | Port |
|------|------|------|
| Site A | HTTP | 8080 |
| Site B | HTTP | 8081 |
| Site C | HTTP | 8082 |
| Site A (secure) | HTTPS | 8443 |
| Site B (secure) | HTTPS | 8444 |
| Site C (secure) | HTTPS | 8445 |

Everything works as expected for all ports _except **8080**_. The HTTP "Site A" (http://localhost:8080) incorrectly serves content from "Site C", though it shows the correct port is requested.

## Why this happens (and the fix)
From a follow up in the community (see below), it is evident that the issue is related to the containerization of CommandBox, and not CommandBox itself. The issue does not occur when running CommandBox 6.3 directly on the host machine. The `PORT` environment variable (a special, implicit binding of a port with the defined port with the first site, and which defaults to `8080`) is incompatible with multiple site bindings, and so it is assigned a dummy value in this project to prevent binding conflicts. This fixes the issue.

## Follow up in the community
This issue has been reported in the CommandBox community forums:
- https://community.ortussolutions.com/t/multi-site-bindings-are-not-working-as-expected/11005