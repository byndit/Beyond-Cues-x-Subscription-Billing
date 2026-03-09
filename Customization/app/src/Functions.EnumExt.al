enumextension 54120 "PTE Functions" extends "BYD CU Functions"
{
    value(54120; "Sub. Billing MRR")
    {
        Caption = 'Subscription Billing MRR', Comment = 'Monthly Recurring Revenue';
        Implementation = "BYD CU IFunctions" = "PTE MRR";
    }
    value(54121; "Sub. Billing ARR")
    {
        Caption = 'Subscription Billing ARR', Comment = 'Annual Recurring Revenue';
        Implementation = "BYD CU IFunctions" = "PTE ARR";
    }
    value(54122; "Sub. Billing ARPU")
    {
        Caption = 'Subscription Billing ARPU', Comment = 'Average Revenue Per User';
        Implementation = "BYD CU IFunctions" = "PTE ARPU";
    }
    value(54123; "Sub. Billing Churn Rate")
    {
        Caption = 'Subscription Billing Churn Rate';
        Implementation = "BYD CU IFunctions" = "PTE Churn Rate";
    }
}
