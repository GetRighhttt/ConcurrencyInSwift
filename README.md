# Concurrency in Swift

![Three glowing orange signals converge into one on a plum timeline](docs/readme-header.jpg)

I built this project in 2022 to practice Swift concurrency in SwiftUI. The app now opens a directory of five runnable examples, with results shown on screen.

## Screenshot

<img src="docs/screenshots/examples.png" width="280" alt="Swift Concurrency directory with four runnable examples">

## Run locally

Open `ConcurrencyWithSwift/ConcurrencyWithSwift.xcodeproj` in Xcode and run the `ConcurrencyWithSwift` scheme on an iPhone or iPad simulator running iOS 16.1 or later. Choose an example from the directory to see its output in the app. The photo examples use Lorem Picsum and need a network connection.

## Examples

- [Task groups and concurrent downloads](ConcurrencyWithSwift/ConcurrencyWithSwift/TasksInDepth/TasksInDepth.swift). The task group reports observed priorities on screen. Priority does not determine which task finishes first. Two `async let` bindings start the image downloads before the view model awaits their results.
- [Task ownership](ConcurrencyWithSwift/ConcurrencyWithSwift/TasksInDepth/TaskOwnershipExample.swift). Run and cancel a single `Task`, then compare it with the simulated receipt scan adapted from Expense Tracker. Try a readable, unreadable, or slow receipt to see success, failure, and timeout. Start another scan while one is running to see replacement. The [task scope](ConcurrencyWithSwift/ConcurrencyWithSwift/TasksInDepth/ViewModelTaskScope.swift) owns the scan and its deadline.
- [Async and await](ConcurrencyWithSwift/ConcurrencyWithSwift/AsyncAndAwait/DeepIntoAsyncAndAwait.swift). Watch the execution log fill in between suspension points, then run it again. The view model publishes updates on the main actor.
- [Error handling](ConcurrencyWithSwift/ConcurrencyWithSwift/DoCatch/DoCatchExample.swift). Tap Run example to see a failed `try?` return `nil` and a subsequent `try` complete. The [sample data source](ConcurrencyWithSwift/ConcurrencyWithSwift/DoCatch/DataManager.swift) also shows tuple and `Result` versions of the same operation.
- [Three ways to download an image](ConcurrencyWithSwift/ConcurrencyWithSwift/EscapingAndCombine/DataManagerAsync.swift). The callback, Combine publisher, and async function use the same response validation. The [image preview](ConcurrencyWithSwift/ConcurrencyWithSwift/EscapingAndCombine/DownloadImagesExample.swift) runs the async version.

The SwiftUI screens use observable view models for results, loading, and errors. `DataManager` contains the image request and response validation. There are no API keys or third-party package dependencies.

The Concurrent Tasks and Async Image Loading lessons own their requests through SwiftUI’s `.task` modifier. When a view goes away, SwiftUI cancels the task. The Task Ownership lesson starts work from buttons and asks its view model to cancel on disappearance.

[Original demo](https://user-images.githubusercontent.com/105057858/203369452-8c63a000-3628-4e25-b558-98f54d2d2453.mov) · [Original screenshot](https://user-images.githubusercontent.com/105057858/203381706-390b67ad-70ac-46c3-b02c-7308bdc83a95.png)
