import { LightningElement } from 'lwc';
export default class Lwc_vd6_june_lwcevent_volumectrl extends LightningElement 
{

increaseme(event)
{
    const inevt = new CustomEvent('increaseevent');
    this.dispatchEvent(inevt);
}

decreaseme(event)
{
    this.dispatchEvent(new CustomEvent('decreaseme'));
}
}