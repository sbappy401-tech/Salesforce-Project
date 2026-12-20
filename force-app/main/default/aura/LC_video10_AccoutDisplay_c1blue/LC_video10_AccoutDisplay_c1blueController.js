({
	loadme : function(component, event, helper) 
    {
        var coloumnnnss = [
            {label:"Account Id", fieldName:"Id",type:"text"},
            {label:"Account Name", fieldName:"Name",type:"text"},
            {label:"Account Phone", fieldName:"Phone",type:"Phone"},
            {label:"Account Rating", fieldName:"Rating",type:"text"}
            ];
        
        component.set("v.col",coloumnnnss);
	},
    showme : function(component, event, helper) 
    {
		var compreccacc = component.get("v.reacc");
        var evtacc = event.getParam("acc");
        
        compreccacc.push(JSON.parse(JSON.stringify(evtacc)));
        component.set("v.reacc",compreccacc);
	}
})