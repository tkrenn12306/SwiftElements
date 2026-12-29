# Swift Elements Free

Browse all 125 components by category. Each name links to the Swift source in this package.

[Buttons](#buttons) · [Text](#text) · [Cards](#cards) · [Inputs](#inputs) · [Navigation](#navigation) · [Lists](#lists) · [Sheets](#sheets) · [Feedback](#feedback) · [Data](#data) · [AI](#ai) · [Media](#media)

## Buttons

| Component | Swift type | What it does |
| --- | --- | --- |
| [Action](Sources/SwiftElements/ActionButton.swift) | `ActionButton` | Give one action a clear label and run a closure on tap. |
| [Copy](Sources/SwiftElements/CopyButton.swift) | `CopyButton` | Copy a supplied string to the clipboard in one tap. |
| [Download](Sources/SwiftElements/DownloadButton.swift) | `DownloadButton` | Turn the download icon into a progress ring and show the percentage until the task finishes. |
| [Elastic](Sources/SwiftElements/ElasticButton.swift) | `ElasticButton` | Give a tap a springy response while keeping the action in place. |
| [Face ID](Sources/SwiftElements/FaceIDButton.swift) | `FaceIDButton` | Request local authentication and handle the result in a completion callback. |
| [Floating Action](Sources/SwiftElements/FloatingActionButton.swift) | `FloatingActionButton` | Fan out a set of labeled shortcuts from a floating button. |
| [Gradient](Sources/SwiftElements/GradientButton.swift) | `GradientButton` | Fill a tappable label with a color gradient to emphasize a single action. |
| [Hold to Confirm](Sources/SwiftElements/HoldToConfirmButton.swift) | `HoldToConfirmButton` | Wait for a sustained press before committing an action. |
| [Like](Sources/SwiftElements/LikeButton.swift) | `LikeButton` | Toggle a like and reflect the change in the displayed count. |
| [Loading](Sources/SwiftElements/LoadingButton.swift) | `LoadingButton` | Show that a task is running and update the label when it finishes. |
| [Progress](Sources/SwiftElements/ProgressButton.swift) | `ProgressButton` | Show how much of a task has finished inside the button that started it. |
| [Record](Sources/SwiftElements/RecordButton.swift) | `RecordButton` | Show the elapsed recording time, pause or resume, and report each change to your recorder. |
| [Shimmer](Sources/SwiftElements/ShimmerButton.swift) | `ShimmerButton` | Sweep a highlight across an action label to draw attention to it. |
| [Split](Sources/SwiftElements/SplitButton.swift) | `SplitButton` | Pair a primary tap with a menu of alternative actions. |

## Text

| Component | Swift type | What it does |
| --- | --- | --- |
| [Animated Counter](Sources/SwiftElements/AnimatedCounter.swift) | `AnimatedCounter` | Roll only the digits that change and follow the direction of the count. |
| [Animated Underline](Sources/SwiftElements/AnimatedUnderline.swift) | `AnimatedUnderline` | Draw a tapered blue brush stroke beneath the chosen word. |
| [Blur Text](Sources/SwiftElements/BlurText.swift) | `BlurText` | Bring text into focus over a configurable duration. |
| [Expandable Text](Sources/SwiftElements/ExpandableText.swift) | `ExpandableText` | Fade the last line of a collapsed paragraph and let readers open the full text. |
| [Gradient Text](Sources/SwiftElements/GradientText.swift) | `GradientText` | Paint a text label with a custom set of gradient colors. |
| [In-View Title](Sources/SwiftElements/InViewTitle.swift) | `InViewTitle` | Reveal a title as it comes into view. |
| [Marquee Text](Sources/SwiftElements/MarqueeText.swift) | `MarqueeText` | Scroll a long label at a steady speed. Tap to pause or resume. |
| [Match Highlight](Sources/SwiftElements/MatchHighlight.swift) | `MatchHighlight` | Highlight matching words and partial matches as the search query changes. |
| [Relative Time](Sources/SwiftElements/RelativeTime.swift) | `RelativeTime` | Express a date as a time relative to now. |
| [Rotating Text](Sources/SwiftElements/RotatingText.swift) | `RotatingText` | Keep a prefix fixed while cycling through a list of words. |
| [Sensitive Text](Sources/SwiftElements/SensitiveText.swift) | `SensitiveText` | Let people reveal concealed text on demand. |
| [Smart Text](Sources/SwiftElements/SmartText.swift) | `SmartText` | Recognize interactive tokens in a string and handle their selection. |
| [Text Reveal](Sources/SwiftElements/TextReveal.swift) | `TextReveal` | Stage the appearance of a short passage of text. |
| [Text Shimmer](Sources/SwiftElements/TextShimmer.swift) | `TextShimmer` | Move a light reflection across a line of text. |
| [Typewriter Text](Sources/SwiftElements/TypewriterText.swift) | `TypewriterText` | Reveal characters at a configurable typing speed. |

## Cards

| Component | Swift type | What it does |
| --- | --- | --- |
| [Bento Card](Sources/SwiftElements/BentoCard.swift) | `BentoCard` | Place custom content in a colored tile with a chosen height. |
| [Card](Sources/SwiftElements/Card.swift) | `Card` | Group related SwiftUI views inside a padded surface. |
| [Carousel](Sources/SwiftElements/Carousel.swift) | `Carousel` | Browse a sequence of cards and bind the selected index. |
| [Empty State](Sources/SwiftElements/EmptyState.swift) | `EmptyState` | Explain an empty collection with an icon, message and next action. |
| [Expandable Card](Sources/SwiftElements/ExpandableCard.swift) | `ExpandableCard` | Keep a summary visible while revealing extra detail on demand. |
| [Flip Card](Sources/SwiftElements/FlipCard.swift) | `FlipCard` | Tap or drag sideways to turn a card over and inspect the other face. |
| [Glass Card](Sources/SwiftElements/GlassCard.swift) | `GlassCard` | Layer custom content on a translucent surface. |
| [Metric Card](Sources/SwiftElements/MetricCard.swift) | `MetricCard` | Combine a value, trend and sample history in one summary. |
| [Profile Card](Sources/SwiftElements/ProfileCard.swift) | `ProfileCard` | Present a person’s avatar, handle, activity and follow state. |
| [Progress Card](Sources/SwiftElements/ProgressCard.swift) | `ProgressCard` | Pair progress with a title and supporting detail. |
| [Radio Cards](Sources/SwiftElements/RadioCards.swift) | `RadioCards` | Let people choose one card from a set of custom options. |

## Inputs

| Component | Swift type | What it does |
| --- | --- | --- |
| [Autocomplete Input](Sources/SwiftElements/AutocompleteInput.swift) | `AutocompleteInput` | Suggest matches from a supplied list as the text changes. |
| [Chat Input](Sources/SwiftElements/ChatInput.swift) | `ChatInput` | Bind a draft message and handle sending it from the composer. |
| [Choice Group](Sources/SwiftElements/ChoiceGroup.swift) | `ChoiceGroup` | Present named choices with single or multiple selection. |
| [Date Pill](Sources/SwiftElements/DatePill.swift) | `DatePill` | Keep a date compact until someone opens the picker. |
| [Date Strip](Sources/SwiftElements/DateStrip.swift) | `DateStrip` | Browse nine weeks, select a day or jump back to today. |
| [Duration Input](Sources/SwiftElements/DurationInput.swift) | `DurationInput` | Edit a time interval and store the result in seconds. |
| [Email Field](Sources/SwiftElements/EmailField.swift) | `EmailField` | Collect an email address and suggest common domains. |
| [Emoji Input](Sources/SwiftElements/EmojiInput.swift) | `EmojiInput` | Pick an emoji from a supplied set and bind the selection. |
| [Expanding Search](Sources/SwiftElements/ExpandingSearch.swift) | `ExpandingSearch` | Open a compact search control into an editable query. |
| [Filter Rail](Sources/SwiftElements/FilterRail.swift) | `FilterRail` | Arrange selectable filters in a horizontal row. |
| [Floating Label Input](Sources/SwiftElements/FloatingLabelInput.swift) | `FloatingLabelInput` | Keep the field label visible as people enter a value. |
| [Form Field](Sources/SwiftElements/FormField.swift) | `FormField` | Combine a label, hint, character limit and validation in one field. |
| [Inline Edit](Sources/SwiftElements/InlineEdit.swift) | `InlineEdit` | Edit an existing string in place. |
| [Input](Sources/SwiftElements/Input.swift) | `Input` | Bind a single line of text and handle submission. |
| [Interest Chips](Sources/SwiftElements/InterestChips.swift) | `InterestChips` | Select multiple interests from a set of tappable labels. |
| [Masked Input](Sources/SwiftElements/MaskedInput.swift) | `MaskedInput` | Apply a supplied pattern as someone enters text. |
| [Mention Field](Sources/SwiftElements/MentionField.swift) | `MentionField` | Suggest people while writing a mention and report the chosen person. |
| [Number Field](Sources/SwiftElements/NumberField.swift) | `NumberField` | Adjust a number within supplied bounds. |
| [OTP Input](Sources/SwiftElements/OTPInput.swift) | `OTPInput` | Collect a fixed-length verification code and report completion. |
| [PIN Input](Sources/SwiftElements/PINInput.swift) | `PINInput` | Conceal digits while collecting a fixed-length PIN. |
| [Password Field](Sources/SwiftElements/PasswordField.swift) | `PasswordField` | Enter a password with a visibility control. |
| [Password Strength](Sources/SwiftElements/PasswordStrength.swift) | `PasswordStrength` | Show how a password meets a set of requirements. |
| [Range Slider](Sources/SwiftElements/RangeSlider.swift) | `RangeSlider` | Adjust the lower and upper ends of a range within fixed bounds. |
| [Rating Input](Sources/SwiftElements/RatingInput.swift) | `RatingInput` | Choose a rating up to a configurable maximum. |
| [Search Field](Sources/SwiftElements/SearchField.swift) | `SearchField` | Keep a search query visible and handle search submission. |
| [Secure Entry](Sources/SwiftElements/SecureEntry.swift) | `SecureEntry` | Pair private text entry with password feedback. |
| [Size Picker](Sources/SwiftElements/SizePicker.swift) | `SizePicker` | Select one size while identifying unavailable options. |
| [Swatch Picker](Sources/SwiftElements/SwatchPicker.swift) | `SwatchPicker` | Select a color from a named palette. |
| [Tag Input](Sources/SwiftElements/TagInput.swift) | `TagInput` | Turn short values into removable tags. Press Return or type a comma or semicolon to finish a tag. Bind the array to keep the selection in sync and set an optional limit. |
| [Textarea](Sources/SwiftElements/Textarea.swift) | `Textarea` | Edit multiple lines with an optional character limit. |
| [Token Field](Sources/SwiftElements/TokenField.swift) | `TokenField` | Turn typed entries into individually removable tokens. |
| [Unit Toggle](Sources/SwiftElements/UnitToggle.swift) | `UnitToggle` | Switch measurement systems while converting the bound value. |

## Navigation

| Component | Swift type | What it does |
| --- | --- | --- |
| [Bottom Action Bar](Sources/SwiftElements/BottomActionBar.swift) | `BottomActionBar` | Select photos and act on the selection from the bottom bar. |
| [Breadcrumbs](Sources/SwiftElements/Breadcrumbs.swift) | `Breadcrumbs` | Show a path of titles and bind the selected level. |
| [Onboarding Pager](Sources/SwiftElements/OnboardingPager.swift) | `OnboardingPager` | Connect a sequence of custom pages to a selection and completion action. |
| [Page Dots](Sources/SwiftElements/PageDots.swift) | `PageDots` | Swipe between photos or select a dot to jump to a page. |
| [Scroll Progress](Sources/SwiftElements/ScrollProgress.swift) | `ScrollProgress` | Track reading progress around scrollable content. |
| [Segmented Control](Sources/SwiftElements/SegmentedControl.swift) | `SegmentedControl` | Switch between a small set of named views with a shared selection. |
| [Side Menu](Sources/SwiftElements/SideMenu.swift) | `SideMenu` | Swipe to open or close the menu and choose a destination. |
| [Step Trail](Sources/SwiftElements/StepTrail.swift) | `StepTrail` | Follow a sequence of steps and limit navigation to reached stages. |

## Lists

| Component | Swift type | What it does |
| --- | --- | --- |
| [Animated List](Sources/SwiftElements/AnimatedList.swift) | `AnimatedList` | Animate collection changes while keeping row content customizable. |
| [Context Menu Row](Sources/SwiftElements/ContextMenuRow.swift) | `ContextMenuRow` | Attach contextual commands and a preview to a row. |
| [Expandable Row](Sources/SwiftElements/ExpandableRow.swift) | `ExpandableRow` | Bind a row’s disclosure state and reveal custom detail inline. |
| [Inline Add](Sources/SwiftElements/InlineAdd.swift) | `InlineAdd` | Collect a new item without leaving the list. |
| [Multi Select List](Sources/SwiftElements/MultiSelectList.swift) | `MultiSelectList` | Track selected items across a collection of custom rows. |
| [Paged List](Sources/SwiftElements/PagedList.swift) | `PagedList` | Load successive pages asynchronously as people browse a list. |
| [Pull To Refresh](Sources/SwiftElements/PullToRefresh.swift) | `PullToRefresh` | Connect a pull gesture to an asynchronous refresh action. |
| [Reorder List](Sources/SwiftElements/ReorderList.swift) | `ReorderList` | Write changes in row order back to the bound collection. |
| [Settings List](Sources/SwiftElements/SettingsList.swift) | `SettingsList` | Group preferences under a title with an explanatory footer. |
| [Skeleton List](Sources/SwiftElements/SkeletonList.swift) | `SkeletonList` | Reserve space with placeholder rows while content loads. |
| [Status Timeline](Sources/SwiftElements/StatusTimeline.swift) | `StatusTimeline` | Show the current stage in an ordered history. |
| [Sticky Section List](Sources/SwiftElements/StickySectionList.swift) | `StickySectionList` | Group rows into sections and keep headings in view as the list moves. |
| [Swipe Action Row](Sources/SwiftElements/SwipeActionRow.swift) | `SwipeActionRow` | Reveal row commands with a swipe and configure full-swipe behavior. |
| [Swipe To Delete](Sources/SwiftElements/SwipeToDelete.swift) | `SwipeToDelete` | Attach a deletion callback to a swipeable row. |
| [Task Row](Sources/SwiftElements/TaskRow.swift) | `TaskRow` | Pair a task title with a bound completion state. |
| [Undo Pill](Sources/SwiftElements/UndoPill.swift) | `UndoPill` | Offer a temporary way to reverse the latest action. |

## Sheets

| Component | Swift type | What it does |
| --- | --- | --- |
| [Action Sheet](Sources/SwiftElements/PulseActionSheet.swift) | `PulseActionSheet` | Offer a short list of commands for the current context. |
| [Confirm Popover](Sources/SwiftElements/ConfirmPopover.swift) | `ConfirmPopover` | Anchor a confirmation to the control that triggered it. |
| [Confirm Sheet](Sources/SwiftElements/ConfirmSheet.swift) | `ConfirmSheet` | Explain a pending decision and separate confirmation from cancellation. |
| [Delete Sheet](Sources/SwiftElements/DeleteSheet.swift) | `DeleteSheet` | Name the consequence of deletion before calling the removal handler. |
| [Dynamic Height Sheet](Sources/SwiftElements/DynamicHeightSheet.swift) | `DynamicHeightSheet` | Fit a sheet to the height of its custom content. |
| [Error Sheet](Sources/SwiftElements/ErrorSheet.swift) | `ErrorSheet` | Explain an interrupted action and offer a retry. |
| [Form Sheet](Sources/SwiftElements/FormSheet.swift) | `FormSheet` | Edit an initial value and return the saved result. |
| [Info Popover](Sources/SwiftElements/InfoPopover.swift) | `InfoPopover` | Attach a short explanation to a visible label. |
| [Permission Sheet](Sources/SwiftElements/PermissionSheet.swift) | `PermissionSheet` | Explain why access is useful before calling the permission request. |
| [Picker Sheet](Sources/SwiftElements/PickerSheet.swift) | `PickerSheet` | Search a list, select several options and confirm the selection together. |
| [Share Sheet](Sources/SwiftElements/ShareSheet.swift) | `ShareSheet` | Pass a URL or text to the system sharing interface. |
| [Success Sheet](Sources/SwiftElements/SuccessSheet.swift) | `SuccessSheet` | Acknowledge a completed task and provide a next step. |
| [Toast](Sources/SwiftElements/Toast.swift) | `Toast` | Show a brief message with an optional action and duration. |

## Feedback

| Component | Swift type | What it does |
| --- | --- | --- |
| [Announcement Banner](Sources/SwiftElements/AnnouncementBanner.swift) | `AnnouncementBanner` | Display a dismissible notice with a title and icon. |
| [Inline Alert](Sources/SwiftElements/InlineAlert.swift) | `InlineAlert` | Explain a status near the affected content and offer an action. |
| [Progress Indicator](Sources/SwiftElements/ProgressIndicator.swift) | `ProgressIndicator` | Show measured progress or animate dots, bars, a ring or a square while work is in flight. |
| [Status Badge](Sources/SwiftElements/StatusBadge.swift) | `StatusBadge` | Pair a status with a compact text label. |

## Data

| Component | Swift type | What it does |
| --- | --- | --- |
| [Gauge](Sources/SwiftElements/PulseGauge.swift) | `PulseGauge` | Show a measured value against a target. |
| [Sparkline](Sources/SwiftElements/SparklineView.swift) | `SparklineView` | Show a compact trend or add a title for an interactive reading. Drag to inspect a week and tap the week label to return to the latest value. |
| [Split Bar](Sources/SwiftElements/SplitBar.swift) | `SplitBar` | Compare shares across periods. Drag over the bar or choose a source in the legend to see its exact traffic. |

## AI

| Component | Swift type | What it does |
| --- | --- | --- |
| [Code Block](Sources/SwiftElements/CodeBlock.swift) | `CodeBlock` | Show syntax-highlighted code with line numbers, a filename and a one-tap copy action. |
| [Context Meter](Sources/SwiftElements/ContextMeter.swift) | `ContextMeter` | Explore token usage by category, including free space and the output reserve. |
| [Prompt Chips](Sources/SwiftElements/PromptChips.swift) | `PromptChips` | Fill an editable draft from a snapping row or grid of prompt suggestions. |
| [Response Actions](Sources/SwiftElements/ResponseActions.swift) | `ResponseActions` | Attach rating and retry controls to an answer. |
| [Source Stack](Sources/SwiftElements/SourceStack.swift) | `SourceStack` | Expand a stack of references into numbered links with titles and domains. |
| [Thinking State](Sources/SwiftElements/ThinkingState.swift) | `ThinkingState` | Show elapsed time, animated lines, dots or text while a reply is pending. |

## Media

| Component | Swift type | What it does |
| --- | --- | --- |
| [Image Compare](Sources/SwiftElements/ImageCompare.swift) | `ImageCompare` | Move a divider between two views to inspect differences. |
| [Snapshot](Sources/SwiftElements/Snapshot.swift) | `Snapshot` | Capture a SwiftUI view, inspect the thumbnail and share the rendered image. |
| [Video Player](Sources/SwiftElements/PulseVideoPlayer.swift) | `PulseVideoPlayer` | Play a single video or switch between items in a playlist. |
