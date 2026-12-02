page 50209 "Student Marks"
{
    Caption = 'Student Marks';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Tasks;
    SourceTable = "Student Mark";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Exam Code"; Rec."Exam Code") { ApplicationArea = All; }
                field("Student No."; Rec."Student No.") { ApplicationArea = All; }
                field("Student Name"; Rec."Student Name") { ApplicationArea = All; }
                field("Subject Code"; Rec."Subject Code") { ApplicationArea = All; }
                field(Marks; Rec.Marks) { ApplicationArea = All; }
                field(Absent; Rec.Absent) { ApplicationArea = All; }
            }
        }
    }
}