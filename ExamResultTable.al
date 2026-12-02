table 50210 "Exam Result"
{
    Caption = 'Exam Result';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Exam Code"; Code[20]) { Caption = 'Exam Code'; TableRelation = "Exam"; }
        field(2; "Student No."; Code[20]) { Caption = 'Student No.'; TableRelation = "Student"; }
        field(3; "Class Code"; Code[20]) { Caption = 'Class Code'; TableRelation = "Class"; }
        field(4; Total; Decimal) { Caption = 'Total'; DecimalPlaces = 0 : 2; }
        field(5; "Average %"; Decimal) { Caption = 'Average %'; DecimalPlaces = 0 : 2; }
        field(6; Grade; Code[10]) { Caption = 'Grade'; }
        field(7; "Class Rank"; Integer) { Caption = 'Class Rank'; }
        field(8; "Subjects Counted"; Integer) { Caption = 'Subjects Counted'; }
        field(9; "Student Name"; Text[100])
        {
            Caption = 'Student Name';
            FieldClass = FlowField;
            CalcFormula = lookup("Student".Name where("No." = field("Student No.")));
            Editable = false;
        }
        field(10; "Exam Name"; Text[100])
        {
            Caption = 'Exam Name';
            FieldClass = FlowField;
            CalcFormula = lookup("Exam".Name where(Code = field("Exam Code")));
            Editable = false;
        }
    }

    keys
    {
        key(PK; "Exam Code", "Student No.") { Clustered = true; }
        key(ByAverage; "Exam Code", "Class Code", "Average %") { }
        key(ByRank; "Exam Code", "Class Code", "Class Rank") { }
    }
}