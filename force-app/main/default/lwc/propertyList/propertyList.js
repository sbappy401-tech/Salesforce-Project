import { LightningElement, track } from 'lwc';
import getProperties from '@salesforce/apex/PropertyController.getProperties';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

const COLUMNS = [

    {
        label:'Property Number',
        fieldName:'Name',
        type:'text'
    },

    {
        label:'Property Name',
        fieldName:'Property_Name__c',
        type:'text'
    },

    {
        label:'Address',
        fieldName:'Address__c',
        type:'text'
    },

    {
        label:'City',
        fieldName:'City__c',
        type:'text'
    },

    {
        label:'State',
        fieldName:'State__c',
        type:'text'
    },

    {
        label:'Country',
        fieldName:'Country__c',
        type:'text'
    },

    {
        label:'Rent',
        fieldName:'Rent__c',
        type:'currency'
    },

    {
        label:'Type',
        fieldName:'Property_Type__c',
        type:'text'
    },

    {
        label:'Status',
        fieldName:'Property_Status__c',
        type:'text'
    },

    {
        label:'Furnishing',
        fieldName:'Furnishing_Status__c',
        type:'text'
    }

];

export default class PropertyList extends LightningElement {

    columns = COLUMNS;

    @track properties = [];

    @track isLoading = false;

    @track totalRecords = 0;

    pageNumber = 1;

    pageSize = 25;

    totalPages = 1;

    maxPrice;

    propertyStatus = '';

    furnishingStatus = '';

    statusOptions = [
        { label: 'All', value: '' },
        { label: 'Available', value: 'Available' },
        { label: 'Occupied', value: 'Occupied' }
    ];

    furnishingOptions = [
        { label: 'All', value: '' },
        { label: 'Furnished', value: 'Furnished' },
        { label: 'Semi-Furnished', value: 'Semi-Furnished' },
        { label: 'Unfurnished', value: 'Unfurnished' }
    ];

    connectedCallback() {
        this.loadProperties();
    }

    loadProperties() {

        this.isLoading = true;

        getProperties({

            pageNumber: this.pageNumber,
            pageSize: this.pageSize,
            maxPrice: this.maxPrice,
            propertyStatus: this.propertyStatus,
            furnishingStatus: this.furnishingStatus

        })

        .then(result => {

            this.properties = result.properties;

            this.totalRecords = result.totalRecords;

            this.totalPages = Math.ceil(
                result.totalRecords / this.pageSize
            );

        })

        .catch(error => {

            let message = 'Unknown Error';

            if(error.body){
                message = error.body.message;
            }

            this.dispatchEvent(
                new ShowToastEvent({
                    title:'Error',
                    message:message,
                    variant:'error'
                })
            );

        })

        .finally(() => {

            this.isLoading = false;

        });

    }

    handlePrice(event){

        this.maxPrice = event.target.value;

    }

    handleStatus(event){

        this.propertyStatus = event.detail.value;

    }

    handleFurnishing(event){

        this.furnishingStatus = event.detail.value;

    }

    search(){

        this.pageNumber = 1;

        this.loadProperties();

    }

    resetFilters() {

    this.maxPrice = null;
    this.propertyStatus = '';
    this.furnishingStatus = '';
    this.pageNumber = 1;

    const inputs = this.template.querySelectorAll('lightning-input, lightning-combobox');

    inputs.forEach(input => {
        input.value = null;
    });

    this.loadProperties();
}

    previousPage(){

        if(this.pageNumber>1){

            this.pageNumber--;

            this.loadProperties();

        }

    }

    nextPage(){

        if(this.pageNumber<this.totalPages){

            this.pageNumber++;

            this.loadProperties();

        }

    }

    get disablePrevious(){

        return this.pageNumber==1;

    }

    get disableNext(){

        return this.pageNumber>=this.totalPages;

    }

}