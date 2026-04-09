table 50000 "AMD Setup"
{
    Caption = 'AMD Setup';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
        }
        field(2; "Enabled"; Boolean)
        {
            Caption = 'Enabled';
        }
        field(3; "Description"; Text[250])
        {
            Caption = 'Description';
        }
    }

    keys
    {
        key(PK; "Primary Key")
        {
            Clustered = true;
        }
    }
}
