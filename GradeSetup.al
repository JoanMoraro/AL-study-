table 50204 "Grade Setup"
{
    Caption = 'Grade Setup';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "From %"; Decimal)
        {
            Caption = 'From %';
            MinValue = 0;
            MaxValue = 100;
        }
        field(2; "To %"; Decimal)
        {
            Caption = 'To %';
            MinValue = 0;
            MaxValue = 100;

            trigger OnValidate()
            begin
                if "To %" < "From %" then
                    Error('To % cannot be less than From %.');
            end;
        }
        field(3; Grade; Code[10])
        {
            Caption = 'Grade';
            NotBlank = true;
        }
        field(4; Remark; Text[50])
        {
            Caption = 'Remark';
        }
    }

    keys
    {
        key(PK; "From %") { Clustered = true; }
    }
}