page 50208 "Student List"
{
    Caption = 'Students';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Student";
    CardPageId = "Student Card";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.") { ApplicationArea = All; }
                field(Name; Rec.Name) { ApplicationArea = All; }
                field("Class Code"; Rec."Class Code") { ApplicationArea = All; }
                field(Left; Rec.Left) { ApplicationArea = All; }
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