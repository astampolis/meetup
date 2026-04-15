# Meetup Marketplace (Flutter)

A production-oriented Flutter starter for iOS and Android that helps people connect through real-life activities with commitment-first booking flows.

## Product goals

- Go from app open to booking in under 3 taps.
- Reduce loneliness by enabling structured and low-pressure social interactions.
- Minimize no-shows through prepayment, deposits, and reliability scoring.

## Implemented app capabilities

- Discovery feed with search and mood filters.
- Activity cards for board games, coffee, walks, sports, social, language, and skills.
- Real-time style instant booking with commission and deposit calculation.
- Host flow to create paid events with seat limits and approvals.
- AI concierge panel with smart matching and auto-group suggestions.
- Profile system with interests, personality vector, ratings, reliability score, XP, streaks, and badges.
- Chat module placeholder for voice intros and AI icebreakers.
- QR check-in token generation at booking time.
- Cancellation/no-show policy modeling.

## Project structure

- `lib/src/core`: domain models, app state, and mock data.
- `lib/src/features`: product modules (discover, booking, hosting, AI, profile, chat).
- `docs/architecture.md`: scalable backend architecture and production plan.

## Run

```bash
flutter pub get
flutter run
```

## Test

```bash
flutter test
```
