trigger Trigger_emailAlert_Contact on Contact (After insert, After Update, After Delete, After Undelete) 
{
    If(Trigger.IsInsert == true)
    {
        Cl_EmailAlerts_Contacts.onInsertEmail();
    }
    If(Trigger.IsUpdate== true)
    {
        Cl_EmailAlerts_Contacts.onUpdateEmail();
    }
    If(Trigger.IsDelete== true)
    {
        Cl_EmailAlerts_Contacts.onDeleteEmail();
    }
    If(Trigger.IsUndelete== true)
    {
        Cl_EmailAlerts_Contacts.onUndeleteEmail();
    }
    
}