# JustUTC

JustUTC shows the time in the macOS menu bar as **19:05 UTC**. It uses a
24-hour clock regardless of your Mac's time zone or 12-hour setting. There
is no Dock icon or settings window. Click the clock to quit.

To keep the clock near the right edge, hold Command and drag the time
along the menu bar. macOS remembers your placement across launches, but
can still hide items when space is tight.

## Build and run

JustUTC runs on macOS 13 or later. Building it requires Swift 6. Xcode 16.0
requires at least macOS 14.5; check [Apple's system requirements](https://developer.apple.com/xcode/system-requirements)
for later Xcode versions.

If JustUTC is running, click the clock and choose **Quit JustUTC** before
rebuilding or replacing the app. To build and open it from the repository root:

```sh
make
open build/JustUTC.app
```

To keep it, drag `build/JustUTC.app` into Applications. To start it when
you sign in, add it under **System Settings > General > Login Items**.

Run the clock tests with `swift test`.

## Releases

Merging changes to the app sources, package manifest or lockfile, `Info.plist`,
or `Makefile` into `main` automatically builds a universal ZIP for Apple silicon
and Intel. Documentation, tests and workflow edits alone don't trigger a release.
The [Release workflow](https://github.com/tedchamb/justutc/actions/workflows/release.yml)
uses its run number for `v1.0.N`. It tests the app, signs with Developer ID,
waits for Apple notarization and staples the ticket before publishing.

### One-time setup for maintainers

Use an active Apple Developer Program membership. In GitHub, restrict the
`release` environment to the `main` branch. Store the following five secrets
in that environment, not in the repository or a chat:

1. Create a [Developer ID Application certificate](https://developer.apple.com/help/account/certificates/create-developer-id-certificates/).
   In Keychain Access > My Certificates, export it with its private key as a
   password-protected `.p12`.
2. Create an [App Store Connect team API key](https://developer.apple.com/help/app-store-connect/get-started/app-store-connect-api/)
   with the Developer role. Save the `.p8` when prompted and note its Key ID
   and the team's Issuer ID.
3. Run these commands in your terminal, substituting the two file paths.
   Enter the export password, Key ID and Issuer ID at the respective prompts.

   ```sh
   base64 -i /path/to/DeveloperID.p12 | gh secret set DEVELOPER_ID_P12_BASE64 --repo tedchamb/justutc --env release
   gh secret set DEVELOPER_ID_PASSWORD --repo tedchamb/justutc --env release
   gh secret set ASC_PRIVATE_KEY --repo tedchamb/justutc --env release < /path/to/AuthKey.p8
   gh secret set ASC_KEY_ID --repo tedchamb/justutc --env release
   gh secret set ASC_ISSUER_ID --repo tedchamb/justutc --env release
   ```

For the first release after setup, use **Actions > Release > Run workflow**
on `main` or wait for the next app change. No manual tag is required.
