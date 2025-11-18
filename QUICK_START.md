# 🚀 QUICK START GUIDE - Counselor App

## Prerequisites
- Flutter SDK 3.9.2+
- Dart SDK
- VS Code or Android Studio
- iOS Simulator / Android Emulator / Physical Device

## Installation

### 1. Navigate to Project
```bash
cd c:\Users\Administrator\Desktop\counselor
```

### 2. Install Dependencies
```bash
flutter pub get
```

### 3. Run the App
```bash
flutter run
```

## 📱 App Structure

### Main Entry Point
- `lib/main.dart` - App starts here, loads CounselorDashboard

### Navigation Flow
```
Dashboard (Home)
├── Profile Setup
├── Appointments
├── Individual Session
├── Availability Management
├── Client Records
└── Performance & Stats
```

## 🎮 How to Test Each Feature

### 1. Dashboard
**What to Test:**
- View welcome card with counselor info
- Check quick stats (sessions, chats, tasks)
- Click quick action buttons
- View upcoming sessions
- Test bottom navigation

**Expected Behavior:**
- All buttons navigate to correct screens
- Mock data displays correctly
- Bottom nav switches active screen

---

### 2. Profile Setup
**How to Access:** 
- Dashboard → Menu (top-right) → Profile
- OR: Quick Actions → My Profile

**What to Test:**
- View profile photo placeholder
- Fill in bio and specialization
- Add certifications
- Click "Upload Documents"
- Check account status checklist
- Save profile

**Expected Behavior:**
- Form validation works
- Certifications can be added/removed
- Save shows success snackbar

---

### 3. Appointments
**How to Access:**
- Dashboard → "View All" (under Upcoming Sessions)
- OR: Bottom Nav → Schedule

**What to Test:**
- Switch between filters (All, Upcoming, Completed, Cancelled)
- View different session types (video, voice, chat)
- Check status badges
- Tap a session card

**Expected Behavior:**
- Filters work correctly
- Sessions display with proper colors and icons
- Empty states show when no results

---

### 4. Session Screen (MOST IMPORTANT)
**How to Access:**
- Dashboard → Upcoming Session → "Start" button
- OR: Appointments → Session Card

**What to Test:**

#### Pre-Session:
1. View client info
2. Check session details
3. Click "Start Session"

#### During Session:
1. Watch timer count up
2. Enter private notes
3. Click "Save Notes"
4. Select a risk level (try Medium or High)
5. Click "Create Incident Report" (if risk selected)
6. Click "Escalate to Doctor"
7. Click "End Session"

#### Post-Session:
1. View session summary
2. Enter recommended next steps
3. Click "Save & Close"

**Expected Behavior:**
- Timer starts at 00:00 and counts up
- Notes are saved with snackbar confirmation
- Risk selection updates UI
- Incident dialog shows notification list
- Escalate dialog accepts input
- End session shows summary with duration
- All actions show appropriate feedback

---

### 5. Availability Management
**How to Access:**
- Quick Actions → Manage Schedule
- OR: Bottom Nav → Schedule

**What to Test:**
1. Expand a day card (e.g., Monday)
2. Click "+" to add time slot
3. Select start time (e.g., 9:00 AM)
4. Select end time (e.g., 5:00 PM)
5. Click "Add"
6. Delete a time slot
7. Click "Block Time Off" (top left)
8. Select a date for PTO
9. Click "Save" (top right)

**Expected Behavior:**
- Time slots appear under each day
- Blocked dates show in list
- Save confirmation appears
- Days show "X time slot(s)" summary

---

### 6. Client Records
**How to Access:**
- Quick Actions → View Clients
- OR: Bottom Nav → Clients

**What to Test:**
1. View client list
2. Type in search bar (try "John")
3. Tap a client card
4. View modal with client details
5. Check available actions
6. Close modal

**Expected Behavior:**
- Search filters clients in real-time
- Modal slides up from bottom
- Access logging warning visible
- Actions are clickable
- Confidentiality banner shows

---

### 7. Performance & Payments
**How to Access:**
- Quick Actions → Performance
- OR: Bottom Nav → Stats

**What to Test:**
1. View earnings card
2. Switch time period (Week/Month/Year)
3. Check performance metrics
4. View session breakdown bars
5. Check client satisfaction ratings
6. View payout history
7. Click "Request Payout"

**Expected Behavior:**
- Time period buttons toggle
- All stats display correctly
- Progress bars show percentages
- Payout dialog shows balance
- Payout request shows confirmation

---

### 8. Logout
**How to Access:**
- Dashboard → Menu (top-right) → Logout

**What to Test:**
1. Click Logout
2. Confirm in dialog

**Expected Behavior:**
- Confirmation dialog appears
- Success message shows
- (In production: would redirect to login)

---

## 🔍 What to Look For

### ✅ Good Signs:
- Smooth navigation between screens
- No crashes or errors
- Buttons respond to taps
- Dialogs appear and close properly
- Snackbars show for confirmations
- Colors and icons are consistent
- Text is readable
- Empty states show when appropriate

### ⚠️ Issues to Note:
- Any navigation that doesn't work
- Missing text or overlapping UI
- Buttons that don't respond
- Console errors (check debug console)

---

## 🎨 UI Elements to Notice

### Colors:
- **Primary Purple**: Main theme color (#6C63FF)
- **Blue**: Video sessions, info elements
- **Green**: Voice sessions, success states
- **Purple**: Chat sessions
- **Orange**: Warnings, pending states
- **Red**: Errors, critical risk, escalations
- **Grey**: Inactive, disabled states

### Icons:
- 📹 Video camera for video sessions
- 📞 Phone for voice sessions
- 💬 Chat bubble for chat sessions
- ⭐ Star for ratings
- 📅 Calendar for scheduling
- ✓ Check mark for completed
- ⚠️ Warning for risks

### Cards:
- Rounded corners (16px)
- Subtle shadows
- Padding for breathing room
- Tap effects on interactive cards

---

## 🐛 Debugging

### Check Flutter Console
```bash
flutter run -v
```

### Hot Reload (During Development)
- Press `r` in terminal for hot reload
- Press `R` for hot restart
- Press `q` to quit

### View Logs
All API call points have `debugPrint` statements. Look for:
- "Saving availability: ..."
- "Starting session..."
- "Creating incident..."

---

## 📊 Mock Data Overview

### Counselor:
- Name: Dr. Sarah Johnson
- Email: sarah.johnson@counselor.com
- Specialization: Anxiety & Depression
- Rating: 4.8/5.0
- Total Sessions: 324
- Verified: Yes

### Sample Sessions:
1. **John Doe** - Video - In 1 hour
2. **Jane Smith** - Chat - In 3 hours
3. **Mike Wilson** - Voice - Tomorrow

### Sample Clients:
1. **John Doe** - 12 sessions, Active
2. **Jane Smith** - 8 sessions, Active
3. **Mike Wilson** - 15 sessions, Active
4. **Sarah Brown** - 3 sessions, Inactive

### Stats:
- Total Earnings: $15,420.50
- This Month: $1,840.00
- Sessions: 28 this month
- Avg Rating: 4.8
- Completion: 96.5%

---

## 🎯 Testing Checklist

Use this checklist to verify everything works:

- [ ] App launches successfully
- [ ] Dashboard displays correctly
- [ ] All 6 quick action buttons work
- [ ] Bottom navigation switches screens
- [ ] Profile setup form works
- [ ] Certifications can be added/removed
- [ ] Appointments list displays
- [ ] Filter chips work
- [ ] Session can be started
- [ ] Session timer counts up
- [ ] Notes can be typed and saved
- [ ] Risk levels can be selected
- [ ] Incident report dialog shows
- [ ] Escalate dialog shows
- [ ] Session can be ended
- [ ] Summary dialog appears
- [ ] Availability days can be expanded
- [ ] Time slots can be added
- [ ] PTO dates can be blocked
- [ ] Client search works
- [ ] Client details modal opens
- [ ] Performance stats display
- [ ] Time period filter works
- [ ] Payout request dialog shows
- [ ] Logout confirmation works

---

## 🚀 Next Steps After Testing

### For Production Deployment:

1. **Replace Mock Data**
   - Find all comments with "Mock data - replace with API call"
   - Implement HTTP requests to your backend
   - Add proper error handling

2. **Add Real Features**
   - WebRTC for video/voice
   - Chat messaging system
   - Push notifications
   - Secure token storage

3. **Security**
   - Implement JWT handling
   - Add encryption for sensitive data
   - Set up secure storage (flutter_secure_storage)

4. **Testing**
   - Write unit tests
   - Add widget tests
   - Perform integration testing

5. **Optimization**
   - Add loading indicators
   - Implement pagination
   - Optimize images
   - Add caching

---

## 📞 Support

If you encounter issues:
1. Check the debug console for errors
2. Verify Flutter is up to date: `flutter doctor`
3. Clean and rebuild: `flutter clean && flutter pub get && flutter run`
4. Check IMPLEMENTATION_SUMMARY.md for detailed feature info
5. Review FLOW_DIAGRAM.txt for architecture overview

---

## ✨ Enjoy Testing!

This app is fully functional with static data. Every screen works, every button does something, and the complete counselor workflow is implemented.

**Start by clicking around the Dashboard, then test the Session Screen to see the full lifecycle in action!** 🎉

