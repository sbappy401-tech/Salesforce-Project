import { LightningElement } from 'lwc';

export default class Mysecondcomponent extends LightningElement {

age=27;
name="Rupom chakroborty";
temperature=45.25;
cities=['Hyderabad','chennai','kanpur','Mumbai','Delhi','Kerala'];

student ={'name':'Rupom','age':27,'salary':60000, 'city':'Hyderabad'};

students=[
    {'name':'Rupom','age':27,'salary':60000, 'city':'Hyderabad'},
    {'name':'Biswajit','age':28,'salary':80000, 'city':'karnataka'},
    {'name':'Rajesh','age':29,'salary':67000, 'city':'Mumbai'},
    {'name':'Rahul','age':230,'salary':90000, 'city':'Pune'}
];

get accName()
{
   return 'Rupom Technologies';
}
get accPhone()
{
   return '9876543210';
}
}