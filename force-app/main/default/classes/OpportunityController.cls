public class OpportunityController {
    
    Public static void UpdateProfile(List<Id> OppIds)
    {
         List<Opportunity> Opps =[Select Id,Amount,Profile__c From Opportunity Where Id IN: OppIds];
        for(Opportunity Opp : Opps)
        {
           if(Opp.Amount == null)
            {
                Opp.Profile__c='';
            }
            else if(Opp.Amount<10000)
            {
                Opp.Profile__c='Low';
            }
            else if(Opp.Amount>50000)
            {
                Opp.Profile__c='High';
            }
            else
            {
                Opp.Profile__c='Medium';
            }
            Update Opp;
        }
    }

}