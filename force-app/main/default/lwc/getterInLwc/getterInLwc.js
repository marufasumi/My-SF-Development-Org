import { LightningElement } from 'lwc';

export default class GetterInLwc extends LightningElement {

  number1 =25;
  number2=30;

  fruits =['Orange','Apple','Banana','Pineapple'];

  get sumOfNumbers(){
    return this.number1 +this.number2;
  };

  get firstFruits(){
    return this.fruits[0];
  };


}