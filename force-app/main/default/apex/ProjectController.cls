public with sharing class ProjectController {
    @AuraEnabled(cacheable=true)
    public static List<Project__c> getProjects() {
        try {
            return [
                SELECT Id, Name, Start_Date__c, End_Date__c, Status__c
                FROM Project__c
                ORDER BY Start_Date__c DESC
                LIMIT 10
            ];
        } catch (Exception e) {
            throw new AuraHandledException('Error fetching projects: ' + e.getMessage());
        }
    }
}