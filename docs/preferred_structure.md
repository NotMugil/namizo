lib/
├── core/
│   ├── network/
│   │   ├── graphql.dart
│   │   ├── rest.dart
│   │   └── interceptors/
│   │       ├── auth.dart
│   │       └── ratelimit.dart
│   ├── result.dart
│   └── failure.dart
│
├── domain/
│   ├── anime/
│   │   ├── anime.dart
│   │   ├── episode.dart
│   │   └── repository.dart
│   ├── list/
│   │   ├── entry.dart
│   │   └── repository.dart
│   ├── schedule/
│   │   ├── schedule.dart
│   │   └── repository.dart
│   ├── history/
│   │   ├── progress.dart
│   │   └── repository.dart
│   ├── auth/
│   │   ├── session.dart
│   │   └── repository.dart
│   └── player/
│       ├── source.dart
│       └── repository.dart
│
├── data/
│   ├── anime/
│   │   ├── graphql/
│   │   │   ├── queries/
│   │   │   │   ├── detail.graphql (+ .gql.dart)
│   │   │   │   └── search.graphql (+ .gql.dart)
│   │   │   └── fragments/
│   │   │       └── fields.graphql (+ .gql.dart)
│   │   ├── anilist.dart
│   │   ├── tvdb.dart
│   │   ├── local.dart
│   │   ├── mapping.dart
│   │   ├── mapper.dart
│   │   └── repository.dart
│   ├── list/
│   │   ├── graphql/mutations/
│   │   │   ├── save.graphql (+ .gql.dart)
│   │   │   └── delete.graphql (+ .gql.dart)
│   │   ├── anilist.dart
│   │   ├── local.dart
│   │   └── repository.dart
│   ├── schedule/
│   │   ├── graphql/queries/airing.graphql (+ .gql.dart)
│   │   ├── anilist.dart
│   │   └── repository.dart
│   ├── history/
│   │   ├── local.dart
│   │   └── repository.dart
│   ├── auth/
│   │   ├── oauth.dart
│   │   ├── tokens.dart
│   │   └── repository.dart
│   └── player/
│       ├── kwik.dart
│       ├── unpacker.dart
│       └── repository.dart
│
├── application/
│   ├── services/
│   │   ├── tracking.dart
│   │   ├── sync.dart
│   │   └── player.dart
│   ├── anime/
│   │   ├── detail/
│   │   │   ├── provider.dart
│   │   │   └── state.dart
│   │   ├── search/
│   │   │   ├── provider.dart
│   │   │   ├── filters.dart
│   │   │   └── state.dart
│   │   └── trending/
│   │       └── provider.dart
│   ├── list/
│   │   └── status/
│   │       ├── provider.dart
│   │       └── state.dart
│   ├── schedule/
│   │   └── provider.dart
│   ├── auth/
│   │   └── provider.dart
│   └── history/
│       └── provider.dart
│
├── ui/
│   ├── design_system/
│   │   ├── buttons/
│   │   ├── cards/
│   │   ├── chips/
│   │   ├── dialogs/
│   │   ├── typography/
│   │   ├── spacing/
│   │   ├── icons/
│   │   └── animations/
│   ├── common/
│   │   ├── loading.dart
│   │   ├── error.dart
│   │   └── async_builder.dart
│   ├── theme/
│   │   ├── theme.dart
│   │   ├── colors.dart
│   │   └── typography.dart
│   └── screens/
│       ├── home/
│       │   ├── screen.dart
│       │   └── widgets/trending.dart
│       ├── anime_detail/
│       │   ├── screen.dart
│       │   └── widgets/
│       │       ├── episodes.dart
│       │       └── status.dart
│       ├── search/
│       ├── my_list/
│       ├── schedule/
│       ├── login/
│       └── player/
│           ├── screen.dart
│           └── widgets/controls.dart
│
├── cache/
│   ├── database.dart
│   ├── tables/
│   │   ├── anime.dart
│   │   ├── entries.dart
│   │   ├── history.dart
│   │   └── mappings.dart
│   └── dao/
│       ├── anime.dart
│       ├── entries.dart
│       └── history.dart
│
├── di/
│   ├── network.dart
│   ├── database.dart
│   ├── datasources.dart
│   ├── repositories.dart
│   ├── services.dart
│   └── auth.dart
│
└── app/
    ├── app.dart
    └── router/
        ├── router.dart
        ├── routes.dart
        └── guards.dart