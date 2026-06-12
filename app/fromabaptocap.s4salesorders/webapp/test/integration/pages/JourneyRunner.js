sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"fromabaptocap/s4salesorders/test/integration/pages/CustomersList",
	"fromabaptocap/s4salesorders/test/integration/pages/CustomersObjectPage",
	"fromabaptocap/s4salesorders/test/integration/pages/S4SalesOrdersObjectPage"
], function (JourneyRunner, CustomersList, CustomersObjectPage, S4SalesOrdersObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('fromabaptocap/s4salesorders') + '/test/flpSandbox.html#fromabaptocaps4salesorders-tile',
        pages: {
			onTheCustomersList: CustomersList,
			onTheCustomersObjectPage: CustomersObjectPage,
			onTheS4SalesOrdersObjectPage: S4SalesOrdersObjectPage
        },
        async: true
    });

    return runner;
});

