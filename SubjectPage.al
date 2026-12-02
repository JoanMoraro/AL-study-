page 50205 "Subject List"
{
    Caption = 'Subjects';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Subject";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code) { ApplicationArea = All; }
                field(Name; Rec.Name) { ApplicationArea = All; }
                field("Max Marks"; Rec."Max Marks") { ApplicationArea = All; }
            }
        }
    }
}