public class Udemy_constructor {

    public Integer recoveredInArea =0;
    public static Integer recoveredInCountry=0;
    
    Public Udemy_constructor()
    {
        system.debug('constructor is called');
    }
    Public Udemy_constructor(Integer recoveredInArea)
    {
        this();
        this.recoveredInArea = recoveredInArea;
        recoveredInCountry = recoveredInArea;
        
       
    }
    Public void treatpatient()
    {
        recoveredInArea++;
        recoveredInCountry++;
    }
      Public static Void printTreated()
      {
          system.debug('recovered in country'+recoveredInCountry);
      }
}