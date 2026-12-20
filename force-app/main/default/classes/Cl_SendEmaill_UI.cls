public class Cl_SendEmaill_UI 
{
    Public string toadd {get;set;}
    Public string tocc {get;set;}
    Public string subject {get;set;}
    Public string body {get;set;}
    Public void sendSEmail()
    {
        messaging.SingleEmailMessage MyEmail= new messaging.SingleEmailMessage();
        
        List<string> ta = New List<string>{toadd};
         List<string> ca = New List<string>{tocc};
        
        MyEmail.SetToAddresses(ta);
        MyEmail.SetCcAddresses(ca);
        MyEmail.SetSubject(subject);
        MyEmail.SetPlainTextBody(body);
        
        List<messaging.Email> Se = New List<messaging.Email>{MyEmail};
         Messaging.SendEmail(Se);
        
   }
}