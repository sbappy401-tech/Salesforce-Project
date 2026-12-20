({
	firemee : function(component, event, helper) 
    {
		var evt = component.getEvent("Firsty");
        evt.fire();
	},
    callme : function(component, event, helper) 
    {
		alert('this is c11-blue- I fire the event and recieve the Event');
	}
})