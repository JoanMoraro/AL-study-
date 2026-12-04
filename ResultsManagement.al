codeunit 50200 "Results Management"
{
    procedure BuildClassResults(ExamCode: Code[20]; ClassCode: Code[20])
    var
        Student: Record "Student";
        Result: Record "Exam Result";
    begin
        // Clear old results so the procedure can be run again safely
        Result.SetRange("Exam Code", ExamCode);
        Result.SetRange("Class Code", ClassCode);
        Result.DeleteAll();

        Student.SetRange("Class Code", ClassCode);
        Student.SetRange(Left, false);
        if Student.FindSet() then
            repeat
                CalculateStudent(ExamCode, Student);
            until Student.Next() = 0;

        AssignRanks(ExamCode, ClassCode);
    end;

    procedure CalculateStudent(ExamCode: Code[20]; Student: Record "Student")
    var
        Subject: Record "Subject";
        Mark: Record "Student Mark";
        Result: Record "Exam Result";
        TotalMarks: Decimal;
        TotalPercent: Decimal;
        Counted: Integer;
    begin
        if Subject.FindSet() then
            repeat
                // Missing marks block the calculation
                if not Mark.Get(ExamCode, Student."No.", Subject.Code) then
                    Error('%1 (%2) has no mark line for %3. Add it, or tick Absent.',
                        Student.Name, Student."No.", Subject.Name);

                // Absent is left out, not counted as zero
                if not Mark.Absent then begin
                    TotalMarks += Mark.Marks;
                    TotalPercent += Mark.Marks / Subject."Max Marks" * 100;
                    Counted += 1;
                end;
            until Subject.Next() = 0;

        Result.Init();
        Result."Exam Code" := ExamCode;
        Result."Student No." := Student."No.";
        Result."Class Code" := Student."Class Code";
        Result.Total := TotalMarks;
        Result."Subjects Counted" := Counted;
        if Counted > 0 then begin
            Result."Average %" := Round(TotalPercent / Counted, 0.01);
            Result.Grade := GetGrade(Result."Average %");
        end;
        Result.Insert();
    end;

    procedure AssignRanks(ExamCode: Code[20]; ClassCode: Code[20])
    var
        Result: Record "Exam Result";
        Position: Integer;
        CurrentRank: Integer;
        PreviousAverage: Decimal;
    begin
        Result.SetRange("Exam Code", ExamCode);
        Result.SetRange("Class Code", ClassCode);
        Result.SetCurrentKey("Exam Code", "Class Code", "Average %");
        Result.Ascending(false);

        if Result.FindSet(true) then
            repeat
                Position += 1;
                if (Position = 1) or (Result."Average %" <> PreviousAverage) then
                    CurrentRank := Position;
                Result."Class Rank" := CurrentRank;
                Result.Modify();
                PreviousAverage := Result."Average %";
            until Result.Next() = 0;
    end;

    procedure GetGrade(Percent: Decimal): Code[10]
    var
        GradeSetup: Record "Grade Setup";
    begin
        GradeSetup.SetFilter("From %", '<=%1', Percent);
        if GradeSetup.FindLast() then
            exit(GradeSetup.Grade);
    end;


    procedure GenerateMarkLines(ExamCode: Code[20]; SubjectCode: Code[20]; ClassCode: Code[20])
    var
        Student: Record Student;
        Mark: Record "Student Mark";
    begin
        Student.SetRange("Class Code", ClassCode);
        Student.SetRange(Left, false);
        if Student.FindSet() then
            repeat
                if not Mark.Get(ExamCode, Student."No.", SubjectCode) then begin
                    Mark.Init();
                    Mark."Exam Code" := ExamCode;
                    Mark."Student No." := Student."No.";
                    Mark."Subject Code" := SubjectCode;
                    Mark.Insert(true);
                end;
            until Student.Next() = 0;
    end;

}