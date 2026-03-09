permissionset 54120 "PTE SB"
{
    Caption = 'BeyondCues Sub. Billing Permissions';
    Assignable = true;

    Permissions =
        codeunit "PTE KPI Calc." = X,
        codeunit "PTE MRR" = X,
        codeunit "PTE ARR" = X,
        codeunit "PTE ARPU" = X,
        codeunit "PTE Churn Rate" = X,
        tabledata "Cust. Sub. Contract Line" = R,
        tabledata "Subscription Line" = R,
        tabledata "Customer Subscription Contract" = R;
}
