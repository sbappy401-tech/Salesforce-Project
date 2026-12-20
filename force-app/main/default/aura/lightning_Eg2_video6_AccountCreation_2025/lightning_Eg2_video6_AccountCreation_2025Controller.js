({
	savemeee : function(component, event, helper) 
    {
        var action = component.get("c.createAcc");
        
        action.setParams({"nm":"Sai Technology pvt ltd", "ph":"2222", "inds":"Textile","rat":"Hot"});
        
        action.setCallback(this,function(response){});
        
        $A.enqueueAction(action);
		
	}
})