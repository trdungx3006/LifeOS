# Tao APK LIFEOS tren Windows

1. Cai Android Studio va mo no it nhat mot lan.
2. Trong Android Studio, vao **Tools > SDK Manager** va cai:
   - Android SDK Platform 36
   - Android SDK Build-Tools 36.0.0
3. Dam bao co JDK 17 tro len (khuyen nghi JDK 21). Android Studio thuong co JBR san.
4. Giai nen goi LIFEOS nay.
5. Nhan dup `BUILD_APK.bat`.
6. Script se kiem tra SDK, tai Gradle 9.6.0 tu may chu chinh thuc, xac minh SHA-256, roi build APK.
7. Neu thanh cong, file se nam o `LIFEOS-debug.apk` trong thu muc LIFEOS.
8. Chuyen file APK sang dien thoai, mo bang ung dung Quan ly tep va chon Cai dat.

Can Internet trong lan build dau tien de tai Gradle va cac thu vien Android.

Neu script dung do thieu SDK, mo Android Studio > Tools > SDK Manager de cai cac thanh phan neu tren. Neu SDK o vi tri khac, dat bien moi truong `ANDROID_HOME` den thu muc SDK roi chay lai.

Day la **debug APK** de cai thu. No khong phai ban release da ky bang khoa phat hanh. Starter hien tai moi co module cong viec cuc bo; cac module Finance, Cloud Sync, Widgets va nhieu tinh nang trong dac ta chua duoc trien khai.
