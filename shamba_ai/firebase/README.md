# Firebase Configuration

- Deploy `firestore.rules` and `storage.rules` to enforce least-privileged access.
- Keep `google-services.json` and `GoogleService-Info.plist` secrets outside of git.
- For free tier cost control, enforce TTL metadata in documents and prune large uploads via scheduled Cloud Functions.
