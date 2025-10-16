import { LightningElement, api, track } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import { createRecord, deleteRecord, updateRecord } from 'lightning/uiRecordApi';
import CASE_OBJECT from '@salesforce/schema/Case';
import ID_FIELD from '@salesforce/schema/Case.Id';
import SUBJECT_FIELD from '@salesforce/schema/Case.Subject';
import DESCRIPTION_FIELD from '@salesforce/schema/Case.Description';

export default class CaseRecordForm extends LightningElement {
    @api recordId; // ID of the existing Case record
    @track caseRecord = {
        Subject: '',
        Description: ''
    };

    connectedCallback() {
        if (this.recordId) {
            // Load existing Case record details if recordId is provided
            this.loadCaseRecord();
        }
    }

    loadCaseRecord() {
        // Use imperative Apex call or @wire adapter to load case details (replace with real data fetching)
        // For demo purposes, assume existing case data is fetched and populated.
        // Replace this with your actual data fetching logic.
        this.caseRecord = { Subject: 'Existing Case Subject', Description: 'Existing Case Description' };
    }

    handleFieldChange(event) {
        const field = event.target.dataset.id;
        this.caseRecord[field] = event.target.value;
    }

    handleSubmit() {
        if (this.recordId) {
            this.updateCaseRecord();
        } else {
            this.createCaseRecord();
        }
    }

    createCaseRecord() {
        const fields = {
            [SUBJECT_FIELD.fieldApiName]: this.caseRecord.Subject,
            [DESCRIPTION_FIELD.fieldApiName]: this.caseRecord.Description
        };

        const recordInput = { apiName: CASE_OBJECT.objectApiName, fields };

        createRecord(recordInput)
            .then(caseRecord => {
                this.recordId = caseRecord.id;
                this.showToast('Success', 'Case record created successfully', 'success');
            })
            .catch(error => {
                this.showToast('Error creating record', error.body.message, 'error');
            });
    }

    updateCaseRecord() {
        const fields = {
            [ID_FIELD.fieldApiName]: this.recordId,
            [SUBJECT_FIELD.fieldApiName]: this.caseRecord.Subject,
            [DESCRIPTION_FIELD.fieldApiName]: this.caseRecord.Description
        };

        const recordInput = { fields };

        updateRecord(recordInput)
            .then(() => {
                this.showToast('Success', 'Case record updated successfully', 'success');
            })
            .catch(error => {
                this.showToast('Error updating record', error.body.message, 'error');
            });
    }

    handleDelete() {
        deleteRecord(this.recordId)
            .then(() => {
                this.recordId = null;
                this.caseRecord = { Subject: '', Description: '' }; // Reset the form
                this.showToast('Success', 'Case record deleted successfully', 'success');
            })
            .catch(error => {
                this.showToast('Error deleting record', error.body.message, 'error');
            });
    }

    showToast(title, message, variant) {
        this.dispatchEvent(
            new ShowToastEvent({
                title,
                message,
                variant
            })
        );
    }
}