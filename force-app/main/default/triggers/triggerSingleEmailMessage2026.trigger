trigger triggerSingleEmailMessage2026 on Account (after insert, after update, after delete, after undelete) 
{
  if(trigger.IsInsert ==  true)
  {
      triggerSingleEmailMessage.onInsertEmail();
  }
  else if(trigger.IsUpdate ==  true)
  {
      triggerSingleEmailMessage.onUpdateEmail();
  }
     else if(trigger.IsDelete)
  {
      triggerSingleEmailMessage.onDeleteEmail();
  }
     else if(trigger.IsUnDelete)
  {
      triggerSingleEmailMessage.onUndeleteEmail();
  }
  else
    {
        
    }

}