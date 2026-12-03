page 50211 "Student Results Part"
{
    Caption = 'Exam Results';
    PageType = ListPart;
    SourceTable = "Exam Result";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Exam Code"; Rec."Exam Code") { ApplicationArea = All; }
                field("Total"; Rec.Total) { ApplicationArea = All; }
                field("Average %"; Rec."Average %") { ApplicationArea = All; }
                field("Grade"; Rec.Grade) { ApplicationArea = All; }
                field("Class Rank"; Rec."Class Rank") { ApplicationArea = All; }
            }
        }
    }
}