# Validate quote request readiness

Use one Power Fx formula to show which part of a quote request needs attention and to control when the canvas app can submit the form. The formula checks the request title, the project selection, the site selection, and the form’s remaining required fields in that order.

![Six synthetic cases evaluated in the Microsoft Power Fx interpreter, with one ready and five blocked](./assets/preview.png)

The preview shows the actual output of the formula evaluated with the Microsoft Power Fx interpreter. It uses synthetic request data.

## Authors

Snippet | Author
--- | ---
Quote request readiness | [Dmytro Poliak](https://github.com/0DmytroPoliak0)

## Prerequisites

- A canvas app with a classic text input named `QuoteTitleInput`, single-select combo boxes named `ProjectPicker` and `SitePicker`, and an edit form named `RequestForm`.
- The selected project and site records need a numeric `ID` column. For a sample picker, set `Items` to a table such as `Table({ID: 1, Title: "Facility refresh"})`. Set its display field to `Title`.
- The readiness formula uses the form’s `Valid` property for other required fields. Use a development data source if you choose to test saving a request.

## Minimal path to awesome

1. Add the following bindings to **App → Formulas**. Adjust the control property names to match your app.

   ```powerfx
   QuoteTitle = QuoteTitleInput.Text;
   SelectedProjectId = ProjectPicker.Selected.ID;
   SelectedSiteId = SitePicker.Selected.ID;
   FormIsValid = RequestForm.Valid;
   ```

2. In the same property define `QuoteRequestReadiness` as a named formula. Copy the expression from [quote-readiness.fx](./quote-readiness.fx) after `QuoteRequestReadiness =` and add a semicolon after the closing parenthesis.
3. Set a label’s **Text** to `QuoteRequestReadiness.Message` and the submit button’s **DisplayMode** to the following expression.

   ```powerfx
   If(QuoteRequestReadiness.CanSubmit, DisplayMode.Edit, DisplayMode.Disabled)
   ```

4. Set the button’s **OnSelect** to `If(QuoteRequestReadiness.CanSubmit, SubmitForm(RequestForm))`. Keep the label visible so users can see what to fix.
5. Test a blank or whitespace-only title, a missing project, a missing site, another required field, and a complete request. When several fields are missing, the label shows the first one to fix.

The formula is adapted from the [quote-request registry example](https://github.com/0DmytroPoliak0/power-platform-automation-examples/tree/main/power-apps). It evaluates readiness only. The canvas app’s configured form performs the save.

## Disclaimer

**THIS CODE IS PROVIDED AS IS WITHOUT WARRANTY OF ANY KIND.**

<img src="https://m365-visitor-stats.azurewebsites.net/powerplatform-snippets/power-apps/quote-request-readiness" />
