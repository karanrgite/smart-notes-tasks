# smart_notes_tasks_app

Task App

## Getting Started

**Clean Architecture • Hive Offline Storage • BLoC • Responsive Design**

![Flutter](https://img.shields.io/badge/Flutter-3.24-blue?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.5-orange?logo=dart&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-green)

## ? Features I Built

? **Complete CRUD** - Add, Edit, Delete, View tasks  
? **Smart Priority Sorting** - High?Medium?Low + Date  
? **Offline Storage** - Hive NoSQL database (no internet needed)  
? **Swipe to Delete** - Gesture-based deletion  
? **Pull to Refresh** - Real-time list updates  
? **Responsive UI** - Mobile, Tablet, Desktop  
? **Image Picker** - Camera + Gallery support  
? **Priority Colors** - Red(High), Orange(Medium), Green(Low)  
? **Checkbox Toggle** - Mark complete instantly  

## ?? App Screenshots

| Empty Home | Add Task Form | Task List with Colors |
|------------|---------------|----------------------|
| ![Home](screenshots/home.png) | ![Add Task](screenshots/add_task.png) | ![Tasks](screenshots/tasks.png) |


## ??? Clean Architecture Breakdown

DOMAIN DATA PRESENTATION
+-- Task.dart +-- Hive +-- BLoC
+-- Repository +-- TaskModel +-- HomeScreen
+-- UseCases +-- Repository +-- AddEditTask
? ? ?
Business Logic Storage Reactive UI

text

## ?? Run My App (3 Commands)

```bash
git clone https://github.com/karanrgite/taskflow.git
cd taskflow
flutter pub get && flutter run


?? Project Structure
text
lib/
+-- core/                 # App constants, themes, utils
¦   +-- constants/
¦   +-- theme/
¦   +-- utils/
+-- features/tasks/       # Task feature module
¦   +-- data/            # Database layer
¦   ¦   +-- datasources/ # TaskLocalDataSource (Singleton)
¦   ¦   +-- repositories/
¦   +-- domain/          # Business logic
¦   ¦   +-- entities/
¦   ¦   +-- repositories/
¦   +-- presentation/    # UI + State
¦       +-- bloc/
¦       +-- pages/
¦       +-- widgets/
+-- main.dart


??? Tech Stack
text
-  Flutter + Dart
-  Hive (Offline NoSQL)
-  flutter_bloc (State Management)  
-  flutter_native_splash
-  image_picker
-  uuid
-  Clean Architecture


?? How Task Creation Works
text
1. FAB tap ? AddEditTaskScreen
2. Form validation ? Task Entity  
3. AddTaskEvent ? TaskBloc
4. TaskLocalDataSource.addTask()
5. Hive saves TaskModel
6. Auto reload ? Tasks sorted
7. HomeScreen rebuilds instantly


?? My Technical Decisions
Choice	Reason
Clean Architecture	Easy to test + maintain
Hive Database	Lightning fast + offline
BLoC Pattern	Predictable state changes
Singleton DataSource	Single Hive box instance
ResponsiveHelper	Works on all screen sizes


?? What I Tested
text
? App launches without crash
? Tasks persist after restart
? Priority sorting correct
? Swipe delete works
? Pull-to-refresh updates
? Checkbox toggles instantly
? Image picker works
? Mobile + Desktop layouts
?? Try on Real Device


bash
# Connect phone (USB debugging ON)
flutter devices     # See your phone
flutter run         # Install + run
?? Build for Production
bash
flutter build apk --release     # Android APK
flutter build appbundle         # Play Store  
flutter build web              # Website


?? Performance
text
App Size: ~12MB
Startup: <2 seconds
100 Tasks: 60fps smooth
Hive Write: <50ms per task
Memory: <100MB peak

?? Key Files to Check
text
main.dart                 # Hive init + BlocProvider
TaskBloc.dart             # All business logic
TaskLocalDataSource.dart  # Singleton database
HomeScreen.dart           # Responsive task list
AddEditTaskScreen.dart    # Complete form + image picker

?? What I Learned
Clean Architecture scales - Easy to add features

BLoC = Predictable - No random UI updates

Hive = Perfect - For offline-first apps

Singleton fixes - Database connection issues

Responsive design - One codebase, all platforms

<div align="center">
????? Built by Karan Ramdas Gite
Full Stack Flutter Developer
karanrgite | January 2026