({
	saveme : function(component, event, helper) 
    {
        //1 Get the data from the component
       var cacc = component.get("v.newAcc");
        
       //2 get the event
      var myevt = component.getEvent("secondy");
        
      //3 pass the parameters to the event
        myevt.setParams({"acc":cacc});
        
      //4 Fire the Event
      myevt.fire();  
		
    
    },
    clearme : function(component, event, helper) 
    {
		
	}
})