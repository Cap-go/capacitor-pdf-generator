# Capacitor PDF Generator Plugin: HTML and URL to PDF

<a id="capgocapacitor-pdf-generator"></a>

Create PDF files from HTML strings or web pages in your Capacitor app, then return them as base64 or open the share sheet. A modern port of the Cordova pdf-generator plugin. Install `@capgo/capacitor-pdf-generator` on iOS and Android, where PDFs are rendered with the native WebView. The plugin is not available on web: `fromURL()` and `fromData()` throw unimplemented in the web implementation. Use it as an Ionic PDF generator for ionic html to pdf flows, as a Capacitor pdf generator plugin for capacitor html to pdf, or as a cordova-pdf-generator alternative in plain Capacitor or Ionic apps.

<a href="https://capgo.app/?ref=plugin_pdf_generator"><img src="https://capgo.app/readme-banner.svg?repo=Cap-go/capacitor-pdf-generator" alt="Capgo - Build Capacitor apps with AI, ship updates instantly" /></a>

<div align="center">
  <p><b>Capgo</b>: push fixes to your Capacitor users in minutes, build signed iOS and Android apps without a Mac, and roll back in one click.</p>
  <h2><a href="https://capgo.app/register/?ref=plugin_pdf_generator">➡️ Get started for free</a></h2>
  <p>14-day free trial</p>
</div>

> 🤖 **Building with an AI coding agent?** Install [Capgo skills](https://capgo.app/skills/?ref=plugin_pdf_generator) so Claude Code, Codex, Cursor, Copilot, or Gemini CLI know how to install and use `@capgo/capacitor-pdf-generator` in your Capacitor app: `npx skills add Cap-go/capgo-skills`. Then ask your agent: *"Add @capgo/capacitor-pdf-generator to my Capacitor app and wire it up."* [Agent setup guides](https://capgo.app/agents/?ref=plugin_pdf_generator) · [Hosted MCP](https://capgo.app/docs/ai/mcp/?ref=plugin_pdf_generator)

<p align="center">
  <img src="https://raw.githubusercontent.com/Cap-go/capacitor-pdf-generator/main/assets/github-social-preview.png" alt="Capacitor PDF Generator plugin: HTML and URL to PDF on iOS and Android" width="300" />
</p>

## Built and maintained with AI

We build, improve and fix our plugins with heavy use of AI, so issues usually get fixed in under a day and pull requests get feedback the same day. A human still reviews, tests and merges 50+ pull requests daily.

- Most plugin issues get a fix pull request the same day, often within a couple of hours, and are usually resolved in one to two days.
- Every pull request goes through our AI review system, usually within minutes.
- Our AI pre-checks tests, code review, conventions and security, then a human reviews, tests and merges.
- A human, Martin, reviews, tests and merges 50+ pull requests every day.
- In the last 90 days, 95% of plugin issues were resolved.

[Learn more about how we build with AI](https://capgo.app/docs/plugins/ai-engineering/)

## Key features

- **From HTML**: `fromData()` renders an HTML string to PDF.
- **From a URL**: `fromURL()` renders a remote page to PDF.
- **Output**: get `base64` data or open the native share dialog with a file name.
- **Layout**: A3 or A4 pages in portrait or landscape.
- **Platforms**: iOS and Android. Rendered with the native WebView on each platform. Not available on web.

Generate PDF files from HTML strings or remote URLs.

Port of the Cordova [pdf-generator](https://github.com/feedhenry-staff/pdf-generator) plugin for Capacitor with a modernized native implementation.

## Documentation

See the [Capacitor PDF Generator plugin documentation](https://capgo.app/docs/plugins/pdf-generator/) for install steps, API options, and platform notes.

## Compatibility

| Plugin version | Capacitor compatibility | Maintained |
| -------------- | ----------------------- | ---------- |
| v9.\*.\* | v9.\*.\* | ✅ |
| v8.\*.\* | v8.\*.\* | On demand |
| v7.\*.\*       | v7.\*.\*                | On demand   |
| v6.\*.\*       | v6.\*.\*                | ❌          |
| v5.\*.\*       | v5.\*.\*                | ❌          |

> **Note:** The major version of this plugin follows the major version of Capacitor. Use the version that matches your Capacitor installation (e.g., plugin v9 for Capacitor 9). Only the latest major version is actively maintained.

On Capacitor 8? See [Migrating from v8 to v9](#migrating-from-v8-to-v9) before installing (v9 removes the `landscape` option).

## Install

You can use our AI-Assisted Setup to install the plugin. Add the Capgo skills to your AI tool using the following command:

```bash
npx skills add https://github.com/cap-go/capacitor-skills --skill capacitor-plugins
```

Then use the following prompt:

```text
Use the `capacitor-plugins` skill from `cap-go/capacitor-skills` to install the `@capgo/capacitor-pdf-generator` plugin in my project.
```

If you prefer Manual Setup, install the plugin by running the following commands and follow the platform-specific instructions below:

```bash
npm install @capgo/capacitor-pdf-generator
npx cap sync
```

## Usage

```ts
import { PdfGenerator } from '@capgo/capacitor-pdf-generator';

const result = await PdfGenerator.fromData({
  data: '<html><body><h1>Hello Capgo</h1></body></html>',
  documentSize: 'A4',
  orientation: 'portrait',
  type: 'base64',
  fileName: 'example.pdf',
});

if (result.type === 'base64') {
  console.log(result.base64);
}
```

## Migrating from v8 to v9

v9 of `@capgo/capacitor-pdf-generator` targets Capacitor 9. Update Capacitor and this plugin together, then sync the native projects:

```bash
npm install @capacitor/core@^9.0.0 @capacitor/cli@^9.0.0 @capacitor/ios@^9.0.0 @capacitor/android@^9.0.0 @capgo/capacitor-pdf-generator@^9.0.0
npx cap sync
```

Capacitor 9 needs Node.js 24+, iOS 16+ (Xcode 27) and Android minSdk 26 / compileSdk 37. Follow the official [Capacitor 9 update guide](https://capacitorjs.com/docs/updating/9-0) for the app side changes.

APIs that were deprecated in v8 are removed in v9:

- `landscape` option: use `orientation: 'landscape'`.

<!-- capgo-related-plugins:start -->
## Related Capgo Plugins

### Related & complementary Capgo plugins

- [`@capgo/capacitor-file-opener`](https://github.com/Cap-go/capacitor-file-opener) ([docs](https://capgo.app/docs/plugins/file-opener/)): Generating PDF files natively from HTML strings or remote URLs. Pairs directly with `capacitor-pdf-viewer`, `capacitor-file-opener`, `capacitor-file-sharer`, and `capacitor-printer`.
- [`@capgo/capacitor-pdf-viewer`](https://github.com/Cap-go/capacitor-pdf-viewer) ([docs](https://capgo.app/docs/plugins/pdf-viewer/)): Generate PDFs from HTML/URLs with `capacitor-pdf-generator` and display them in-app with `capacitor-pdf-viewer`.
- [`@capgo/capacitor-printer`](https://github.com/Cap-go/capacitor-printer) ([docs](https://capgo.app/docs/plugins/printer/)): Generate PDF files with `capacitor-pdf-generator` or print HTML/PDFs directly with `capacitor-printer`.

<!-- capgo-related-plugins:end -->

## API

<docgen-index>

* [`fromURL(...)`](#fromurl)
* [`fromData(...)`](#fromdata)
* [`getPluginVersion()`](#getpluginversion)
* [Interfaces](#interfaces)
* [Type Aliases](#type-aliases)

</docgen-index>

<docgen-api>
<!--Update the source file JSDoc comments and rerun docgen to update the docs below-->

### fromURL(...)

```typescript
fromURL(options: PdfGeneratorFromUrlOptions) => Promise<PdfGeneratorResult>
```

Generates a PDF from the provided URL.

| Param         | Type                                                                              |
| ------------- | --------------------------------------------------------------------------------- |
| **`options`** | <code><a href="#pdfgeneratorfromurloptions">PdfGeneratorFromUrlOptions</a></code> |

**Returns:** <code>Promise&lt;<a href="#pdfgeneratorresult">PdfGeneratorResult</a>&gt;</code>

--------------------


### fromData(...)

```typescript
fromData(options: PdfGeneratorFromDataOptions) => Promise<PdfGeneratorResult>
```

Generates a PDF from a raw HTML string.

| Param         | Type                                                                                |
| ------------- | ----------------------------------------------------------------------------------- |
| **`options`** | <code><a href="#pdfgeneratorfromdataoptions">PdfGeneratorFromDataOptions</a></code> |

**Returns:** <code>Promise&lt;<a href="#pdfgeneratorresult">PdfGeneratorResult</a>&gt;</code>

--------------------


### getPluginVersion()

```typescript
getPluginVersion() => Promise<{ version: string; }>
```

Get the native Capacitor plugin version

**Returns:** <code>Promise&lt;{ version: string; }&gt;</code>

--------------------


### Interfaces


#### PdfGeneratorFromUrlOptions

| Prop      | Type                |
| --------- | ------------------- |
| **`url`** | <code>string</code> |


#### PdfGeneratorFromDataOptions

| Prop          | Type                | Description                                                                                                    |
| ------------- | ------------------- | -------------------------------------------------------------------------------------------------------------- |
| **`data`**    | <code>string</code> | HTML document to render.                                                                                       |
| **`baseUrl`** | <code>string</code> | Base URL to use when resolving relative resources inside the HTML string. When omitted, `about:blank` is used. |


### Type Aliases


#### PdfGeneratorResult

<code>{ type: 'base64'; base64: string; } | { type: 'share'; completed: boolean; }</code>

</docgen-api>
