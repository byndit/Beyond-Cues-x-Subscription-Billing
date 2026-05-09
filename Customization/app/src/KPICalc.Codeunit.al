codeunit 54124 "PTE KPI Calc."
{
    Access = Internal;

    procedure CalcMRR(): Decimal
    var
        CustContractLine: Record "Cust. Sub. Contract Line";
        SubscriptionLine: Record "Subscription Line";
        TotalMRR: Decimal;
        MonthlyAmt: Decimal;
    begin
        CustContractLine.SetFilter("Subscription Line Entry No.", '<>%1', 0);
        if CustContractLine.FindSet() then
            repeat
                if SubscriptionLine.Get(CustContractLine."Subscription Line Entry No.") then
                    if IsActiveSubscriptionLine(SubscriptionLine) then
                        if SubscriptionLine.Partner = SubscriptionLine.Partner::Customer then begin
                            MonthlyAmt := CalcMonthlyAmount(SubscriptionLine."Amount (LCY)", SubscriptionLine."Billing Base Period", SubscriptionLine."Subscription Line Start Date");
                            if SubscriptionLine.Discount then
                                MonthlyAmt := -MonthlyAmt;
                            TotalMRR += MonthlyAmt;
                        end;
            until CustContractLine.Next() = 0;
        exit(Round(TotalMRR, 0.01));
    end;

    procedure CalcARR(): Decimal
    var
        CustContractLine: Record "Cust. Sub. Contract Line";
        SubscriptionLine: Record "Subscription Line";
        MonthStart: Date;
        MonthEnd: Date;
        TotalARR: Decimal;
        MonthlyAmt: Decimal;
        CurrentYear: Integer;
        MonthIdx: Integer;
    begin
        CurrentYear := Date2DMY(WorkDate(), 3);

        CustContractLine.SetFilter("Subscription Line Entry No.", '<>%1', 0);
        if CustContractLine.FindSet() then
            repeat
                if SubscriptionLine.Get(CustContractLine."Subscription Line Entry No.") then
                    if SubscriptionLine.Partner = SubscriptionLine.Partner::Customer then begin
                        MonthlyAmt := CalcMonthlyAmount(SubscriptionLine."Amount (LCY)", SubscriptionLine."Billing Base Period", SubscriptionLine."Subscription Line Start Date");
                        if SubscriptionLine.Discount then
                            MonthlyAmt := -MonthlyAmt;
                        for MonthIdx := 1 to 12 do begin
                            MonthStart := DMY2Date(1, MonthIdx, CurrentYear);
                            MonthEnd := CalcDate('<CM>', MonthStart);
                            if IsSubscriptionLineActiveInPeriod(SubscriptionLine, MonthStart, MonthEnd) then
                                TotalARR += MonthlyAmt;
                        end;
                    end;
            until CustContractLine.Next() = 0;
        exit(Round(TotalARR, 0.01));
    end;

    local procedure IsSubscriptionLineActiveInPeriod(SubscriptionLine: Record "Subscription Line"; PeriodStart: Date; PeriodEnd: Date): Boolean
    begin
        if SubscriptionLine."Subscription Line Start Date" > PeriodEnd then
            exit(false);
        if (SubscriptionLine."Subscription Line End Date" <> 0D) and (SubscriptionLine."Subscription Line End Date" < PeriodStart) then
            exit(false);
        exit(true);
    end;

    procedure CalcARPU(): Decimal
    var
        CustomerCount: Integer;
        MRR: Decimal;
    begin
        MRR := CalcMRR();
        CustomerCount := CountDistinctCustomers();
        if CustomerCount = 0 then
            exit(0);
        exit(Round(MRR / CustomerCount, 0.01));
    end;

    procedure CalcChurnRate(): Decimal
    var
        CustContractLine: Record "Cust. Sub. Contract Line";
        SubscriptionLine: Record "Subscription Line";
        TotalLines: Integer;
        ChurnedLines: Integer;
    begin
        CustContractLine.SetFilter("Subscription Line Entry No.", '<>%1', 0);
        if CustContractLine.FindSet() then
            repeat
                if SubscriptionLine.Get(CustContractLine."Subscription Line Entry No.") then
                    if SubscriptionLine.Partner = SubscriptionLine.Partner::Customer then begin
                        TotalLines += 1;
                        if not IsActiveSubscriptionLine(SubscriptionLine) then
                            ChurnedLines += 1;
                    end;
            until CustContractLine.Next() = 0;

        if TotalLines = 0 then
            exit(0);

        exit(Round(ChurnedLines / TotalLines * 100, 0.01));
    end;

    local procedure CalcMonthlyAmount(AmountLCY: Decimal; BillingBasePeriod: DateFormula; StartDate: Date): Decimal
    var
        BaseDate: Date;
        EndDate: Date;
        MonthsDiff: Integer;
        DaysDiff: Integer;
    begin
        if Format(BillingBasePeriod) = '' then
            exit(0);

        BaseDate := StartDate;
        EndDate := CalcDate(BillingBasePeriod, BaseDate);

        MonthsDiff := (Date2DMY(EndDate, 3) - Date2DMY(BaseDate, 3)) * 12 +
                      (Date2DMY(EndDate, 2) - Date2DMY(BaseDate, 2));

        if MonthsDiff > 0 then
            exit(AmountLCY / MonthsDiff);

        DaysDiff := EndDate - BaseDate;
        if DaysDiff > 0 then
            exit(AmountLCY * 30 / DaysDiff);

        exit(0);
    end;

    local procedure IsActiveSubscriptionLine(SubscriptionLine: Record "Subscription Line"): Boolean
    begin
        exit((SubscriptionLine."Subscription Line End Date" = 0D) or
             (SubscriptionLine."Subscription Line End Date" > WorkDate()) and (SubscriptionLine."Subscription Line Start Date" <= WorkDate()));
    end;

    local procedure CountDistinctCustomers(): Integer
    var
        CustContractLine: Record "Cust. Sub. Contract Line";
        CustContract: Record "Customer Subscription Contract";
        SubscriptionLine: Record "Subscription Line";
        CustomerDict: Dictionary of [Code[20], Boolean];
    begin
        CustContractLine.SetFilter("Subscription Line Entry No.", '<>%1', 0);
        if CustContractLine.FindSet() then
            repeat
                if SubscriptionLine.Get(CustContractLine."Subscription Line Entry No.") then
                    if IsActiveSubscriptionLine(SubscriptionLine) then
                        if SubscriptionLine.Partner = SubscriptionLine.Partner::Customer then
                            if CustContract.Get(CustContractLine."Subscription Contract No.") then
                                if not CustomerDict.ContainsKey(CustContract."Sell-to Customer No.") then
                                    CustomerDict.Add(CustContract."Sell-to Customer No.", true);
            until CustContractLine.Next() = 0;
        exit(CustomerDict.Count());
    end;
}
