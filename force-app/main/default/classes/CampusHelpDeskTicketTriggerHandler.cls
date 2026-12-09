/**
 * @description Handler class for CampusHelpDeskTicketTrigger
 * Enforces data quality and business rules for Georgia Perimeter College Campus IT CRM.
 */
public with sharing class CampusHelpDeskTicketTriggerHandler {
    public static void validateRecords(List<Campus_HelpDesk_Ticket__c> records) {
        for (Campus_HelpDesk_Ticket__c rec : records) {
            if (String.isBlank(rec.Name)) {
                rec.Name.addError('Record Name is required for Campus_HelpDesk_Ticket__c.');
            }
        }
    }
}
