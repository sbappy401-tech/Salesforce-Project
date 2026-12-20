public class Cl_vidoe12_SearchAccDisplayConOpp 
{
    @AuraEnabled
    Public static string Search(String accname, String accIndst)
    {
     String accId;
     List<Account> accs = [Select Id from Account Where Name= :accname and Industry =:accIndst];
      
        If(accs.size()==0)
      {
          accId='No Data';
       
      }
      else
      {
       accId= accs[0].Id;   
      }
      return accId;
    }
    
    @AuraEnabled
    Public static List<Contact> getcontact(String accId)
    {
      List<Contact> con =[Select Name,Phone,Email from Contact Where AccountId =:accId];
        return con;
    }
    @AuraEnabled
    Public static List<Opportunity> getopp(String accId)
    {
      List<Opportunity> opp =[Select Name,StageName,Amount from Opportunity Where AccountId =:accId];
        return opp;
    }

}