public class triggerSingleEmailMessage 
{
 public static void onInsertEmail()
 {
     messaging.SingleEmailMessage MyEmail = New messaging.SingleEmailMessage();
    List<String> toadd  = New List<String>{'sbappy401@gmail.com','biswajitnitw@gmail.com'};
     
    MyEmail.setToAddresses(toadd);
    MyEmail.setSubject('your record is inserted');
    MyEmail.setPlainTextBody('your record is  inserted successfully');
    
    List<Messaging.Email> Se = New List<Messaging.Email>{MyEmail};
    messaging.SendEmail(Se);
 }
    
   public static void onUpdateEmail()
 {
     messaging.SingleEmailMessage MyEmail = New messaging.SingleEmailMessage();
    List<String> toadd  = New List<String>{'sbappy401@gmail.com','biswajitnitw@gmail.com'};
     
    MyEmail.setToAddresses(toadd);
    MyEmail.setSubject('your record is Updated');
    MyEmail.setPlainTextBody('your record is  Updated successfully');
    
    List<Messaging.Email> Se = New List<Messaging.Email>{MyEmail};
    messaging.SendEmail(Se);
 }
    
    public static void onDeleteEmail()
 {
     messaging.SingleEmailMessage MyEmail = New messaging.SingleEmailMessage();
    List<String> toadd  = New List<String>{'sbappy401@gmail.com','biswajitnitw@gmail.com'};
     
    MyEmail.setToAddresses(toadd);
    MyEmail.setSubject('your record is Deleted');
    MyEmail.setPlainTextBody('your record is  Deleted successfully');
    
    List<Messaging.Email> Se = New List<Messaging.Email>{MyEmail};
    messaging.SendEmail(Se);
 }
    
    public static void onUndeleteEmail()
 {
    messaging.SingleEmailMessage MyEmail = New messaging.SingleEmailMessage();
    List<String> toadd  = New List<String>{'sbappy401@gmail.com','biswajitnitw@gmail.com'};
     
    MyEmail.setToAddresses(toadd);
    MyEmail.setSubject('your record is restored');
    MyEmail.setPlainTextBody('your record is  undeleted from Recyclin bin successfully');
    
    List<Messaging.Email> Se = New List<Messaging.Email>{MyEmail};
    messaging.SendEmail(Se); 
 }
    
}