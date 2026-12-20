({
	loadme : function(component, event, helper) {
        
		component.find("rec").getNewRecord(
                                            "Contact",
                                            null,
                                            false,
                                          $A.getCallback(function(){
                                              
                                           alert("contact initialization successfull");
                                          })
                                          );
	},
    saveme : function(component, event, helper) {
        component.find("rec").saveRecord(function(saveResult){
            
            alert("contact created successfully with id" +saveResult.id);
        });
		
	}

})