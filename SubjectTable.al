table 50205 "Subject"
{
    Caption = 'Subject';
    DataClassification = CustomerContent;
    LookupPageId = "Subject List";
    DrillDownPageId = "Subject List";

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
        field(3; "Max Marks"; Decimal)
        {
            Caption = 'Max Marks';
            InitValue = 100;
            MinValue = 1;
        }
    }

    keys
    {
        key(PK; Code) { Clustered = true; }
    }
}