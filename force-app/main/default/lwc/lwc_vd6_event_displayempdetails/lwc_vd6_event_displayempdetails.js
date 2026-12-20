import { LightningElement } from 'lwc';
export default class Lwc_vd6_event_displayempdetails extends LightningElement 
{
    aempname ="awaiting";

    aempage;
    aempsal=0;
empdetails(event)
{
    this.aempname = event.detail.em;
    this.aempage = event.detail.ea;
    this.aempsal=event.detail.es;

}


}