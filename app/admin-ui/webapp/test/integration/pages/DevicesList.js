sap.ui.define(['sap/fe/test/ListReport'], function(ListReport) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ListReport(
        {
            appId: 'company.it.adminui',
            componentId: 'DevicesList',
            contextPath: '/Devices'
        },
        CustomPageDefinitions
    );
});