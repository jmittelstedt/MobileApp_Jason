part of 'example.dart';

class UpdateEventVariablesBuilder {
  String id;
  String title;
  String eventType;
  DateTime eventDate;
  String eventTime;
  Optional<double> _latitude = Optional.optional(nativeFromJson, nativeToJson);
  Optional<double> _longitude = Optional.optional(nativeFromJson, nativeToJson);
  Optional<String> _imagePath = Optional.optional(nativeFromJson, nativeToJson);

  final FirebaseDataConnect _dataConnect;  UpdateEventVariablesBuilder latitude(double? t) {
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

  UpdateEventVariablesBuilder(this._dataConnect, {required  this.id,required  this.title,required  this.eventType,required  this.eventDate,required  this.eventTime,});
  Deserializer<UpdateEventData> dataDeserializer = (dynamic json)  => UpdateEventData.fromJson(jsonDecode(json));
  Serializer<UpdateEventVariables> varsSerializer = (UpdateEventVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<UpdateEventData, UpdateEventVariables>> execute() {
    return ref().execute();
  }

  MutationRef<UpdateEventData, UpdateEventVariables> ref() {
    UpdateEventVariables vars= UpdateEventVariables(id: id,title: title,eventType: eventType,eventDate: eventDate,eventTime: eventTime,latitude: _latitude,longitude: _longitude,imagePath: _imagePath,);
    return _dataConnect.mutation("UpdateEvent", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class UpdateEventEventUpdate {
  final String id;
  UpdateEventEventUpdate.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final UpdateEventEventUpdate otherTyped = other as UpdateEventEventUpdate;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  UpdateEventEventUpdate({
    required this.id,
  });
}

@immutable
class UpdateEventData {
  final UpdateEventEventUpdate? event_update;
  UpdateEventData.fromJson(dynamic json):
  
  event_update = json['event_update'] == null ? null : UpdateEventEventUpdate.fromJson(json['event_update']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final UpdateEventData otherTyped = other as UpdateEventData;
    return event_update == otherTyped.event_update;
    
  }
  @override
  int get hashCode => event_update.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (event_update != null) {
      json['event_update'] = event_update!.toJson();
    }
    return json;
  }

  UpdateEventData({
    this.event_update,
  });
}

@immutable
class UpdateEventVariables {
  final String id;
  final String title;
  final String eventType;
  final DateTime eventDate;
  final String eventTime;
  late final Optional<double>latitude;
  late final Optional<double>longitude;
  late final Optional<String>imagePath;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  UpdateEventVariables.fromJson(Map<String, dynamic> json):
  
  id = nativeFromJson<String>(json['id']),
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

    final UpdateEventVariables otherTyped = other as UpdateEventVariables;
    return id == otherTyped.id && 
    title == otherTyped.title && 
    eventType == otherTyped.eventType && 
    eventDate == otherTyped.eventDate && 
    eventTime == otherTyped.eventTime && 
    latitude == otherTyped.latitude && 
    longitude == otherTyped.longitude && 
    imagePath == otherTyped.imagePath;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, title.hashCode, eventType.hashCode, eventDate.hashCode, eventTime.hashCode, latitude.hashCode, longitude.hashCode, imagePath.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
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

  UpdateEventVariables({
    required this.id,
    required this.title,
    required this.eventType,
    required this.eventDate,
    required this.eventTime,
    required this.latitude,
    required this.longitude,
    required this.imagePath,
  });
}

