# Toast

A simple nice toast package.

## Quick start

```dart
Toast.show(
    context: context,
    type: ToastType.info,
    position: ToastPosition.topCenter,
    duration: Duration(milliseconds: 2000),
    title: 'Counter increased!',
    message: 'Counter was increased to: $_counter',
    animation: const ToastAnimationConfig(
      curve: Curves.easeInOut,
      type: ToastAnimation.slideInOut,
      duration: Duration(milliseconds: 300),
    ),
    closeIcon: Icon(Icons.exit_to_app_rounded, color: Colors.white, size: 28),
    closeIconTooltip: 'Close this toast',
    includeDefaultCloseAction: true,
    trailingIcon: Icon(Icons.train, color: Colors.white, size: 24),
    actions: [
      ToastAction(
        onPressed: () {},
        icon: Icons.abc,
        dismissAfterAction: true,
        label: '1',
        buttonStyle: ButtonStyle(backgroundColor: WidgetStateColor.resolveWith((states) => Colors.yellow)),
        isLoading: true,
      ),
      ToastAction.custom(
        customWidget: IconButton(
          onPressed: () {},
          icon: Icon(Icons.dashboard_customize, color: Colors.white),
        ),
      ),
    ],
    transparency: ToastTransparency.translucent,
);
```



## Features

* 4 toast types: `info`, `success`, `warning`, `error`
* Animations: `fadeInOut`, `slideInOut`, `slideInOutLeft`, `slideInOutRight`, `scaleInOut`, `bounceInOut`, `elasticInOut`
    - + `curve` and `duration`
* Positions: 9 positions from `top`, `middle`, `bottom` all having 3 each with left, center, and right
* Background transparency: `transparent`, `translucent`, `semiOpaque`, `opaque`
* Customizable leading, action buttons with the ability to dismiss toast
* Basic Queueing so all toasts can be displayed in order

## Getting started

1.  Add this package to your `pubspec.yaml`:

```yaml
dependencies:
  euhfs_toast:
    git:
      url: https://gitlab.com/euhfs/flutter_packages.git
      path: toast
      ref: main
```

> **NOTE**:  It is like this because it's not published on `pub.dev`. I do not plan to publish it there any time soon.

2. Import it in files:

```dart
import 'package:euhfs_toast/toast.dart';
```

## Usage

### Basic toast
```dart
Toast.show(
  context: context,
  type: ToastType.info,
  message: 'This is a simple info toast',
);
```

### Toast with title
```dart
Toast.show(
  context: context,
  type: ToastType.success,
  title: 'Success!',
  message: 'Your action completed successfully',
);
```

### Toast types
```dart
Toast.show(
  context: context,
  type: ToastType.warning,
  title: 'Warning',
  message: 'This is a warning message',
);
```
And more. e.g. `ToastType.info`, `ToastType.success`, `ToastType.error` 

### Toast positions
```dart
Toast.show(
  context: context,
  type: ToastType.info,
  position: ToastPosition.topCenter,
  message: 'Top center toast',
);
```

Available positions: `topLeft`, `topCenter`, `topRight`, `middleLeft`, `middleCenter`, `middleRight`, `bottomLeft`, `bottomCenter`, `bottomRight`

### Custom animations
Customize how your toast appears and disappears with animations and curves:

```dart
Toast.show(
  context: context,
  type: ToastType.info,
  message: 'Animated toast',
  animation: const ToastAnimationConfig(
    type: ToastAnimation.slideInOut,
    curve: Curves.easeInOut,
    duration: Duration(milliseconds: 300),
  ),
);
```

### Custom transparency
```dart
Toast.show(
  context: context,
  type: ToastType.info,
  message: 'Top center toast',
  transparency: ToastTransparency.translucent,
);
```

### Custom duration
Control how long the toast is displayed

```dart
Toast.show(
  context: context,
  type: ToastType.success,
  message: 'This toast will stay for 5 seconds',
  duration: const Duration(milliseconds: 5000),
);
```

### Custom icons
Replace the default leading icon or add a trailing icon:

```dart
Toast.show(
  context: context,
  type: ToastType.info,
  message: 'Custom icons',
  trailingIcon: Icon(Icons.star, color: Colors.white, size: 24),
);
```

### Close button
Add a close button to allow users to dismiss the toast manually:

```dart
Toast.show(
  context: context,
  type: ToastType.info,
  message: 'Toast with close button',
  includeDefaultCloseAction: true,
  closeIcon: Icon(Icons.close_rounded, color: Colors.white, size: 20),
  closeIconTooltip: 'Close this notification',
);
```

### Action buttons
Add interactive buttons to your toast:

```dart
Toast.show(
  context: context,
  type: ToastType.info,
  title: 'Action needed',
  message: 'Do you want to proceed?',
  actions: [
    ToastAction(
      label: 'Yes',
      icon: Icons.check,
      onPressed: () {
        // Handle action
      },
      dismissAfterAction: true,
    ),
    ToastAction(
      label: 'No',
      icon: Icons.close,
      onPressed: () {
        // Handle action
      },
      dismissAfterAction: true,
    ),
  ],
);
```


### Loading state in actions
Show a loading indicator in action buttons:

```dart
Toast.show(
  context: context,
  type: ToastType.info,
  message: 'Processing...',
  actions: [
    ToastAction(
      label: 'Submit',
      onPressed: () async {
        // Perform async operation
      },
      isLoading: true,
      dismissAfterAction: false,
    ),
  ],
);
```

### Custom action buttons
Create fully custom action widgets:

```dart
Toast.show(
  context: context,
  type: ToastType.info,
  message: 'Custom action widget',
  actions: [
    ToastAction.custom(
      customWidget: IconButton(
        onPressed: () {
          // Handle custom action
        },
        icon: const Icon(Icons.favorite, color: Colors.white),
      ),
    ),
  ],
);
```


## License

This project is under the MIT license. You can view it inside this project at [LICENSE](LICENSE).

Feel free to clone and modify and use it how you like.