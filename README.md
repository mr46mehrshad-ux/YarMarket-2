# یارمارکت (Flutter)

## بیلد روی سیستم خودت
```
flutter create --platforms=android,windows --project-name yarmarket .
flutter pub get
flutter build apk --release        # build/app/outputs/flutter-apk/app-release.apk
flutter build windows --release    # build/windows/x64/runner/Release/yarmarket.exe
```

## بیلد خودکار با GitHub
پروژه رو توی یک ریپوی GitHub آپلود کن، تب Actions ← Build APK and EXE.
بعد از اتمام، فایل‌های APK و EXE رو از بخش Artifacts دانلود کن.

## نکات
- عرض صفحه ≥ ۹۰۰ پیکسل: داشبورد دسکتاپ، کمتر: نسخه موبایل.
- فونت وزیرمتن با پکیج google_fonts بار می‌شه (بار اول اینترنت لازمه).
- عکس‌ها از روی طرح برش خورده‌ان؛ برای کیفیت بهتر، فایل‌های اصلی رو جایگزین کن (assets/images).
