using AdminService from './service';

// // --- ADMIN DEVICE MANAGEMENT UI ---
// annotate AdminService.Devices with {
//     deviceType @(
//         Common.ValueListWithFixedValues: true
//     );
//     status @(
//         Common.ValueListWithFixedValues: true
//     );
// };
annotate AdminService.Devices with @(
    UI: {
        HeaderInfo: {
            TypeName: 'Device',
            TypeNamePlural: 'Devices',
            Title: { Value: brand },
            Description: { Value: deviceType }
        },
        SelectionFields: [ deviceType, status ],
        LineItem: [
            { Value: deviceType, Label: 'Type' },
            { Value: brand, Label: 'Brand/Model' },
            { Value: serialNumber, Label: 'Serial Number' },
            { Value: status, Label: 'Status' },
            { Value: assignedTo.firstName, Label: 'Assigned To' }
        ],
        Facets: [
            {
                $Type: 'UI.ReferenceFacet',
                Label: 'Device Details',
                Target: '@UI.FieldGroup#Main'
            }
        ],
        FieldGroup#Main: {
            Data: [
                { Value: deviceType, Label: 'Device Type' },
                { Value: brand, Label: 'Brand/Model' },
                { Value: serialNumber, Label: 'Serial Number' },
                { Value: status, Label: 'Status' },
                { Value: assignedTo_ID, Label: 'Employee ID' }
            ]
        }
    }
);

// --- ADMIN REQUESTS APPROVAL UI ---
annotate AdminService.Requests with @(
    UI: {
        LineItem: [
            { Value: requestedBy.email, Label: 'Requested By' },
            { Value: deviceType, Label: 'Device' },
            { Value: reason, Label: 'Reason' },
            { Value: status, Label: 'Status', Criticality: statusCriticality },
            { $Type: 'UI.DataFieldForAction', Action: 'AdminService.approve', Label: 'Approve' },
            { $Type: 'UI.DataFieldForAction', Action: 'AdminService.reject', Label: 'Reject' }
        ]
    }
);