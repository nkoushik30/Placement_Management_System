public class uppercaseCity {
    public static void cityUpper(){
		List<Account> addresses = [
            select ShippingAddress from Account limit 5
        ];
        for(Account a : Addresses){
            System.debug(a);
        }
    }
}