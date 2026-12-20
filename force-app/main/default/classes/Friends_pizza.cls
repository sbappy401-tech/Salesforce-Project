public class Friends_pizza 
{
Final Integer Upto_OneSlices = 7;
Final Integer Upto_ThreeSlices = 8;
Final Integer Morethan_ThreeSlices = 9; 
    
  Public Integer GetBill(Integer NumofSlices)
  {
     Integer billAmount= NumofSlices == 1 ? Upto_OneSlices*NumofSlices : 
      NumofSlices<=3 ? Upto_ThreeSlices*NumofSlices : 
      Morethan_ThreeSlices*NumofSlices;
       return billAmount;
      
  }
    
}