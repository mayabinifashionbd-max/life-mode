# LIFE MODE — Flutter Starter Project

এটি LIFE MODE-এর একটি Flutter starter project। Android ফোন থেকেই GitHub-এ আপলোড করে GitHub Actions দিয়ে APK build করার workflow যুক্ত আছে।

## এখন কী কাজ করে
- Navy theme সহ Home, Noor AI demo, Islamic tools, Focus schedule ও Profile screens
- Tasbih counter ফোনে local storage-এ সেভ হয়
- Focus schedule preference হিসেবে সেভ হয়
- GitHub Actions workflow দিয়ে Android APK build করার চেষ্টা করা যায়

## এখনো বাস্তবভাবে সংযুক্ত নয়
- Noor AI-এর আসল ChatGPT-ধরনের live voice/text service
- Quran/Hadith-এর পূর্ণ, যাচাইকৃত ও লাইসেন্সসম্মত ডেটাবেস
- Prayer time calculation, Qibla compass, Azan notifications
- Android app blocking / strict lock
- iOS Screen Time integration এবং iOS App Store build

এগুলো ভুয়া কাজ করছে বলে দেখানো হয়নি। এগুলোর জন্য secure backend, API credentials, trusted content sources, native Android/iOS code, permissions এবং device testing দরকার।

## ফোন দিয়ে APK বানানোর ধাপ
1. GitHub account খুলুন বা সাইন ইন করুন।
2. GitHub-এ নতুন Public বা Private repository তৈরি করুন: `life-mode`.
3. এই ZIP extract করে সব ফাইল repository-তে upload করুন। ZIP ফাইলটিকে সরাসরি repository-তে রেখে দেবেন না; ZIP-এর ভেতরের ফাইলগুলো upload করতে হবে।
4. GitHub repository-তে **Actions** tab খুলুন।
5. **Build LIFE MODE Android APK** workflow নির্বাচন করে **Run workflow** চাপুন।
6. Build সফল হলে workflow run-এর নিচে **Artifacts** থেকে `life-mode-debug-apk` ডাউনলোড করুন।
7. ZIP extract করে APK ফোনে install করুন। Android-এ unknown app installation permission চাইতে পারে।

## যদি Actions tab না দেখায়
Repository Settings / Actions-এ GitHub Actions enable করুন। `.github/workflows/android-apk.yml` ফাইলটি repository-তে আছে কিনা দেখুন.

## Build requirements
Flutter stable + Android SDK (GitHub-hosted runner workflow uses these). Local build: `flutter pub get`, `flutter build apk --debug`.

## Public release-এর আগে
Release signing, privacy policy, consent, security review, verified Islamic sources, API billing limits, accessibility and store policy checks আবশ্যক। Debug APK Play Store release-এর জন্য নয়.

## License / content
এই starter-এ কুরআন/হাদিসের কোনো পূর্ণ অনুবাদ বা copyrighted dataset bundled করা হয়নি. Approved content sources এবং attribution/license যাচাই করে আলাদাভাবে যুক্ত করতে হবে.
