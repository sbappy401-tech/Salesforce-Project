public class scheduledApex implements schedulable 
{
 public void Execute(schedulableContext SA)
 {
     String toad ='sbappy401@gmail.com';
     String toc ='bappysarkar403@gmail.com';
     string subjct='Many Many happy returs of the day';
     string bod = 'May this birthday fullfill all your wishes and happy a joyful life ahead';
     
     Cl_SendEmaill_UI E = New Cl_SendEmaill_UI();
     E.toadd = toad;
     E.tocc =toc;
     E.subject = subjct;
     E.body = bod;
     E.sendSEmail();
     
     
 }
}