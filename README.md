# LEARNWITHDEMOEXTENSION

PACKTDEMOEXTENSION is a Microsoft Dynamics 365 Business Central AL extension that demonstrates customer categorization, promotional gift campaigns, sales-order integration, and extension setup.

## Features

- Create and manage customer categories.
- Assign categories to customers from the Customer Card and Customer List.
- Block categories and prevent posting for customers in blocked categories.
- Configure newsletter eligibility and free-gift availability for categories.
- Create gift campaigns for a customer category and item.
- Define campaign validity dates, minimum order quantity, gift quantity, and active/inactive status.
- Add eligible free-gift lines to a Sales Order.
- Receive a warning when an order is close to a campaign's minimum quantity.
- Configure extension-level vendor rate, gift tolerance, and default item charge values.

## Requirements

- Microsoft Dynamics 365 Business Central application version 25 or later.
- AL extension development environment.
- A Business Central sandbox or on-premises environment compatible with AL runtime 14.0.
- Microsoft_System, Microsoft_System Application, Microsoft_Base Application, Microsoft_Application, and Microsoft_Business Foundation symbols for the target environment.

## Project Structure

- `app.json` - extension metadata, dependencies, runtime, and object ID range.
- `src/CustomerCategory/` - customer category tables, pages, codeunits, enum, and customer/item ledger extensions.
- `src/Gifts/` - gift campaign table and page, sales-order integration, and gift management codeunit.
- `Translations/` - generated translation source file.
- `.vscode/launch.json` - Business Central cloud sandbox launch configuration.

## Object ID Range

The extension uses object IDs from `50100` through `59999`.

## Development

1. Open the project in Visual Studio Code with the AL Language extension installed.
2. Download symbols for the target Business Central environment.
3. Build the extension with the AL build command.
4. Use the `Microsoft cloud sandbox` configuration in `.vscode/launch.json` to publish and debug the extension.

## Generated Files

The compiled extension package is named `Default Publisher_PACKTDEMOEXTENSION_1.0.0.0.app`. The `.app` file and AL package cache folders are excluded by the project `.gitignore`.
