<picture>
  <source media="(prefers-color-scheme: dark)" srcset=".github/assets/banner-dark.png">
  <img src=".github/assets/banner-light.png" alt="Swift Elements — 125 free SwiftUI components for iPhone and iPad" width="100%">
</picture>

<p align="center">
  <a href="#showcase"><strong>Showcase</strong></a> &nbsp;·&nbsp;
  <a href="Components.md"><strong>All 125 components</strong></a> &nbsp;·&nbsp;
  <a href="#installation"><strong>Installation</strong></a> &nbsp;·&nbsp;
  <a href="#quick-start"><strong>Quick start</strong></a> &nbsp;·&nbsp;
  <a href="LICENSE"><strong>MIT license</strong></a>
</p>

**Swift Elements** is a collection of native SwiftUI views for iOS 17 and later. Add one Swift package, import `SwiftElements`, and use the views with your own data. The package includes the shared styles and has no external dependencies.

## Showcase

These six examples run in the iOS Simulator. Select a preview to open the component’s Swift source. The illustrations and sample data belong to the demos.

<table>
  <tr>
    <td width="50%" align="center" valign="top">
      <a href="Sources/SwiftElements/ImageCompare.swift">
        <picture>
          <source media="(prefers-reduced-motion: reduce) and (prefers-color-scheme: dark)" srcset=".github/assets/showcase/image-compare-dark-still.webp">
          <source media="(prefers-reduced-motion: reduce)" srcset=".github/assets/showcase/image-compare-light-still.webp">
          <source media="(prefers-color-scheme: dark)" srcset=".github/assets/showcase/image-compare-dark.webp">
          <img src=".github/assets/showcase/image-compare-light.webp" width="100%" alt="A divider reveals the same mountain range at sunset and at night.">
        </picture>
      </a>
      <br>
      <a href="Sources/SwiftElements/ImageCompare.swift"><strong>Image Compare</strong></a>
      <br><sub>Drag between two views.</sub>
    </td>
    <td width="50%" align="center" valign="top">
      <a href="Sources/SwiftElements/MetricCard.swift">
        <picture>
          <source media="(prefers-reduced-motion: reduce) and (prefers-color-scheme: dark)" srcset=".github/assets/showcase/metric-card-dark-still.webp">
          <source media="(prefers-reduced-motion: reduce)" srcset=".github/assets/showcase/metric-card-light-still.webp">
          <source media="(prefers-color-scheme: dark)" srcset=".github/assets/showcase/metric-card-dark.webp">
          <img src=".github/assets/showcase/metric-card-light.webp" width="100%" alt="Weekly visitor count with a percentage change and a sparkline.">
        </picture>
      </a>
      <br>
      <a href="Sources/SwiftElements/MetricCard.swift"><strong>Metric Card</strong></a>
      <br><sub>Track weekly traffic and its trend.</sub>
    </td>
  </tr>
  <tr>
    <td width="50%" align="center" valign="top">
      <a href="Sources/SwiftElements/SwatchPicker.swift">
        <picture>
          <source media="(prefers-reduced-motion: reduce) and (prefers-color-scheme: dark)" srcset=".github/assets/showcase/swatch-picker-dark-still.webp">
          <source media="(prefers-reduced-motion: reduce)" srcset=".github/assets/showcase/swatch-picker-light-still.webp">
          <source media="(prefers-color-scheme: dark)" srcset=".github/assets/showcase/swatch-picker-dark.webp">
          <img src=".github/assets/showcase/swatch-picker-light.webp" width="100%" alt="A selection ring moves across six swatches as the artwork changes color.">
        </picture>
      </a>
      <br>
      <a href="Sources/SwiftElements/SwatchPicker.swift"><strong>Swatch Picker</strong></a>
      <br><sub>Preview a palette as you pick a color.</sub>
    </td>
    <td width="50%" align="center" valign="top">
      <a href="Sources/SwiftElements/PulseGauge.swift">
        <picture>
          <source media="(prefers-reduced-motion: reduce) and (prefers-color-scheme: dark)" srcset=".github/assets/showcase/gauge-dark-still.webp">
          <source media="(prefers-reduced-motion: reduce)" srcset=".github/assets/showcase/gauge-light-still.webp">
          <source media="(prefers-color-scheme: dark)" srcset=".github/assets/showcase/gauge-dark.webp">
          <img src=".github/assets/showcase/gauge-light.webp" width="100%" alt="A blue dial tracks focus time toward a 90-minute goal.">
        </picture>
      </a>
      <br>
      <a href="Sources/SwiftElements/PulseGauge.swift"><strong>Gauge</strong></a>
      <br><sub>Measure progress toward a target.</sub>
    </td>
  </tr>
  <tr>
    <td width="50%" align="center" valign="top">
      <a href="Sources/SwiftElements/AnimatedCounter.swift">
        <picture>
          <source media="(prefers-reduced-motion: reduce) and (prefers-color-scheme: dark)" srcset=".github/assets/showcase/animated-counter-dark-still.webp">
          <source media="(prefers-reduced-motion: reduce)" srcset=".github/assets/showcase/animated-counter-light-still.webp">
          <source media="(prefers-color-scheme: dark)" srcset=".github/assets/showcase/animated-counter-dark.webp">
          <img src=".github/assets/showcase/animated-counter-light.webp" width="100%" alt="Digits roll as the balance on a blue payment card changes.">
        </picture>
      </a>
      <br>
      <a href="Sources/SwiftElements/AnimatedCounter.swift"><strong>Animated Counter</strong></a>
      <br><sub>Animate a changing balance.</sub>
    </td>
    <td width="50%" align="center" valign="top">
      <a href="Sources/SwiftElements/StatusTimeline.swift">
        <picture>
          <source media="(prefers-reduced-motion: reduce) and (prefers-color-scheme: dark)" srcset=".github/assets/showcase/status-timeline-dark-still.webp">
          <source media="(prefers-reduced-motion: reduce)" srcset=".github/assets/showcase/status-timeline-light-still.webp">
          <source media="(prefers-color-scheme: dark)" srcset=".github/assets/showcase/status-timeline-dark.webp">
          <img src=".github/assets/showcase/status-timeline-light.webp" width="100%" alt="A three-step shipping timeline advances from order placed to delivered.">
        </picture>
      </a>
      <br>
      <a href="Sources/SwiftElements/StatusTimeline.swift"><strong>Status Timeline</strong></a>
      <br><sub>Follow an order from checkout to delivery.</sub>
    </td>
  </tr>
</table>

### Browse by category

| Category | Views | Category | Views |
| :--- | ---: | :--- | ---: |
| [Buttons](Components.md#buttons) | 14 | [Sheets](Components.md#sheets) | 13 |
| [Text](Components.md#text) | 15 | [Feedback](Components.md#feedback) | 4 |
| [Cards](Components.md#cards) | 11 | [Data](Components.md#data) | 3 |
| [Inputs](Components.md#inputs) | 32 | [AI](Components.md#ai) | 6 |
| [Navigation](Components.md#navigation) | 8 | [Media](Components.md#media) | 3 |
| [Lists](Components.md#lists) | 16 | **[All components](Components.md)** | **125** |

## Installation

The [package](Package.swift) requires **iOS 17+** and **Swift tools 6.0+**. We recommend Xcode 26 or later.

1. In Xcode, open your app and choose **File → Add Package Dependencies**.
2. Paste the repository URL into the search field.

   ```text
   https://github.com/tkrenn12306/SwiftElements.git
   ```

3. Choose **Branch**, enter `main`, then click **Add Package**.
4. Add the **SwiftElements** library to your app target.

For a local checkout, choose **Add Local** in the same dialog and select the folder containing `Package.swift`. Use one installation method per target.

## Quick start

Try the first showcase component without adding image assets. Place `DayNightView()` in your app and drag the divider. Both sides accept any SwiftUI view, so you can swap the gradients for photos or two versions of the same screen.

```swift
import SwiftUI
import SwiftElements

struct DayNightView: View {
    @State private var position = 0.5

    var body: some View {
        ImageCompare(position: $position) {
            LinearGradient(colors: [.orange, .pink], startPoint: .top, endPoint: .bottom)
                .overlay { Image(systemName: "sun.max.fill") }
        } after: {
            LinearGradient(colors: [.indigo, .black], startPoint: .top, endPoint: .bottom)
                .overlay { Image(systemName: "moon.stars.fill") }
        }
        .font(.largeTitle)
        .foregroundStyle(.white)
        .frame(height: 220)
        .padding()
    }
}
```

The binding stores the divider position from `0` to `1`. Set `position = 0.5` to center it again. [Image Compare](Sources/SwiftElements/ImageCompare.swift) also supports VoiceOver adjustments.

### Use a control with your own data

[Tag Input](Sources/SwiftElements/TagInput.swift) writes changes directly into your array. Here the label updates whenever you add or remove a topic.

```swift
import SwiftUI
import SwiftElements

struct TopicsView: View {
    @State private var topics = ["iOS"]
    private let limit = 5

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Topics (\(topics.count)/\(limit))").font(.headline)
            TagInput(tags: $topics, limit: limit, placeholder: "Add topic")
        }
        .padding()
    }
}
```

## Customization

Apply the shared modifiers to one control or to a parent view. For example, this [Copy Button](Sources/SwiftElements/CopyButton.swift) uses the large size and reduced motion.

```swift
import SwiftUI
import SwiftElements

struct InviteView: View {
    var body: some View {
        CopyButton(text: "SWIFT-24")
            .pulseSize(.large)
            .pulseReduceMotion()
    }
}
```

- **Size** — Choose `.small`, `.medium` or `.large` with `.pulseSize(_:)` on supported controls.
- **Motion** — Use `.pulseReduceMotion()` to reduce animations in views that read the shared motion preference.
- **Appearance** — Preview a screen with `.preferredColorScheme(.dark)` or `.preferredColorScheme(.light)` to check your content in both themes.

## Troubleshooting

<details>
<summary><strong>Xcode cannot find the repository</strong></summary>

Check the URL and sign in to a GitHub account with access to this repository in Xcode. If you already have a checkout, use <strong>Add Local</strong> instead.
</details>

<details>
<summary><strong>“No such module 'SwiftElements'”</strong></summary>

Select your app target in Xcode. Under <strong>General → Frameworks, Libraries, and Embedded Content</strong>, check that SwiftElements is linked to the target that imports it. Confirm the deployment target is iOS 17 or later.
</details>

<details>
<summary><strong>What does Face ID need?</strong></summary>

Add <code>NSFaceIDUsageDescription</code> to the host app’s <code>Info.plist</code>. Explain what the user is authorizing before calling <a href="Sources/SwiftElements/FaceIDButton.swift">FaceIDButton</a>.
</details>

## License

The 125 components in this repository are available under the [MIT License](LICENSE). You can use them in personal and commercial apps. Keep the copyright and permission notice with copies or substantial portions of the software.

[Back to showcase ↑](#showcase)
