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

# Keep Apache POI classes and all runtime dependencies (Log4j2, Commons, SparseBitSet)
-keep class org.apache.poi.** { *; }
-keep class org.openxmlformats.schemas.** { *; }
-keep class com.microsoft.schemas.** { *; }
-keep class org.apache.xmlbeans.** { *; }
-keep class org.apache.logging.log4j.** { *; }
-keep class org.apache.commons.** { *; }
-keep class com.zaxxer.sparsebits.** { *; }
-dontwarn org.etsi.uri.**
-dontwarn org.w3.x2000.**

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

# CRITICAL: Keep Kotlin Continuation with its generic type parameter <T>.
# Without this, R8 full mode strips <T> from Continuation, rewriting Retrofit suspend
# methods to raw Continuation and crashing with ClassCastException (Class -> ParameterizedType).
-keep interface kotlin.coroutines.Continuation { *; }

# CRITICAL: Keep ApiService interface WITH generic method signatures
-keep interface com.mrrawthereltech.reefercheck.network.ApiService { <methods>; }
-keepclassmembers interface * {
    @retrofit2.http.* <methods>;
}
-if interface * { @retrofit2.http.* <methods>; }
-keep interface <1>
-if interface * { @retrofit2.http.* <methods>; }
-keep interface <1> { @retrofit2.http.* <methods>; }

-dontwarn retrofit2.**

# OkHttp rules
-keep class okhttp3.** { *; }
-keep interface okhttp3.** { *; }
-dontwarn okhttp3.**
-dontwarn okio.**

# Keep ALL app classes in root and all subpackages (fixes ApiResponse<T> generic crash)
-keep class com.mrrawthereltech.reefercheck.** { *; }
-keepclassmembers class com.mrrawthereltech.reefercheck.** { *; }

# Keep DataStore
-keep class androidx.datastore.** { *; }
