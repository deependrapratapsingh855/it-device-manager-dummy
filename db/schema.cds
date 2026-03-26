namespace company.it;

entity Employees {
  key ID         : UUID;
      email      : String(255); // Used to match the logged-in user
      firstName  : String(100);
      lastName   : String(100);
      department : String(100);
      devices    : Association to many Devices on devices.assignedTo = $self;
      requests   : Association to many Requests on requests.requestedBy = $self;
}

entity Devices {
  key ID           : UUID;
      @assert.range: true
      deviceType   : String(50) enum { Laptop; Monitor; Keyboard; Mouse; };
      brand        : String(100);
      serialNumber : String(100);
      @assert.range: true
      status       : String(20) enum { Available; Assigned; InRepair; Retired; };
      assignedTo   : Association to Employees;
}

entity Requests {
  key ID          : UUID;
      deviceType  : String(50); // e.g., "Additional Monitor"
      reason      : String(255);
      status      : String(20) enum { Pending; Approved; Rejected; } default 'Pending';
      requestedBy : Association to Employees;
}