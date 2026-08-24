# Ali Hassan – Flutter Developer Portfolio
🌐 Live Website:
https://m-ali-hassan-portfolio.netlify.app

📌 GitHub Profile:
https://github.com/alihassandev786

Modern, clean and professional personal portfolio built with **Flutter Web**.

Designed for a junior / early-career Flutter developer (6+ months experience, 10+ projects).

---

## Features

- Dark / Light theme toggle
- Sticky responsive header + mobile hamburger menu
- Hero, About, Skills, Featured Projects, Contact, Footer
- Project detail bottom sheet
- Full "All Projects" page
- Easy-to-edit data files (no hard-coded content scattered)
- Subtle animations (flutter_animate)
- Fully responsive (mobile, tablet, desktop)

---

## How to Run

```bash
# 1. Go to project folder
cd ali_hassan_portfolio

# 2. Get packages
flutter pub get

# 3. Run on Chrome (web)
flutter run -d chrome

# Or build for production
flutter build web
```

---

## Easy Customization

### 1. Personal Info
Edit → `lib/data/personal_info.dart`

- Name, role, about text, email, GitHub, LinkedIn
- CV path and profile image path

### 2. Projects
Edit → `lib/data/projects_data.dart`

Add / edit projects. Set:
- `githubUrl`, `apkUrl`, `playStoreUrl`, `liveDemoUrl` (leave `null` if not available)
- `isFeatured: true` for the 3–4 projects shown on Home

### 3. Profile Picture
Put your photo at:
```
assets/images/profile.png
```
Then uncomment the `Image.asset` code inside `lib/widgets/hero_section.dart`.

### 4. Project Screenshots
Put images in `assets/images/` and update `imageAsset` in projects data.
Uncomment the `Image.asset` lines in `project_card.dart`.

### 5. CV
Put your CV PDF at:
```
assets/cv/Ali_Hassan_CV.pdf
```
(Update the path in `personal_info.dart` if needed.)

For web download to work reliably, host the PDF on GitHub / Firebase Storage and open that URL instead of the asset.

---

## Education Note

In About Me section the text already includes:

> I'm currently pursuing Software Engineering at Virtual University of Pakistan...

---

## Folder Structure

```
lib/
  main.dart
  app.dart
  theme/app_theme.dart
  models/project.dart
  data/
    personal_info.dart      ← edit here
    projects_data.dart      ← edit here
  screens/
    home_screen.dart
    all_projects_screen.dart
  widgets/
    app_header.dart
    hero_section.dart
    about_section.dart
    skills_section.dart
    projects_section.dart
    project_card.dart
    project_detail_sheet.dart
    contact_section.dart
    footer.dart
    section_title.dart
  utils/url_helper.dart
assets/
  images/
  cv/
```

---

## Notes

- No fake companies, jobs, awards or links.
- Only real links should be added by you.
- Design is intentionally realistic for a 6+ month Flutter developer.
