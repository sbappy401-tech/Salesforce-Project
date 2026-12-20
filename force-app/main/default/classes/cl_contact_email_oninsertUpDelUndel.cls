public class cl_contact_email_oninsertUpDelUndel 
{
  Public static void onInsertEmail()
  {
     messaging.singleEmailmessage myEmail = New messaging.SingleEmailmessage();
    List<string> toadd = new List<string>{'sbappy401@gmail.com','biswajitsarkar401@gmail.com'};
        
    myEmail.setToAddresses(toadd);
    myEmail.setSubject('your record is altered');
    myEmail.setPlainTextBody('your recored is created successfully');
    
    List<messaging.Email> SE = new List<messaging.Email>{myEmail};
      messaging.SendEmail(SE);
  }
  Public static void onUpdateEmail()
  {
      messaging.singleEmailmessage myEmail = New messaging.SingleEmailmessage();
    List<string> toadd = new List<string>{'sbappy401@gmail.com','biswajitsarkar401@gmail.com'};
        
    myEmail.setToAddresses(toadd);
    myEmail.setSubject('your record is updated');
    myEmail.setPlainTextBody('your recored is updated successfully');
    
    List<messaging.Email> SE = new List<messaging.Email>{myEmail};
      messaging.SendEmail(SE);
  }
   Public static void onDeleteEmail()
   {
       messaging.singleEmailmessage myEmail = New messaging.SingleEmailmessage();
    List<string> toadd = new List<string>{'sbappy401@gmail.com','biswajitsarkar401@gmail.com'};
        
    myEmail.setToAddresses(toadd);
    myEmail.setSubject('your record is deleted');
    myEmail.setPlainTextBody('your recored is deleted successfully');
    
    List<messaging.Email> SE = new List<messaging.Email>{myEmail};
      messaging.SendEmail(SE);
   }
Public static void onUndeleteEmail()
{
    messaging.singleEmailmessage myEmail = New messaging.SingleEmailmessage();
    List<string> toadd = new List<string>{'sbappy401@gmail.com','biswajitsarkar401@gmail.com'};
        
    myEmail.setToAddresses(toadd);
    myEmail.setSubject('your record is Undelted');
    myEmail.setPlainTextBody('your recored is Undeleted successfully');
    
    List<messaging.Email> SE = new List<messaging.Email>{myEmail};
      messaging.SendEmail(SE);
    
}
    
}