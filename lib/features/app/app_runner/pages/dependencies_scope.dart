import 'package:flutter/widgets.dart';
import 'package:zoom_boom/core/di/dependencies_container.dart';

/// Widget that provides access to application dependencies through the widget tree
class DependenciesScope extends InheritedWidget {
  /// The container holding all application dependencies
  final DependenciesContainer dependencies;

  /// Creates a new [DependenciesScope] with the required dependencies
  const DependenciesScope({
    required this.dependencies,
    required super.child,
    super.key,
  });

  /// Gets the [DependenciesContainer] from the nearest [DependenciesScope] ancestor
  static DependenciesContainer of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<DependenciesScope>();
    assert(scope != null, 'No DependenciesScope found in context');
    return scope!.dependencies;
  }

  @override
  bool updateShouldNotify(DependenciesScope oldWidget) => dependencies != oldWidget.dependencies;
}
