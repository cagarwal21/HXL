public with sharing class GetDemoLeadDashboard {
    public class Request {
        @InvocableVariable(label='Include recent leads')
        public Boolean includeRecentLeads;
    }

    public class Response {
        @InvocableVariable(label='Dashboard')
        public Dashboard dashboard;
    }

    public class Dashboard {
        @AuraEnabled public Metrics metrics;
        @AuraEnabled public List<LeadRow> recentLeads;
    }

    public class Metrics {
        @AuraEnabled public Integer totalLeads = 120;
        @AuraEnabled public Integer newLeadsThisWeek = 24;
        @AuraEnabled public Integer conversionRate = 20;
        @AuraEnabled public Integer qualifiedLeads = 36;
        @AuraEnabled public String avgResponseTime = '2h 15m';
        @AuraEnabled public String topSource = 'Webinar';
        @AuraEnabled public Integer targetLeads = 150;
        @AuraEnabled public Integer targetPct = 80;
    }

    public class LeadRow {
        @AuraEnabled public String name;
        @AuraEnabled public String company;
        @AuraEnabled public String source;
        @AuraEnabled public String status;
        @AuraEnabled public String dateLabel;

        public LeadRow(String name, String company, String source, String status, String dateLabel) {
            this.name = name;
            this.company = company;
            this.source = source;
            this.status = status;
            this.dateLabel = dateLabel;
        }
    }

    @InvocableMethod(label='Get Demo Lead Dashboard' description='Returns fictional lead dashboard data.')
    public static List<Response> getDashboard(List<Request> requests) {
        List<Response> responses = new List<Response>();
        for (Request request : requests) {
            Response response = new Response();
            response.dashboard = buildDashboard(request.includeRecentLeads == true);
            responses.add(response);
        }
        return responses;
    }

    private static Dashboard buildDashboard(Boolean includeRecentLeads) {
        Dashboard dashboard = new Dashboard();
        dashboard.metrics = new Metrics();
        dashboard.recentLeads = includeRecentLeads ? new List<LeadRow>{
            new LeadRow('Alex Rivera', 'Example Solar', 'Webinar', 'Qualified', '2026-12-18'),
            new LeadRow('Jules Patel', 'Example Robotics', 'Website', 'New', '2026-12-17'),
            new LeadRow('Morgan Lee', 'Example Logistics', 'Referral', 'Contacted', '2026-12-16')
        } : new List<LeadRow>();
        return dashboard;
    }
}