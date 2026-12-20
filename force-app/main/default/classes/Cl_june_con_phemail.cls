public class Cl_june_con_phemail 
{
 public static void ContPhonEmail(List<Contact>NCL)
 {
    for(Contact EC:NCL)
    {
      if(EC.Phone == null)
      {
        EC.Phone ='9999';  
      }
     if(EC.Email == null)
     {
        EC.Email ='no@gmail.com'; 
     }
        
    }
 }

}