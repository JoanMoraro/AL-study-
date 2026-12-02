table 50202 "Exam"
{
    Caption = 'Exam';
    DataClassification = CustomerContent;
    LookupPageId = "Exam List";
    DrillDownPageId = "Exam List";

    fields
    {
        field(1; Code; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
        }
        field(2; Name; Text[100])
        {
            Caption = 'Name';
        }
        field(3; Date; Date)
        {
            Caption = 'Date';
        }
    }

    keys
    {
        key(PK; Code) { Clustered = true; }
    }
}