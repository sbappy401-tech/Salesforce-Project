({
	clickme : function(component, event, helper) 
    {
		var nn = component.get("v.aname");
        var pp = component.get("v.aphone");
        var nd = component.get("v.aind");
        var rt = component.get("v.arat");
        
        // call the method
        var action =component.get("c.CreateAccount");
        
        // passing the parameters
        action.setParams({"nm":nn,"ph":pp,"ind":nd,"rat":rt});
        
        // callback function
        action.setCallback(this,function(response){
                                                  var state =response.getState();
                                                   if(state=='SUCCESS')
                                                   {
                                                      var res = response.getReturnValue();
                                                       component.set("v.msg",res);
                                                   }
            
                                                 });
        
        // Enqueue action
        $A.enqueueAction(action);
        
	},
    clearme : function(component, event, helper) 
    {
		
	}
    
})