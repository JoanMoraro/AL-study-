page 50203 "Staff Photo FactBox"
{
    Caption = 'Photo';
    PageType = CardPart;
    SourceTable = "Staff Member";

    layout
    {
        area(Content)
        {
            field(Picture; Rec.Picture)
            {
                ApplicationArea = All;
                ShowCaption = false;
            }
            field("Full Name"; Rec."Full Name")
            {
                ApplicationArea = All;
            }
            field("Job Title"; Rec."Job Title")
            {
                ApplicationArea = All;
            }
        }
    }
}