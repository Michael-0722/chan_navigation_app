# Laboratory Activity: Cloudinary Image Upload in Flutter Web

## Student Information
- **Student Name**: Michael Chan
- **Student ID**: 555842
- **Email**: m.chan.555842@umindanao.edu.ph
- **Course & Section**: BS Information Technology / Computer Science
- **GitHub Repository**: [https://github.com/Michael-0722/chan_navigation_app](https://github.com/Michael-0722/chan_navigation_app)
- **Cloudinary Cloud Name**: `sxdpzgjw`
- **Upload Preset**: `student_image_upload` (Unsigned, `jpg,jpeg,png`)
- **Target Platform**: Web (Chrome)

---

## 1. Activity Overview
This activity adds a **Cloudinary Image Upload** module (`lib/image_upload_page.dart`) to the existing Flutter application (`chan_navigation_app`) and connects it to the **Dashboard** and **Social** pages. Users can select a JPG/JPEG/PNG image smaller than 5 MB, preview it locally before uploading, send it to Cloudinary via an HTTP multipart request, view the uploaded image and its `secure_url`, and use that URL inside a Social post.

---

## 2. Completed Testing Table

| Test | Expected Result | Pass / Fail | Observed Output / Notes |
| :--- | :--- | :---: | :--- |
| **Open Image Upload.** | Selection controls appear. | **PASS** | Tapping **Upload Image** on Dashboard opens `Cloudinary Image Upload` with **Select Image** and **Upload Image** buttons. |
| **No image is selected.** | Upload button is disabled. | **PASS** | Verified in `flutter test` (Use Case 6) and Chrome: `No image selected` displays and **Upload Image** is disabled (`onPressed == null`). |
| **Select a valid JPG or PNG.** | Local preview appears. | **PASS** | Selected `sample_upload.png`; filename and `Image.memory` preview rendered immediately. |
| **Cancel image selection.** | Existing selection remains unchanged. | **PASS** | `selectImage()` returns early when `picker.pickImage()` returns `null`, preserving `selectedBytes` and `selectedName`. |
| **Select an image larger than 5 MB.** | Validation message appears. | **PASS** | `selectImage()` checks `await image.length() > 5 * 1024 * 1024` and shows `'Select an image smaller than 5 MB.'`. |
| **Upload a valid image.** | Success message and URL appear. | **PASS** | Uploaded via HTTP 200; displayed `'Image uploaded successfully!'`, `Uploaded Image`, and `secure_url` (`https://res.cloudinary.com/sxdpzgjw/image/upload/v1796141624/z3ggrykbgpiexxoqfgpy.png`). |
| **Check Cloudinary.** | Uploaded asset is present. | **PASS** | Asset `z3ggrykbgpiexxoqfgpy.png` stored in Cloudinary under Cloud Name `sxdpzgjw` using preset `student_image_upload`. |
| **Open the returned URL.** | Uploaded image loads. | **PASS** | `Image.network(uploadedUrl!)` loaded the hosted Cloudinary HTTPS image. |
| **Use the URL in a social post.** | The post displays the uploaded image. | **PASS** | Pasted `secure_url` into Social **Create Post**; new post by `admin` rendered the uploaded Cloudinary image. |

---

## 3. Guide Questions & Answers (2–3 Sentences Each)

### 1. What is the purpose of a Cloudinary upload preset?
> A Cloudinary upload preset defines a reusable set of upload rules and behaviors—such as signing mode, allowed file formats, and storage options—that Cloudinary automatically applies to incoming uploads. Using an unsigned upload preset (`student_image_upload`) allows the Flutter client to upload images directly without needing a backend server to generate an upload signature.

### 2. How does a local image preview differ from an uploaded image?
> A local image preview uses `Image.memory()` to render raw bytes (`Uint8List`) directly from the user's device before any network request occurs. In contrast, an uploaded image uses `Image.network()` to fetch and display the remotely hosted image from Cloudinary's `secure_url` over HTTPS, which remains accessible even after the app is closed.

### 3. Why is `MultipartRequest` used for the upload?
> `http.MultipartRequest` formats the HTTP `POST` body as `multipart/form-data`, allowing binary file bytes (`http.MultipartFile.fromBytes`) and text metadata fields (`upload_preset`) to be transmitted together in a single request. Standard JSON or URL-encoded form requests cannot efficiently carry raw binary image files to Cloudinary's `/image/upload` endpoint.

### 4. What is the purpose of `secure_url`?
> The `secure_url` field in Cloudinary's JSON response provides the permanent HTTPS URL of the newly uploaded image asset. The Flutter app uses this URL to display the hosted image via `Image.network()` and allows the user to copy and reuse the image link in other parts of the app, such as the Social Media feed.

### 5. Why must the Cloudinary API Secret stay out of Flutter code?
> Flutter client code (especially compiled Flutter Web JavaScript) is shipped directly to the user's browser or device, where anyone can inspect or decompile it to extract embedded strings. Exposing the Cloudinary API Secret in client code would allow unauthorized users to sign arbitrary requests, delete assets, or modify your Cloudinary account; therefore, client apps must only use unsigned upload presets or a secure backend server.

---

## 4. Saved Screenshots in Workspace
- [screenshots/06_cloudinary_upload_preset.png](file:///c:/Users/micha/Desktop/Flutter/chan_navigation_app/screenshots/06_cloudinary_upload_preset.png) — Cloudinary `student_image_upload` unsigned upload preset configuration.
- [screenshots/08_selected_image_preview.png](file:///c:/Users/micha/Desktop/Flutter/chan_navigation_app/screenshots/08_selected_image_preview.png) — Selected-image local preview before uploading.
- [screenshots/09_successful_upload_url.png](file:///c:/Users/micha/Desktop/Flutter/chan_navigation_app/screenshots/09_successful_upload_url.png) — Successful upload showing the uploaded image and returned Cloudinary `secure_url`.
- [screenshots/10_cloudinary_media_library.png](file:///c:/Users/micha/Desktop/Flutter/chan_navigation_app/screenshots/10_cloudinary_media_library.png) — Cloudinary Media Library showing the uploaded image asset (`klblimqxpedoi2dqqrdc` / `z3ggrykbgpiexxoqfgpy`).
- [screenshots/07_cloudinary_social_post.png](file:///c:/Users/micha/Desktop/Flutter/chan_navigation_app/screenshots/07_cloudinary_social_post.png) — Social Media post displaying the uploaded Cloudinary image under user `admin`.
