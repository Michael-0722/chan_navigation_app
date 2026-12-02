# Laboratory Activity 11: Firebase Email/Password Authentication & Account Separation

## Student Information
- **Student Name**: Michael Chan
- **Student ID**: 555842
- **Email**: m.chan.555842@umindanao.edu.ph
- **Course & Section**: BS Information Technology / Computer Science
- **GitHub Repository**: [https://github.com/Michael-0722/chan_navigation_app](https://github.com/Michael-0722/chan_navigation_app)
- **Firebase Project**: `chan-student-app`
- **Target Platform**: Web (Chrome)

---

## 1. Activity Overview
This activity replaces `DemoAuth` and anonymous sign-in with **Firebase Email/Password Authentication**, introduces `AuthGate` (`lib/auth_gate.dart`) to reactively switch between `LoginScreen` and `MainScreen`, isolates student CRUD records per user UID, and links Cloudinary image upload metadata (`imageUrl`, `publicId`, `createdAt`) under `users/{uid}/uploads` in Cloud Firestore.

### Test Accounts Verified Live in Chrome
- **Account A**: `acct.a.chan20261202_0846@example.com` (UID: `eZrekAx7MyNWzGKJqKCjzjL8GeB3`)
  - Student Records: `Alex Santos` (`BSCS`, updated from `BSIT`), `Morgan Reyes` (`BSIS`); `Jamie Cruz` deleted.
  - Cloudinary Upload URL: `https://res.cloudinary.com/sxdpzgjw/image/upload/v1796172995/edycvsf7v8e91ok0pd3u.png`
- **Account B**: `acct.b.chan20261202_0846@example.com` (UID: `4YIqvnfdL8NpxPq2QvYkvreRhOB3`)
  - Student Records: `Taylor Lim` (`BSIT`) — confirmed Account A's records are completely absent.
  - Cloudinary Upload URL: `https://res.cloudinary.com/sxdpzgjw/image/upload/v1796173140/ttq8lyjflijwue5eppva.png`

---

## 2. Completed Testing Table

| Test | Expected Result | Pass / Fail | Observed Output / Notes |
| :--- | :--- | :---: | :--- |
| **Register a valid account.** | Account is created and Dashboard opens. | **PASS** | Registered Account A and Account B; `AuthGate` automatically opened `MainScreen` showing the account email on Dashboard. |
| **Register an existing email.** | Registration error appears. | **PASS** | Re-registering `acct.a.chan20261202_0846@example.com` displayed `Registration failed: email-already-in-use`. |
| **Submit mismatched passwords.** | Form blocks registration. | **PASS** | Entering `Password123!` and `Mismatch123!` displayed `Passwords do not match.` and blocked submission. |
| **Log in with incorrect credentials.** | Login error appears. | **PASS** | Logging in with `wrong@example.com` / `wrongpass` displayed `Login failed: invalid-credential`. |
| **Log in with valid credentials.** | Correct account opens. | **PASS** | Logging back in as Account A opened `MainScreen` with `acct.a.chan20261202_0846@example.com`. |
| **Open all four navigation destinations.** | Each page works. | **PASS** | Verified Dashboard, Calculator (`2 + 3 = 5`), Social, and Profile (email + UID + Logout). |
| **Perform student CRUD.** | Changes appear in Firestore. | **PASS** | Added 3 records, updated `Alex Santos` to `BSCS`, and deleted `Jamie Cruz` with confirmation. |
| **Sign in as another account.** | Student lists remain separate. | **PASS** | Account B saw `No student records yet.` before adding `Taylor Lim` (`BSIT`). |
| **Upload an image.** | Cloudinary image and Firestore metadata exist. | **PASS** | Both Account A and Account B uploaded to Cloudinary and saved metadata under `users/{uid}/uploads` (`Image uploaded and linked to your account!`). |
| **Use the uploaded URL in Social.** | Post displays the image and account email. | **PASS** | Pasted Account A's Cloudinary URL into Social; post displayed `acct.a.chan20261202_0846@example.com` and the uploaded image. |
| **Log out.** | Login appears. | **PASS** | Clicking `Logout` on Profile signed out via `FirebaseAuth.instance.signOut()` and `AuthGate` returned to `LoginScreen`. |
| **Sign back in.** | Account's saved student records remain. | **PASS** | Signing back in to Account A showed `Alex Santos` (`BSCS`) and `Morgan Reyes` (`BSIS`) intact, with Account B's `Taylor Lim` absent. |

---

## 3. Guide Questions & Answers (2–3 Sentences Each)

1. **How does Firebase Authentication differ from DemoAuth?**  
   `DemoAuth` only checked hardcoded or temporary in-memory credentials on the local device, which disappeared whenever the app restarted and had no real security. Firebase Authentication is a cloud-based service that securely manages real user accounts, hashes passwords, persists login sessions, and issues unique UIDs and tokens that Firestore uses to verify identity.

2. **Why is a UID used to organize records?**  
   Every Firebase user receives a unique, permanent User ID (UID) that never changes even if the user updates their email address. Organizing data under `users/{uid}/...` guarantees that each user's student records and uploaded image metadata stay cleanly separated and easy to look up.

3. **What is the purpose of AuthGate?**  
   `AuthGate` listens to `FirebaseAuth.instance.authStateChanges()` using a `StreamBuilder` so the app automatically reacts whenever a user signs in or logs out. It ensures only verified, non-anonymous accounts can enter `MainScreen` (keyed by their UID) and sends signed-out users straight back to `LoginScreen`.

4. **How do Firestore rules separate the records of different accounts?**  
   The Firestore security rules use the `ownsAccount(userId)` helper to check that the request is authenticated, is not anonymous, and has `request.auth.uid == userId` matching the `{userId}` in the document path. Because of this server-side check, Account A can only read or write inside `/users/{accountAUid}/...` and is blocked from accessing Account B's documents.

5. **Why are the image file and its metadata stored in different services?**  
   Cloudinary is specialized for storing, optimizing, and serving large binary image files quickly over a CDN, whereas Cloud Firestore is a structured NoSQL database designed for lightweight text records and queries. Storing the image file in Cloudinary and only saving its `imageUrl`, `publicId`, and `createdAt` timestamp in Firestore keeps the database fast, small, and easy to query per user.
