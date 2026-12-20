import { LightningElement } from 'lwc';
export default class Lwc_june_vd6_event_emplydetails extends LightningElement 
{
    aname;
    aage;
    asal;
empname(event)
{
 this.aname=event.target.value;

}
empage(event)
{
 this.aage= event.target.value;
}
empsal(event)
{
 this.asal=event.target.value;
}

subme(event)
{
    this.dispatchEvent(new CustomEvent('empevent',{detail:{em:this.aname, ea:this.aage, es:this.asal}}));
}
}