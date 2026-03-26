sap.ui.define([
    "sap/ui/test/opaQunit",
    "./pages/JourneyRunner"
], function (opaTest, runner) {
    "use strict";

    function journey() {
        QUnit.module("First journey");

        opaTest("Start application", function (Given, When, Then) {
            Given.iStartMyApp();

            Then.onTheDevicesList.iSeeThisPage();
            Then.onTheDevicesList.onFilterBar().iCheckFilterField("deviceType");
            Then.onTheDevicesList.onFilterBar().iCheckFilterField("status");
            Then.onTheDevicesList.onTable().iCheckColumns(5, {"deviceType":{"header":"Type"},"brand":{"header":"Brand/Model"},"serialNumber":{"header":"Serial Number"},"status":{"header":"Status"},"assignedTo/lastName":{"header":"Assigned To"}});

        });


        opaTest("Navigate to ObjectPage", function (Given, When, Then) {
            // Note: this test will fail if the ListReport page doesn't show any data
            
            When.onTheDevicesList.onFilterBar().iExecuteSearch();
            
            Then.onTheDevicesList.onTable().iCheckRows();

            When.onTheDevicesList.onTable().iPressRow(0);
            Then.onTheDevicesObjectPage.iSeeThisPage();

        });

        opaTest("Teardown", function (Given, When, Then) { 
            // Cleanup
            Given.iTearDownMyApp();
        });
    }

    runner.run([journey]);
});