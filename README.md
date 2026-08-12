# Nguyen Bac — Personal Portfolio (Flutter Web)

A responsive personal brand website for **Nguyen Bac** (Flutter Developer),
built with Flutter Web following the architecture and design rules in
[`.ai_skill/RULE.md`](.ai_skill/RULE.md) and the **Neon Nebula** design system
in [`.ai_skill/DESIGN.md`](.ai_skill/DESIGN.md).

## Pages

- `/` — Home (hero, highlights, story, skills, projects, experience, hobbies)
- `/about` — About (hero, about card, skills, projects preview)
- `/projects` — Projects (filterable grid, stats)
- `/skills` — Skills (core skills, tools, approach, learning)
- `/contact` — Contact (info panel, message form, quick chat)

## Architecture

MVC + Feature-Based + Repository pattern:

```
lib/
├── app/            # App root, router, theme
├── core/           # Colors, gradients, tokens, widgets, utils, data
└── features/       # home, about, projects, skills, contact (model/controller/repository/view)
```

- Routing: `go_router`
- State: `ChangeNotifier` controllers
- Localization: `easy_localization` (en / vi / ru) — switcher in nav
- Theme: `adaptive_theme` + `google_fonts` (Outfit + Inter) — dark/light/system switcher in nav
- Responsive: `sizer` + `Responsive` helpers

## Run

```bash
flutter pub get
flutter run -d chrome
```

## Build (Web)

> **Note:** the `iconsax` icon font cannot be subset by Flutter's icon tree
> shaker, so `--no-tree-shake-icons` is required.

```bash
flutter build web --no-tree-shake-icons
```

Serve the output:

```bash
python3 -m http.server 8080 --directory build/web
```

