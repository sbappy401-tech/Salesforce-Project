import { LightningElement } from 'lwc';
export default class Lwc_july_evetdeclaratively extends LightningElement 
{
callme(event)
{
 this.dispatchEvent(new CustomEvent('notify',{detail:'rupom',bubbles:'true', composed:'true'}));   
}
  
}