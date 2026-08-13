public class SendEmail {
    public void compose(String address, String subject, String body){
		Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
        String[] toAddresses = new String[] {address};
        mail.setToAddresses(toAddresses);
        mail.setSubject(subject);
        mail.setPlainTextBody(body);
        Messaging.sendEmailResult[] results  = Messaging.sendEmail(new Messaging.SingleEmailMessage[] {mail});
        inspection(results);
    }
    private static Boolean inspection(Messaging.sendEmailResult[] results){
        Boolean sentResult = true;
        for(Messaging.sendEmailResult re: results){
            if(re.isSuccess()){
                system.debug('Email sent sucessfully');
            }else{
				sentResult = false;
                system.debug('Failed to send Email' + re.getErrors());
            }
        }
        return sentResult;
    }
}