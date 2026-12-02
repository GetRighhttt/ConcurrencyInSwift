# Concurrency in Swift

I built this project in 2022 to practice Swift concurrency in SwiftUI. When I revisited it, I made the task example run on launch and replaced async thread logs with examples of task priority and main actor isolation.

## Run locally

Open `ConcurrencyWithSwift/ConcurrencyWithSwift.xcodeproj` in Xcode and run the `ConcurrencyWithSwift` scheme on an iPhone simulator. The app opens the task example and downloads two photos from Picsum. Open the Xcode debug console to see the priority each task reports. Task priority does not determine which task finishes first.

## Examples

- [Task groups and concurrent downloads](ConcurrencyWithSwift/ConcurrencyWithSwift/TasksInDepth/TasksInDepth.swift). A task group logs the observed priorities. Two `async let` bindings start the image downloads before the view model awaits their results.
- [Async and await](ConcurrencyWithSwift/ConcurrencyWithSwift/AsyncAndAwait/DeepIntoAsyncAndAwait.swift). Open the view in Xcode’s Canvas to see the steps appear in order between suspension points. The view model publishes updates on the main actor.
- [Error handling](ConcurrencyWithSwift/ConcurrencyWithSwift/DoCatch/DoCatchExample.swift). Open the Canvas and tap the text to see a failed `try?` return `nil` and a subsequent `try` complete. The [sample data source](ConcurrencyWithSwift/ConcurrencyWithSwift/DoCatch/DataManager.swift) also shows tuple and `Result` versions of the same operation.
- [Three ways to download an image](ConcurrencyWithSwift/ConcurrencyWithSwift/EscapingAndCombine/DataManagerAsync.swift). The callback, Combine publisher, and async function use the same response validation. The [image preview](ConcurrencyWithSwift/ConcurrencyWithSwift/EscapingAndCombine/DownloadImagesExample.swift) runs the async version.

The task and download views own their requests through SwiftUI’s `.task` modifier. When a view goes away, SwiftUI cancels the task.

[Original demo](https://user-images.githubusercontent.com/105057858/203369452-8c63a000-3628-4e25-b558-98f54d2d2453.mov) · [Original screenshot](https://user-images.githubusercontent.com/105057858/203381706-390b67ad-70ac-46c3-b02c-7308bdc83a95.png)
