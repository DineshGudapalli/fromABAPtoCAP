using {com.sap as my} from '../db/schema';
// using {API_SALES_ORDER_SRV as SalesOrderA2X} from './external/API_SALES_ORDER_SRV';

// using {northwind} from './external/northwind';


@path: '/service/fromABAPtoCAPSvcs'
service SalesService {
    @readonly
    entity MappingCustomers   as projection on my.MappingCustomers;

    @readonly
    entity Customers          as projection on my.Customers;

    @readonly
    entity S4SalesOrders      as projection on my.S4SalesOrders;

    @readonly
    entity NorthwindCustomers as projection on my.NorthwindCustomers;

// @readonly
// entity S4SalesOrders      as
//     projection on SalesOrderA2X.A_SalesOrder {
//         SalesOrder            as salesOrder,
//         SoldToParty           as customerId,
//         SalesOrderDate        as salesOrderDate,
//         TotalNetAmount        as totalAmount,
//         OverallDeliveryStatus as status
//     };

// entity NorthwindCustomers as
//     projection on northwind.Customers {
//         CustomerID  as customerId,
//         CompanyName as companyName,
//         ContactName as contactName,
//         Address     as address,
//         City        as city,
//         Country     as country,
//         Phone       as phone
//     };
}
