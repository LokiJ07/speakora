# Flutter specific
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.**  { *; }
-keep class io.flutter.util.**  { *; }
-keep class io.flutter.view.**  { *; }
-keep class io.flutter.**  { *; }
-keep class io.flutter.plugins.**  { *; }
-dontwarn io.flutter.embedding.**

# Speech recognition
-keep class edu.cmu.pocketsphinx.** { *; }
-dontwarn edu.cmu.pocketsphinx.**

# Hive
-keep class com.hive.** { *; }
-dontwarn com.hive.**

# Keep our models
-keep class com.speaksharp.app.** { *; }

# Optimizations
-optimizations !code/simplification/arithmetic,!code/simplification/cast,!field/*,!class/merging/*
-optimizationpasses 5
-allowaccessmodification
-dontpreverify