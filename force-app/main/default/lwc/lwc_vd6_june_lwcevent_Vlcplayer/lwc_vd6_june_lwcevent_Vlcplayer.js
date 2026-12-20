import { LightningElement } from 'lwc';
export default class Lwc_vd6_june_lwcevent_Vlcplayer extends LightningElement
{
    vol = 0;
    increasem(event)
    {
     if(this.vol<100)
     {
        this.vol = this.vol+1;
     }
    }
    decreasem(event)
    {
        
     if(this.vol>0)
     {
        this.vol = this.vol-1;
     }
    }
}