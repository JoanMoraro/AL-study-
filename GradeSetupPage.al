page 50204 "Grade Setup"
{
    Caption = 'Grade Setup';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Grade Setup";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("From %"; Rec."From %") { ApplicationArea = All; }
                field("To %"; Rec."To %") { ApplicationArea = All; }
                field(Grade; Rec.Grade) { ApplicationArea = All; }
                field(Remark; Rec.Remark) { ApplicationArea = All; }
            }
        }
    }
}