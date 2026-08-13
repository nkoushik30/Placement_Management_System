public class sObjectsSoql {
    public static void taskObject(){
		Patient__c p = [
            select Name
            from patient__c
            where Patient_ID__c = '202607-1'
        ];
        system.debug(p);
    }
}