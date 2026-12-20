import { LightningElement } from 'lwc';

export default class Lwc_1408_eg1_basicinput extends LightningElement 
{
    greaternum=0;
    num1;
    num2;
    num3;

    sn(event)
    {
        this.num1=event.target.value;
   }
     tn(event)
     {
        this.num2=event.target.value;
     }
     nn(event)
     {
       this.num3=event.target.value;
     }

     callme(event)
     {
        this.num1= parseInt(this.num1);
        this.num2 = parseInt(this.num2);
        this.num3 =parseInt(this.num3);

        if(this.num1>this.num2 && this.num1>this.num3)
        {
        alert("the greater Number is "+this.num1);
        this.greaternum= this.num1;
        }
        else if(this.num2>this.num1 && this.num2>this.num3)
        {
           alert("the greater number is "+this.num2);
           this.greaternum= this.num2;
        }
        else
        {
            alert("the greater number is "+this.num3);
            this.greaternum= this.num3;
        }
        }
        
     }