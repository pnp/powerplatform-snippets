# Adaptive Input

A responsive multi-purpose input component supporting text, comments, choices, code snippets, and image uploads.

![adaptive-input](./assets/adaptive-input.gif)

## Authors

Snippet|Author
--------|---------
Adaptive Input | [Steve Bourdin](https://github.com/SteveBourdin) ([LinkedIn](https://www.linkedin.com/in/steve-bourdin-ab998762/))

## Minimal path to awesome

1. Open a canvas app in **Power Apps**.
2. Copy the contents of the **[YAML file](./source/adaptive-input.yaml)**.
3. Paste the YAML into the components section of the tree view.
4. Add the `comp_input` component to a screen.
5. Configure the component's properties for your use case:
   - Set `InputType` to one of the values returned by `AvaibleType()`: `Input`, `Comment`, `Choice`, `Code`, or `Photo`. The default is `Choice`.
   - For `Choice`, set `Items` to records with `Name`, `Value`, `Color`, and `Description` fields. `Value` supplies the image and `Color` supplies its background.
   - For `Photo`, set `Items` to the initial images. To start empty, use `Filter(Table({Name: "", Value: "", Color: "", Description: ""}), false)`; the default items are choice examples.
   - Set `Default` to the initial text or, for `Choice`, the name of the default item.
   - Set `DisplayMode` to `DisplayMode.Edit` to allow interaction.
   - Set `Width` to `Parent.Width`, or another responsive formula, to follow the available width.
6. Use the `Value`, `ItemsValue`, `Selected`, and `RequiredOk` outputs as appropriate. `Value` returns text or the selected choice name; `ItemsValue` contains the photo collection and `Selected` returns the selected photo.

## Code

**[YAML file](./source/adaptive-input.yaml)**

## Disclaimer

**THIS CODE IS PROVIDED *AS IS* WITHOUT WARRANTY OF ANY KIND, EITHER EXPRESS OR IMPLIED, INCLUDING ANY IMPLIED WARRANTIES OF FITNESS FOR A PARTICULAR PURPOSE, MERCHANTABILITY, OR NON-INFRINGEMENT.**

<img src="https://m365-visitor-stats.azurewebsites.net/powerplatform-snippets/power-apps/adaptive-input" aria-hidden="true" />
