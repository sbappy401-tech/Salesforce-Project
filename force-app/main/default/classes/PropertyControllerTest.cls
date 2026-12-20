@isTest
private class PropertyControllerTest {

    @isTest
    static void testCreateProperty(){

        List<String> fileNames = new List<String>{'house.jpg'};

        List<String> files = new List<String>{EncodingUtil.base64Encode(Blob.valueOf('Dummy Image'))};

        Test.startTest();

        Id propertyId = PropertyController.createProperty( 'Green Villa', 'Road No 10', 'Hyderabad', 'Telangana',  '500081', 'India', 'Residential',
         'Furnished',  'Available', 25000, 'Beautiful House', fileNames, files );

        Test.stopTest();

        System.assertNotEquals(null, propertyId);

        List<Property__c> properties = [SELECT Id  FROM Property__c WHERE Id=:propertyId ];

        System.assertEquals(1, properties.size());

        List<ContentDocumentLink> links = [ SELECT Id FROM ContentDocumentLink  WHERE LinkedEntityId=:propertyId];

        System.assertEquals(1, links.size());
    }
 
@isTest
static void testGetProperties() {

    List<Property__c> properties = new List<Property__c>();

    for(Integer i = 1; i <= 30; i++) {

        properties.add(new Property__c(
            Property_Name__c = 'Property ' + i,
            Address__c = 'Address ' + i,
            City__c = 'Hyderabad',
            State__c = 'Telangana',
            Postal_Code__c = '500081',
            Country__c = 'India',
            Property_Type__c = 'Residential',
            Furnishing_Status__c = 'Furnished',
            Property_Status__c = 'Available',
            Rent__c = 10000 + i,
            Description__c = 'Test Property'
        ));
    }

    insert properties;

    Test.startTest();

    PropertyController.PropertyResponse response =
        PropertyController.getProperties(
            1,          
            25,         
            null,     
            null,       
            null        
        );

    Test.stopTest();

    System.assertEquals(25, response.properties.size());
    System.assertEquals(30, response.totalRecords);
    System.assertEquals(25, response.pageSize);
    System.assertEquals(1, response.pageNumber);
}


@isTest
static void testGetPropertiesWithFilters() {

    Property__c p1 = new Property__c(
        Property_Name__c='House 1',
        Address__c='Address 1',
        City__c='Hyderabad',
        State__c='Telangana',
        Postal_Code__c='500081',
        Country__c='India',
        Property_Type__c='Residential',
        Furnishing_Status__c='Furnished',
        Property_Status__c='Available',
        Rent__c=20000,
        Description__c='Test'
    );

    Property__c p2 = new Property__c(
        Property_Name__c='House 2',
        Address__c='Address 2',
        City__c='Hyderabad',
        State__c='Telangana',
        Postal_Code__c='500081',
        Country__c='India',
        Property_Type__c='Residential',
        Furnishing_Status__c='Unfurnished',
        Property_Status__c='Occupied',
        Rent__c=60000,
        Description__c='Test'
    );

    insert new List<Property__c>{p1, p2};

    Test.startTest();

    PropertyController.PropertyResponse response =
        PropertyController.getProperties(
            1,
            25,
            30000,
            'Available',
            'Furnished'
        );

    Test.stopTest();

    System.assertEquals(1, response.properties.size());
    System.assertEquals('House 1', response.properties[0].Property_Name__c);
}

 }