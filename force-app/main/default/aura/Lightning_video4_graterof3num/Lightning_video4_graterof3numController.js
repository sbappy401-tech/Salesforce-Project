({
	clickme : function(component, event, helper) {
        
        var aa= component.get("v.Num1");
        var bb= component.get("v.Num1");
        var cc= component.get("v.Num1");
        
        var n1=Number(aa);
        var n2=Number(bb);
        var n3=Number(cc);
        
        if(n1>n2 && n1>n3)
        {
            component.set("v.Result",n1);
        }
        else if(n2>n1 && n2>n3)
        {
            component.set("v.Result",n2);
        }
        else
        {
            component.set("v.Result",n3);
        }
		
	},
    clearme : function(component, event, helper) {
        component.set("v.Num1",null);
        component.set("v.Num2",null);
        component.set("v.Num3",null);
        component.set("v.Result",null);
		
	}
})