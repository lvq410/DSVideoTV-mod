.class public Lio/gsonfire/util/reflection/MethodInspector;
.super Lio/gsonfire/util/reflection/AnnotationInspector;
.source "MethodInspector.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/gsonfire/util/reflection/AnnotationInspector<",
        "Ljava/lang/reflect/Method;",
        "Ljava/lang/reflect/Method;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Lio/gsonfire/util/reflection/AnnotationInspector;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge synthetic getDeclaredMembers(Ljava/lang/Class;)[Ljava/lang/reflect/AccessibleObject;
    .locals 0

    .line 8
    invoke-virtual {p0, p1}, Lio/gsonfire/util/reflection/MethodInspector;->getDeclaredMembers(Ljava/lang/Class;)[Ljava/lang/reflect/Method;

    move-result-object p1

    return-object p1
.end method

.method protected getDeclaredMembers(Ljava/lang/Class;)[Ljava/lang/reflect/Method;
    .locals 0

    .line 12
    invoke-virtual {p1}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic map(Ljava/lang/reflect/AccessibleObject;)Ljava/lang/Object;
    .locals 0

    .line 8
    check-cast p1, Ljava/lang/reflect/Method;

    invoke-virtual {p0, p1}, Lio/gsonfire/util/reflection/MethodInspector;->map(Ljava/lang/reflect/Method;)Ljava/lang/reflect/Method;

    move-result-object p1

    return-object p1
.end method

.method protected map(Ljava/lang/reflect/Method;)Ljava/lang/reflect/Method;
    .locals 0

    return-object p1
.end method
