# VSCO plugin

Connects Claude, ChatGPT, and other agent-plugin compatible clients to your VSCO account (initially VSCO Workspace). Requires a VSCO One subscription. You sign in with your VSCO account the first time the client connects.

## What it can do

- **Read:** show a daily dashboard of tasks, bookings, invoices, and unread client email, look up jobs, leads, contacts, calendar events, invoices, payments, and other Workspace records, and turn a completed job's emails, tasks, and events into a shareable client journey report.
- **Create and update:** when you ask, add or change records, such as adding a contact or moving a lead to a new stage.
- **Delete:** when you ask, permanently delete records. You are asked to confirm first, and nothing is deleted if you decline.

What it can see and change is limited to what your VSCO account has permission to access. Depending on its settings, your client may also ask for approval before any change is made.

The interactive dashboard appears in clients that support it, such as Claude and ChatGPT. Other clients show the same summary as text.

## Your data

The plugin works with data in your VSCO account, including personal information about your clients such as names, contact details, email, and payment records. That data is shared with the client you connect so it can answer your requests. See the [VSCO Privacy Policy](https://www.vsco.co/about/privacy-policy) and [Terms of Use](https://www.vsco.co/about/terms-of-use).

## Support

- [VSCO Help Center](https://support.vsco.co/en/)
- [Connecting VSCO Workspace to Claude](https://help.workspace.vsco.co/en/articles/18322338-connecting-vsco-workspace-to-claude)

## Layout

This repository is a single plugin with the plugin at the repository root.

| Path | Purpose |
| --- | --- |
| `.claude-plugin/plugin.json` | Claude plugin manifest |
| `.mcp.json` | Claude MCP server configuration |
| `plugin.json` | Agent Plugins manifest |
| `mcp.json` | Agent Plugins MCP server configuration |
| `skills/<name>/SKILL.md` | Skills, shared by both manifests. Split by workflow (for example leads, invoices, payments), not by tool. |

The `version` in `plugin.json` and `.claude-plugin/plugin.json` must match.

## License

VSCO Agent Plugin Limited Use License, see [LICENSE](LICENSE).
