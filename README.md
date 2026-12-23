# HXL

A Salesforce Agentforce Employee Agent demo that displays fictional lead metrics and recent leads in a Headless Experience Layer (HXL) widget.

Ask **Lead Dashboard Demo**: “Show me the lead generation dashboard.”

## Source layout

- `force-app/main/default/classes/GetDemoLeadDashboard.cls` returns the demo data.
- `force-app/main/default/lightningTypes/leadDashboardOutput/` matches the Apex output type and binds it to the widget.
- `force-app/main/default/uiWidgets/leadDashboard/` defines the widget layout and its input schema.
- `force-app/main/default/aiAuthoringBundles/Lead_Dashboard_Demo/` defines the agent and action.
