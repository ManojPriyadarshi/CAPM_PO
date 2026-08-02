//DATA DEFINITION

using { manoj.db.master, manoj.db.transaction  } from '../db/datamodel';

//service myServ @(path:'mysrvdemo') {  --- test works with odata/v4
//service myServ @(path:'/mysrvdemo') {  --- test works without odata/v4
service myServ @(path:'/mysrvdemo') {
   
   @readonly
   entity ReadEmployeeServ as projection on master.employees;
   @updateonly
   entity UpdateEmployeeServ as projection on master.employees;
   @insertonly
   entity  InertEmployeeServ as projection on master.employees;
   @deleteonly 
   entity DeleteEmployeeServ as projection on master.employees;

}

