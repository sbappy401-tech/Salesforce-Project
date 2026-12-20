public class FutureApex {

    
    Public void MainRun()
    {
        calculate();
        calculate2();
         calculate3();
        
    }
    @future
    Public static void calculate()
    {
        Integer R = 21;
        Integer L= 32;
        Integer M = 66;
        Integer X = 72;
        Integer Z;
        Z=R*L*M*X;
        system.debug(Z);
    }
    @future
    Public static void calculate2()
    {
        Integer R = 2;
        Integer L= 3;
        Integer M = 6;
        Integer X = 1;
        Integer Z;
        Z=R*L*M*X;
        system.debug(Z);
    }
    Public static void calculate3()
    {
        Integer R = 25;
        Integer L= 6;
        Integer M = 7;
        Integer X = 3;
       Integer Z;
        Z=R*L*M*X;
        system.debug(Z);
    }
}