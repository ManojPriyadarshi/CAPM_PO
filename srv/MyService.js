const cds = require("@sap/cds");
const { SELECT, DELETE } = require("@sap/cds/lib/ql/cds-ql");
const { employees } = cds.entities("manoj.db.master"); 

const mysrvdemo = function(srv){
    srv.on( "READ", "ReadEmployeeServ", async(req, res) => {
         
       // var results = [];
       // Example1
      //results.push({
       // "ID"        : "31212212",
      //  "nameFirst" : "myservfirstname",
      //  "nameLast"
      //});

      // Example2  select on DB table
      // results = await cds.tx(req).run(SELECT.from(employees).limit(10));

       // Example3 select on DB table where condtion
      //results = await cds.tx(req).run(SELECT.from(employees).limit(10).where({"nameFirst": "Sally" }));

         // Example4: caller will pass where condition like ID
    var whereCondition = req.data;
    console.log(whereCondition);

    let results;
    if (whereCondition.hasOwnProperty("ID")) {
      results = await cds.tx(req).run(
        SELECT.from(employees).limit(10).where(whereCondition)
      );
    } else {
      results = await cds.tx(req).run(
        SELECT.from(employees).limit(1)
      );
    };

    return results;

    });

  // **********************INSERT********************
  srv.on("CREATE", "InertEmployeeServ", async (req, res) => {
  var dataset = req.data;

  try {
    const result = await cds.tx(req).run(
      INSERT.into(employees).entries(dataset)
    );
    return req.data;
  } catch (err) {
    req.error(500, "There was an error: " + err.toString());
  }
});
//********************UPDATE***********************************
    srv.on("UPDATE", "UpdateEmployeeServ", async (req, res) => {
    try {
      await cds.tx(req).run([
        UPDATE(employees).set({ nameFirst: req.data.nameFirst }).where({ ID: req.data.ID }),
        UPDATE(employees).set({ nameLast: req.data.nameLast }).where({ ID: req.data.ID }),
      ]);
      return req.data;
    } catch (err) {
      req.error(500, "There was an error: " + err.toString());
    }
  });   

 //************************DELETE****************
  srv.on("DELETE", "DeleteEmployeeServ", async (req, res) => {
    try {
      await cds.tx(req).run(
        DELETE.from(employees).where({ ID: req.data.ID })
      );
      return req.data;
    } catch (err) {
      req.error(500, "There was an error: " + err.toString());
    }
  });
};
   

 
module.exports = mysrvdemo;