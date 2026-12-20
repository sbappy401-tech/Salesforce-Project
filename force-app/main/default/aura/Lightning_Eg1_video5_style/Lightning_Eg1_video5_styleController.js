({
	clickme : function(component, event, helper) {
        var aa = component.get("v.Pri");
        var bb = component.get("v.Int");
        var cc = component.get("v.Term");
        
        var n1= Number(aa);
        var n2= Number(bb);
        var n3= Number(cc);
        
        var rs = (n1*n2*n3)/100;
        var emi = (rs+n1)/(n3*12);
        
		component.set("v.EmiAmount",emi);
	},
    clearme : function(component, event, helper) {
        component.set("v.Pri",null);
        component.set("v.Int",null);
        component.set("v.Term",null);
        component.set("v.EmiAmount",null);
		
	}
})