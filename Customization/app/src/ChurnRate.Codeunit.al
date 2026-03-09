codeunit 54122 "PTE Churn Rate" implements "BYD CU IFunctions"
{
    procedure OnCueClicked()
    var
        CustContractLine: Record "Cust. Sub. Contract Line";
    begin
        CustContractLine.SetFilter("Subscription Line Entry No.", '<>%1', 0);
        Page.Run(0, CustContractLine);
    end;

    procedure OnCalculateCue(): Variant
    var
        KPICalc: Codeunit "PTE KPI Calc.";
    begin
        exit(KPICalc.CalcChurnRate());
    end;
}
