public class Hello_world {

    Public string greeting = 'Hello world';
        
    Public string getday(Integer daynumber)
    {
        string daystring='';
        
        switch on daynumber
        {
            when 0{
                daystring = 'monday';
            }
            when 1{
                daystring = 'tuesday';
            }
            when 2{
                daystring = 'thursday';
            }
            when 3{
                daystring = 'fridayday';
            }
            when 4{
                daystring = 'sunday';
            }
            when else{
                daystring = 'Invalid day number';
            }
        }
        return daystring;
           
       }
        Public string getday(String dayAbbreviation)
    {
        string daystring='';
        
        switch on dayAbbreviation
        {
            when 'mon'{
                daystring = 'monday';
            }
            when 'tue'{
                daystring = 'tuesday';
            }
            when 'thu'{
                daystring = 'thursday';
            }
            when 'fri'{
                daystring = 'fridayday';
            }
            when 'sun'{
                daystring = 'sunday';
            }
            when else{
                daystring = 'Invalid dayAbbreviation';
            }
        }
        return dayAbbreviation;
           
       }
      
    
    }