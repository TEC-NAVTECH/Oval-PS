codeunit 50112 "Project Change Tracker"
{
    local procedure MarkJobOutdated(JobNo: Code[20]; TaskNo: Code[20])
    var
        Job: Record Job;
    begin
        if JobNo = '' then
            exit;
        if TaskNo <> '' then
            if not (TaskNo in ['1100', '1200', '2100', '2200', '2500', '2600', '3000', '4000', '5000']) then
                exit;
        if job.Get(JobNo) and (Job."PIC Balance Updated") then begin
            Job."PIC Balance Updated" := false;
            Job.Modify(false);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Job Planning Line", 'OnAfterInsertEvent', '', false, false)]
    local procedure PlanLineOnAfterInsert(var Rec: Record "Job Planning Line"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary() then
            exit;
        MarkJobOutdated(Rec."Job No.", Rec."Job Task No.");
    end;

    [EventSubscriber(ObjectType::Table, Database::"Job Planning Line", 'OnAfterModifyEvent', '', false, false)]
    local procedure PlanLineOnAfterModify(var Rec: Record "Job Planning Line"; var xRec: Record "Job Planning Line"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary() then
            exit;
        MarkJobOutdated(Rec."Job No.", Rec."Job Task No.");
    end;

    [EventSubscriber(ObjectType::Table, Database::"Job Planning Line", 'OnAfterDeleteEvent', '', false, false)]
    local procedure PlanLineOnAfterDelete(var Rec: Record "Job Planning Line"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary() then
            exit;
        MarkJobOutdated(Rec."Job No.", Rec."Job Task No.");
    end;

    [EventSubscriber(ObjectType::Table, Database::"Job Ledger Entry", 'OnAfterInsertEvent', '', false, false)]
    local procedure LedgerOnAfterInsert(var Rec: Record "Job Ledger Entry"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary() then
            exit;
        if Rec."Entry Type" <> Rec."Entry Type"::Usage then
            exit;
        MarkJobOutdated(Rec."Job No.", Rec."Job Task No.");
    end;

    [EventSubscriber(ObjectType::Table, Database::"Job Ledger Entry", 'OnAfterModifyEvent', '', false, false)]
    local procedure LedgerOnAfterModify(var Rec: Record "Job Ledger Entry"; var xRec: Record "Job Ledger Entry"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary() then
            exit;
        if Rec."Entry Type" <> Rec."Entry Type"::Usage then
            exit;
        MarkJobOutdated(Rec."Job No.", Rec."Job Task No.");
    end;

    [EventSubscriber(ObjectType::Table, Database::"Job Ledger Entry", 'OnAfterDeleteEvent', '', false, false)]
    local procedure LedgerOnAfterDelete(var Rec: Record "Job Ledger Entry"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary() then
            exit;
        if Rec."Entry Type" <> Rec."Entry Type"::Usage then
            exit;
        MarkJobOutdated(Rec."Job No.", Rec."Job Task No.");
    end;

    [EventSubscriber(ObjectType::Table, Database::PIC, 'OnAfterInsertEvent', '', false, false)]
    local procedure PICOnAfterInsert(var Rec: Record PIC; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary() then
            exit;
        MarkJobOutdated(Rec."Project Code", '');
    end;

    [EventSubscriber(ObjectType::Table, Database::PIC, 'OnAfterModifyEvent', '', false, false)]
    local procedure PICOnAfterModify(var Rec: Record PIC; var xRec: Record PIC; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary() then
            exit;
        MarkJobOutdated(Rec."Project Code", '');
    end;

    [EventSubscriber(ObjectType::Table, Database::PIC, 'OnAfterDeleteEvent', '', false, false)]
    local procedure PICOnAfterDelete(var Rec: Record PIC; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary() then
            exit;
        MarkJobOutdated(Rec."Project Code", '');
    end;
}