# BrewBook Navigation Map - Summary for Development

## File Structure
```
./landing_page.html
./start_page.html
./registration.html
./verification.html
./registered.html (Login)
./reset_password.html
./home_page.html
./create_session.html
./session_settings.html (Solo)
./group_session_settings.html (Group + QR)
./join_session.html
./join_session_guest.html
./coffee_tasting.html
./tasting_completed.html
./tasting_result.html
```

## Navigation Rules

### Entry Flow
1. **landing_page.html** → start_page.html (Get Started)
2. **start_page.html** → registration.html OR registered.html

### Authentication Flows

**New User Path:**
- registration.html → verification.html → registered.html → home_page.html

**Existing User Path:**
- registered.html → home_page.html (direct)

**Password Reset:**
- registered.html → reset_password.html → registered.html

### Main App Flow (from home_page.html)

**Create Session:**
- home_page.html → create_session.html → session_settings.html OR group_session_settings.html → coffee_tasting.html → tasting_completed.html → tasting_result.html → home_page.html

**Join Session:**
- home_page.html → join_session.html → join_session_guest.html → coffee_tasting.html → tasting_completed.html → tasting_result.html → home_page.html

## Key Navigation Links Per Page

**landing_page.html:**
- Forward: start_page.html

**start_page.html:**
- Sign Up → registration.html
- Log In → registered.html

**registration.html:**
- Submit → verification.html
- Already have account? → registered.html
- Back → start_page.html

**verification.html:**
- After verify → registered.html
- Back → registration.html

**registered.html:**
- Success → home_page.html
- Forgot Password → reset_password.html
- Create Account → registration.html
- Back → start_page.html

**reset_password.html:**
- Submit/Back → registered.html

**home_page.html:**
- Create Session → create_session.html
- Join Session → join_session.html
- View Past Results → tasting_result.html

**create_session.html:**
- Solo → session_settings.html
- Group → group_session_settings.html
- Back → home_page.html

**session_settings.html:**
- Start Tasting → coffee_tasting.html
- Back → create_session.html

**group_session_settings.html:**
- Start Session (host) → coffee_tasting.html
- Back → create_session.html

**join_session.html:**
- Valid code/QR → join_session_guest.html
- Back → home_page.html

**join_session_guest.html:**
- Join → coffee_tasting.html
- Back → join_session.html

**coffee_tasting.html:**
- Finish Session → tasting_completed.html
- Abandon → home_page.html (with confirmation)
- Multi-coffee navigation (internal)

**tasting_completed.html:**
- View Results → tasting_result.html
- Home/New Session → home_page.html

**tasting_result.html:**
- Back → home_page.html
- Start New Session → create_session.html

## Critical Rules
1. **home_page.html is the main hub** - all authenticated flows return here
2. **Direct login** (registered.html from start_page.html) goes straight to home_page.html
3. **New users must verify** then login (verification.html → registered.html → home_page.html)
4. **Session flow is linear**: create/join → settings → tasting → completed → results
5. **Back buttons** on every page except landing_page.html