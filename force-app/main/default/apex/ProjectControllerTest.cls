@isTest
private class ProjectControllerTest {
    @isTest
    static void testGetProjects() {
        // Setup: Create test data
        List<Project__c> projects = new List<Project__c>();
        for (Integer i = 0; i < 5; i++) {
            projects.add(new Project__c(
                Name = 'Test Project ' + i,
                Status__c = 'Not Started',
                Start_Date__c = Date.today().addDays(i)
            ));
        }
        insert projects;

        // Test: Call the method
        Test.startTest();
        List<Project__c> result = ProjectController.getProjects();
        Test.stopTest();

        // Verify: Check the results
        System.assertEquals(5, result.size(), 'Should return 5 projects.');
        System.assertEquals('Test Project 4', result[0].Name, 'Projects should be ordered by date descending.');
    }
}