part of 'example.dart';

class CreateEventVariablesBuilder {
  String title;
  String eventType;
  DateTime eventDate;
  String eventTime;
  Optional<double> _latitude = Optional.optional(nativeFromJson, nativeToJson);
  Optional<double> _longitude = Optional.optional(nativeFromJson, nativeToJson);
  Optional<String> _imagePath = Optional.optional(nativeFromJson, nativeToJson);

  final FirebaseDataConnect _dataConnect;  CreateEventVariablesBuilder latitude(double? t) {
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

  CreateEventVariablesBuilder(this._dataConnect, {required  this.title,required  this.eventType,required  this.eventDate,required  this.eventTime,});
  Deserializer<CreateEventData> dataDeserializer = (dynamic json)  => CreateEventData.fromJson(jsonDecode(json));
  Serializer<CreateEventVariables> varsSerializer = (CreateEventVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<CreateEventData, CreateEventVariables>> execute() {
    return ref().execute();
  }

  MutationRef<CreateEventData, CreateEventVariables> ref() {
    CreateEventVariables vars= CreateEventVariables(title: title,eventType: eventType,eventDate: eventDate,eventTime: eventTime,latitude: _latitude,longitude: _longitude,imagePath: _imagePath,);
    return _dataConnect.mutation("CreateEvent", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class CreateEventEventInsert {
  final String id;
  CreateEventEventInsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CreateEventEventInsert otherTyped = other as CreateEventEventInsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  CreateEventEventInsert({
    required this.id,
  });
}

@immutable
class CreateEventData {
  final CreateEventEventInsert event_insert;
  CreateEventData.fromJson(dynamic json):
  
  event_insert = CreateEventEventInsert.fromJson(json['event_insert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CreateEventData otherTyped = other as CreateEventData;
    return event_insert == otherTyped.event_insert;
    
  }
  @override
  int get hashCode => event_insert.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['event_insert'] = event_insert.toJson();
    return json;
  }

  CreateEventData({
    required this.event_insert,
  });
}

@immutable
class CreateEventVariables {
  final String title;
  final String eventType;
  final DateTime eventDate;
  final String eventTime;
  late final Optional<double>latitude;
  late final Optional<double>longitude;
  late final Optional<String>imagePath;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  CreateEventVariables.fromJson(Map<String, dynamic> json):
  
  title = nativeFromJson<String>(json['title']),
  eventType = nativeFromJson<String>(json['eventType']),
  eventDate = nativeFromJson<DateTime>(json['eventDate']),
  eventTime = nativeFromJson<String>(json['eventTime']) {
  
  
  
  
  
  
    latitude = Optional.optional(nativeFromJson, nativeToJson);
    latitude.value = json['latitude'] == null ? null : nativeFromJson<double>(json['latitude']);
  
  
    longitude = Optional.optional(nativeFromJson, nativeToJson);
    longitude.value = json['longitude'] == null ? null : nativeFromJson<double>(json['longitude']);
  
  
    imagePath = Optional.optional(nativeFromJson, nativeToJson);
    imagePath.value = json['imagePath'] == null ? null : nativeFromJson<String>(json['imagePath']);
  
  }
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CreateEventVariables otherTyped = other as CreateEventVariables;
    return title == otherTyped.title && 
    eventType == otherTyped.eventType && 
    eventDate == otherTyped.eventDate && 
    eventTime == otherTyped.eventTime && 
    latitude == otherTyped.latitude && 
    longitude == otherTyped.longitude && 
    imagePath == otherTyped.imagePath;
    
  }
  @override
  int get hashCode => Object.hashAll([title.hashCode, eventType.hashCode, eventDate.hashCode, eventTime.hashCode, latitude.hashCode, longitude.hashCode, imagePath.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['title'] = nativeToJson<String>(title);
    json['eventType'] = nativeToJson<String>(eventType);
    json['eventDate'] = nativeToJson<DateTime>(eventDate);
    json['eventTime'] = nativeToJson<String>(eventTime);
    if(latitude.state == OptionalState.set) {
      json['latitude'] = latitude.toJson();
    }
    if(longitude.state == OptionalState.set) {
      json['longitude'] = longitude.toJson();
    }
    if(imagePath.state == OptionalState.set) {
      json['imagePath'] = imagePath.toJson();
    }
    return json;
  }

  CreateEventVariables({
    required this.title,
    required this.eventType,
    required this.eventDate,
    required this.eventTime,
    required this.latitude,
    required this.longitude,
    required this.imagePath,
  });
}

