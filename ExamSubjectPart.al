page 50233 "Exam Subjects Part"
{
    Caption = 'Subjects';
    PageType = ListPart;
    SourceTable = Subject;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                    ApplicationArea = All;

                    trigger OnDrillDown()
                    begin
                        OpenMarks();
                    end;
                }
                field(Name; Rec.Name) { ApplicationArea = All; }
                field("Max Marks"; Rec."Max Marks") { ApplicationArea = All; }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(EnterMarks)
            {
                ApplicationArea = All;
                Caption = 'Enter Marks';
                Image = Edit;

                trigger OnAction()
                begin
                    OpenMarks();
                end;
            }
        }
    }

    procedure SetExam(NewExamCode: Code[20])
    begin
        CurrExamCode := NewExamCode;
    end;

    local procedure OpenMarks()
    var
        MarksEntry: Page "Marks Entry";
    begin
        MarksEntry.SetContext(CurrExamCode, Rec.Code);
        MarksEntry.Run();
    end;

    var
        CurrExamCode: Code[20];
}