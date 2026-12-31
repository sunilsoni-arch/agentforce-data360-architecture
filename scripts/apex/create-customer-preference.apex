Contact customer = [
    SELECT Id
    FROM Contact
    WHERE FirstName = 'Alex'
    AND LastName = 'Morgan'
    LIMIT 1
];

Customer_Preference__c preference = new Customer_Preference__c(
    Contact__c = customer.Id,
    Preferred_Channel__c = 'Email',
    Preferred_Language__c = 'English',
    Marketing_Consent__c = true,
    Preferred_Contact_Time__c = 'Morning'
);

insert preference;

System.debug('Created Customer Preference: ' + preference.Id);