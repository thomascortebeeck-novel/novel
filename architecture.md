# Novel - Interactive Multiplayer Storytelling Platform

## Overview
Novel is a premium cross-platform marketplace for interactive, gamified storytelling experiences. Users purchase digital novels and experience them through location-based tasks, challenges, and information pages either solo or in multiplayer groups via real-time lobbies.

## Tech Stack
- **Frontend**: Flutter 3.x
- **Navigation**: go_router (for deep linking and web URLs)
- **State Management**: flutter_riverpod
- **Backend**: Firebase (Authentication, Cloud Firestore, Storage, Cloud Functions)
- **Responsiveness**: LayoutBuilder and MediaQuery (Mobile <600px, Tablet 600-1200px, Desktop >1200px)

## Design System
### Color Palette
- **Primary Background**: #FAFAFA (White/Cream)
- **Primary Text**: #1A1A1A (Black)
- **Accent (CTA)**: #F5A623 (Orange) - Used sparingly
- **Secondary**: #E0E0E0 (Light Gray for borders/disabled)

### Typography
- **Primary Font**: Poppins (95% of app - headlines, body, UI)
- **Accent Font**: Covered By Your Grace (Sparingly for keywords only)

### UI Components
- Rounded corners: 8-12px
- Subtle elevation shadows
- 8px spacing grid

## Database Schema (Firestore Top-Level Collections)

### Collections Structure
1. **users**: user_id, email, first_name, last_name, avatar_url, is_admin, created_at
2. **novels**: novel_id, title, description, image_url, price, author_id, duration_minutes, is_published, created_at, updated_at
3. **pages**: page_id, novel_id (FK), page_number, page_type (enum: information, location, challenge, feedback), assets_url, is_visible, created_at, updated_at
4. **questions**: question_id, page_id, question_text, question_type (multiple_choice, open_ended, rating), has_correct_answers, created_at, updated_at
5. **answers**: answer_id, question_id, answer_text, is_correct, created_at, updated_at
6. **experiences**: experience_id, novel_id, creator_id, status (lobby, active, completed), created_at, updated_at
7. **experience_users**: experience_user_id, experience_id, user_id, current_page_number, is_ready, is_host, created_at, updated_at
8. **user_answers**: user_answer_id, experience_id, user_id, question_id, selected_answer_id, answer_text, created_at, updated_at
9. **invitations**: invitation_id, experience_id, novel_id, token, status, expires_at, created_at, updated_at
10. **purchases**: purchase_id, user_id, novel_id, status, created_at, updated_at

## Core Features & User Flows

### 1. Discovery & Purchase (Home)
- Responsive grid layout (1 col mobile, 3-4 col desktop)
- Browse novels with hero images
- Click opens detail page with description and price
- Users must purchase to add to library

### 2. Experience Creation (The Host)
- Navigate to Library → Select owned novel → "Create Experience"
- Creates document in `experiences` and `experience_users` (marks user as host)
- Redirects to Lobby Screen

### 3. The Lobby & Invitations (Multiplayer)
- Host generates deep link: `novel.app/invite/{unique_token}`
- Deep linking via go_router:
  - Logged out → Auth → Invite
  - Logged in → Check ownership → Add to experience_users → Lobby
- Real-time lobby UI with avatars and status indicators
- Host "Start Game" button (enabled when all ready)

### 4. The Gameplay (Dynamic Page Rendering)
- Linear sequence of Pages from `pages` collection
- Individual progress tracked in `experience_user.current_page_number`
- **Page Types**:
  - **Information**: Rich text, images/video, "Next" button
  - **Location**: Map view, location name/coordinates, "I'm here" confirmation
  - **Challenge**: Question rendering based on type (text field, radio, rating), saves to `user_answers`
  - **Feedback**: Shows challenge results or additional facts
- Navigation: "Next" increments current_page_number

### 5. Admin Panel
- Route: `/admin`
- Create Novels
- Page Builder: Add/reorder pages for novels, select page types

## Component Architecture

### Reusable Components
1. **ResponsiveScaffold**: Handles Bottom Nav (Mobile) vs. Side Rail (Desktop)
2. **NovelCard**: Reusable card for displaying novels in grids
3. **PageRenderer**: Factory widget that returns InfoView, LocationView, ChallengeView, or FeedbackView based on page_type
4. **StyledComponents**:
   - PrimaryButton (orange accent)
   - SecondaryButton (outlined)
   - StyledTextField

### Screen Hierarchy
```
- SplashScreen (checks auth state)
- AuthScreen (Login/Register with Email & Google)
- HomeScreen (Marketplace grid)
- NovelDetailScreen (Hero image, description, purchase)
- LibraryScreen (User's purchased novels)
- LobbyScreen (Real-time participant sync)
- GameScreen (Dynamic page rendering)
- AdminScreen (Novel & Page management)
```

## Implementation Plan

### Phase 1: Foundation & Navigation
1. ✓ Create architecture.md
2. Setup Firebase configuration
3. Install dependencies (riverpod, go_router, firebase packages, google_fonts)
4. Create custom theme with Poppins and Covered By Your Grace fonts
5. Setup go_router with deep linking configuration
6. Create auth models and services

### Phase 2: Data Layer
7. Create all data models (User, Novel, Page, Question, Answer, Experience, ExperienceUser, UserAnswer, Invitation, Purchase)
8. Create Firestore service classes for each model
9. Setup Riverpod providers for state management

### Phase 3: Authentication
10. Build AuthScreen (Email & Google sign-in)
11. Implement auth state management with Riverpod
12. Create SplashScreen with auth state checking

### Phase 4: Core Screens
13. Build HomeScreen (Marketplace with responsive grid)
14. Build NovelDetailScreen (Hero image, description, purchase flow)
15. Build LibraryScreen (User's purchased novels)
16. Build ResponsiveScaffold with navigation

### Phase 5: Multiplayer Experience
17. Build LobbyScreen (Real-time participants, ready states)
18. Implement invite deep linking logic
19. Create InviteHandler for routing logic

### Phase 6: Gameplay Engine
20. Build PageRenderer factory widget
21. Create InfoView, LocationView, ChallengeView, FeedbackView
22. Implement GameScreen with page progression
23. Add real-time sync for experience progress

### Phase 7: Admin Panel
24. Build AdminScreen layout
25. Create Novel creation form
26. Build Page Builder (add/reorder pages)
27. Implement admin-only routing guard

### Phase 8: Polish & Testing
28. Add loading states and error handling
29. Implement offline error handling
30. Test deep linking flows
31. Test multiplayer synchronization
32. Run compile_project and fix all errors

## Key Technical Notes
- **No Chapters**: Pages are direct children of Novels
- **Real-time**: Use StreamBuilders for Lobby and Gameplay
- **Deep Linking**: Critical for invite flow - must work from cold start
- **Responsive**: All screens must adapt to mobile/tablet/desktop
- **State Management**: Riverpod for auth, experiences, and real-time data
