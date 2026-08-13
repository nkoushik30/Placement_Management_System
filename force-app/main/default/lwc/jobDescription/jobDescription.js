import { LightningElement, api, wire } from 'lwc';
import { getRecord, getFieldValue } from 'lightning/uiRecordApi';

import ROLE_NAME_FIELD
    from '@salesforce/schema/Hiring_Company__c.Role_Name__c';

import ROLE_DESCRIPTION_FIELD
    from '@salesforce/schema/Hiring_Company__c.Role_Description__c';

const FIELDS = [
    ROLE_NAME_FIELD,
    ROLE_DESCRIPTION_FIELD
];

export default class JobDescription extends LightningElement {

    @api recordId;

    company;
    error;

    @wire(getRecord, {
        recordId: '$recordId',
        fields: FIELDS
    })
    wiredCompany({ data, error }) {

        if (data) {
            this.company = data;
            this.error = undefined;

            console.log('Record ID:', this.recordId);
            console.log('Company:', data);
        }

        if (error) {
            this.company = undefined;
            this.error = error;

            console.error('Error:', error);
        }
    }

    get roleName() {
        if (!this.company) {
            return '';
        }

        return getFieldValue(
            this.company,
            ROLE_NAME_FIELD
        );
    }

    get roleDescription() {
        if (!this.company) {
            return '';
        }

        return getFieldValue(
            this.company,
            ROLE_DESCRIPTION_FIELD
        );
    }
}