public class SoqlMapQuery { 
    public static void mapQuery(){ 
        Map<Id, Patient__c> soqlMap = new Map<Id, Patient__c>([SELECT Id, Patient_ID__c, Name FROM Patient__c]); 
        
        for(Patient__c pt : soqlMap.values()){ 
            System.debug(pt); 
        } 
    } 
}