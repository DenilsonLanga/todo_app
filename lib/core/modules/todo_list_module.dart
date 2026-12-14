import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

abstract class TodoListModule {
  final Map<String,WidgetBuilder> routers;
  final List<SingleChildWidget>? providers;

  TodoListModule({required this.routers, required this.providers});

  Map<String,WidgetBuilder> get allRoutes{
    return routers.map((routeString, widgetbuilder){
      return MapEntry(routeString, (_) => MultiProvider(providers: providers ?? [Provider(create: (_)=> Object())], child: Builder(builder: (context)=> widgetbuilder(context),),));
    });
  }

  Widget getPage(String path, BuildContext context){
    final widgetBuilder = routers[path];

    if (widgetBuilder != null) {
      return MultiProvider(
        providers: providers ?? [Provider(create: (_)=> Object())], 
        child: Builder(builder: (context)=> widgetBuilder(context),),
        );
    }
    throw Exception();
  }
  
}