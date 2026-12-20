public class Cl_video7_CreateAccountPrimitive 
{

    @AuraEnabled
    Public static string CreateAccount(string nm,string ph, string ind, string rat)
    {
        string Result;
        try
        {
            Account A = new Account();
            A.Name= nm;
            A.Phone=ph;
            A.Industry= ind;
            A.Rating=rat;
            Insert A;
            Result ='Account got inserted successfully with id' +A.Id;
            
            
        }
        catch(exception e)
        {
            Result ='Account got inserted failed with following error' +e.getMessage(); 
        }
        return Result;
        
        }
}