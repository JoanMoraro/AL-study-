table 50209 "Student Mark"
{
    Caption = 'Student Mark';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Exam Code"; Code[20])
        {
            Caption = 'Exam Code';
            TableRelation = "Exam";
            NotBlank = true;
        }
        field(2; "Student No."; Code[20])
        {
            Caption = 'Student No.';
            TableRelation = "Student";
            NotBlank = true;
        }
        field(3; "Subject Code"; Code[20])
        {
            Caption = 'Subject Code';
            TableRelation = "Subject";
            NotBlank = true;
        }
        field(4; Marks; Decimal)
        {
            Caption = 'Marks';
            DecimalPlaces = 0 : 2;

            trigger OnValidate()
            begin
                ValidateMark();
            end;
        }
        field(5; Absent; Boolean)
        {
            Caption = 'Absent';

            trigger OnValidate()
            begin
                if Absent then
                    Marks := 0;
            end;
        }
        field(6; "Student Name"; Text[100])
        {
            Caption = 'Student Name';
            FieldClass = FlowField;
            CalcFormula = lookup("Student".Name where("No." = field("Student No.")));
            Editable = false;
        }
        field(7; "Class Code"; Code[20])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Student."Class Code" where("No." = field("Student No.")));
            Editable = false;
        }
        field(8; Entered; Boolean)
        {
            Editable = false;
        }
    }

    keys
    {
        key(PK; "Exam Code", "Student No.", "Subject Code") { Clustered = true; }
        key(BySubject; "Exam Code", "Subject Code", Marks) { }
    }

    procedure ValidateMark()
    var
        Subject: Record "Subject";
    begin
        if Absent and (Marks <> 0) then
            Error('A student marked Absent cannot have marks. Clear Absent first.');

        if Marks < 0 then
            Error('Marks cannot be negative.');

        if Subject.Get("Subject Code") then
            if Marks > Subject."Max Marks" then
                Error('Marks cannot be more than %1 for %2.', Subject."Max Marks", Subject.Name);
    end;
}