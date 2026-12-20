public class CL_BatchApex2 implements Database.Batchable<sObject> 
{
        Public List<Contact> Start(Database.BatchableContext Cta)
        {
            List<Contact> C = [Select FirstName,LastName from Contact];
            Return C; 
        }
        Public void Execute(Database.BatchableContext Cta, List<Contact> Con)
        {
            List<Account> AC = New List<Account>();
            for(Contact EC:Con){
                
                Account A = New Account();
                A.Name = EC.FirstName+''+EC.LastName;
                AC.add(A);
                }
            Insert AC;
        }
      Public void Finish(Database.BatchableContext Cta)
      {
         AsyncApexJob AJ = [Select TotalJobItems,Status,NumberOfErrors,JobItemsProcessed From AsyncApexJob where Id= :Cta.getJobid()];
          string tadd = 'sbappy401@gmail.com';
         string tcc='biswajitsarkar401@gmail.com';
         string sub ='your Batch apex'+AJ.Status;
         string bod = 'your batch apex is completed with no of errors'+AJ.NumberOfErrors+ 'with total job'+AJ.TotalJobItems;
          
          Cl_SendEmaill_UI ECC = New Cl_SendEmaill_UI();
            ECC.toadd = tadd;
           ECC.tocc= tcc;
           ECC.subject= sub;
           ECC.body=bod;
           ECC.sendSEmail();
          
      }
    }