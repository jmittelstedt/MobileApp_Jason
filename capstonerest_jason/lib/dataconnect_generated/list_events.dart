part of 'example.dart';

class ListEventsVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  ListEventsVariablesBuilder(this._dataConnect, );
  Deserializer<ListEventsData> dataDeserializer = (dynamic json)  => ListEventsData.fromJson(jsonDecode(json));
  
  Future<QueryResult<ListEventsData, void>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<ListEventsData, void> ref() {
    
    return _dataConnect.query("ListEvents", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class ListEventsEvents {
  final String id;
  final String title;
  final String eventType;
  final DateTime eventDate;
  final String eventTime;
  final double? latitude;
  final double? longitude;
  final String? imagePath;
  ListEventsEvents.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  title = nativeFromJson<String>(json['title']),
  eventType = nativeFromJson<String>(json['eventType']),
  eventDate = nativeFromJson<DateTime>(json['eventDate']),
  eventTime = nativeFromJson<String>(json['eventTime']),
  latitude = json['latitude'] == null ? null : nativeFromJson<double>(json['latitude']),
  longitude = json['longitude'] == null ? null : nativeFromJson<double>(json['longitude']),
  imagePath = json['imagePath'] == null ? null : nativeFromJson<String>(json['imagePath']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListEventsEvents otherTyped = other as ListEventsEvents;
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
    if (latitude != null) {
      json['latitude'] = nativeToJson<double?>(latitude);
    }
    if (longitude != null) {
      json['longitude'] = nativeToJson<double?>(longitude);
    }
    if (imagePath != null) {
      json['imagePath'] = nativeToJson<String?>(imagePath);
    }
    return json;
  }

  ListEventsEvents({
    required this.id,
    required this.title,
    required this.eventType,
    required this.eventDate,
    required this.eventTime,
    this.latitude,
    this.longitude,
    this.imagePath,
  });
}

@immutable
class ListEventsData {
  final List<ListEventsEvents> events;
  ListEventsData.fromJson(dynamic json):
  
  events = (json['events'] as List<dynamic>)
        .map((e) => ListEventsEvents.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListEventsData otherTyped = other as ListEventsData;
    return events == otherTyped.events;
    
  }
  @override
  int get hashCode => events.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['events'] = events.map((e) => e.toJson()).toList();
    return json;
  }

  ListEventsData({
    required this.events,
  });
}

