using company.it as db from '../db/schema';

// ---------------------------------------------
// ADMIN SERVICE
// ---------------------------------------------
@path: '/admin'
// @requires: 'Admin'
service AdminService {
    @cds.redirection.target
    entity Employees as projection on db.Employees;
    
    // @odata.draft.enabled
    entity Devices as projection on db.Devices;
    
    entity Requests as projection on db.Requests actions {
        @cds.odata.bindingparameter.name : '_it'
        action approve();
        
        @cds.odata.bindingparameter.name : '_it'
        action reject();
    };

    // Dashboard view to see total counts
    @readonly
    entity Dashboard as select from db.Employees {
        key count(ID) as totalEmployees : Integer
    };
}

// ---------------------------------------------
// EMPLOYEE SERVICE
// ---------------------------------------------
@path: '/employee'
// @requires: 'Employee'
service EmployeeService {

    // Employees can only view their own devices
    @readonly
    entity MyDevices as projection on db.Devices 
        where assignedTo.email = $user;

    // Employees can create requests and view their own requests
    entity MyRequests as projection on db.Requests 
        where requestedBy.email = $user;
}