public class DoctorsInService {
    public static void docs(){
		Doctor__c doc = [
            select Name
            from Doctor__c
            limit 1
        ];
        system.debug(doc);
    }
}