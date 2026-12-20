trigger Trig_2026_Usage_OnContact on Contact (After UnDelete) 
{
   List<Contact> TN= Trigger.New;
   Map<Id,Contact> TNM= Trigger.NewMap;
    
    List<Contact> TO = Trigger.Old;
    Map<Id,Contact> TOM = Trigger.OLdMap;
    
    System.debug('Trigger.New' +TN);
    System.debug('Trigger.NewMap' +TNM);
    System.debug('Trigger.Old' +TO);
    System.debug('Trigger.OldMap' +TOM);
    
}