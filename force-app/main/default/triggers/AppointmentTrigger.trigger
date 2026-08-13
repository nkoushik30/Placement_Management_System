trigger AppointmentTrigger on Appointment__c (before insert) {
    for (Appointment__c a : Trigger.new) {
        if (a.Name == 'Heart Rate was too slow') {
            a.Name = 'Cardiology';
        }
    }
}