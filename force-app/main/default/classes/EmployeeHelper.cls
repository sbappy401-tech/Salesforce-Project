public with sharing class EmployeeHelper {
    @AuraEnabled(cacheable=true)
    public static String getEmployeeFullName(String employeeNumber) {
        if (String.isBlank(employeeNumber)) {
            return null;
        }

        List<Employee__c> empList = [
            SELECT Id, Name, Full_Name__c
            FROM Employee__c
            WHERE Name = :employeeNumber
            LIMIT 1
        ];

        if (!empList.isEmpty()) {
            return empList[0].Full_Name__c;
        } else {
            return null; // No employee found
        }
    }
}