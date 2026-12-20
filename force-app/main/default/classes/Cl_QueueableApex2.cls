public class Cl_QueueableApex2 Implements Queueable
{
  Public void Execute(QueueableContext QA)
  {
      //BatchApex
      CL_BatchApex2 Ba = New CL_BatchApex2();
      Database.executeBatch(Ba);
      
      //Scheduled Apex
      scheduledApex SA = New scheduledApex();
      String CronExp = '00 00 23 30 08 ? 2031';
      System.Schedule('TestEmail',CronExp,SA);
      
    // future Apex
    FutureApex Fa = New FutureApex();
      Fa.MainRun();
      
    //Queueable Apex
     Cl_QueueableApex Qaa = New Cl_QueueableApex();
      System.enqueueJob(Qaa);
    
  }
}