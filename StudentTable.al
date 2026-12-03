table 50206 "Student"
{
    Caption = 'Student';
    DataClassification = CustomerContent;
    LookupPageId = "Student List";
    DrillDownPageId = "Student List";

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            NotBlank = true;
            TableRelation = "No. Series";

        }

        field(2; Name; Text[100])
        {
            Caption = 'Name';
        }
        field(3; "Class Code"; Code[20])
        {
            Caption = 'Class Code';
            TableRelation = "Class";
        }
        field(4; Photo; Media)
        {
            Caption = 'Photo';
        }
        field(5; Left; Boolean)
        {
            Caption = 'Left';
        }
    }

    keys
    {
        key(PK; "No.") { Clustered = true; }
        key(Class; "Class Code") { }
    }

    trigger OnInsert()
    var
        SchoolSetup: Record "School Setup";
        NoSeries: Codeunit "No. Series";
    begin
        if "No." = '' then begin
            if not SchoolSetup.Get() then
                Error('Open School Setup and choose a Student Nos. series first.');
            SchoolSetup.TestField("Student Nos.");
            "No." := NoSeries.GetNextNo(SchoolSetup."Student Nos.");
        end;
    end;
}