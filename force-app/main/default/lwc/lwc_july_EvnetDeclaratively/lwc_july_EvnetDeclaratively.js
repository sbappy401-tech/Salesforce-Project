import { LightningElement } from 'lwc';
export default class Lwc_july_EvnetDeclaratively extends LightningElement 
{
    // call event decalratively
   saveme(event)
   {
     const nm = event.detail;
     alert('hi'+nm);
   }

   // call event programaticallt

   constructor()
   {
     super();

     this.template.addEventListener('notify', this.handleNotification);
   }
   handleNotification(event)
   {
    const am = event.detail;
    alert('bye'+am);
   }
}