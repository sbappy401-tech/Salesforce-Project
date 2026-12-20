public class Cl_udemy_innerClass {
    Public string CompanyName;
    Public string Ceo;
    public integer EmployeeCount;
    Public Long revenue;
    
    //list of all customer
   Private List<Client> Customers = New List<Client>();
    
    //add new customer
    Public void addNewCustomer(string ClientName, string website, string email, Long Phone)
    {
        client Customer = New client(ClientName,website,email,Phone);
        Customers.add(Customer);
    }
    
    //print list of all customer\
    
   public void getAllCustomer()
   {
       // to do print all the customer
       for(client Customer:Customers)
       {
           system.debug('customer name'+Customer.ClientName+ 'website'+Customer.website+ 'email'+Customer.email+'phone'+Customer.Phone);
       }
   }
    
    // private class to store the customer information
    private class client
    {
        public string ClientName;
        public string website;
        public string email;
        Public Long Phone;
        
        client(string ClientName, string website, string email, Long Phone)
        {
         this.ClientName = ClientName;
         this.website = website;
         this.email = email;
         this.Phone = phone;
        }
    }

}