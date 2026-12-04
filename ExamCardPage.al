page 50232 "Exam Card"
{
    Caption = 'Exam Card';
    PageType = Card;
    SourceTable = Exam;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field(Code; Rec.Code) { ApplicationArea = All; }
                field(Name; Rec.Name) { ApplicationArea = All; }
            }
            part(Subjects; "Exam Subjects Part")
            {
                ApplicationArea = All;
                Caption = 'Subjects';
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        CurrPage.Subjects.Page.SetExam(Rec.Code);
    end;
}