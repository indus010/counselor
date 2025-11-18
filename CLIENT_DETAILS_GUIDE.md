# Client Details Bar - Complete Implementation Guide

## Overview
The Client Details Bar is a comprehensive, "flowing" interface component that displays all 13 required client intake information fields. It appears in the main dashboard, allowing counselors to easily access complete client context before and during sessions.

## ✅ All 13 Requirements Implemented

### 1. User ID
- **Display**: Subtle text below display name
- **Format**: `CL-YYYY-NNNNN` (e.g., CL-2024-00145)
- **Location**: Header section, ClientDetailsBar

### 2. Display Name
- **Display**: Prominent header with avatar
- **Styling**: Large, bold text (18pt in bar, 20pt in sheet)
- **Features**: First letter shown as avatar fallback

### 3. Age
- **Display**: Compact format with icon
- **Format**: `28y` in bar, "28 years" in full sheet
- **Icon**: Person icon for quick recognition

### 4. Issue/Reason for Counseling
- **Display**: Highlighted section in blue container
- **Components**:
  - Primary issue (bold, prominent)
  - Detailed reason (expanded in sheet)
  - Client goals (bullet list in sheet)
- **Purpose**: Immediately visible to counselor

### 5. Chat History
- **Quick Stats**:
  - Total chat sessions count
  - Chat icon badge
- **Detailed View**:
  - Previous chat messages (last 3)
  - Message preview with timestamp
  - Sender indication (client/counselor)
- **Color**: Blue theme

### 6. Call History
- **Quick Stats**:
  - Total call sessions count
  - Phone icon badge
- **Detailed View**:
  - Previous calls (last 3)
  - Duration and date
  - Session notes preview
- **Color**: Orange theme

### 7. Profession
- **Display**: Work icon with text
- **Components**:
  - Profession/job title
  - Employment status (if provided)
- **Location**: Basic information section

### 8. Feedback History
- **Quick Stats**:
  - Average rating (star icon + number)
  - Displayed in bottom row of bar
- **Detailed View**:
  - Recent feedback (last 3)
  - Star ratings (visual)
  - Comments from client
  - Session date and type
- **Note**: Feedback directed to admin
- **Color**: Amber/gold theme

### 9. Risk Flag (Green, Yellow, Red)
- **Visual Indicators**:
  - **Green**: ✓ No risk / Low concern
  - **Yellow**: ⚠ Moderate concern / Monitoring needed
  - **Red**: ❌ High risk / Immediate attention
- **Display**:
  - Border color of entire bar matches flag
  - Badge on avatar
  - Prominent badge in bottom row
  - Detailed section in sheet with reason
- **Icons**:
  - Green: `check_circle`
  - Yellow: `warning_amber`
  - Red: `error`

### 10. Session Details with Minutes
- **Quick Stats**:
  - Total sessions count
  - Total minutes count
  - Last session date/type
- **Display**: Four stat chips in bar
- **Components**:
  - Purple chip: Session count
  - Green chip: Total minutes
  - Date of last session (if exists)
- **Purpose**: Track engagement and duration

### 11. Insights and Reports (Returning Clients)
- **Indicator**: Gold "RETURNING" badge
- **Client Insights**:
  - Mood trend (improving/stable/declining)
  - Common themes (chips)
  - Engagement score (0-100%)
  - Progress summary
  - Recommendations list
- **Progress Reports**:
  - Report cards with date
  - Summary text
  - Metrics data
- **Display**: Only shown if `isReturningClient == true`
- **Color**: Teal/amber theme

### 12. Emergency Contact & Support Resources
- **Emergency Contact**:
  - Name, relationship
  - Phone, email
  - Highlighted in red
- **Support Resources**:
  - List of available resources
  - Hotlines, services
  - Crisis information
- **Color**: Red theme (urgent)
- **Critical**: Always accessible

### 13. Language Preference
- **Display**:
  - Primary language (prominent)
  - Additional languages (if any)
  - Globe icon
- **Location**: Header quick info + dedicated section
- **Purpose**: Ensure proper communication

## 🚨 Crisis Mode

When `hasActiveCrisis == true`:
- **Red CRISIS badge** in header
- **Full-width alert** at top of detail sheet
- Emergency protocols reminder
- Emergency contact prominently displayed
- Support resources highlighted

## Architecture

### Files Created

1. **`lib/models/client_intake.dart`**
   - Main `ClientIntake` model
   - `RiskFlag` enum
   - Supporting models:
     - `ChatMessage`
     - `CallRecord`
     - `SessionFeedback`
     - `ClientInsights`
     - `ProgressReport`
     - `EmergencyContact`

2. **`lib/widgets/client_details_bar.dart`**
   - Compact "flowing bar" for dashboard
   - Displays summary of all 13 requirements
   - Color-coded by risk flag
   - Tap to expand functionality
   - Crisis indicators

3. **`lib/widgets/client_details_sheet.dart`**
   - Full bottom sheet with complete details
   - Scrollable sections for all 13 requirements
   - Organized by category
   - Rich formatting and icons
   - Mobile-optimized layout

4. **`lib/models/mock_client_data.dart`**
   - Three sample clients:
     - `getMockClientIntake()` - Yellow flag, moderate anxiety
     - `getMockHighRiskClient()` - Red flag, crisis situation
     - `getMockStableClient()` - Green flag, stable progress

### Dependencies Added

```yaml
dependencies:
  intl: ^0.19.0  # For date formatting
```

## Usage

### 1. Import Required Files

```dart
import 'package:counselor/models/client_intake.dart';
import 'package:counselor/models/session.dart';
import 'package:counselor/widgets/client_details_bar.dart';
import 'package:counselor/widgets/client_details_sheet.dart';
```

### 2. Add to Dashboard

```dart
// In counselor_dashboard.dart or session selection screen

ClientDetailsBar(
  session: currentSession,
  clientIntake: clientIntakeData,
  onTap: () {
    ClientDetailsSheet.show(context, clientIntakeData);
  },
)
```

### 3. Show Full Details Sheet

```dart
// Programmatically show the sheet
ClientDetailsSheet.show(context, clientIntake);

// Or via bar tap (automatic)
```

## Integration Points

### API Integration (Future)

The `ClientIntake.fromJson()` factory constructor is ready for API integration:

```dart
// Example API call
Future<ClientIntake> fetchClientIntake(String sessionId) async {
  final response = await http.get(
    Uri.parse('$baseUrl/api/sessions/$sessionId/client-intake'),
  );
  
  if (response.statusCode == 200) {
    return ClientIntake.fromJson(jsonDecode(response.body));
  } else {
    throw Exception('Failed to load client intake data');
  }
}
```

### Dashboard Integration

```dart
// In counselor_dashboard.dart

class CounselorDashboard extends StatefulWidget {
  @override
  _CounselorDashboardState createState() => _CounselorDashboardState();
}

class _CounselorDashboardState extends State<CounselorDashboard> {
  Session? selectedSession;
  ClientIntake? selectedClientIntake;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Counselor Dashboard')),
      body: Column(
        children: [
          // Show client details bar when session is selected
          if (selectedSession != null && selectedClientIntake != null)
            ClientDetailsBar(
              session: selectedSession!,
              clientIntake: selectedClientIntake!,
              onTap: () {
                ClientDetailsSheet.show(context, selectedClientIntake!);
              },
            ),
          
          // Rest of dashboard content
          Expanded(
            child: YourDashboardContent(),
          ),
        ],
      ),
    );
  }
}
```

## Visual Design

### Color Coding

- **Risk Flags**:
  - 🟢 Green: `Colors.green` - Safe, low concern
  - 🟡 Yellow: `Colors.amber` - Moderate, monitor
  - 🔴 Red: `Colors.red` - High risk, urgent

- **Sections**:
  - Basic Info: Blue
  - Language: Purple
  - Reason: Orange
  - Risk: Flag color
  - Sessions: Green
  - Communication: Indigo
  - Feedback: Amber
  - Insights: Teal
  - Emergency: Red

### Responsive Layout

- **Bar**: Fixed height, horizontal scroll if needed
- **Sheet**: 90% screen height, draggable
- **Content**: Fully scrollable
- **Stats**: Flex layout, wraps on small screens

## Testing

### Test with Mock Data

```dart
import 'package:counselor/models/mock_client_data.dart';

// Test moderate risk client
final yellowFlagClient = getMockClientIntake();

// Test high risk/crisis client
final redFlagClient = getMockHighRiskClient();

// Test stable client
final greenFlagClient = getMockStableClient();

// Display in UI
ClientDetailsBar(
  session: mockSession,
  clientIntake: yellowFlagClient,
  onTap: () => ClientDetailsSheet.show(context, yellowFlagClient),
);
```

## Checklist: All Requirements

- ✅ 1. User ID - Displayed in header
- ✅ 2. Display Name - Prominent with avatar
- ✅ 3. Age - Icon + text format
- ✅ 4. Issue/Reason - Highlighted blue section
- ✅ 5. Chat History - Count + message list
- ✅ 6. Call History - Count + call records
- ✅ 7. Profession - With employment status
- ✅ 8. Feedback - Rating + comments (to admin)
- ✅ 9. Risk Flag - Color-coded (green/yellow/red)
- ✅ 10. Session Details - Count, minutes, last session
- ✅ 11. Insights/Reports - For returning clients only
- ✅ 12. Emergency Contact - Name, phone, resources
- ✅ 13. Language - Primary + additional

## Key Features

### 1. Flowing Bar Design
- Scrolls horizontally if content overflows
- Always visible in dashboard
- Color-coded by risk level
- Quick stats at a glance

### 2. Expandable Details
- Tap bar to open full sheet
- Bottom sheet with drag handle
- Organized into logical sections
- Complete information display

### 3. Crisis Awareness
- Immediate visual indicators
- Crisis badge in header
- Emergency contact highlighted
- Support resources accessible

### 4. Returning Client Support
- Special badge for returning clients
- Progress tracking
- Insights and trends
- Recommendations display

### 5. Mobile-First
- Responsive layout
- Touch-friendly
- Scrollable content
- Optimized for small screens

## Next Steps

1. **Integrate into Dashboard**:
   - Add to `counselor_dashboard.dart`
   - Connect to session selection
   - Fetch client data from API

2. **API Connection**:
   - Implement `fetchClientIntake()` method
   - Add loading states
   - Handle errors gracefully

3. **Real-time Updates**:
   - WebSocket for crisis flags
   - Auto-refresh on data changes
   - Notification on flag changes

4. **Additional Features**:
   - Edit client information
   - Add session notes
   - Update risk flags
   - Send to admin features

## Notes

- **NO medication information** (doctor-only, excluded by design)
- **NO payment/earnings** (removed per requirements)
- **Only audio calls and chat** (no video, counselor scope)
- Feedback goes **directly to admin**, not displayed to counselor in real-time
- Crisis mode is **always checked** and prominently displayed
- Language preference ensures **proper communication**

## Maintenance

### Adding New Fields

1. Update `ClientIntake` model in `client_intake.dart`
2. Add to `fromJson()` factory constructor
3. Display in `ClientDetailsBar` (summary)
4. Add full section in `ClientDetailsSheet`
5. Update mock data in `mock_client_data.dart`
6. Update this documentation

### Styling Updates

- Main theme color: `#6C63FF` (purple)
- Use Material Design 3 components
- Follow existing color coding system
- Maintain responsive design principles

---

**Created**: [Current Date]  
**Last Updated**: [Current Date]  
**Status**: ✅ Complete - All 13 requirements implemented  
**Ready for Integration**: Yes
