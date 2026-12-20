public class AccountController {

    Public static List<Account> insertAccounts(List<Account> accountToinsert)
    {
        insert accountToinsert;
        return accountToinsert;
    }
    Public static Account insertAccount(Account accountToinsert)
    {
        insert accountToinsert;
        return accountToinsert;
    }
    Public static List<Account> getAllAccounts()
    {
        //retrieve all accounts
       List<Account> accounts =[select Name,Phone FROM Account];
        return accounts;
    }
     Public static void PrintAllAccounts()
    {
        //retrieve all accounts
       List<Account> accounts =getAllAccounts();
        for(Account account:accounts)
        {
          system.debug('Account name'+account.Name+ 'Account Phone'+account.Phone);  
        }
    }
}