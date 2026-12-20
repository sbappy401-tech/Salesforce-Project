import { LightningElement } from 'lwc';
import pubsub from 'c/pubsub';
export default class Pubsub_subscripber extends LightningElement 
{
    message;

    connectedCallback()
    {
        this.register();
    }
    register()
    {
        pubsub.register('eventnotify',this.handleEvent.bind(this));
    }
    handleEvent(messageFormEvt)
    {
        this.message = messageFormEvt ? JSON.stringify(messageFormEvt, null,'\t') :'no message payload';
    }

}