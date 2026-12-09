# Georgia Perimeter College Campus IT CRM

[![Deploy to Salesforce](https://raw.githubusercontent.com/afawcett/githubsfdeploy/master/src/main/webapp/resources/img/deploy.png)](https://githubsfdeploy.herokuapp.com?owner=clvya-lang&repo=sf-crm-gpc-campus-it)

**Category:** Resume Portfolio (Georgia Perimeter College)  
**Salesforce API Version:** 68.0 (Winter '27)

## Overview
Higher-education campus IT help desk CRM tracking computer lab hardware, student/faculty support tickets, network escalations, and non-technical user training logs.

## Architecture & Included Components
- **Custom Objects & Fields:**
- **`Campus_Lab_Asset__c`** (Campus Lab Asset): 3 custom fields
- **`Campus_HelpDesk_Ticket__c`** (Campus HelpDesk Ticket): 4 custom fields
- **Lightning App & Tabs:** Custom Lightning App (`Georgia Perimeter College Campus IT CRM`) with dedicated tabs and a Lightning Record Page (`FlexiPage`)
- **Apex Automation & Tests:** `CampusHelpDeskTicketTrigger`, `CampusHelpDeskTicketTriggerHandler`, and `CampusHelpDeskTicketTriggerTest` (Ensures Requester Role is populated on all Campus HelpDesk Tickets.)
- **Record-Triggered Flow:** Automated after-save Flow on `Campus_HelpDesk_Ticket__c` (Routes escalated Campus HelpDesk Tickets to Tier-2 campus network engineers.)
- **Synthetic Sample Data:** Relational JSON data tree in `data/sample-data-plan.json`

## Data Model (Entity-Relationship Diagram)
```mermaid
erDiagram
    Campus_Lab_Asset {
        string Name
        text Building_Room
        picklist Device_Role
        checkbox Warranty_Active
    }
    Campus_HelpDesk_Ticket {
        string Name
        lookup Campus_Lab_Asset
        picklist Requester_Role
        picklist Resolution_Status
        checkbox User_Trained
    }
    Campus_Lab_Asset ||--o{ Campus_HelpDesk_Ticket : "Campus Lab Asset"
```

## Quick Deploy, Seed & Test in a Scratch Org
```bash
git clone https://github.com/clvya-lang/sf-crm-gpc-campus-it.git
cd sf-crm-gpc-campus-it
sf org create scratch -f config/project-scratch-def.json -a sf-crm-gpc-campus-it -d 14
sf project deploy start -o sf-crm-gpc-campus-it
sf org assign permset -n sf_crm_gpc_campus_it_Admin -o sf-crm-gpc-campus-it
sf data import tree -p data/sample-data-plan.json -o sf-crm-gpc-campus-it
sf apex run test -n CampusHelpDeskTicketTriggerTest -r human -o sf-crm-gpc-campus-it
sf org open -o sf-crm-gpc-campus-it
```
