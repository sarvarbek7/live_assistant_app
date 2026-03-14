# CLAUDE.md

## Project Overview

This project is a **mobile-first Flutter superapp** called `live_assistant_app`.

The goal is to help users organize everyday life through multiple mini applications.

Each mini app is independent but lives inside the same Flutter application.

Examples of mini apps:

* Money Manager
* Task Manager
* Habit Tracker
* Future modules

The backend is controlled by the developer and provides synchronization APIs.

The application should work **offline-first** and synchronize with backend periodically.

---

# Core Architecture Principles

## 1. Mobile First

The application is designed **only for mobile devices**.

Do not implement desktop or tablet specific layouts unless explicitly requested.
User must be registered with email. Can create groups. User can be member of many groups. Each many app group rules is different.
 
---

## 2. Page Based Structure

All code organization must follow **page-based folders**.

Every screen must live in its own directory.

Example structure:

lib/
home/
home_page.dart

money_manager/
money_manager_page.dart

```
add_entry/
  add_entry_page.dart

transaction_list/
  transaction_list_page.dart
```

Future modules follow the same pattern.

Example:

task_manager/
habit_tracker/

Each module is self-contained.

---

## 3. Navigation Rules

Use Flutter navigation in a **clear hierarchical structure**.

Example flow:

HomePage
→ MoneyManagerPage
→ AddEntryPage

Routes must remain simple and readable.

Avoid deeply nested navigation structures.

---

## 4. Backend Synchronization

The application integrates with a custom backend.

Rules:

* The app must function **offline first**
* Local data must be stored locally
* Sync occurs:

  * automatically every day at `00:00`
  * manually when user presses **Sync button**

Never block UI waiting for backend.

Local data is the source of truth until synchronization occurs.

---

## 5. State Management

Prefer **simple and maintainable state management**.

Recommended options:

* Riverpod
* Provider
* Bloc

Avoid overly complex architecture.

---

## 6. Code Style

Rules:

* Keep widgets small
* Extract reusable widgets
* Avoid long widget build methods
* Separate UI and business logic

Prefer:

pages/
services/
models/
widgets/

inside each module if necessary.

---

# First Development Stage

Stage 1 focuses only on the following:

### Implement

Home Page
Money Manager module

### Home Page

Home page acts as a **launcher** for mini apps.

UI contains tiles or buttons for:

* Money Manager
* Task Manager (placeholder)
* Habit Tracker (placeholder)

Only Money Manager must be implemented initially.

---

### Money Manager

Capabilities for stage 1:

User can:

* in settings can choose currency
* add entry (income or expense) (entry has date, amount, category, note (optional))
* in category select add edit button to redirect categories page. 
* view transactions
* statistics expenses by categories

Required pages:

money_manager/
money_manager_page.dart

add_entry/
add_entry_page.dart

entries have categories and categories have subcategories

Future pages may include:

* statistics
* categories
* reports

---

# Backend Communication

Backend is handled separately.

Claude should assume:

* REST APIs exist
* JSON communication
* Authentication handled elsewhere

Focus only on client integration.

---

# Development Rules for Claude

When generating code:

1. Follow the **page based folder structure**
2. Do not create unnecessary abstractions
3. Avoid premature optimization
4. Write readable Flutter code
5. Prefer clarity over cleverness

Always generate **complete files**, not fragments.

---

# Long Term Vision

This application will grow into a **personal productivity superapp** containing multiple modules.

Each module should behave like an independent mini application but share:

* authentication
* synchronization
* navigation

Maintain strict modularity so new mini apps can be added easily.

---

End of instructions.
