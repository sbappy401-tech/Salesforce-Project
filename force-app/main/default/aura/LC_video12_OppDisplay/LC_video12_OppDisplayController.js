({
	getdata : function(component, event, helper) 
    {
		component.set('v.col',[
            {label:'Name',fieldName:'Name'},
            {label:'Stage',fieldName:'StageName',type:'text'},
            {label:'Amount',fieldName:'Amount',type:'currency'}
            
        ]);
        
       var action = component.get('c.getopp');
        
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