public class MaintenanceRequestTriggerHandler {

    public static void assignVendor(List<Maintenance_Request__c> maintenanceRequests) {

        List<Vendor__c> vendors = [SELECT Id, Name FROM Vendor__c  ORDER BY Name];

        if (vendors.isEmpty()) {
            return;
        }

        Map<Id, Integer> vendorWorkload = new Map<Id, Integer>();

        for (Vendor__c vendor : vendors) {
            vendorWorkload.put(vendor.Id, 0);
        }

        for (AggregateResult ar : [ SELECT Vendor__c vendorId, COUNT(Id) totalRequests  FROM Maintenance_Request__c WHERE Vendor__c != NULL
         AND Status__c IN ('Open', 'In Progress')GROUP BY Vendor__c]) 
         {

            vendorWorkload.put((Id) ar.get('vendorId'),(Integer) ar.get('totalRequests')
            );
        }

        Id selectedVendorId = vendors[0].Id;
        Integer minimumWorkload = vendorWorkload.get(selectedVendorId);

        for (Vendor__c vendor : vendors) {

            Integer workload = vendorWorkload.get(vendor.Id);

            if (workload < minimumWorkload) {

                minimumWorkload = workload;
                selectedVendorId = vendor.Id;

            }
        }

        for (Maintenance_Request__c request : maintenanceRequests) {

            if (request.Vendor__c == null) {
                request.Vendor__c = selectedVendorId;
            }

        }
    }
}