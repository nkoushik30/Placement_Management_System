public with sharing class AppointmentTriggerHandler {

    public static void beforeInsert(List<Appointment__c> newAppointments) {

        Set<Id> patientIds = new Set<Id>();
        Set<Date> dates = new Set<Date>();

        for(Appointment__c a : newAppointments){
            if(a.Patient__c != null && a.Appointment_Date__c != null){
                patientIds.add(a.Patient__c);
                dates.add(a.Appointment_Date__c);
            }
        }

        List<Appointment__c> existingAppointments = [
            SELECT Id, Patient__c, Appointment_Date__c
            FROM Appointment__c
            WHERE Patient__c IN :patientIds
            AND Appointment_Date__c IN :dates
        ];

        for(Appointment__c newApp : newAppointments){

            for(Appointment__c oldApp : existingAppointments){

                if(newApp.Patient__c == oldApp.Patient__c &&
                   newApp.Appointment_Date__c == oldApp.Appointment_Date__c){

                    newApp.addError(
                        'Appointment already exists for this patient on this date.'
                    );
                }

            }

        }

    }

    public static void afterUpdate(List<Appointment__c> appointments){

        List<Patient__c> patientsToUpdate = new List<Patient__c>();

        for(Appointment__c a : appointments){

            if(a.Status__c == 'Completed'){

                patientsToUpdate.add(

                    new Patient__c(
                        Id = a.Patient__c
                    )

                );

            }

        }

        if(!patientsToUpdate.isEmpty()){

            update patientsToUpdate;

        }

    }

}