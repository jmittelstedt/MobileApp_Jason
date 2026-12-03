library dataconnect_generated;
import 'package:firebase_data_connect/firebase_data_connect.dart';
import 'package:flutter/foundation.dart';
import 'dart:convert';

part 'create_event.dart';

part 'update_event.dart';

part 'delete_event.dart';

part 'list_events.dart';







class ExampleConnector {
  
  
  CreateEventVariablesBuilder createEvent ({required String title, required String eventType, required DateTime eventDate, required String eventTime, }) {
    return CreateEventVariablesBuilder(dataConnect, title: title,eventType: eventType,eventDate: eventDate,eventTime: eventTime,);
  }
  
  
  UpdateEventVariablesBuilder updateEvent ({required String id, required String title, required String eventType, required DateTime eventDate, required String eventTime, }) {
    return UpdateEventVariablesBuilder(dataConnect, id: id,title: title,eventType: eventType,eventDate: eventDate,eventTime: eventTime,);
  }
  
  
  DeleteEventVariablesBuilder deleteEvent ({required String id, }) {
    return DeleteEventVariablesBuilder(dataConnect, id: id,);
  }
  
  
  ListEventsVariablesBuilder listEvents () {
    return ListEventsVariablesBuilder(dataConnect, );
  }
  

  static ConnectorConfig connectorConfig = ConnectorConfig(
    'us-east4',
    'example',
    'capstonerestjason',
  );

  ExampleConnector({required this.dataConnect});
  static ExampleConnector get instance {
    
    CacheSettings cacheSettings = CacheSettings(
      maxAge: Duration(milliseconds:0),
      storage: CacheStorage.persistent,
    );
    
    return ExampleConnector(
        dataConnect: FirebaseDataConnect.instanceFor(
            connectorConfig: connectorConfig,
            
            cacheSettings: cacheSettings,
            
            sdkType: CallerSDKType.generated));
  }

  FirebaseDataConnect dataConnect;
}
