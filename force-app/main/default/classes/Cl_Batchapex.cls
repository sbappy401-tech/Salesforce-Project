public class Cl_Batchapex implements Database.Batchable<sObject>
{
    Public Database.Querylocator Start(Database.Batchablecontext BA)
    {
        String query = 'SELECT Id FROM Contact where Id Not In(Select ContactId from case )';
        return Database.getQueryLocator(query);
    }
    Public Void Execute(Database.BatchableContext BA, List<Contact>DA)
    {
     Delete DA;   
    }

    Public Void Finish(Database.BatchableContext BA)
    {
     
    }
}