sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"company/it/adminui/test/integration/pages/DevicesList",
	"company/it/adminui/test/integration/pages/DevicesObjectPage"
], function (JourneyRunner, DevicesList, DevicesObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('company/it/adminui') + '/test/flp.html#app-preview',
        pages: {
			onTheDevicesList: DevicesList,
			onTheDevicesObjectPage: DevicesObjectPage
        },
        async: true
    });

    return runner;
});

