import { LightningElement } from 'lwc';

export default class DataBinding extends LightningElement {
  fullname='Marufa Sultana Sumi';
  course ='Salesforce Developement';
  changeHandler(event){
    this.course =event.target.value;


  }
}