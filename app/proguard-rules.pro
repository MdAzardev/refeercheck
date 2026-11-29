# Apache POI ProGuard/R8 Rules
# These rules ignore missing references to Java SE classes not available on Android
-dontwarn org.apache.poi.**
-dontwarn org.apache.commons.**
-dontwarn org.apache.xmlbeans.**
-dontwarn com.microsoft.schemas.**
-dontwarn org.openxmlformats.schemas.**
-dontwarn javax.xml.stream.**
-dontwarn java.awt.**
-dontwarn com.sun.javadoc.**
-dontwarn com.sun.tools.javadoc.**
-dontwarn org.w3c.dom.ElementTraversal
-dontwarn org.checkerframework.**
-dontwarn org.apache.jcp.xml.dsig.internal.dom.**

# Log4j and OSGi (often brought in by Apache POI dependencies)
-dontwarn org.apache.logging.log4j.**
-dontwarn org.osgi.framework.**

# Keep Apache POI classes and their members
-keep class org.apache.poi.** { *; }
-keep class org.openxmlformats.schemas.** { *; }
-keep class com.microsoft.schemas.** { *; }
-keep class org.apache.xmlbeans.** { *; }

# Gson rules - fix ClassCastException with ParameterizedType (R8 obfuscation)
-keepattributes Signature
-keepattributes *Annotation*
-keepattributes EnclosingMethod
-keepattributes InnerClasses
-dontwarn sun.misc.**

# Keep ALL Gson internals
-keep class com.google.gson.** { *; }
-keep class com.google.gson.reflect.TypeToken { *; }
-keep class * extends com.google.gson.reflect.TypeToken { *; }
-keep class * extends com.google.gson.TypeAdapter { *; }
-keep class * implements com.google.gson.TypeAdapterFactory { *; }
-keep class * implements com.google.gson.JsonSerializer { *; }
-keep class * implements com.google.gson.JsonDeserializer { *; }
-keepclassmembers,allowobfuscation class * {
    @com.google.gson.annotations.SerializedName <fields>;
}
-keep class com.google.gson.stream.JsonReader
-keep class com.google.gson.stream.JsonWriter

# Retrofit rules
-keepattributes Exceptions
-keep class retrofit2.** { *; }
-keepclasseswithmembers class * {
    @retrofit2.http.* <methods>;
}
-dontwarn retrofit2.**

# OkHttp rules
-keep class okhttp3.** { *; }
-keep interface okhttp3.** { *; }
-dontwarn okhttp3.**
-dontwarn okio.**

# Keep app API models (Gson serialization)
-keep class com.mrrawthereltech.reefercheck.network.** { *; }
-keep class com.mrrawthereltech.reefercheck.model.** { *; }
-keep class com.mrrawthereltech.reefercheck.data.** { *; }

# Keep DataStore
-keep class androidx.datastore.** { *; }
