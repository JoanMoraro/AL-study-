page 50207 "Student Picture"
{
    Caption = 'Picture';
    PageType = CardPart;
    SourceTable = "Student";

    layout
    {
        area(Content)
        {
            field(Photo; Rec.Photo)
            {
                ApplicationArea = All;
                ShowCaption = false;
                ToolTip = 'Student photo';
            }
        }
    }
}