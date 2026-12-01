table 50201 "CustomerFeedback"
{
    DataClassification = CustomerContent;
    Caption = 'Customer Feedback';
    LookupPageId = "Customer Feedback Card";
    DrillDownPageId = "Customer Feedback Card";



    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
        }
        field(2; "Customer No."; Code[20])
        {
            Caption = 'Customer No.';
            TableRelation = Customer;
        }
        field(3; Comment; Text[250])
        {
            Caption = 'Comment';
        }
        field(4; Rating; Integer)
        {
            Caption = 'Rating';
            MinValue = 1;
            MaxValue = 2;
        }

    }


    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;

    trigger OnInsert()
    begin

    end;

    trigger OnModify()
    begin

    end;

    trigger OnDelete()
    begin

    end;

    trigger OnRename()
    begin

    end;

}
