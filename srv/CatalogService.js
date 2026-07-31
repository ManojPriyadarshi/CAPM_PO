module.exports = cds.service.impl( async function( ){
//step1 get the object of data entities
  const { EmployeeSet, POs } = this.entities;

//step2 : define generic handler for validation
   this.before( 'UPDATE', EmployeeSet, (req, res) => {
      console.log( 'Reached point' + req.data.salaryAmount);
   } )

});
