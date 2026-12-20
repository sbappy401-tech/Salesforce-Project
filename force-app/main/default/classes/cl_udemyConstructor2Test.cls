@istest
public class cl_udemyConstructor2Test {
    @istest
    Public static void treatpatient()
    {
       // create the instance of the class
       cl_udemyConstructor2 jaipur = New cl_udemyConstructor2(10);
        
        Integer treated = jaipur.getTreated();
     // check if the count is 10 or not
       system.assertEquals(10,treated,'treated count does not match');
        
        // create the instance of the class
       cl_udemyConstructor2 hyd = New cl_udemyConstructor2(112);
        
         treated = hyd.getTreated();
        
     // check if the count is 112 or not
       system.assertEquals(112, treated,'treated count does not match'); 
        
        // check if the count of recoveredIncountry is 122 or not
       system.assertEquals(122,cl_udemyConstructor2.recoveredInCountry,'treated count does not match');
        
        
        jaipur.treatpatient();
         treated = jaipur.getTreated();
        system.assert(treated == 11,'treated count does not match');
        system.assert(cl_udemyConstructor2.recoveredInCountry == 123,'treated count does not match');
        
        
        
    }
    @istest
    Public static void treatpatientNegetive()
    {
       // create the instance of the class
       cl_udemyConstructor2 jaipur = New cl_udemyConstructor2(-10);
        
        Integer treated = jaipur.getTreated();
     // check if the count is 10 or not
       system.assertEquals(0,treated,'treated count does not match');
        
     
   }
}