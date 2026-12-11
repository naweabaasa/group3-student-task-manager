# StudyNest

**Group 3** | Section C: Group Practical Project

A Flutter student task manager that helps students plan their work, tick tasks off, and see how much they have achieved. Built as the Section C group practical project, on top of the starter Flutter Student Task Manager app.

## Description

StudyNest lets a student add tasks with a priority and due date, mark them as complete, and track overall progress on a dashboard. A personal profile page greets the student by name, and the app encourages them along the way with friendly messages and a celebration popup when a task is finished.

## Features

The starter app already had three sample tasks, a field to add tasks, a checkbox to complete them, and three tabs (Tasks, Progress and Profile). Everything below is what our group added or improved.

**Tasks**
- Add tasks with a title, priority (High / Medium / Low) and an optional due date
- Tick tasks as complete, with a congratulations popup when a task is finished
- Edit a task's title, priority and due date
- Delete a task with the delete button on each task
- Total task counter and completed task counter
- Empty message when there are no tasks: "No tasks available. Add a new task!"
- Filter tasks by All, Pending, Completed or Recycle Bin
- Recycle Bin to restore deleted tasks or delete them permanently
- "Clear completed" and "Delete all" (with confirmation) buttons
- Time-based greeting (Good morning, Good afternoon, etc.) with the number of tasks left

**Progress**
- Dashboard with total, completed and pending counts shown in cards with icons
- Animated `LinearProgressIndicator` and progress ring with percentage
- Encouraging messages that change with progress
- "Up next" and "Completed" cards listing tasks
- Celebration card when every task is done

**Profile**
- Student details (name, ID, course, year) stored in a Map
- Edit option; the name is used in the greetings across the app

## Screenshots

### Tasks

<img src="screenshots/task1.png" alt="Tasks page 1" width="32%"> <img src="screenshots/task2.png" alt="Tasks page 2" width="32%"> <img src="screenshots/task3.png" alt="Tasks page 3" width="32%">

### Progress

<img src="screenshots/progress1.png" alt="Progress page 1" width="32%"> <img src="screenshots/progress2.png" alt="Progress page 2" width="32%"> <img src="screenshots/progress3.png" alt="Progress page 3" width="32%">

### Profile

<img src="screenshots/profile1.png" alt="Profile page" width="32%">

## Tech Stack

- [Flutter](https://flutter.dev/) (Dart)
- Material Design widgets
- `flutter_test` for widget tests
- Git and GitHub for collaboration

## Project Structure

```
Student-Task-Manager-Flutter-Exam-/
├── lib/
│   ├── main.dart              <- where the app starts
│   ├── models/                <- Task class, profile data and deleted tasks data
│   ├── pages/
│   │   ├── home_page.dart     <- holds the task list and the bottom tabs
│   │   ├── tasks_page.dart    <- Tab 1: task list, Add Task form, filters, Recycle Bin
│   │   ├── progress_page.dart <- Tab 2: progress dashboard
│   │   └── profile_page.dart  <- Tab 3: user profile
│   ├── theme/
│   │   └── app_theme.dart     <- the app's colours and styling
│   └── widgets/
│       └── task_tile.dart     <- one task card, reused for every task
├── assets/                    <- images and icons
├── screenshots/               <- app screenshots used in this README
├── test/
│   ├── profile_page_test.dart
│   ├── progress_page_test.dart
│   ├── tasks_page_test.dart
│   └── widget_test.dart
├── android/, ios/, web/, windows/  <- platform folders
├── analysis_options.yaml
├── pubspec.yaml
└── README.md
```

## Installation

1. Installed Flutter. Checked with `flutter doctor`.
2. Each collaborator cloned the repository:
   ```bash
   git clone https://github.com/naweabaasa/group3-student-task-manager.git
   cd student-task-manager
   ```
3. Install the dependencies:
   ```bash
   flutter pub get
   ```
4. Run the app on a connected device or emulator:
   ```bash
   flutter run
   ```
5. Check the code for errors and warnings:
   ```bash
   flutter analyze
   ```
6. Run the tests:
   ```bash
   flutter test
   ```

## Project Setup and Collaboration

- The group leader, Nawe Abaasa, cloned the starter Flutter Student Task Manager app and created the group repository from it.
- The other members were added to the repository as collaborators.
- Each member cloned the leader's repository, ran `flutter pub get` and `flutter run`, and contributed code from their own GitHub account with their own commits.
- Members worked on separate branches and merged their work into `master` using pull requests:

| Branch | Used for |
|--------|----------|
| `master` | Main branch with the combined app (Home page, UI and UX) |
| `feature/tasks` | Tasks page |
| `winnie` | Progress page |
| `raidah-profile` | Profile page |

## Group Contributions

| Name | Registration Number | Contribution |
|------|---------------------|--------------|
| Nawe Abaasa (Group Leader) | 2025/DSC/0012/SS | **Home page and UI/UX design.** Created the repository and worked on the master branch.<br>• Home page that holds the task list and the Tasks, Progress and Profile tabs<br>• UI/UX design: consistent colour palette, clear typography, icons, cards and spacing<br>• Its own look and identity ("StudyNest"), different from the starter app |
| Keeya Tracy | 2025/DSC/004/SS | **Tasks page.**<br>• Delete tasks: a delete button on each task, and the list updates straight away<br>• Task counter: total number of tasks<br>• Completed tasks: number of completed tasks<br>• Empty message: "No tasks available. Add a new task!"<br>• List, add and complete tasks<br>• Extras: priorities, due dates, editing, filters, Recycle Bin, congratulations popup |
| Winnie Among | 2025/DSC/001/SS | **Progress page.**<br>• Dashboard with total, completed and pending counts<br>• `LinearProgressIndicator` showing overall progress<br>• Encouraging messages that change with progress, and a message when all tasks are done<br>• Cards and icons used throughout<br>• Extras: progress ring with percentage, "Up next" and "Completed" cards |
| Ntale Raidah | 2025/DSC/0020/SS | **Profile page.**<br>• Student name, student ID, course and year of study, stored in a Map<br>• Avatar showing the student's initials<br>• Edit option to change the details |
