trigger dataManTriggerOriginal on Patient__c (before insert) {
	List<Patient__c> pat = [select Name, Patient_ID__c from Patient__c limit 200];
    for(Patient__c p: Trigger.new){
        if(p.Name != null){
            p.Name = p.Name + ' Patient';
        }else{
            p.Name = 'Patient';
        }
    }
}