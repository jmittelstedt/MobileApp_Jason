# dataconnect_generated SDK

## Installation
```sh
flutter pub get firebase_data_connect
flutterfire configure
```
For more information, see [Flutter for Firebase installation documentation](https://firebase.google.com/docs/data-connect/flutter-sdk#use-core).

## Data Connect instance
Each connector creates a static class, with an instance of the `DataConnect` class that can be used to connect to your Data Connect backend and call operations.

### Connecting to the emulator

```dart
String host = 'localhost'; // or your host name
int port = 9399; // or your port number
ExampleConnector.instance.dataConnect.useDataConnectEmulator(host, port);
```

You can also call queries and mutations by using the connector class.
## Queries

### ListEvents
#### Required Arguments
```dart
// No required arguments
ExampleConnector.instance.listEvents().execute();
```



#### Return Type
`execute()` returns a `QueryResult<ListEventsData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await ExampleConnector.instance.listEvents();
ListEventsData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = ExampleConnector.instance.listEvents().ref();
ref.execute();

ref.subscribe(...);
```

## Mutations

### CreateEvent
#### Required Arguments
```dart
String title = ...;
String eventType = ...;
DateTime eventDate = ...;
String eventTime = ...;
ExampleConnector.instance.createEvent(
  title: title,
  eventType: eventType,
  eventDate: eventDate,
  eventTime: eventTime,
).execute();
```

#### Optional Arguments
We return a builder for each query. For CreateEvent, we created `CreateEventBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class CreateEventVariablesBuilder {
  ...
   CreateEventVariablesBuilder latitude(double? t) {
   _latitude.value = t;
   return this;
  }
  CreateEventVariablesBuilder longitude(double? t) {
   _longitude.value = t;
   return this;
  }
  CreateEventVariablesBuilder imagePath(String? t) {
   _imagePath.value = t;
   return this;
  }

  ...
}
ExampleConnector.instance.createEvent(
  title: title,
  eventType: eventType,
  eventDate: eventDate,
  eventTime: eventTime,
)
.latitude(latitude)
.longitude(longitude)
.imagePath(imagePath)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<CreateEventData, CreateEventVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await ExampleConnector.instance.createEvent(
  title: title,
  eventType: eventType,
  eventDate: eventDate,
  eventTime: eventTime,
);
CreateEventData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String title = ...;
String eventType = ...;
DateTime eventDate = ...;
String eventTime = ...;

final ref = ExampleConnector.instance.createEvent(
  title: title,
  eventType: eventType,
  eventDate: eventDate,
  eventTime: eventTime,
).ref();
ref.execute();
```


### UpdateEvent
#### Required Arguments
```dart
String id = ...;
String title = ...;
String eventType = ...;
DateTime eventDate = ...;
String eventTime = ...;
ExampleConnector.instance.updateEvent(
  id: id,
  title: title,
  eventType: eventType,
  eventDate: eventDate,
  eventTime: eventTime,
).execute();
```

#### Optional Arguments
We return a builder for each query. For UpdateEvent, we created `UpdateEventBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class UpdateEventVariablesBuilder {
  ...
   UpdateEventVariablesBuilder latitude(double? t) {
   _latitude.value = t;
   return this;
  }
  UpdateEventVariablesBuilder longitude(double? t) {
   _longitude.value = t;
   return this;
  }
  UpdateEventVariablesBuilder imagePath(String? t) {
   _imagePath.value = t;
   return this;
  }

  ...
}
ExampleConnector.instance.updateEvent(
  id: id,
  title: title,
  eventType: eventType,
  eventDate: eventDate,
  eventTime: eventTime,
)
.latitude(latitude)
.longitude(longitude)
.imagePath(imagePath)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<UpdateEventData, UpdateEventVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await ExampleConnector.instance.updateEvent(
  id: id,
  title: title,
  eventType: eventType,
  eventDate: eventDate,
  eventTime: eventTime,
);
UpdateEventData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;
String title = ...;
String eventType = ...;
DateTime eventDate = ...;
String eventTime = ...;

final ref = ExampleConnector.instance.updateEvent(
  id: id,
  title: title,
  eventType: eventType,
  eventDate: eventDate,
  eventTime: eventTime,
).ref();
ref.execute();
```


### DeleteEvent
#### Required Arguments
```dart
String id = ...;
ExampleConnector.instance.deleteEvent(
  id: id,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<DeleteEventData, DeleteEventVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await ExampleConnector.instance.deleteEvent(
  id: id,
);
DeleteEventData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;

final ref = ExampleConnector.instance.deleteEvent(
  id: id,
).ref();
ref.execute();
```

