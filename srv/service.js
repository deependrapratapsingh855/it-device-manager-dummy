const cds = require('@sap/cds');

module.exports = cds.service.impl(async function() {
    
    // Connect to database entities
    const { Requests, Employees } = this.entities('company.it');

    // --- ADMIN ACTIONS ---
    this.on('approve', 'Requests', async (req) => {
        const id = req.params[0];
        await UPDATE(Requests).set({ status: 'Approved' }).where({ ID: id });
        return 'Request Approved Successfully';
    });

    this.on('reject', 'Requests', async (req) => {
        const id = req.params[0];
        await UPDATE(Requests).set({ status: 'Rejected' }).where({ ID: id });
        return 'Request Rejected Successfully';
    });

    // --- EMPLOYEE ACTIONS ---
    // Automatically link the new request to the logged-in employee
    this.before('CREATE', 'MyRequests', async (req) => {
        req.data.status = 'Pending';
        
        // Find the Employee ID based on the logged-in user's email
        const userEmail = req.user.id; 
        const employee = await SELECT.one.from(Employees).where({ email: userEmail });
        
        if (!employee) {
            req.reject(400, `Employee record not found for email: ${userEmail}`);
        }
        
        req.data.requestedBy_ID = employee.ID;
    });
});