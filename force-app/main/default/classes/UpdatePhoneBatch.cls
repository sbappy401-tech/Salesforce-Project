global class UpdatePhoneBatch implements Database.Batchable<SObject> {

    global Database.QueryLocator start(Database.BatchableContext bc) {
        // Query the records you want to update
        return Database.getQueryLocator([
            SELECT Id 
            FROM Account
            WHERE CreatedDate>=2025-09-09T00:00:00Z   // filter to just today's records
        ]);
    }

    global void execute(Database.BatchableContext bc, List<SObject> scope) {
        List<Account> accList = (List<Account>) scope;  // cast from SObject to Account
        for (Account acc : accList) {
            acc.Phone = '9999'; // set phone to 9999
        }
        update accList; // bulk update
    }

    global void finish(Database.BatchableContext bc) {
        System.debug('All selected Accounts updated with Phone = 9999');
    }
}