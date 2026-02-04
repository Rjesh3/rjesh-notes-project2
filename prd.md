Product Requirements Document (PRD)
Rjesh Notes - Smart Notes Application

1. Document Information
FieldDetailsProject NameRjesh NotesDocument Version1.0DateFebruary 2, 2026PlatformAndroid (Flutter)Project TypeAcademic Project 2 SubmissionAuthorProduct Manager & Mobile Architect

2. Executive Overview
2.1 Project Purpose
Rjesh Notes is a minimal, stable, and evaluation-ready smart notes application built with Flutter. This PRD defines the MVP scope for academic submission, prioritizing stability, completeness, and successful evaluation over feature complexity.
2.2 Project Objectives

Deliver a fully functional notes application with authentication
Implement reliable offline-first architecture using Firebase
Provide clean, reviewer-friendly user experience
Ensure zero crashes and stable performance
Pass academic evaluation with complete feature implementation

2.3 Success Criteria

All MVP features functional without errors
Seamless offline/online synchronization
Clean, intuitive user interface
Complete documentation for evaluation
Successful Firebase integration


3. Product Scope
3.1 In Scope (MVP Features)

Email/password authentication
Create, read, update, delete (CRUD) notes
Category management with default categories
Category-based filtering
Offline support with automatic sync
Light/dark mode toggle
Timestamp tracking for notes

3.2 Explicitly Out of Scope

Password reset functionality
Anonymous or social authentication
Rich text formatting
Voice-to-text features
End-to-end encryption
Push notifications
Advertisements
Premium subscriptions
AI-powered features
Multi-user collaboration


4. Functional Requirements
4.1 Authentication Module
IDRequirementPriorityFR-01Users can sign up with email and passwordMust HaveFR-02Users can log in with email and passwordMust HaveFR-03Users can log out from the applicationMust HaveFR-04Authentication state persists across app restartsMust Have
Implementation Details:

Use Firebase Authentication
Email/password method only
Basic form validation (email format, password min 6 characters)
Error handling for common cases (existing email, wrong password, network errors)


4.2 Notes Management Module
IDRequirementPriority
View notes in a list (Notes dashboard)
FR-06Users can edit an existing noteMust HaveFR-07Users can delete a noteMust HaveFR-08Users can view all their notes in a listMust HaveFR-09Notes display createdAt and modifiedAt timestampsMust Have
Data Model - Note:
{
  noteId: string (auto-generated)
  userId: string (owner)
  title: string (required)
  body: string (required)
  category: string (required)
  createdAt: timestamp
  modifiedAt: timestamp
}

4.3 Category Management Module
IDRequirementPriorityFR-10Default categories available on first launch: Work, Personal, Study, IdeasMust HaveFR-11Users can assign a note to one categoryMust HaveFR-12Users can view notes grouped by categoryMust HaveFR-13Users can filter notes by categoryMust Have
Implementation Details:

Categories are predefined (no custom category creation)
Each note belongs to exactly one category
Category is mandatory when creating/editing a note
Default categories: Work, Personal, Study, Ideas


4.4 Offline Support Module
IDRequirementPriorityFR-14Users can view notes when offlineMust HaveFR-15Users can create notes when offlineMust HaveFR-16Users can edit notes when offlineMust HaveFR-17Users can delete notes when offlineMust HaveFR-18Changes sync automatically when connection is restoredMust Have
Implementation Details:

Enable Firestore offline persistence (default Flutter behavior)
Use modifiedAt timestamp for last-write-wins conflict resolution
No custom conflict resolution logic
Visual indicator for sync status (optional but recommended)


4.5 User Interface Module
IDRequirementPriorityFR-19Application supports light modeMust HaveFR-20Application supports dark modeMust HaveFR-21Users can toggle between light and dark modeMust HaveFR-22UI displays appropriate loading statesMust HaveFR-23UI displays error messages when operations failMust Have

5. Non-Functional Requirements
5.1 Performance Requirements
IDRequirementTargetNFR-01App launch time< 3 secondsNFR-02Note list load time< 2 secondsNFR-03Note creation/edit save time< 1 secondNFR-04Offline-to-online sync time< 5 seconds after connection restore
5.2 Reliability Requirements
IDRequirementTargetNFR-05Zero crashes during normal operation100% stabilityNFR-06Data integrity during offline/online transitions100% data preservationNFR-07Successful authentication rate> 99% (excluding user errors)
5.3 Usability Requirements
IDRequirementDescriptionNFR-08Intuitive navigationUsers can perform all core tasks without guidanceNFR-09Minimal learning curveFirst-time users can create a note within 1 minuteNFR-10Clean visual designUncluttered interface with clear hierarchyNFR-11Responsive UISmooth transitions, no jank or lag
5.4 Security Requirements
IDRequirementDescriptionNFR-12Data isolationUsers can only access their own notesNFR-13Secure authenticationFirebase Auth handles password securityNFR-14Firestore security rulesEnforce user-level access control
5.5 Compatibility Requirements
IDRequirementTargetNFR-15Minimum Android versionAndroid 6.0 (API level 23)NFR-16Target Android versionAndroid 14 (API level 34)NFR-17Screen size support4.5" to 7" screensNFR-18Orientation supportPortrait mode (primary)

6. Technical Architecture
6.1 Technology Stack
ComponentTechnologyVersion/DetailsFrameworkFlutterLatest stable (3.x)LanguageDartLatest stable (3.x)AuthenticationFirebase AuthLatestDatabaseCloud FirestoreLatestState ManagementProvider / setStateSimple, evaluation-safePlatformAndroidAPI 23 - 34
6.2 Firebase Configuration
Services Required:

Firebase Authentication

Email/Password provider enabled
No additional providers


Cloud Firestore

Offline persistence enabled by default
Security rules enforcing user isolation



Firestore Data Structure:
users (collection)
  └── {userId} (document)
      └── notes (subcollection)
          └── {noteId} (document)
              - title: string
              - body: string
              - category: string
              - createdAt: timestamp
              - modifiedAt: timestamp
Firestore Security Rules:
javascriptrules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId}/notes/{noteId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
  }
}
```

### 6.3 Application Architecture

**Architecture Pattern:** Clean Architecture (simplified for MVP)
```
lib/
├── main.dart
├── models/
│   ├── note.dart
│   └── user.dart
├── services/
│   ├── auth_service.dart
│   └── firestore_service.dart
├── screens/
│   ├── auth/
│   │   ├── login_screen.dart
│   │   └── signup_screen.dart
│   ├── home/
│   │   └── home_screen.dart
│   └── note/
│       ├── create_note_screen.dart
│       └── edit_note_screen.dart
├── widgets/
│   ├── note_card.dart
│   └── category_filter.dart
└── utils/
    ├── constants.dart
    └── theme.dart
```

### 6.4 State Management Strategy

**Approach:** Provider (or setState for simpler screens)

- **Authentication State:** Managed globally via Provider
- **Notes List:** StreamBuilder with Firestore snapshots
- **Theme State:** Provider for light/dark mode toggle
- **Form State:** Local setState for input forms

**Rationale:** Simple, stable, and evaluation-appropriate

### 6.5 Offline-First Implementation

**Strategy:**
1. Enable Firestore offline persistence (default in Flutter)
2. All CRUD operations work offline automatically
3. Firestore handles sync queue internally
4. Use `modifiedAt` for last-write-wins conflict resolution
5. No manual queue management required

**Data Flow:**
```
User Action → Firestore SDK → Local Cache (immediate)
                            → Cloud (when online)
```

---

## 7. User Interface Specifications

### 7.1 Screen Inventory

| Screen | Purpose | Key Elements |
|--------|---------|--------------|
| **Splash Screen** | Initial loading | App logo, loading indicator |
| **Login Screen** | User authentication | Email field, password field, login button, signup link |
| **Signup Screen** | New user registration | Email field, password field, confirm password, signup button |
| **Home Screen** | Notes list and navigation | Notes list, category filter, create button, logout, theme toggle |
| **Create Note Screen** | New note creation | Title input, body input, category selector, save button |
| **Edit Note Screen** | Edit existing note | Title input, body input, category selector, save button, delete button |

### 7.2 Navigation Flow
```
Splash → Authentication Check
         ├─ Logged Out → Login ↔ Signup
         └─ Logged In → Home
                        ├─ Create Note → Save → Home
                        ├─ Edit Note → Save/Delete → Home
                        └─ Logout → Login
7.3 UI Components
Essential Components:

Text input fields with validation
Primary action buttons (elevated)
Secondary action buttons (text/outlined)
Note cards with category badges
Category filter chips
Loading indicators (circular progress)
Error/success snackbars
Theme toggle switch

7.4 Design Principles

Minimalism: Clean layouts, ample whitespace
Clarity: Clear labels, obvious actions
Consistency: Uniform spacing, colors, typography
Accessibility: Readable text sizes, sufficient contrast
Responsiveness: Smooth animations (subtle only)

7.5 Color Scheme
Light Mode:

Primary: Blue (#2196F3)
Background: White (#FFFFFF)
Surface: Light Grey (#F5F5F5)
Text: Dark Grey (#212121)

Dark Mode:

Primary: Light Blue (#64B5F6)
Background: Dark Grey (#121212)
Surface: Darker Grey (#1E1E1E)
Text: White (#FFFFFF)


8. User Workflows
8.1 User Registration & Login
Workflow: Sign Up

User opens app (first time)
Lands on Login screen
Taps "Sign Up" link
Enters email and password
Taps "Sign Up" button
System validates input
Firebase creates account
User redirected to Home screen

Workflow: Login

User opens app
Lands on Login screen
Enters credentials
Taps "Login" button
System authenticates
User redirected to Home screen


8.2 Create Note
Workflow:

User taps "+" FAB on Home screen
Create Note screen opens
User enters title (required)
User enters body (required)
User selects category from dropdown (default: "Personal")
User taps "Save" button
System validates inputs
Note created with timestamps
User returned to Home screen
New note appears in list


8.3 Edit Note
Workflow:

User taps on note card from list
Edit Note screen opens with existing data
User modifies title/body/category
User taps "Save" button
System updates note
modifiedAt timestamp updated
User returned to Home screen
Updated note reflected in list


8.4 Delete Note
Workflow:

User opens note in Edit screen
User taps "Delete" button
Confirmation dialog appears
User confirms deletion
Note removed from Firestore
User returned to Home screen
Note removed from list


8.5 Filter by Category
Workflow:

User views Home screen with all notes
User taps category filter chips (e.g., "Work")
Notes list updates to show only "Work" notes
User taps "All" to reset filter
All notes displayed again


8.6 Offline Usage
Workflow:

User loses internet connection
App continues functioning normally
User creates/edits/deletes notes
Changes stored locally by Firestore
Connection restored
Firestore automatically syncs changes
All devices reflect updated data


9. Data Management
9.1 Data Models
User Model:
dartclass AppUser {
  final String uid;
  final String email;
  
  AppUser({required this.uid, required this.email});
}
Note Model:
dartclass Note {
  final String noteId;
  final String userId;
  final String title;
  final String body;
  final String category;
  final DateTime createdAt;
  final DateTime modifiedAt;
  
  Note({
    required this.noteId,
    required this.userId,
    required this.title,
    required this.body,
    required this.category,
    required this.createdAt,
    required this.modifiedAt,
  });
  
  // toMap() and fromMap() methods for Firestore
}
```

### 9.2 Default Categories

Predefined categories (no user creation):
- **Work:** Professional tasks, meetings, projects
- **Personal:** Daily life, errands, personal thoughts
- **Study:** Educational notes, research, learning
- **Ideas:** Creative thoughts, brainstorming, inspiration

### 9.3 Data Validation

| Field | Validation Rules |
|-------|------------------|
| **Email** | Valid email format, not empty |
| **Password** | Minimum 6 characters, not empty |
| **Note Title** | Not empty, max 100 characters |
| **Note Body** | Not empty, max 10,000 characters |
| **Category** | Must be one of four predefined categories |

### 9.4 Data Synchronization

**Conflict Resolution:**
- Last-write-wins using `modifiedAt` timestamp
- Firestore handles this automatically
- No manual merge logic required

**Sync Behavior:**
- Automatic background sync when online
- No user intervention needed
- Visual sync indicator (optional)

---

## 10. Testing Requirements

### 10.1 Testing Scope

| Test Type | Coverage |
|-----------|----------|
| **Unit Tests** | Models, utility functions |
| **Integration Tests** | Firebase service methods |
| **Widget Tests** | Individual UI components |
| **Manual Testing** | Complete user workflows |

### 10.2 Critical Test Cases

**Authentication:**
1. Successful signup with valid credentials
2. Login with correct credentials
3. Login failure with wrong password
4. Signup failure with existing email
5. Logout functionality
6. Auth state persistence

**Notes CRUD:**
1. Create note with all fields
2. Create note fails with empty title
3. Edit note successfully
4. Delete note with confirmation
5. View all notes
6. Filter notes by category

**Offline Functionality:**
1. Create note while offline
2. Edit note while offline
3. Delete note while offline
4. Sync changes when back online
5. View notes while offline

**UI/UX:**
1. Theme toggle (light/dark)
2. Category filter functionality
3. Loading states display correctly
4. Error messages display correctly
5. Navigation flows work smoothly

---

## 11. Deployment & Deliverables

### 11.1 Deployment Checklist

- [ ] Firebase project created and configured
- [ ] Firebase Auth email/password provider enabled
- [ ] Firestore database created
- [ ] Firestore security rules deployed
- [ ] Flutter app built in release mode
- [ ] APK generated and tested
- [ ] All MVP features functional
- [ ] No crashes during test scenarios
- [ ] Documentation complete

### 11.2 Project Deliverables

| Deliverable | Description |
|-------------|-------------|
| **APK File** | Release build of Rjesh Notes app |
| **Source Code** | Complete Flutter project with clear structure |
| **Firebase Config** | `google-services.json` and setup instructions |
| **Documentation** | This PRD + README with setup instructions |
| **Test Report** | Summary of tested features and results |
| **User Guide** | Simple guide on how to use the app |

### 11.3 Documentation Requirements

**README.md should include:**
1. Project overview
2. Features list
3. Prerequisites (Flutter, Firebase)
4. Setup instructions
5. Build instructions
6. Firebase configuration steps
7. Known limitations

**Setup Instructions Template:**
```
1. Clone repository
2. Install Flutter dependencies: flutter pub get
3. Add google-services.json to android/app/
4. Run: flutter run

12. Project Constraints & Assumptions
12.1 Constraints
ConstraintImpactAcademic TimelineMust be completed within project deadlinePlatformAndroid only (no iOS)BackendFirebase only (no custom backend)FeaturesStrictly MVP scope (no additional features)ResourcesSingle developer (assumed)
12.2 Assumptions

Users have Android devices (API 23+)
Users have internet connection for initial setup
Users understand basic note-taking concepts
Firebase free tier is sufficient for project scope
App will be evaluated in controlled environment

12.3 Risks & Mitigation
RiskLikelihoodImpactMitigationFirebase quota limitsLowMediumUse free tier conservatively; monitor usageOffline sync conflictsMediumLowUse Firestore's default last-write-winsApp crashes during evaluationLowHighThorough testing before submissionComplex features causing delaysMediumHighStick strictly to MVP scope

13. Success Metrics
13.1 Evaluation Success Criteria
MetricTargetFeature Completeness100% of MVP features workingStabilityZero crashes during demonstrationOffline FunctionalitySeamless offline/online transitionsUI QualityClean, professional appearanceDocumentationComplete and clearCode QualityWell-structured, readable code
13.2 Acceptance Criteria
The project is considered complete when:
✅ All functional requirements (FR-01 to FR-23) are implemented
✅ All non-functional requirements are met
✅ Firebase integration is stable and secure
✅ Offline support works reliably
✅ Light/dark mode toggle functions correctly
✅ Zero critical bugs or crashes
✅ All deliverables are prepared
✅ Documentation is comprehensive

14. Appendix
14.1 Glossary
TermDefinitionMVPMinimum Viable Product - core features onlyCRUDCreate, Read, Update, Delete operationsFirestoreGoogle's NoSQL cloud databaseFirebase AuthAuthentication service by GoogleProviderFlutter state management solutionOffline PersistenceLocal data caching for offline use
14.2 Reference Documents

Flutter Documentation: https://docs.flutter.dev
Firebase Documentation: https://firebase.google.com/docs
Firestore Security Rules: https://firebase.google.com/docs/firestore/security/get-started
Material Design Guidelines: https://m3.material.io

14.3 Contact Information
For Academic Evaluation Queries:

Project Type: Academic Project 2
Submission Format: PRD + Working Application
Evaluation Focus: Stability, Completeness, Documentation


Document Approval
RoleNameStatusProduct Manager[To be filled]✅ ApprovedTechnical Lead[To be filled]✅ ApprovedAcademic Supervisor[To be filled]Pending Review

Document Version: 1.0
Last Updated: February 2, 2026
Next Review: Upon evaluation completion

IMPORTANT NOTES FOR IMPLEMENTATION
🎯 Focus Areas:

Stability first - Avoid experimental features
Complete all MVP features - No partial implementations
Test thoroughly - Especially offline scenarios
Document clearly - Reviewers should understand instantly
Keep it simple - Simple working code > complex broken code

⚠️ Common Pitfalls to Avoid:

Adding features not in MVP scope
Over-engineering the architecture
Complex state management
Custom conflict resolution
Incomplete Firebase setup
Poor error handling

✅ Pre-Submission Checklist:

All FR requirements implemented
All NFR requirements verified
Firebase fully configured
APK builds without errors
Offline mode tested extensively
Documentation reviewed
Code is clean and commented


END OF DOCUMENT