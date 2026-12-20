global class DeleteAccountsBatch implements Database.Batchable<SObject> {

    global Database.QueryLocator start(Database.BatchableContext bc) {
        // Query only the records you want to delete
        // Example: only accounts created today
        return Database.getQueryLocator([
            SELECT Id 
            FROM Account
            WHERE CreatedDate>=2025-09-09T00:00:00Z 
        ]);
    }

    global void execute(Database.BatchableContext bc, List<SObject> scope) {
        List<Account> accList = (List<Account>) scope;  // cast from SObject to Account
        delete accList; // bulk delete all accounts in this batch
    }

    global void finish(Database.BatchableContext bc) {
        System.debug('All selected Accounts deleted successfully!');
    }
}