public class removeDuplicates {
    public static void GetRecords(){
        List<Account> Accountlist = [select Name, AccountNumber from  Account];
        Set<Account> records = new Set<Account>(Accountlist);
        for(Account a: records){
			System.debug(a);
        }
	}
}