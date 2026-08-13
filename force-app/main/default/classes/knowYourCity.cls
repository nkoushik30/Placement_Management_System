public class knowYourCity {
    public static void city(){
    	Map<String, Schema.SObjectField> fieldMap = Schema.getGlobalDescribe().get('Account').getDescribe().fields.getMap();
    
        for (String fieldName : fieldMap.keySet()) {
            if (fieldName.toLowerCase().contains('city')) {
                System.debug('Found city field: ' + fieldName);
            }
        }
    }
}