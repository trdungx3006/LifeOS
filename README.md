# LIFEOS Android Starter

Đây là bộ khởi đầu kỹ thuật cho LIFEOS, không phải bản phát hành hoàn chỉnh. Bản hiện tại có một vertical slice chạy cục bộ dự kiến: tạo công việc, đánh dấu hoàn thành/mở lại, xóa mềm và lưu bằng Room.

## Công nghệ mục tiêu

- Kotlin 2.4.21, Android Gradle Plugin 9.4.0, Gradle 9.6.0.
- Jetpack Compose + Material 3, Compose BOM 2026.09.00.
- `compileSdk = 36`, `targetSdk = 36`, `minSdk = 26`.
- Room 2.8.5 + KSP 2.3.12.
- Navigation 2.10.2, Lifecycle 2.11.1, WorkManager 2.12.0, Glance 1.2.0 (đã khai báo nền tảng dependency; chưa triển khai module widget/sync).

## Mở dự án

1. Cài Android Studio stable tương thích AGP 9.4, JDK 21, Android SDK Platform 36 và Build Tools tương ứng.
2. Mở thư mục này bằng Android Studio, chờ Gradle Sync.
3. Nếu Android Studio yêu cầu tạo/cập nhật Gradle Wrapper, tạo wrapper dùng Gradle 9.6.0.
4. Chạy app trên emulator hoặc thiết bị Android.

Môi trường tạo bộ tệp này không có Gradle, Android SDK hoặc adb, vì vậy chưa thể xác nhận build/APK. Không nên coi source này là đã compile/test thành công trước khi chạy Gradle Sync và test trên thiết bị.

## Firebase chưa cấu hình

Chưa có Firebase project hoặc `google-services.json` do đó chưa bật plugin Google Services và chưa khởi tạo Firebase trong app. Để bật cloud:

1. Tạo Firebase project và đăng ký Android app với package `vn.lifeos.app` (hoặc đổi package/applicationId trước khi đăng ký).
2. Tải `google-services.json` vào `app/` — file này không commit công khai nếu repository không được quản lý phù hợp.
3. Thêm Google Services Gradle plugin và Firebase BoM (xem mục “Cấu hình Firebase” trong `docs/ARCHITECTURE.md`/lộ trình).
4. Bật Email/Password; cấu hình Google Sign-In và SHA-1/SHA-256 nếu dùng.
5. Tạo Firestore database, triển khai `firebase/firestore.rules`, rồi kiểm thử rules bằng Firebase Emulator Suite trước production.

Không đưa service account JSON, Admin SDK key hoặc API key của nhà cung cấp AI vào APK.

## Trạng thái

Đã có: nền project, theme adaptive theo hệ thống, Room task table, local task CRUD, task progress summary.

Chưa có: Firebase Auth/sync, tài chính, habits, goals, notes, time tracking, Pomodoro, widgets, notifications, analytics, import/export, AI, backup/restore, tests và APK ký phát hành. Xem `docs/ROADMAP.md`.

## Tao APK tren Windows

Sau khi cai Android Studio, Android SDK Platform 36, Build-Tools 36.0.0 va JDK 17 tro len, chay `BUILD_APK.bat`. Script se tai Gradle 9.6.0 (neu chua co), xac minh checksum, va tao `LIFEOS-debug.apk` o thu muc goc. Xem `BUILD_APK_VI.md` de biet them chi tiet.
