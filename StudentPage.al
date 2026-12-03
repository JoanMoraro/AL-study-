page 50206 "Student Card"
{
    Caption = 'Student Card';
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Student";

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("No."; Rec."No.") { ApplicationArea = All; }
                field(Name; Rec.Name) { ApplicationArea = All; }
                field("Class Code"; Rec."Class Code") { ApplicationArea = All; }
                field(Left; Rec.Left) { ApplicationArea = All; }
            }
            part(Results; "Student Results Part")
            {
                ApplicationArea = All;
                Caption = 'Exam Results';
                SubPageLink = "Student No." = field("No.");
            }
        }

        area(FactBoxes)
        {
            part(Picture; "Student Picture")
            {
                ApplicationArea = All;
                SubPageLink = "No." = field("No.");
            }
        }
    }
}