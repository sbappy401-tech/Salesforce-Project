public class cl_vd7_AccountDisplay 
{
    @AuraEnabled
   Public static Account getaccount()
   {
       Account acc = [Select Id,Name,Phone,Industry,Rating from Account Limit 1];
       Return acc;
   }
}