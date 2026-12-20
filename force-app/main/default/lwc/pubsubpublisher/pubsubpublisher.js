import { LightningElement } from 'lwc';
import pubsub from 'c/pubsub';

export default class Pubsubpublisher extends LightningElement 
{
  
  postme(event)
  {
  let message =
  {
    "message":"Hi,this is publisher to post the message",
    "name":"Rupom",
    "phone":"5454545"
  };

    pubsub.fire('eventnotify',message);

  }


}