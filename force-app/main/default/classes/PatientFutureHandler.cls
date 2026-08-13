public class PatientFutureHandler {

    @future
    public static void updatePatient(Id patientId){
        Patient__c patient = [
            select Id, Last_Updated_By_Future__c
            from Patient__c
            where Id=:patientId
            limit 1
        ];
        patient.Last_Updated_By_Future__c = 'true';

        update patient;
    }

}