page 50231 "Marks Entry"
{
    Caption = 'Marks Entry';
    PageType = List;
    SourceTable = "Student Mark";
    InsertAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            group(Selection)
            {
                field(ExamCodeCtrl; ExamCode)
                {
                    ApplicationArea = All;
                    Caption = 'Exam';
                    Editable = false;
                }
                field(SubjectCodeCtrl; SubjectCode)
                {
                    ApplicationArea = All;
                    Caption = 'Subject';
                    Editable = false;
                }
                field(ClassCodeCtrl; ClassCode)
                {
                    ApplicationArea = All;
                    Caption = 'Class';
                    TableRelation = Class.Code;

                    trigger OnValidate()
                    begin
                        ApplyClass();
                    end;
                }
            }
            repeater(Lines)
            {
                field("Student No."; Rec."Student No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(StudentName; StudentName)
                {
                    ApplicationArea = All;
                    Caption = 'Name';
                    Editable = false;
                }
                field(Marks; Rec.Marks) { ApplicationArea = All; }
                field(Absent; Rec.Absent) { ApplicationArea = All; }
                field(Entered; Rec.Entered) { ApplicationArea = All; }
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.SetRange("Exam Code", ExamCode);
        Rec.SetRange("Subject Code", SubjectCode);
    end;

    trigger OnAfterGetRecord()
    var
        Student: Record Student;
    begin
        Clear(StudentName);
        if Student.Get(Rec."Student No.") then
            StudentName := Student.Name;
    end;

    procedure SetContext(NewExamCode: Code[20]; NewSubjectCode: Code[20])
    begin
        ExamCode := NewExamCode;
        SubjectCode := NewSubjectCode;
    end;

    local procedure ApplyClass()
    var
        ResultsMgt: Codeunit "Results Management";
    begin
        if ClassCode = '' then
            exit;
        ResultsMgt.GenerateMarkLines(ExamCode, SubjectCode, ClassCode);
        Rec.Reset();
        Rec.SetRange("Exam Code", ExamCode);
        Rec.SetRange("Subject Code", SubjectCode);
        Rec.SetRange("Class Code", ClassCode);
        CurrPage.Update(false);
    end;

    var
        ExamCode: Code[20];
        SubjectCode: Code[20];
        ClassCode: Code[20];
        StudentName: Text[100];
}