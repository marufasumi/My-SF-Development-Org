public with sharing class PrimitiveDataTypeDemo2 {

    // parameterized method
    public void printBasicDataType2(string bn){

        //string batchName ='Falcon'; to make this value dynamic
        string batchName = bn;
        system.debug('Batch name is ' + batchName);
        //system.debug('Batch name is ' + bn);
    }

    // Create method with multiple parameter
    public void printBasicDataType3(String bn, Integer Candidate, Boolean ac){
        string batchName = bn;
        integer totalCandidate = candidate;
        Boolean isAdmincompleted =ac;

        string batchDescription = batchName +' are the best';
        system.debug(batchDescription);
        system.debug('Total Candidates: ' + totalCandidate);

    

    }
    public void printNewDate(){

    }
    public void printNewTime(){

    }
    public void printNewDateTime(){

    }


}