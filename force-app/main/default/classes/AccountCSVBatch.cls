global class AccountCSVBatch implements Database.Batchable<String> {

    global Iterable<String> start(Database.BatchableContext bc) {
        // Get CSV file from static resource
        Blob csvBlob = [SELECT Body FROM StaticResource WHERE Name = 'Account2CSV'].Body;
        String csvBody = csvBlob.toString(); // directly convert Blob to String
        
        List<String> rows = csvBody.split('\n');
        rows.remove(0); // remove header
        return rows;
    }
    
    global void execute(Database.BatchableContext bc, List<String> scope) {
        List<Account> accList = new List<Account>();
        for (String row : scope) {
            if (String.isNotBlank(row)) {
                List<String> cols = row.split(',');
                accList.add(new Account(
                    Name = cols[0],
                    Phone = cols[1],
                    Website = cols[2]
                ));
            }
        }
        insert accList;
    }
    
    global void finish(Database.BatchableContext bc) {
        System.debug('Batch Finished!');
    }
}