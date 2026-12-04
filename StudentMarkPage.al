table 50207 "Student Marks"   // keep your existing table ID
{
    Caption = 'Student Mark';

    fields
    {
        field(1; "Exam Code"; Code[20])
        {
            TableRelation = Exam.Code;
        }
        field(2; "Student No."; Code[20])
        {
            TableRelation = Student."No.";
        }
        field(3; "Subject Code"; Code[20])
        {
            TableRelation = Subject.Code;
        }
        field(4; Marks; Decimal)
        {
            trigger OnValidate()
            var
                Subject: Record Subject;
            begin
                if Marks < 0 then
                    Error('Marks cannot be negative.');
                if Subject.Get("Subject Code") then
                    if Marks > Subject."Max Marks" then
                        Error('Marks cannot exceed %1 for %2.', Subject."Max Marks", Subject.Name);
                Entered := true;
            end;
        }
        field(5; Absent; Boolean)
        {
            trigger OnValidate()
            begin
                if Absent then begin
                    Marks := 0;
                    Entered := true;
                end else
                    Entered := false;
            end;
        }
        field(6; "Student Name"; Text[100])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Student.Name where("No." = field("Student No.")));
            Editable = false;
        }
        field(10; "Class Code"; Code[20])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Student."Class Code" where("No." = field("Student No.")));
            Editable = false;
        }
        field(11; Entered; Boolean)
        {
            Editable = false;
        }
    }

    keys
    {
        key(PK; "Exam Code", "Student No.", "Subject Code") { Clustered = true; }
    }
}