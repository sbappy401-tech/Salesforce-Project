@isTest
public class MaintenanceRequestTriggerTest {

    @isTest
    static void testVendorAssignment() {

        
        Vendor__c vendorA = new Vendor__c(Name = 'Vendor A');
        Vendor__c vendorB = new Vendor__c(Name = 'Vendor B');
        Vendor__c vendorC = new Vendor__c(Name = 'Vendor C');

        insert new List<Vendor__c>{vendorA, vendorB, vendorC};

        Property__c property = new Property__c(
            Property_Name__c = 'Green Valley',
            Address__c = '123 Main Street',
            City__c = 'Hyderabad',
            State__c = 'Telangana',
            Postal_Code__c = '500001',
            Country__c = 'India',
            Property_Type__c = 'Residential',
            Property_Status__c = 'Available',
            Rent__c = 25000,
            Description__c = 'Test Property'
        );

        insert property;

        List<Maintenance_Request__c> existingRequests = new List<Maintenance_Request__c>();

        for(Integer i = 0; i < 3; i++) {
            existingRequests.add(new Maintenance_Request__c(
                Property__c = property.Id,
                Vendor__c = vendorA.Id,
                Status__c = 'Open'
            ));
        }

        existingRequests.add(new Maintenance_Request__c(
            Property__c = property.Id,
            Vendor__c = vendorB.Id,
            Status__c = 'Open'
        ));

        insert existingRequests;

        Test.startTest();

        Maintenance_Request__c newRequest = new Maintenance_Request__c(
            Property__c = property.Id,
            Status__c = 'Open'
        );

        insert newRequest;

        Test.stopTest();

        newRequest = [ SELECT Vendor__c FROM Maintenance_Request__c WHERE Id = :newRequest.Id ];

        System.assertEquals( vendorC.Id,  newRequest.Vendor__c, 'Vendor with the least workload should be assigned.');
    }
}