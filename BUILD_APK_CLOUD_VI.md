# Build LIFEOS APK bằng GitHub Actions (không cần Android Studio)

## Cần chuẩn bị
- Máy tính Windows có trình duyệt và Internet.
- Tài khoản GitHub (miễn phí).

## Các bước
1. Giải nén `LIFEOS-cloud-build.zip` vào máy tính.
2. Đăng nhập https://github.com, tạo repository mới tên `LIFEOS`, để chế độ **Private** hoặc **Public** đều được. Không cần thêm README, .gitignore hay license.
3. Trong repository mới, chọn **Add file → Upload files**.
4. Mở thư mục LIFEOS đã giải nén trên máy tính, chọn và kéo toàn bộ nội dung bên trong (bao gồm thư mục `.github`) vào trang upload. Nếu không thấy `.github`, bật hiển thị file/thư mục ẩn trong File Explorer.
5. Chọn **Commit changes** để tải source lên GitHub.
6. Mở tab **Actions** của repository. Workflow **Build LIFEOS APK** sẽ tự chạy sau lần commit đầu tiên. Nếu chưa chạy, chọn workflow đó → **Run workflow** → **Run workflow**.
7. Chờ job hoàn tất. Mở lần chạy mới nhất, kéo xuống phần **Artifacts**, tải `LIFEOS-debug-apk` về.
8. Giải nén file artifact đã tải; bên trong có `app-debug.apk`.
9. Chuyển `app-debug.apk` sang điện thoại Android, mở file và cho phép cài ứng dụng từ nguồn này nếu Android hỏi.

## Lưu ý
- Không cần cài Android Studio, Android SDK hoặc Gradle trên Windows.
- Đây là bản **debug APK** để cài và thử nghiệm, chưa phải bản phát hành Play Store.
- Source hiện tại là starter LIFEOS, chưa triển khai đầy đủ mọi module trong đặc tả.
- Workflow build trên GitHub; lần build đầu có thể mất vài phút.
