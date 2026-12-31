codeunit 50103 "PKT General Event Subscribers"
{

    SingleInstance = true;

    trigger OnRun()
    begin

    end;

    var
        myInt: Integer;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforeCheckCustBlockage, '', false, false)]
    local procedure OnBeforeCheckCustBlockageByCategory(SalesHeader: Record "Sales Header"; CustCode: Code[20]; var IsHandled: Boolean; var TempSalesLine: Record "Sales Line" temporary)
    var
        Customer: Record Customer;
        CustomerCatgeory: Record "PKT Customer Category";
        CustBlockByCategoryLbl: Label 'Customer %1 is blocked by category';
    begin
        IsHandled := true;
        if Customer.Get(CustCode) then begin
            if Customer."PKT Customer Category Code" <> '' then begin
                CustomerCatgeory.Get(Customer."PKT Customer Category Code");
                if CustomerCatgeory.Blocked then
                    Error(CustBlockByCategoryLbl, Customer."No.");
            end;
        end;
    end;
}