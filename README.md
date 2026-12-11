# VSCO plugin

Connects Claude, ChatGPT, and other agent-plugin compatible clients to your VSCO account (initially VSCO Workspace). Requires a VSCO One subscription. You sign in with your VSCO account the first time the client connects.

Install from the [Claude directory](https://claude.ai/customize/plugins/id/923764f4-707c-4411-b3fc-bd929dd2db40%40anthropic-plugin-directory?via=directory) or the [ChatGPT plugin listing](https://chatgpt.com/plugins/plugin_asdk_app_6b04944bedd081918a865252dbf6db39). For manual downloads, see [GitHub Releases](https://github.com/vsco/agent-plugin/releases).

## What it can do

- **Read:** show a daily dashboard of tasks, bookings, invoices, and unread client email, look up jobs, leads, contacts, calendar events, invoices, payments, and other Workspace records, turn a completed job's emails, tasks, and events into a shareable client journey report, and find client praise in your email for a private testimonial page.
- **Create and update:** when you ask, add or change records, such as adding a contact or moving a lead to a new stage.
- **Delete:** when you ask, permanently delete records. You are asked to confirm first, and nothing is deleted if you decline.

What it can see and change is limited to what your VSCO account has permission to access. Depending on its settings, your client may also ask for approval before any change is made.

The interactive dashboard appears in clients that support it, such as Claude and ChatGPT. Other clients show the same summary as text.

## Your data

The plugin works with data in your VSCO account, including personal information about your clients such as names, contact details, email, and payment records. That data is shared with the client you connect so it can answer your requests. See the [VSCO Privacy Policy](https://www.vsco.co/about/privacy-policy) and [Terms of Use](https://www.vsco.co/about/terms-of-use).

## Support

- [VSCO Help Center](https://support.vsco.co/en/)
- [Connecting VSCO Workspace to Claude](https://help.workspace.vsco.co/en/articles/18322338-connecting-vsco-workspace-to-claude)

## License

VSCO Agent Plugin Limited Use License, see [LICENSE](LICENSE).

## Layout

The repository root is the Agent Plugins package. The Claude plugin lives in `claude/` because the Claude directory refuses plugins that ship `mcp.json`, which Agent Plugins requires at its root. Submit `claude/` to the Claude directory.

ChatGPT takes the root package as a zip uploaded in the OpenAI developer portal, with its files inside one `vsco-chatgpt-<version>/` folder. Run `.github/build-chatgpt.sh` to write it to `dist/`, or download the `vsco-chatgpt-<version>.zip` artifact from the latest ChatGPT plugin zip run on `main` and upload it as is. Its listing text, review test cases, and release notes live under `extensions.com.openai` in `plugin.json`.

| Path | Purpose |
| --- | --- |
| `plugin.json` | Agent Plugins manifest |
| `.agents/plugins/marketplace.json` | Marketplace catalog for ChatGPT workspace imports and Codex, pointing at the repository root |
| `.github/build-chatgpt.sh` | Builds the ChatGPT zip from committed root files: `plugin.json`, `mcp.json`, `icon.png`, `LICENSE`, and `skills/` |
| `mcp.json` | Agent Plugins MCP server configuration |
| `skills/<name>/SKILL.md` | Skills. Split by workflow (for example leads, invoices, payments), not by tool. |
| `claude/.claude-plugin/plugin.json` | Claude plugin manifest |
| `claude/.mcp.json` | Claude MCP server configuration |
| `claude/README.md` | Claude-only README. Keep it in step with this README by hand. |
| `claude/skills/`, `claude/.claude-plugin/icon.png`, `claude/LICENSE` | Copies for the Claude plugin. Edit the root files, then run `.github/sync-claude.sh`. |

The `version` in `plugin.json` and `claude/.claude-plugin/plugin.json` must match. CI fails if the copies drift or the versions differ.

To publish the ZIPs on GitHub Releases, push a `v<version>` tag for the matching manifests (for example, `v0.5.4`). The release workflow attaches separate Claude and ChatGPT ZIPs. Directory submissions are separate.
