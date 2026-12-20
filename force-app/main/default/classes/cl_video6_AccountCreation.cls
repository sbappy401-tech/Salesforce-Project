public class cl_video6_AccountCreation {
    
    @AuraEnabled
    Public static string createAcc(string nm, string ph, string inds, string rat)
    {
        string Result;
         try
        {
           Account A = New Account();
           A.Name=nm;
           A.Phone=ph;
          A.Industry=inds;
          A.Rating=rat;
          Insert A;
          Result= 'Account created Successfully with id :'+A.Id;  
         }
        catch(exception e)
        {
            Result= 'Account creation with following error :'+e.getMessage();  
        }
        Return Result;
    }

}