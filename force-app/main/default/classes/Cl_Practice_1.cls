public class Cl_Practice_1 
{
    
   Public void SendMassEmail()
   {
       List<Contact> CONL = [Select Id from Contact Where Phone='1212'];
       List<Id> Conid = New List<Id>();
       for(Contact EC:CONL)
       {
         Conid.ADD(EC.Id);  
       }
       EmailTemplate ETID = [Select Id from EmailTemplate Where name='Welcome New Contact'];
      
       messaging.MassEmailMessage ME = New messaging.MassEmailMessage();
      ME.setTargetObjectIds(Conid);
      ME.setTemplateId(ETID.Id);
      ME.setSenderDisplayName('Apollo Hospital System Admin'); 
     
       List<Messaging.Email> Se = New List<Messaging.Email>{ME};
        messaging.sendEmail(Se);   
   }
 }