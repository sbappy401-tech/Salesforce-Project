public with sharing class PropertyController {

    @AuraEnabled
    public static Id createProperty(
        String propertyName,
        String address,
        String city,
        String state,
        String postalCode,
        String country,
        String propertyType,
        String furnishingStatus,
        String propertyStatus,
        Decimal rent,
        String description,
        List<String> fileNames,
        List<String> base64Data
    ) {

        if(fileNames == null || fileNames.isEmpty()){
            throw new AuraHandledException('Please upload at least one property image.');
        }

        if(base64Data == null || base64Data.isEmpty()){
            throw new AuraHandledException('Please upload at least one property image.');
        }

        Savepoint sp = Database.setSavepoint();

        try{

            Property__c property = new Property__c();

            property.Property_Name__c = propertyName;
            property.Address__c = address;
            property.City__c = city;
            property.State__c = state;
            property.Postal_Code__c = postalCode;
            property.Country__c = country;
            property.Property_Type__c = propertyType;
            property.Furnishing_Status__c = furnishingStatus;
            property.Property_Status__c = propertyStatus;
            property.Rent__c = rent;
            property.Description__c = description;

            insert property;

            List<ContentVersion> versions = new List<ContentVersion>();

            for(Integer i=0;i<fileNames.size();i++){

                ContentVersion cv = new ContentVersion();

                cv.Title = fileNames[i];
                cv.PathOnClient = fileNames[i];
                cv.VersionData = EncodingUtil.base64Decode(base64Data[i]);

                versions.add(cv);
            }

            insert versions;

            versions = [SELECT Id, ContentDocumentId FROM ContentVersion WHERE Id IN :versions];

            List<ContentDocumentLink> links = new List<ContentDocumentLink>();

            for(ContentVersion cv : versions){

                ContentDocumentLink cdl = new ContentDocumentLink();

                cdl.LinkedEntityId = property.Id;
                cdl.ContentDocumentId = cv.ContentDocumentId;
                cdl.ShareType = 'V';
                cdl.Visibility = 'AllUsers';

                links.add(cdl);
            }

            insert links;

            return property.Id;

        }
        catch(Exception ex){

            Database.rollback(sp);

            throw new AuraHandledException(ex.getMessage());
        }
    }


	public class PropertyResponse {

    @AuraEnabled
    public List<Property__c> properties;

    @AuraEnabled
    public Integer totalRecords;

    @AuraEnabled
    public Integer pageSize;

    @AuraEnabled
    public Integer pageNumber;

    public PropertyResponse() {
        properties = new List<Property__c>();
    }
}



@AuraEnabled(cacheable=true)
public static PropertyResponse getProperties(
    Integer pageNumber,
    Integer pageSize,
    Decimal maxPrice,
    String propertyStatus,
    String furnishingStatus
) {

    if(pageNumber == null || pageNumber < 1){
        pageNumber = 1;
    }

    if(pageSize == null || pageSize <= 0){
        pageSize = 25;
    }

    Integer offsetValue = (pageNumber - 1) * pageSize;

    List<String> conditions = new List<String>();

    if(maxPrice != null){
        conditions.add('Rent__c <= ' + maxPrice);
    }

    if(String.isNotBlank(propertyStatus)){
    conditions.add('Property_Status__c = \'' + String.escapeSingleQuotes(propertyStatus) + '\'');
    }

    if(String.isNotBlank(furnishingStatus)){
     conditions.add('Furnishing_Status__c = \'' + String.escapeSingleQuotes(furnishingStatus) + '\'');
    }

    String whereClause = '';

    if(!conditions.isEmpty()){
        whereClause = ' WHERE ' + String.join(conditions,' AND ');
    }

    String countQuery =
        'SELECT COUNT() FROM Property__c' + whereClause;

    Integer totalRecords = Database.countQuery(countQuery);

    String query ='SELECT ' +  'Id,' + 'Name,' +  'Property_Name__c,' + 'Address__c,' + 'City__c,' + 'State__c,' +  'Country__c,' + 'Rent__c,' +
     'Property_Type__c,' + 'Property_Status__c,' + 'Furnishing_Status__c ' +  'FROM Property__c ' + whereClause + ' ORDER BY CreatedDate DESC ' +
     ' LIMIT ' + pageSize +' OFFSET ' + offsetValue;

    List<Property__c> properties = Database.query(query);
     PropertyResponse response = new PropertyResponse();

    response.properties = properties;
    response.totalRecords = totalRecords;
    response.pageSize = pageSize;
    response.pageNumber = pageNumber;

    return response;
}

    


}