# AMD

An extension for Microsoft Dynamics 365 Business Central.

## Overview

The AMD extension provides a foundation for managing AMD entries within Business Central, including setup, list, and card pages.

## Project Structure

```
src/
  AMD.Table.al            - Main AMD data table
  AMDSetup.Table.al       - AMD setup/configuration table
  AMDStatus.Enum.al       - AMD status enum (Open, In Progress, Closed)
  AMDCard.Page.al         - Card page for a single AMD entry
  AMDList.Page.al         - List page for all AMD entries
  AMDSetup.Page.al        - Setup/configuration page
  AMDMgt.Codeunit.al      - Management codeunit with helper functions
app.json                  - Extension manifest
```

## Requirements

- Microsoft Dynamics 365 Business Central 22.0 or later

## License

MIT

