class TasksDb {
  static const String boxName = 'tasks';
  static Future<void> init() async {
    await Hive.initFlutter();
    if(!Hive.isAdapterRegistered(TaskAdapter().typeId)){
      Hive.registerAdapter(TaskAdapter());
    }
    await Hive.openB
  }
}