# Risk Assessment Update - Manual Counselor Control

## Overview
Removed AI-based risk assessment and replaced with manual counselor selection during active sessions.

## Changes Made

### 1. Audio Call Screen (`lib/screens/audio_call_screen.dart`)

#### During Active Call:
- **Replaced**: AI risk indicator with tappable button
- **Icon Changed**: `analytics_outlined` → `flag_outlined`
- **Label Changed**: "AI Risk Assessment" → "Risk Assessment"
- **Added**: "Tap to change" hint text
- **New Feature**: Counselor can tap to open risk selection dialog

#### Risk Selection Dialog:
- **New Method**: `_showRiskSelectionDialog()`
- **Options Available**:
  - None (Gray) - No Concern
  - Low (Green) - Low Risk
  - Medium (Orange) - Medium Risk
  - High (Deep Orange) - High Risk
  - Critical (Red) - Critical - Immediate Attention
- **UX**: Color-coded options with check mark for selected level
- **Feedback**: Snackbar confirmation when risk level is changed

#### Session Summary:
- **Label Changed**: "AI Risk Assessment" → "Risk Assessment"
- **Description Changed**: "Based on communication analysis" → "Set by counselor"
- **Icon Changed**: `analytics_outlined` → `flag_outlined`

### 2. Chat Session Screen (`lib/screens/chat_session_screen.dart`)

#### During Active Session:
- **Replaced**: AI risk banner with tappable manual selection
- **Icon Changed**: `analytics_outlined` → `flag_outlined`
- **Label Changed**: "AI Risk Assessment" → "Risk Assessment"
- **Added**: "Tap to change" hint text
- **New Feature**: Counselor can tap to open risk selection dialog

#### Risk Selection Dialog:
- **New Method**: `_showRiskSelectionDialog()`
- Same 5 risk level options as audio call screen
- Consistent UX and visual design

#### Session Status Bar:
- **Label Changed**: "AI Risk:" → "Risk Level:"
- **Icon Changed**: `analytics_outlined` → `flag_outlined`

## Workflow

### During Session:
1. Counselor starts audio call or chat session
2. Risk indicator appears during active session
3. Counselor taps on risk indicator
4. Dialog opens with 5 risk level options
5. Counselor selects appropriate level
6. Confirmation snackbar appears
7. Risk indicator updates immediately

### After Session:
1. Counselor ends session
2. Session summary dialog appears showing:
   - Duration
   - Risk Assessment (set by counselor)
   - Manual Flag (green/yellow/red) - optional
3. Counselor can set additional manual flag if needed
4. Both assessments are saved with session

## Risk Levels

| Level    | Color       | Description                    |
|----------|-------------|--------------------------------|
| None     | Gray        | No concern                     |
| Low      | Green       | Low risk                       |
| Medium   | Orange      | Medium risk                    |
| High     | Deep Orange | High risk                      |
| Critical | Red         | Critical - Immediate attention |

## Manual Flag Colors

| Color  | Usage                           |
|--------|---------------------------------|
| Green  | Positive outcome                |
| Yellow | Needs follow-up                 |
| Red    | Urgent/Critical flag            |

## Technical Details

- **Risk Enum**: `RiskLevel` (none, low, medium, high, critical)
- **State Variable**: `_selectedRisk` (RiskLevel)
- **Manual Flag Variable**: `_manualFlag` (String: 'green', 'yellow', 'red')
- **Default Risk Level**: `RiskLevel.none`
- **Default Manual Flag**: `null` (no flag set)

## Files Modified

1. `lib/screens/audio_call_screen.dart`
2. `lib/screens/chat_session_screen.dart`

## No AI References Remaining

✅ All "AI Risk Assessment" text removed
✅ All "Based on communication analysis" text removed
✅ All `analytics_outlined` icons replaced with `flag_outlined`
✅ All automated risk assessment logic removed
✅ 100% manual counselor control implemented
