pageextension 50100 "PKT SalesOrderExt" extends "Sales Order"
{
    layout
    {
        // Add changes to page layout here
    }

    actions
    {
        // Add changes to page actions here
        addlast(Processing)
        {
            action("PKT Add Free Gifts")
            {

                Caption = 'Add Free Gifts';
                ToolTip = 'Adds Free Gifts to the current Sales Order based on active Campaigns';
                ApplicationArea = All;
                Image = Add;

                trigger OnAction()
                var
                    GiftManagement: Codeunit "PKT Gift Management";
                begin
                    GiftManagement.AddGifts(Rec);
                end;
            }
        }
        addlast(Promoted)
        {
            group(PKTGifts)
            {
                Caption = 'Gifts';
                actionref(PKTAddFreeGifts; "PKT Add Free Gifts")
                {
                }
            }
        }
    }
}