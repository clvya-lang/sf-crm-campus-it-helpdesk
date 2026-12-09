/**
 * @description Domain trigger for Campus_HelpDesk_Ticket__c (Georgia Perimeter College Campus IT CRM)
 * Rule: Ensures Requester Role is populated on all Campus HelpDesk Tickets.
 */
trigger CampusHelpDeskTicketTrigger on Campus_HelpDesk_Ticket__c (before insert, before update) {
    if (Trigger.isBefore && (Trigger.isInsert || Trigger.isUpdate)) {
        CampusHelpDeskTicketTriggerHandler.validateRecords(Trigger.new);
    }
}
