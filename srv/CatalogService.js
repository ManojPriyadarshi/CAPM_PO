module.exports = cds.service.impl( async function( ){
//step1 get the object of data entities
  const { EmployeeSet, POs } = this.entities;

//step2 : define generic handler for validation
   this.before( 'UPDATE', EmployeeSet, (req, res) => {
   console.log( 'Reached point Handler ' + req.data.salaryAmount);

   
    if (req.data.salaryAmount >= 100000 ) {
    // if (parseFloat(req.data.salaryAmount) > 1000 ) { 
    req.error(500, "Incorret Salary range");
     }
});


// implemetation for actions  CDS ql language
   this.on('boost', async(req, res) => {
try {
   const ID = req.params[0];
   console.log("data" + req.params[0] + "boosted" );
   const tx = cds.tx(req); 
   await tx.update(POs).with({
      GROSS_AMOUNT: { '+=' :20000},
      NOTE : 'Booseted'
  }).where(ID);
} catch (error) {
     return "Error " + error.toString();
}
   });
 
    this.on('largetOrder', async (req, res) => {
      try {
         const ID = req.params[0];
         const tx = cds.tx(req);
         //select upto 1 record from db  order by gross_amt desc
         const reply = await tx.read(POs).orderBy({
          GROSS_AMOUNT: 'desc'
         }).limit(1);
        
         return reply;

      } catch (error) {
         return "Error " + error.toString();
      }
   })  
  

});
