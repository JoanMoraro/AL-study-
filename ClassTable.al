table 50201 "Class"
{
    Caption = 'Class';
    DataClassification = CustomerContent;
    LookupPageId = "Class List";
    DrillDownPageId = "Class List";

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
        field(3; Year; Integer)
        {
            Caption = 'Year';
        }
    }

    keys
    {
        key(PK; Code) { Clustered = true; }
    }
}