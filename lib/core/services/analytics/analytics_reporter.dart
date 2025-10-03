/// Interface for reporting analytics events.
///
/// This interface should be implemented to report [AnalyticsEvent]s to the
/// analytics service being used by the application.
abstract interface class AnalyticsReporter {
  /// Logs the provided [event] to analytics.
  ///
  /// This method should be implemented to report the event to the analytics
  /// service being used by the application.
  ///
  /// The [event] should be logged to the analytics service as-is, including any
  /// parameters that are included with the event.
  Future<void> logEvent({required AnalyticsEvent event});

  /// Introduces the provided [user] to analytics.
  ///
  /// This method should be implemented to report the user to the analytics
  /// service being used by the application.
  ///
  /// The [user] should be logged to the analytics service as-is, including any
  /// parameters that are included with the user.
  Future<void> introduceUser({required AnalyticsUser user});

  /// Clears the current user from analytics.
  ///
  /// This method should be implemented to clear the current user from the
  /// analytics service being used by the application.
  Future<void> clearUser();

  /// Gets the ID of the current user from analytics.
  ///
  /// This method should be implemented to get the ID of the current user from
  /// the analytics service being used by the application.
  Future<String?> getUserId();
}

/// Represents an event that can be logged to analytics by [AnalyticsReporter].
///
/// This class can be used to track user interactions, screen views, or other
/// significant actions within the application.
///
/// It is recommended to create custom events by extending this class, although
/// events can also be added directly using this class.
base class AnalyticsEvent {
  const AnalyticsEvent(this.name, {this.parameters = const {}});

  /// The name of the event.
  ///
  /// It should be a unique identifier for the event that is understood by the
  /// analytics service being used.
  final String name;

  /// The parameters of the event.
  ///
  /// Parameters are optional and can be used to provide additional context or
  /// data with the event.
  final Set<AnalyticsParameter<Object>> parameters;

  @override
  String toString() => 'AnalyticsEvent(name: $name, parameters: ${parameters.join(', ')})';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is AnalyticsEvent && other.name == name && other.parameters == parameters;
  }

  @override
  int get hashCode => Object.hash(name, parameters);
}

/// A parameter that can be added to an [AnalyticsEvent].
///
/// Currently, there are two types of parameters:
/// - [StringAnalyticsParameter]
/// - [NumberAnalyticsParameter]
///
/// Other types are not supported by Firebase Analytics. If you are using a
/// different tool for analytics, you can create a custom parameter type.
sealed class AnalyticsParameter<T> {
  const AnalyticsParameter(this.name, this.value);

  /// The name of the parameter.
  final String name;

  /// The value of the parameter.
  final T value;
}

/// Analytics parameter that contains a [String] value.
final class StringAnalyticsParameter extends AnalyticsParameter<String> {
  const StringAnalyticsParameter(super.name, super.value);

  @override
  String toString() => 'StringAnalyticsParameter(name: $name, value: $value)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is StringAnalyticsParameter && other.name == name && other.value == value;
  }

  @override
  int get hashCode => name.hashCode ^ value.hashCode;
}

/// Analytics parameter that contains a [num] value.
final class NumberAnalyticsParameter extends AnalyticsParameter<num> {
  const NumberAnalyticsParameter(super.name, super.value);

  @override
  String toString() => 'NumberAnalyticsParameter(name: $name, value: $value)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is NumberAnalyticsParameter && other.name == name && other.value == value;
  }

  @override
  int get hashCode => name.hashCode ^ value.hashCode;
}

final class AnalyticsUser {
  final String id;
  final String firstName;
  final String lastName;

  AnalyticsUser({
    required this.id,
    required this.firstName,
    required this.lastName,
  });

  Map<String, String> get properties => {
        'first_name': firstName,
        'last_name': lastName,
      };

  @override
  String toString() => 'User(id: $id, firstName: $firstName, lastName: $lastName)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is AnalyticsUser &&
        other.id == id &&
        other.firstName == firstName &&
        other.lastName == lastName;
  }

  @override
  int get hashCode => id.hashCode ^ firstName.hashCode ^ lastName.hashCode;
}
