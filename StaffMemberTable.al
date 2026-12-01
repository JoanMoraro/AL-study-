table 50208 "Staff Member"
{
    Caption = 'Staff Member';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[10])
        {
            Caption = 'No.';
            DataClassification = ToBeClassified;
        }
        field(2; "First Name"; Text[50])
        {
            Caption = 'First Name';
            trigger OnValidate()
            begin
                UpdateFullName();
            end;
        }
        field(3; "Last Name"; Text[50])
        {
            Caption = 'Last Name';
        }
        field(4; "Full Name"; Text[100])
        {
            Caption = 'Full Name';
            Editable = false;
            trigger OnValidate()
            begin
                UpdateFullName();
            end;
        }
        field(5; "Job Title"; Text[50])
        {
            Caption = 'Job Title';
        }
        field(6; Department; Code[20])
        {
            Caption = 'Department';
        }
        field(7; "E-Mail"; Text[80])
        {
            Caption = 'E-Mail';
            ExtendedDatatype = EMail;
        }
        field(8; "Phone No."; Text[30])
        {
            Caption = 'Phone No.';
            ExtendedDatatype = PhoneNo;
        }
        field(9; Address; Text[100])
        {
            Caption = 'Address';
        }
        field(10; City; Text[50])
        {
            Caption = 'City';
        }
        field(11; "Date of Birth"; Date)
        {
            Caption = 'Date of Birth';
        }
        field(12; "Hire Date"; Date)
        {
            Caption = 'Hire Date';
        }
        field(13; Blocked; Boolean)
        {
            Caption = 'Blocked';
        }
        field(14; Picture; Media)
        {
            Caption = 'Picture';
        }
        field(15; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            TableRelation = "No. Series";
        }
    }

    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
    }

    local procedure UpdateFullName()
    begin
        "Full Name" := CopyStr(DelChr("First Name" + ' ' + "Last Name", '<>', ' '), 1, MaxStrLen("Full Name"));
    end;


    trigger OnInsert()
    var
        StaffSetup: Record "Staff Setup";
        NoSeries: Codeunit "No. Series";
    begin
        if "No." = '' then begin
            StaffSetup.Get();
            StaffSetup.TestField("Staff No.");
            "No. Series" := StaffSetup."Staff No.";
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;
        UpdateFullName();
    end;

    var
        myInt: Integer;






    trigger OnModify()
    begin
        UpdateFullName();
    end;

    trigger OnDelete()
    begin

    end;

    trigger OnRename()
    begin

    end;
}