page 50000 "AMD Setup"
{
    ApplicationArea = All;
    Caption = 'AMD Setup';
    PageType = Card;
    SourceTable = "AMD Setup";
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field(Enabled; Rec.Enabled)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether AMD is enabled.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies a description for the AMD setup.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(OpenAMD)
            {
                ApplicationArea = All;
                Caption = 'Open AMD';
                Image = Setup;
                ToolTip = 'Opens the AMD management page.';

                trigger OnAction()
                begin
                    Page.Run(Page::"AMD List");
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
    end;
}
