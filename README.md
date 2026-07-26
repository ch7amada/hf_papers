# HF Papers

A Flutter mobile app that turns the Hugging Face Daily Papers feed into a clean,
dark-mode AI news reader. It pulls the latest research papers from the Hugging
Face API and lets you browse, sort, and bookmark them.

## Features

- Browse daily AI papers fetched from the Hugging Face Daily Papers API.
- Sort the feed by five criteria: Newest, Oldest, Most Popular (upvotes),
  Most Discussed (comments), and Title A-Z.
- Dark theme with the Hugging Face yellow accent throughout.
- Bookmark papers locally (persisted with shared_preferences) and view them
  in a dedicated Bookmarks tab.
- Open the full paper on Hugging Face with a single tap.
- Bottom navigation between the News and Bookmarks tabs.

## Architecture

The code follows a clean-architecture split into three layers:

- `domain/` - entities (`Paper`, `SortOption`), repository interfaces, and
  use cases (`GetPapers`, bookmark use cases). Holds all business rules such
  as the sorting logic.
- `data/` - models (`PaperModel` with API and storage mapping), remote data
  source for the Hugging Face API, and a local data source for bookmarks.
  Implements the repository interfaces.
- `presentation/` - state providers (`PaperProvider`, `BookmarkProvider`),
  pages, and widgets.

Dependency wiring is done manually in `main.dart`.

## Getting started

```sh
flutter pub get
flutter run
```

The app needs internet access to fetch papers. On Android the INTERNET
permission is already declared.

## Notes

Hugging Face does not expose a dedicated "news" API, so the app uses the
Daily Papers endpoint (`/api/daily_papers`) as the AI news source. Each paper
links to its Hugging Face page at `https://huggingface.co/papers/{id}`.
