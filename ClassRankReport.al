report 50220 "Class Ranking"
{
    Caption = 'Class Ranking';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultRenderingLayout = ClassRankingRdlc;
    dataset
    {
        dataitem(ExamResult; "Exam Result")
        {
            DataItemTableView = sorting("Exam Code", "Class Code", "Class Rank");
            RequestFilterFields = "Exam Code", "Class Code";

            column(ExamCode; "Exam Code") { }
            column(ClassCode; "Class Code") { }
            column(ClassRank; "Class Rank") { }
            column(StudentNo; "Student No.") { }
            column(StudentName; StudentName) { }
            column(Total; Total) { }
            column(SubjectsCounted; "Subjects Counted") { }
            column(AveragePct; "Average %") { }
            column(Grade; Grade) { }

            trigger OnPreDataItem()
            begin
                if IsEmpty() then
                    Error('No results found. Run Build Class Results first.');
            end;

            trigger OnAfterGetRecord()
            var
                Student: Record Student;
            begin
                Clear(StudentName);
                if Student.Get("Student No.") then
                    StudentName := Student.Name;
            end;
        }
    }

    rendering
    {
        layout(ClassRankingRdlc)
        {
            Type = RDLC;
            LayoutFile = 'ClassRanking.rdlc';
        }
    }

    var
        StudentName: Text[100];
}
