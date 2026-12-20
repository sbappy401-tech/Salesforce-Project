import { LightningElement, track } from 'lwc';
import createProperty from '@salesforce/apex/PropertyController.createProperty';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

export default class PropertyCreate extends LightningElement {

    @track propertyName = '';
    @track address = '';
    @track city = '';
    @track state = '';
    @track postalCode = '';
    @track country = '';
    @track propertyType = '';
    @track furnishingStatus = '';
    @track propertyStatus = '';
    @track rent;
    @track description = '';

    @track selectedFiles = [];
    fileNames = [];
    base64Files = [];

    @track isLoading = false;

    propertyTypeOptions = [
        { label: 'Residential', value: 'Residential' },
        { label: 'Commercial', value: 'Commercial' }
    ];

    furnishingOptions = [
        { label: 'Furnished', value: 'Furnished' },
        { label: 'Semi-Furnished', value: 'Semi-Furnished' },
        { label: 'Unfurnished', value: 'Unfurnished' }
    ];

    statusOptions = [
        { label: 'Available', value: 'Available' },
        { label: 'Occupied', value: 'Occupied' }
    ];

    handlePropertyName(event) {
        this.propertyName = event.target.value;
    }

    handleAddress(event) {
        this.address = event.target.value;
    }

    handleCity(event) {
        this.city = event.target.value;
    }

    handleState(event) {
        this.state = event.target.value;
    }

    handlePostalCode(event) {
        this.postalCode = event.target.value;
    }

    handleCountry(event) {
        this.country = event.target.value;
    }

    handlePropertyType(event) {
        this.propertyType = event.detail.value;
    }

    handleFurnishing(event) {
        this.furnishingStatus = event.detail.value;
    }

    handleStatus(event) {
        this.propertyStatus = event.detail.value;
    }

    handleRent(event) {
        this.rent = event.target.value;
    }

    handleDescription(event) {
        this.description = event.target.value;
    }

    handleFiles(event) {

        const files = event.target.files;

        this.selectedFiles = [];
        this.fileNames = [];
        this.base64Files = [];

        if (!files.length) {
            return;
        }

        Array.from(files).forEach(file => {

            this.selectedFiles.push({
                name: file.name,
                size: (file.size / 1024).toFixed(2)
            });

            this.fileNames.push(file.name);

            const reader = new FileReader();

            reader.onload = () => {

                const base64 = reader.result.split(',')[1];

                this.base64Files.push(base64);

            };

            reader.readAsDataURL(file);

        });

    }

    validateInputs() {

        const inputs = [...this.template.querySelectorAll('lightning-input')];
        const textAreas = [...this.template.querySelectorAll('lightning-textarea')];
        const combos = [...this.template.querySelectorAll('lightning-combobox')];

        let valid = true;

        inputs.forEach(input => {

            input.reportValidity();

            if (!input.checkValidity()) {
                valid = false;
            }

        });

        textAreas.forEach(area => {

            area.reportValidity();

            if (!area.checkValidity()) {
                valid = false;
            }

        });

        combos.forEach(combo => {

            combo.reportValidity();

            if (!combo.checkValidity()) {
                valid = false;
            }

        });

        return valid;

    }

    saveProperty() {

        if (!this.validateInputs()) {

            this.showToast(
                'Validation Error',
                'Please fill all required fields.',
                'error'
            );

            return;
        }

        if (this.fileNames.length === 0) {

            this.showToast(
                'Image Required',
                'Please upload at least one property image.',
                'error'
            );

            return;
        }

        this.isLoading = true;

        createProperty({

            propertyName: this.propertyName,
            address: this.address,
            city: this.city,
            state: this.state,
            postalCode: this.postalCode,
            country: this.country,
            propertyType: this.propertyType,
            furnishingStatus: this.furnishingStatus,
            propertyStatus: this.propertyStatus,
            rent: this.rent,
            description: this.description,
            fileNames: this.fileNames,
            base64Data: this.base64Files

        })

        .then(result => {

            this.showToast(
                'Success',
                'Property created successfully.',
                'success'
            );

            this.handleReset();

        })

        .catch(error => {

            let message = 'Unknown Error';

            if (error.body && error.body.message) {
                message = error.body.message;
            }

            this.showToast(
                'Error',
                message,
                'error'
            );

        })

        .finally(() => {

            this.isLoading = false;

        });

    }

    handleReset() {

        this.propertyName = '';
        this.address = '';
        this.city = '';
        this.state = '';
        this.postalCode = '';
        this.country = '';
        this.propertyType = '';
        this.furnishingStatus = '';
        this.propertyStatus = '';
        this.rent = '';
        this.description = '';

        this.selectedFiles = [];
        this.fileNames = [];
        this.base64Files = [];

        const fileInput = this.template.querySelector('input[type="file"]');

        if (fileInput) {
            fileInput.value = null;
        }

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