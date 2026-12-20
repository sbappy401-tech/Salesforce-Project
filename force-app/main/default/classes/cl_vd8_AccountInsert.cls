public class cl_vd8_AccountInsert 
{
    @AuraEnabled
   public static string creatacc()
   {
       
       Account A = New Account();
       A.Name ='Rupon tech pvt ltd';
       A.Phone='89898398';
       A.Industry='banking';
       A.Rating='Hot';
       Insert A;
       Return 'Hi';    
   }
}