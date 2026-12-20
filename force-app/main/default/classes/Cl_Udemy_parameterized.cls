public class Cl_Udemy_parameterized 
{
    Public string greeting='Hello world';
    Public string Publicgreeting ='My public greeting var';
    
    Public string GoodMorning ='Good morning';
    Public string GoodAfternoon='Good Afternoon';
    Public string Goodevening ='Good Evening';
    
    Public void PrintGreeting()
    {
        system.debug(greeting);
    }
     Public void PrintGoodMorning()
    {
        system.debug(GoodMorning);
    }
    Public void PrintGoodAfternoon()
    {
        system.debug(GoodAfternoon);
    }
    Public void PrintGoodevening()
    {
        system.debug(Goodevening);
    } 
    
    Public void printmessage(string msg)
    {
        system.debug(msg);
    }
    Public string getDay(Integer dayNumber)
    {
        String dayString='';
        switch on dayNumber
        {
            when 0 {
                dayString='Monday';
            }  
            when 1 {
                dayString='tuesday';
            }   
            when 2 {
                dayString='thursday';
            }   
            when 3 {
                dayString='friday';
            }   
            when 4 {
                dayString='saturday';
            }   
            when else {
                dayString='Invalid Day number';
            } 
           }
        return dayString;
    }
    Public string getDay(String dayAbbreviation)
    {
        String dayString='';
        switch on dayAbbreviation
        {
            when 'Mon' {
                dayString='Monday';
            }  
            when 'Tue' {
                dayString='Tuesday';
            }   
            when 'Thu' {
                dayString='Thursday';
            }   
            when 'Fri' {
                dayString='Friday';
            }   
            when 'Sat' {
                dayString='Saturday';
            }   
            when else {
                dayString='Invalid Day Abbreviation';
            } 
            
           }
        return dayString;
    }
}