import { LightningElement, wire } from 'lwc';
import getProjects from '@salesforce/apex/ProjectController.getProjects';

const COLUMNS = [
    { label: 'Project Name', fieldName: 'Name', type: 'text' },
    { label: 'Status', fieldName: 'Status__c', type: 'text' },
    { label: 'Start Date', fieldName: 'Start_Date__c', type: 'date-local' },
    { label: 'End Date', fieldName: 'End_Date__c', type: 'date-local' },
];

export default class ProjectList extends LightningElement {
    columns = COLUMNS;
    @wire(getProjects) projects;
}