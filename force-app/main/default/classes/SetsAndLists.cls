public class SetsAndLists {
    public static void ListOfAccounts(){
		Account acc = [
            select Name 
            from account 
            limit 1
        ];
        System.debug(acc);
    }

}