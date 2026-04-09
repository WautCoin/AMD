codeunit 50000 "AMD Mgt."
{
    procedure GetAMDSetup(var AMDSetup: Record "AMD Setup")
    begin
        AMDSetup.Reset();
        if not AMDSetup.Get() then begin
            AMDSetup.Init();
            AMDSetup.Insert();
        end;
    end;

    procedure CreateAMD(Name: Text[100]; Description: Text[250]): Code[20]
    var
        AMD: Record "AMD";
        NoSeries: Record "No. Series";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        AMDNoSeriesCode: Code[20];
    begin
        AMDNoSeriesCode := 'AMD';
        if not NoSeries.Get(AMDNoSeriesCode) then
            Error('Number series %1 does not exist. Please configure the AMD number series before creating entries.', AMDNoSeriesCode);

        AMD.Init();
        AMD."No." := NoSeriesMgt.GetNextNo(AMDNoSeriesCode, Today(), true);
        AMD.Name := Name;
        AMD.Description := Description;
        AMD.Status := AMD.Status::Open;
        AMD.Insert(true);
        exit(AMD."No.");
    end;

    procedure CloseAMD(AMDNo: Code[20])
    var
        AMD: Record "AMD";
    begin
        if not AMD.Get(AMDNo) then
            Error('AMD entry %1 does not exist.', AMDNo);
        AMD.Status := AMD.Status::Closed;
        AMD.Modify(true);
    end;
}
