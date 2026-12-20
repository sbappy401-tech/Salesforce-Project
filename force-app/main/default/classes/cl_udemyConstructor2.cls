public class cl_udemyConstructor2 {
    private Integer recoveredInArea =0;
    public static Integer recoveredInCountry=0;
    
   
    // Parameterized constructor to set the class value
    Public cl_udemyConstructor2(Integer recoveredInArea)
    {
        if(recoveredInArea<0)
        {
            this.recoveredInArea = 0;
        }
        else{
         this.recoveredInArea =recoveredInArea;
        recoveredInCountry += recoveredInArea;
        }
    }
    Public void treatpatient()
    {
        recoveredInArea++;
        recoveredInCountry++;
    }
      Public Integer getTreated()
      {
          return recoveredInArea;
      }

}