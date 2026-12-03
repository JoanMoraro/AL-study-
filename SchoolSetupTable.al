table 50216 "School Setup"
{
    Caption = 'School Setup';

    fields
    {
        field(1; "Primary Key"; Code[10]) { }
        field(2; "Student Nos."; Code[20])
        {
            TableRelation = "No. Series";
        }
    }

    keys
    {
        key(PK; "Primary Key") { Clustered = true; }
    }
}