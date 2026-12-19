# Fibo Planner Privacy Policy

Last updated: December 15, 2026

This policy applies to the Fibo Planner application and the public sample service operated by the Fibo Planner project. If you use a copy hosted by someone else, that operator controls the service and its privacy practices; contact that operator for information about their handling of data.

## Information the application handles

Fibo Planner does not require an account. When you use a room, the application handles:

- **Display names**, including the optional room name supplied when a room is created and each participant's name when they join.
- **Room content and settings**, including topic titles and preloaded topic queues, votes, observer status, and consensus settings.
- **Technical request information**, such as your IP address, requested URL (including a room ID), response status, response size, and request timing.

Display names, room content, and settings are submitted by users. Do not enter information you do not want other people in the room to see.

## How information is processed and shared

The browser sends a participant's display name in the first WebSocket message after connecting. The application processes room information to operate the planning session and sends room updates to connected participants. Participants can see display names, topics, and other room information; votes may be hidden until reveal unless the room enables always-show votes. Anyone who has or obtains a room link can open the room and join. A room link is not an authentication mechanism.

The application does not intentionally send room content to analytics or advertising services. The default interactive pages load HTMX and its WebSocket extension from jsDelivr (`cdn.jsdelivr.net`). The browser requests those scripts directly, so jsDelivr receives the request and can see your IP address and request metadata; room names, display names, votes, and topics are not included in those script requests.

The public sample is hosted on Google Cloud Run. Google provides the hosting infrastructure and may process network traffic and service telemetry as part of that service. The application writes technical access information, including the remote address and requested URL, to its server logs. Display names are sent in WebSocket messages rather than the request URL, and the application does not intentionally write display names or room content to its access logs. The hosting provider or any reverse proxy may have separate logging and retention practices.

If you submit a report through the Fibo Planner GitHub issue tracker, GitHub processes the information in that report. The issue tracker is public; do not include sensitive personal information or reproduce private room content in an issue. GitHub's handling is described in its [Privacy Statement](https://docs.github.com/en/site-policy/privacy-policies/github-privacy-statement).

For self-hosted copies, the hosting provider, reverse proxy, and operator may process or log additional information under their own policies. The Fibo Planner project does not control those systems.

## Persistence, retention, and deletion

- **Browser storage:** The browser saves the display name you use for each room in that browser's `localStorage` so it can be prefilled next time. This remains on your device until you remove it or clear the site's browser storage. Joining again can replace the saved name.
- **Server memory:** The application keeps live room state, including names, votes, topics, and settings, in server memory. It does not write that room state to a database or durable application storage. When a participant disconnects, their participant entry is removed. Once a room has no connected participants, it is removed after 30 minutes. Restarting or stopping the server also clears all live room state.
- **Logs and service records:** The application emits technical access logs to standard output. How long those logs and any infrastructure records are retained depends on the service operator and hosting provider; the application does not set a log-retention period.
- **Reports:** Reports submitted to GitHub are retained according to GitHub's policies and the issue's settings. A public issue may remain visible after room content has disappeared.

There is no in-app control to delete a particular room or remove another participant's content. For a room on the public sample, report it using [the Fibo Planner issue tracker](https://github.com/siakhooi/fibo-planner/issues/new), providing the room ID and a brief description without sensitive content. Project maintainers will review reports and may remove access by restarting the sample service; this clears all live rooms, not just the reported one. Otherwise, room content is automatically removed after everyone disconnects and the 30-minute idle period expires. For a self-hosted copy, contact its operator, who can restart the server to clear all rooms or allow an empty room to expire.

To delete a saved display name from your device, clear the site's local storage using your browser's site-data settings. Disconnecting from a room removes your participant entry from that live room, but does not immediately remove the room's topic or queue.

## Notice and choice

The application links to its privacy information in the page footer. You choose whether to enter a display name, join a room, and submit room content. Joining sends your name to the server and makes it visible to room participants; submitting a topic or vote sends it to the server for the live session. There is no account registration or separate consent checkbox. Do not join or submit information if these uses are not acceptable to you.

## Contact and policy changes

For privacy questions or requests concerning the public sample, contact the project through the [Fibo Planner GitHub repository](https://github.com/siakhooi/fibo-planner). For urgent reports about user-generated content, use [the issue tracker](https://github.com/siakhooi/fibo-planner/issues/new) as described above. For self-hosted services, contact the operator.

This policy may be updated as the application or its hosting changes. The current version is published in the [Fibo Planner repository](https://github.com/siakhooi/fibo-planner/blob/main/PRIVACY.md).
