public class FutureApex2 
{
     @future
    Public static void Method1()
    {
        system.debug('Method1- 1');
        system.debug('Method1- 2');
        system.debug('Method1- 3');
     }
    Public static void Method2()
    {
        system.debug('Method2-1');
        system.debug('Method2- 2');
        system.debug('Method2- 3');
     }
    Public static void Method3()
    {
        system.debug('Method3- 1');
        Method1();
        system.debug('Method3- 2');
        Method2();
        system.debug('Method3- 3');
     }
    
    
}