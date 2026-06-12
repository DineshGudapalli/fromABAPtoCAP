namespace com.sap;

using {cuid} from '@sap/cds/common';
using {API_SALES_ORDER_SRV as SalesOrderA2X} from '../srv/external/API_SALES_ORDER_SRV';
using {northwind} from '../srv/external/northwind';


entity MappingCustomers : cuid {
    s4CustomerId   : String(100);
    nwCustomerId   : String(100);
    nwCustomerName : String(100);
}

entity Customers {
    key customerId   : String;
        companyName  : String;
        contactName  : String;
        address      : String;
        city         : String;
        country      : String;
        phone        : String;
        s4CustomerId : String;
        orders       : Association to many S4SalesOrders on orders.customerId = $self.customerId;
}

entity S4SalesOrders as
    projection on SalesOrderA2X.A_SalesOrder {
        key SalesOrder            as salesOrder,
            SoldToParty           as customerId,
            SalesOrderDate        as salesOrderDate,
            TotalNetAmount        as totalAmount,
            OverallDeliveryStatus as status
    };

entity NorthwindCustomers     as
    projection on northwind.Customers {
        key CustomerID  as customerId,
            CompanyName as companyName,
            ContactName as contactName,
            Address     as address,
            City        as city,
            Country     as country,
            Phone       as phone
    };
