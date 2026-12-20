public class Cl_SingleEmailMessage {
    
    Public void SendEmail()
    {
        // Initialize the single Email Namespace
       messaging.SingleEmailMessage MyEmail = New messaging.SingleEmailMessage();
        
        // create to,cc data
        
        //List<String> toadd = New List<String>{'biswajitsarkar401@gmail.com','sbappy401@gmail.com'};
        List<contact> Lcon = [Select FirstName,LastName,Phone,Email from Contact where Phone='1212' and Email != Null];
        
        For(Contact EC:Lcon)
        {
            
           List<string> toadd = New List<string>{EC.Email};                       
         MyEmail.SetToAddresses(toadd);
         MyEmail.SetSubject('Good morning' +EC.FirstName);
         MyEmail.SetPlainTextBody('Hi,'+EC.FirstName+ EC.LastName+ 'this a email from Apex code,Hope you like it and your registered phone' +EC.Phone+ 'Regards, Biswajit');
        
        // SendEmail
        List<Messaging.Email> SE = New List<Messaging.Email> {MyEmail};
         Messaging.SendEmail(SE);   
        }
         
        // compose the Email
           
       // MyEmail.SetToAddresses(toadd);
        MyEmail.SetSubject('Good morning');
        MyEmail.SetPlainTextBody('Hi Guys, this a email from Apex code,Hope you like it - Regards, Biswajit');
        
        // SendEmail
        List<Messaging.Email> SE = New List<Messaging.Email> {MyEmail};
         Messaging.SendEmail(SE);   
        
                
                 
    }

}