({
    searchme : function(component, event, helper) {
        // get the component attribute
        var compaccname = component.get("v.accname");
        var compaccinds = component.get("v.accinds");
        
        // get the APEX method
        var action = component.get("c.Search");
        
        // set the params
        action.setParams({
            "accname": compaccname,
            "accIndst": compaccinds
        });
        
        // set callback
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                var result = response.getReturnValue();
                
                if (result !== 'No data') {
                    var evt = $A.get("e.c:LE_video12_Event_AccSearchConOppDisplay");
                    evt.setParams({"accccid": result});
                    evt.fire();
                }
            }
        });
        
        $A.enqueueAction(action);
    },
    
    clearme : function(component, event, helper) {
        component.set("v.accname", null);
        component.set("v.accinds", null);
    }
})