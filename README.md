# Task Management Flutter App – Flodo AI Take-Home Assignment

## Candidate Information

Name: Uzma Ali
Track Chosen: Track B – Mobile Specialist
Tech Stack: Flutter, Dart, Hive (Local Database), Provider (State Management)

---

## Project Overview

This is a Task Management mobile application built using Flutter.
The app allows users to create, edit, delete, search, filter, and manage task dependencies efficiently with persistent local storage.

The application follows clean architecture principles and focuses on smooth UI/UX with responsive state updates.

---

## Features Implemented

### Core Requirements

Task Data Model includes:

• Title (Text)
• Description (Text)
• Due Date (Date)
• Status (To-Do / In Progress / Done)
• Blocked By (Optional dependency on another task)

---

### CRUD Operations

Users can:

• Create tasks
• View task list
• Update existing tasks
• Delete tasks

All operations persist locally using Hive database.

---

### Dependency Logic (Blocked Tasks)

If Task B depends on Task A:

• Task B appears greyed out
• Task B cannot be edited until Task A is marked Done
• Users receive a message if attempting interaction early

---

### Draft Persistence

If the user leaves the Add Task screen accidentally:

• Title and Description remain saved
• Draft restores automatically when reopening the screen

Implemented using SharedPreferences.

---

### Search & Filter

Search:

• Search tasks by title
• Debounced search (300ms delay for performance optimization)

Filter:

• Filter tasks by status
(To-Do / In Progress / Done / All)

---

### Async Save Simulation (Required)

A 2-second simulated API delay was implemented during:

• Task creation
• Task update

During this delay:

• UI remains responsive
• Save button disabled
• Loading indicator shown

This simulates real backend interaction behavior.

---

## Stretch Goal Implemented

Debounced Smart Search with Highlighting

Features:

• Search executes after 300ms pause in typing
• Improves performance and UX
• Matching text highlighted inside task titles

Example:

Searching "Stu"

Displays:

[Stu]dy Flutter

highlighted visually.

---

## State Management Approach

Provider was used for:

• Task list updates
• CRUD state handling
• Search filtering
• Dependency checking
• UI refresh synchronization

This keeps UI reactive and maintainable.

---

## Local Storage

Hive database used because:

• Fast lightweight NoSQL storage
• Offline persistence
• Ideal for Flutter apps without backend

SharedPreferences used for draft persistence.

---

## Project Structure

lib/

models/
task_model.dart

providers/
task_provider.dart

screens/
home_screen.dart
add_edit_task_screen.dart

main.dart

---

## Setup Instructions

1. Clone repository

git clone https://github.com/UzmaAli27/task-manager-flutter.git

2. Navigate to project folder

cd task_manager_app

3. Install dependencies

flutter pub get

4. Run app

flutter run

---
## AI Usage Report

AI tools used:

ChatGPT assisted with:

• Architecture planning
• Provider state management structure
• Hive integration guidance
• Debounced search implementation
• Highlighted search UI logic

Example challenge solved using AI:

Initially draft persistence logic was overwriting edit-mode task values.
This was resolved by separating edit-mode initialization from draft restoration logic inside initState().

## Technical Decision I Am Proud Of

I implemented dependency-based task blocking logic where tasks remain visually disabled until prerequisite tasks are completed. This ensures task workflow integrity and improves usability.

Additionally, I optimized search performance using debounced filtering and added highlighted matching text inside results for better UX.

---

## Demo Video Link

https://drive.google.com/file/d/117G4hORrlHepTQeyIoVXFGiY8-kdm71h/view?usp=sharing

The video demonstrates:

• Creating tasks
• Editing tasks
• Dependency blocking behavior
• Search & filter usage
• Debounced smart search highlight feature

---

## Submission Notes

Track Selected: Track B – Mobile Specialist
Stretch Goal Implemented: Debounced Smart Search with Highlighted Results

##AUTHOR
UZMA ALI
