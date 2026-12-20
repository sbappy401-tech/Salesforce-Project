trigger tr_contact_email_oninsert on Contact (After insert,After Update, after delete, after undelete) 
{
    If (trigger.IsInsert == true)
    {
        cl_contact_email_oninsertUpDelUndel.onInsertEmail();
    }
    else if(trigger.IsUpdate == true)
    {
         cl_contact_email_oninsertUpDelUndel.onUpdateEmail();
    }
    else if(trigger.IsDelete)
    {
         cl_contact_email_oninsertUpDelUndel.onDeleteEmail();
    }
    else if(trigger.IsUndelete)
    {
         cl_contact_email_oninsertUpDelUndel.onUndeleteEmail();
    }
    else
    {
        
    }
}