@IsTest
private class CampusHelpDeskTicketTriggerTest {
    @IsTest
    static void testValidInsert() {
        Campus_HelpDesk_Ticket__c rec = new Campus_HelpDesk_Ticket__c(Name = 'Test CampusHelpDeskTicket Record');
        Test.startTest();
        insert rec;
        Test.stopTest();

        Campus_HelpDesk_Ticket__c inserted = [SELECT Id, Name FROM Campus_HelpDesk_Ticket__c WHERE Id = :rec.Id];
        System.assertEquals('Test CampusHelpDeskTicket Record', inserted.Name, 'Record should insert cleanly.');
    }
}
