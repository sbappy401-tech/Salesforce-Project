({
	getdata : function(component, event, helper) 
    {
		component.set('v.col',[
            {label:'Name',fieldName:'Name'},
            {label:'Email',fieldName:'email',type:'email'},
            {label:'Name',fieldName:'Phone',type:'phone'}
            
        ]);
        
       var action = component.get('c.getcontact');
        
        var aciid =event.getParam('accccid');
        
        action.setParams({"accId":aciid});
        
        action.setCallback(this,function(response){
              var state = response.getState();
            if(state=='SUCCESS')
            {
               var result=response.getReturnValue();
                component.set('v.data',result);
            }
            
            
        });
        
        $A.enqueueAction(action);
	}
})