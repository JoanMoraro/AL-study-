page 50202 "Customer Feedback Card"
{
    Caption = 'Customer Feedback Card';
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "CustomerFeedback";

    layout
    {
        area(Content)
        {
            group(GroupName)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Customer No."; Rec."Customer No.")
                {
                    ApplicationArea = All;
                }
                field(Rating; Rec.Rating)
                {
                    ApplicationArea = All;
                }
                field(Comment; Rec.Comment)
                {
                    ApplicationArea = All;
                    Multiline = true;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ShowCustomerName)
            {
                Caption = 'Show Customer Name';
                ApplicationArea = All;
                trigger OnAction()
                var
                    Cust: Record Customer;
                begin
                    if Cust.Get(Rec."Customer No.") then
                        Message('Customer: %1', Cust.Name)
                    else
                        Message('Customer not found.');

                end;
            }
        }
    }

    var
        myInt: Integer;
}