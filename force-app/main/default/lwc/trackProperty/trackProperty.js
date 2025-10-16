import { LightningElement ,track} from 'lwc';

export default class TrackProperty extends LightningElement {
  @track location ={
    city:'Huston',
    country:'USA',
    postalcode:'48188'
  };

  changeHandler(event){
    this.location.city=event.target.value;
  }
}