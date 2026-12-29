# Swift Elements

125 free SwiftUI components for iPhone and iPad, distributed as one Swift package. The package includes the views, their shared styles and helpers, and has no external package dependencies.

[Browse all 125 components](Components.md) · [MIT License](LICENSE)

## Requirements

- iOS 17 or later
- Swift tools 6.0 or later
- Xcode 26 or later recommended

## Add to an Xcode project

1. Open your app project and choose **File → Add Package Dependencies**.
2. Enter `https://github.com/tkrenn12306/SwiftElements.git`. Sign in with an authorized GitHub account if prompted.
3. Choose **Branch** and enter `main`. Add the **SwiftElements** product to your app target.

For a local checkout, select **Add Local** and choose the directory containing [Package.swift](Package.swift). Use a single installation method per target to avoid duplicating shared files.

## Try a component

Add this view to your app target. Place `InviteView()` in your screen, run the app and tap **Copy**. Paste into a text field to verify the result.

```swift
import SwiftUI
import SwiftElements

struct InviteView: View {
    var body: some View {
        VStack(spacing: 12) {
            Text("Invite code").font(.headline)
            Text("SWIFT-24").monospaced()
            CopyButton(text: "SWIFT-24")
                .pulseSize(.large)
        }
        .padding()
    }
}
```

For editable controls, keep the state in your screen and pass a binding to the component.

```swift
import SwiftUI
import SwiftElements

struct TopicsView: View {
    @State private var topics = ["iOS"]

    var body: some View {
        TagInput(tags: $topics, limit: 5, placeholder: "Add topic")
            .padding()
    }
}
```

## Customization

- Set `.pulseSize(.small)`, `.pulseSize(.medium)` or `.pulseSize(.large)` on a control or its parent to change the size of supported views.
- Apply `.pulseReduceMotion()` to reduce animations in controls that use the shared motion preference.
- For Face ID, add `NSFaceIDUsageDescription` to the host app’s Info.plist and describe why the app requests access.

## License

Use, modify and distribute the Free components under the [MIT License](LICENSE). Keep the copyright and permission notice with copies or substantial portions of the software.
