trigger ApplicationTrigger on Hiring_2026__c (before insert) {
    Set<String> Emails = new Set<String>();
    Set<String> MobileNo = new Set<String>();
    for(Hiring_2026__c h: Trigger.new){
        if(h.Student_Email__c != null){
            Emails.add(h.Student_Email__c);
        }
        if(h.Student_Mobile__c != null){
            MobileNo.add(h.Student_Mobile__c);
        }
    }
    
    List<Hiring_2026__c> records = [
        SELECT Id, 
        	Student_Email__c,
        	Student_Mobile__c
        from Hiring_2026__c
        where Student_Email__c IN: Emails
        	OR Student_Mobile__c IN: MobileNo
    ];
    Set<String> existedEmails = new Set<String>();
    Set<String> existedMobileNo = new Set<String>();
    for(Hiring_2026__c dr: records){
        existedEmails.add(dr.Student_Email__c);
        existedMobileNo.add(dr.Student_Mobile__c); 
    }
    for(Hiring_2026__c ir: Trigger.new){
        Boolean isDuplicate = false;
        if(ir.Student_Email__c != null && existedEmails.contains(ir.Student_Email__c.trim().toLowerCase()) ){
            ir.Student_Email__c.addError('An Application With This Email Already Exists');
            isDuplicate = true;
        }if(ir.Student_Mobile__c != null && existedMobileNo.contains(ir.Student_Mobile__c)){
            ir.Student_Mobile__c.addError('An Application With This Mobile No Already Exists');
            isDuplicate = true;
        }
    	if(!isDuplicate){ 
            if (ir.Student_Btech_Percentage__c != null &&
                ir.Student_Btech_Percentage__c >= 70) {
    
                ir.Application_Status__c = 'Resume Screening';

        	}else{
            	ir.Application_Status__c = 'DeclinedRejected';
            }
        }
    }
}


    
    

    /** Set<Id> studentIds = new Set<Id>();

    for (Hiring_2026__c hir : Trigger.new) {

        if (hir.Name != null) {
            studentIds.add(hir.Name);
        }

    }
    System.debug(studentIds);

    Map<Id, Hiring_2026__c> studentMap =
        new Map<Id, Hiring_2026__c>([
            SELECT Id, Name, Student_Btech_Percentage__c, Student_Full_Name__c
            FROM Hiring_2026__c
            WHERE Id IN :studentIds
        ]);

    for (Hiring_2026__c hir : Trigger.new) {
        
        if (hir.Student_Btech_Percentage__c != null && 
            hir.Student_Btech_Percentage__c >= 70 && 
            hir.Student_Full_Name__c != studentMap.get(Student_Full_Name__c)) {
            	hir.Application_Status__c = 'Resume Screening';
        }else{       
            hir.Application_Status__c =  'DeclinedRejected';
            
        }
    }**/