table 50001 "AMD"
{
    Caption = 'AMD';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
        }
        field(2; "Name"; Text[100])
        {
            Caption = 'Name';
        }
        field(3; "Description"; Text[250])
        {
            Caption = 'Description';
        }
        field(4; "Status"; Enum "AMD Status")
        {
            Caption = 'Status';
        }
        field(5; "Created Date"; Date)
        {
            Caption = 'Created Date';
        }
    }

    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
    }

    trigger OnInsert()
    begin
        "Created Date" := Today();
    end;
}
