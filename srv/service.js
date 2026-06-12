const cds = require('@sap/cds');
const { SELECT } = require('@sap/cds/lib/ql/cds-ql');

module.exports = async (srv) => {
    // const remoteNorthwind = await cds.connect.to('northwind');
    // const remoteSalesOrderA2X = await cds.connect.to('SalesOrderA2X');

    // this.on('READ', 'NorthwindCustomers', async (req) => {
    //     return remoteNorthwind.run(req.query);
    // });
    // this.on('READ', 'S4SalesOrders', async (req) => {
    //     return remoteSalesOrderA2X.run(req.query);
    // });

    const { MappingCustomers, Customers, S4SalesOrders, NorthwindCustomers } = srv.entities;

    //connect to S/4HANA 
    const s4_Service = await cds.connect.to('SalesOrderA2X');

    //connect to northwind
    const Northwind_Service = await cds.connect.to('northwind');

    // srv.on('READ', 'Customers', async (req) => {
    //     let customers = await Northwind_Service.send({
    //         query: SELECT.from(NorthwindCustomers)
    //     });
    //     customers.$count = customers.length;
    //     return customers;
    // });

    srv.on('READ', Customers, async (req) => {
        const mappings = await SELECT.from(MappingCustomers);

        const getCustomers = async () => {
            let customers = await Northwind_Service.send({
                query: SELECT.from(NorthwindCustomers),
            });
            customers.$count = customers.length;
            return customers;
        }

        const getCustomer = async () => {
            let customer = await Northwind_Service.send({
                query: SELECT.one.from(NorthwindCustomers)
                    .where({ customerId: req.data?.customerId }),
            });
            customer = await getS4CustomerId(customer);
            customer = await getS4Orders(customer);
            return customer;
        }

        const getS4CustomerId = async (customer) => {
            const mapping = mappings.find(mapping => mapping.nwCustomerId === customer.customerId);
            customer.s4CustomerId = mapping?.s4CustomerId;
            return customer;
        }

        const getS4Orders = async (customer) => {
            const orders = await s4_Service.send({
                query: SELECT.from(S4SalesOrders)
                    .where({ customerId: customer.s4CustomerId })
                    .columns('salesOrder', 'customerId', 'salesOrderDate', 'totalAmount', 'status').limit(10),
                headers: {
                    apikey: process.env.API_KEY,
                    Accept: 'application/json'
                }
            });
            customer.orders = orders;
            customer.orders.$count = orders.length;
            return customer;
        }
        if (!req.data?.customerId) return getCustomers();
        let customer = await getCustomer();
        return customer;
    });

    srv.on('READ', 'S4SalesOrders', async (req) => {
        let customerId = req.params[0].customerId;
        let orders;
        if (!customerId) {
            orders = await s4_Service.send({
                query: SELECT.from(S4SalesOrders)
                    .columns('salesOrder', 'customerId', 'salesOrderDate', 'totalAmount', 'status').limit(10),
                headers: {
                    apikey: process.env.API_KEY,
                    Accept: 'application/json'
                },
            });
        } else {
            const mapping = await SELECT.one.from(MappingCustomers).where({ nwCustomerId: customerId });
            orders = await s4_Service.send({
                query: SELECT.from(S4SalesOrders)
                    .columns('salesOrder', 'customerId', 'salesOrderDate', 'totalAmount', 'status')
                    .where({ customerId: mapping.s4CustomerId }).limit(10),
                headers: {
                    apikey: process.env.API_KEY,
                    Accept: 'application/json'
                },
            });
        }
        orders.$count = orders.length;
        return orders;
       
    });
    srv.after("READ", 'S4SalesOrders', async (data) => {  
        const orders = Array.isArray(data) ? data : [data];
        orders.forEach(order => {
            if (order.status === 'C') {
                order.status = 'Completed';
                order.criticality = 3;
            }
            else{
                order.status = 'Over Due';
                order.criticality = 2;
            }
        });
    });

}