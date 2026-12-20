public class Cl_QueueableApex Implements Queueable
{
  Public Void Execute(QueueableContext QA)
  {
      List<Contact> Acc = [SELECT Id FROM Contact WHERE Id NOT IN (SELECT ContactId FROM Case)];
      Delete Acc;
  }
}