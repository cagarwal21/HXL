# Lead Dashboard Demo

## Purpose and scope

An Agentforce Employee Agent in `c360dev` shows the attached Lead Generation Dashboard in a Lightning Experience conversation. The demo uses fictional lead metrics and recent leads so the renderer can be verified with predictable data.

## Conversation

- Welcome message — “Ask me to show the lead generation dashboard.”
- The dashboard subagent handles dashboard requests by calling Get Demo Lead Dashboard and displaying the returned dashboard. For unrelated requests, it offers the dashboard as an example of what it can do.
- If the action fails, the agent says it couldn't load the demo dashboard.
- The agent needs no conversation state beyond the current request.

## Configuration and action

- Agent type — `AgentforceEmployeeAgent`. Default agent user is inapplicable.
- Get Demo Lead Dashboard is a read-only Apex invocable action with an include-recent-leads flag set automatically by the agent. The workspace has no Salesforce DX project or backing implementation, so the action needs to be created.
- Return one structured result with `metrics` and `recentLeads` that match the attached widget's bindings.
- Package the attachment's widget composition as a `UiWidgetBundle` and define its attribute schema. Connect it to the action output through an Apex-based Custom Lightning Type and a root-level HXL `renderer.json`. Mark the output displayable in Agent Script.
- The CLI default org is `c360dev`. A metadata discovery call returned `fetch failed`, so org connectivity, permissions, and HXL availability are unverified.

## Acceptance

- “Show me the lead generation dashboard” invokes the action and renders the widget in Lightning Experience with populated metrics and recent lead rows.
- The displayed values match the fixture. The conversation displays a dashboard and a brief caption instead of printing the widget JSON.
- Slack delivery is outside this demo. The same data can feed a separate Block Kit message for a scheduled or threshold-triggered Slack alert.
