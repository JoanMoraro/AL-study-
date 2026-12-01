page 50200 "Staff Member Card"
{
    Caption = 'Staff Member';
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Staff Member";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.") { ApplicationArea = All; }
                field("First Name"; Rec."First Name") { ApplicationArea = All; }
                field("Last Name"; Rec."Last Name") { ApplicationArea = All; }
                field("Full Name"; Rec."Full Name") { ApplicationArea = All; }
                field("Job Title"; Rec."Job Title") { ApplicationArea = All; }
                field(Department; Rec.Department) { ApplicationArea = All; }
                field(Blocked; Rec.Blocked) { ApplicationArea = All; }
            }
            group(Contact)
            {
                Caption = 'Contact';
                field("E-Mail"; Rec."E-Mail") { ApplicationArea = All; }
                field("Phone No."; Rec."Phone No.") { ApplicationArea = All; }
                field(Address; Rec.Address) { ApplicationArea = All; }
                field(City; Rec.City) { ApplicationArea = All; }
            }
            group(Employment)
            {
                Caption = 'Employment';
                field("Date of Birth"; Rec."Date of Birth") { ApplicationArea = All; }
                field("Hire Date"; Rec."Hire Date") { ApplicationArea = All; }
            }
        }
        area(FactBoxes)
        {
            part(Photo; "Staff Photo FactBox")
            {
                ApplicationArea = All;
                SubPageLink = "No." = field("No.");
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ImportPhoto)
            {
                Caption = 'Import Photo';
                ApplicationArea = All;
                Image = Import;

                trigger OnAction()
                var
                    InStr: InStream;
                    FileName: Text;
                begin
                    if UploadIntoStream('Select a photo', '', '', FileName, InStr) then begin
                        Clear(Rec.Picture);
                        Rec.Picture.ImportStream(InStr, FileName);
                        Rec.Modify(true);
                        CurrPage.Update(false);
                    end;
                end;
            }
            action(RemovePhoto)
            {
                Caption = 'Remove Photo';
                ApplicationArea = All;
                Image = Delete;

                trigger OnAction()
                begin
                    if not Confirm('Remove the photo?', false) then
                        exit;
                    Clear(Rec.Picture);
                    Rec.Modify(true);
                    CurrPage.Update(false);
                end;
            }
        }
    }
}