public class Cl_EmailAlerts_Contacts 
{

    Public static void onInsertEmail()
    {
            messaging.SingleEmailMessage MyEmail = New messaging.SingleEmailMessage();
            List<String> toAdd = New List<String>{'biswajitnitw@gmail.com','biswajitsarkar401@gmail.com'};
                
            MyEmail.SetToAddresses(toAdd);
            MyEmail.SetSubject('your record got Created');
            MyEmail.SetPlainTextBody('Your record got  created successfullly');
        
            List<Messaging.Email> SE = New List<Messaging.Email>{MyEmail};
            Messaging.SendEmail(SE);   
    }
    Public static void onUpdateEmail()
    {
            messaging.SingleEmailMessage MyEmail = New messaging.SingleEmailMessage();
            List<String> toAdd = New List<String>{'biswajitnitw@gmail.com','biswajitsarkar401@gmail.com'};
                
            MyEmail.SetToAddresses(toAdd);
            MyEmail.SetSubject('your record got Updated');
            MyEmail.SetPlainTextBody('Your record got  Updated successfullly');
        
            List<Messaging.Email> SE = New List<Messaging.Email>{MyEmail};
            Messaging.SendEmail(SE);   
    }
    Public static void onDeleteEmail()
    {
            messaging.SingleEmailMessage MyEmail = New messaging.SingleEmailMessage();
            List<String> toAdd = New List<String>{'biswajitnitw@gmail.com','biswajitsarkar401@gmail.com'};
                
            MyEmail.SetToAddresses(toAdd);
            MyEmail.SetSubject('your record got Deleted');
            MyEmail.SetPlainTextBody('Your record got  Deleted successfullly');
        
            List<Messaging.Email> SE = New List<Messaging.Email>{MyEmail};
            Messaging.SendEmail(SE);   
    }
    Public static void onUndeleteEmail()
    {
            messaging.SingleEmailMessage MyEmail = New messaging.SingleEmailMessage();
            List<String> toAdd = New List<String>{'biswajitnitw@gmail.com','biswajitsarkar401@gmail.com'};
                
            MyEmail.SetToAddresses(toAdd);
            MyEmail.SetSubject('your record got Undeletd');
            MyEmail.SetPlainTextBody('Your record got Undeleted successfullly');
        
            List<Messaging.Email> SE = New List<Messaging.Email>{MyEmail};
            Messaging.SendEmail(SE);   
    }
}