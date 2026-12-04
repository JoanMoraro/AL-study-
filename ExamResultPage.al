page 50210 "Exam Results"
{
    Caption = 'Exam Results';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Tasks;
    SourceTable = "Exam Result";


    layout
    {
        area(Content)
        {
            group(Select)
            {
                field(ExamFilter; ExamCodeFilter)
                {
                    Caption = 'Exam';
                    ApplicationArea = All;
                    TableRelation = "Exam";

                    trigger OnValidate()
                    begin
                        ApplyFilters();
                    end;
                }
                field(ClassFilter; ClassCodeFilter)
                {
                    Caption = 'Class';
                    ApplicationArea = All;
                    TableRelation = "Class";

                    trigger OnValidate()
                    begin
                        ApplyFilters();
                    end;
                }

            }

            group(Statistics)
            {
                Caption = 'Class Statistics';

                field(StudentCountField; StudentCount)
                {
                    Caption = 'Students Ranked';
                    ApplicationArea = All;
                    Editable = false;
                }
                field(ClassMeanField; ClassMean)
                {
                    Caption = 'Class Mean %';
                    ApplicationArea = All;
                    Editable = false;
                    DecimalPlaces = 0 : 2;
                }
                field(HighestField; HighestAvg)
                {
                    Caption = 'Highest Average %';
                    ApplicationArea = All;
                    Editable = false;
                    DecimalPlaces = 0 : 2;
                }
                field(LowestField; LowestAvg)
                {
                    Caption = 'Lowest Average %';
                    ApplicationArea = All;
                    Editable = false;
                    DecimalPlaces = 0 : 2;
                }
                field(ClassTotalField; ClassTotal)
                {
                    Caption = 'Class Total Marks';
                    ApplicationArea = All;
                    Editable = false;
                    DecimalPlaces = 0 : 2;
                }
                field(PassMarkField; PassMark)
                {
                    Caption = 'Pass Mark %';
                    ApplicationArea = All;
                    DecimalPlaces = 0 : 2;

                    trigger OnValidate()
                    begin
                        CalcStatistics();
                    end;
                }
                field(PassRateField; PassRate)
                {
                    Caption = 'Pass Rate %';
                    ApplicationArea = All;
                    Editable = false;
                    DecimalPlaces = 0 : 2;
                }
            }
            repeater(Group)
            {
                Editable = false;

                field("Exam Code"; Rec."Exam Code") { ApplicationArea = All; Visible = false; }
                field("Exam Name"; Rec."Exam Name") { ApplicationArea = All; Visible = false; }
                field("Class Code"; Rec."Class Code") { ApplicationArea = All; Visible = false; }
                field("Class Rank"; Rec."Class Rank") { ApplicationArea = All; }
                field("Student No."; Rec."Student No.") { ApplicationArea = All; }
                field("Student Name"; Rec."Student Name") { ApplicationArea = All; }
                field(Total; Rec.Total) { ApplicationArea = All; }
                field("Average %"; Rec."Average %") { ApplicationArea = All; }
                field(Grade; Rec.Grade) { ApplicationArea = All; }
                field("Subjects Counted"; Rec."Subjects Counted") { ApplicationArea = All; Visible = false; }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(CalculateResults)
            {
                Caption = 'Calculate Results';
                ApplicationArea = All;
                Image = Calculate;
                Promoted = true;
                PromotedCategory = Process;
                PromotedOnly = true;

                trigger OnAction()
                var
                    ResultsMgt: Codeunit "Results Management";
                begin
                    if (ExamCodeFilter = '') or (ClassCodeFilter = '') then
                        Error('Select an exam and a class first.');
                    ResultsMgt.BuildClassResults(ExamCodeFilter, ClassCodeFilter);
                    ApplyFilters();
                end;
            }

            action(ExportToExcel)
            {
                Caption = 'Export to Excel';
                ApplicationArea = All;
                Image = ExportToExcel;
                Promoted = true;
                PromotedCategory = Process;
                PromotedOnly = true;

                trigger OnAction()
                begin
                    if (ExamCodeFilter = '') or (ClassCodeFilter = '') then
                        Error('Select an exam and a class first.');
                    ExportResults();
                end;
            }

            action(PrintRanking)
            {
                Caption = 'Print Class Ranking';
                ApplicationArea = All;
                Image = Report;

                trigger OnAction()
                begin
                    Report.Run(Report::"Class Ranking");
                end;
            }

        }


    }

    var
        ExamCodeFilter: Code[20];
        ClassCodeFilter: Code[20];
        SubjectCodeFilter: Code[20];
        StudentCount: Integer;
        ClassMean: Decimal;
        HighestAvg: Decimal;
        LowestAvg: Decimal;
        ClassTotal: Decimal;
        PassMark: Decimal;
        PassRate: Decimal;

    trigger OnOpenPage()
    begin
        Rec.SetCurrentKey("Exam Code", "Class Code", "Class Rank");
        Rec.SetRange("Exam Code", '');
    end;

    local procedure ApplyFilters()
    begin
        Rec.SetCurrentKey("Exam Code", "Class Code", "Class Rank");
        Rec.SetRange("Exam Code", ExamCodeFilter);
        Rec.SetRange("Class Code", ClassCodeFilter);
        CalcStatistics();
        CurrPage.Update(false);
    end;


    local procedure CalcStatistics()
    var
        Result: Record "Exam Result";
        SumAvg: Decimal;
        Passed: Integer;
    begin
        StudentCount := 0;
        ClassMean := 0;
        HighestAvg := 0;
        LowestAvg := 0;
        ClassTotal := 0;
        PassRate := 0;

        Result.SetRange("Exam Code", ExamCodeFilter);
        Result.SetRange("Class Code", ClassCodeFilter);
        Result.SetFilter("Subjects Counted", '>0');

        if Result.FindSet() then begin
            LowestAvg := Result."Average %";
            repeat
                StudentCount += 1;
                SumAvg += Result."Average %";
                ClassTotal += Result.Total;
                if Result."Average %" > HighestAvg then
                    HighestAvg := Result."Average %";
                if Result."Average %" < LowestAvg then
                    LowestAvg := Result."Average %";
                if Result."Average %" >= PassMark then
                    Passed += 1;
            until Result.Next() = 0;

            ClassMean := Round(SumAvg / StudentCount, 0.01);
            PassRate := Round(Passed / StudentCount * 100, 0.01);
        end;
    end;

    local procedure ExportResults()
    var
        Result: Record "Exam Result";
        ExcelBuf: Record "Excel Buffer" temporary;
        Exam: Record "Exam";
    begin
        CalcStatistics();
        Exam.Get(ExamCodeFilter);

        // Title rows
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn(Exam.Name + ' - Class ' + ClassCodeFilter, false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);

        // Column headings
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('Rank', false, '', true, false, true, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Student No.', false, '', true, false, true, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Name', false, '', true, false, true, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Total', false, '', true, false, true, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Average %', false, '', true, false, true, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Grade', false, '', true, false, true, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Subjects Counted', false, '', true, false, true, '', ExcelBuf."Cell Type"::Text);

        // Data rows, in rank order
        Result.SetCurrentKey("Exam Code", "Class Code", "Class Rank");
        Result.SetRange("Exam Code", ExamCodeFilter);
        Result.SetRange("Class Code", ClassCodeFilter);
        if Result.FindSet() then
            repeat
                Result.CalcFields("Student Name");
                ExcelBuf.NewRow();
                ExcelBuf.AddColumn(Result."Class Rank", false, '', false, false, false, '0', ExcelBuf."Cell Type"::Number);
                ExcelBuf.AddColumn(Result."Student No.", false, '', false, false, false, '@', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn(Result."Student Name", false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn(Result.Total, false, '', false, false, false, '0.00', ExcelBuf."Cell Type"::Number);
                ExcelBuf.AddColumn(Result."Average %", false, '', false, false, false, '0.00', ExcelBuf."Cell Type"::Number);
                ExcelBuf.AddColumn(Result.Grade, false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn(Result."Subjects Counted", false, '', false, false, false, '0', ExcelBuf."Cell Type"::Number);
            until Result.Next() = 0;

        // Statistics footer
        ExcelBuf.NewRow();
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('Class Statistics', false, '', true, false, true, '', ExcelBuf."Cell Type"::Text);
        AddStatRow(ExcelBuf, 'Students Ranked', StudentCount, '0');
        AddStatRow(ExcelBuf, 'Class Mean %', ClassMean, '0.00');
        AddStatRow(ExcelBuf, 'Highest Average %', HighestAvg, '0.00');
        AddStatRow(ExcelBuf, 'Lowest Average %', LowestAvg, '0.00');
        AddStatRow(ExcelBuf, 'Class Total Marks', ClassTotal, '0.00');
        AddStatRow(ExcelBuf, 'Pass Mark %', PassMark, '0.00');
        AddStatRow(ExcelBuf, 'Pass Rate %', PassRate, '0.00');

        ExcelBuf.CreateNewBook('Results');
        ExcelBuf.WriteSheet('Results', CompanyName(), UserId());
        ExcelBuf.CloseBook();
        ExcelBuf.SetFriendlyFilename(ExamCodeFilter + '_' + ClassCodeFilter);
        ExcelBuf.OpenExcel();
    end;

    local procedure AddStatRow(var ExcelBuf: Record "Excel Buffer"; Label: Text; Value: Decimal; NumFormat: Text)
    begin
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn(Label, false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(Value, false, '', false, false, false, NumFormat, ExcelBuf."Cell Type"::Number);
    end;
}