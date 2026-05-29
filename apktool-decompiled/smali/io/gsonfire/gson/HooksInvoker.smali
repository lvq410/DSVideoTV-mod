.class public final Lio/gsonfire/gson/HooksInvoker;
.super Ljava/lang/Object;
.source "HooksInvoker.java"


# instance fields
.field private inspector:Lio/gsonfire/util/reflection/MethodInspector;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    new-instance v0, Lio/gsonfire/util/reflection/MethodInspector;

    invoke-direct {v0}, Lio/gsonfire/util/reflection/MethodInspector;-><init>()V

    iput-object v0, p0, Lio/gsonfire/gson/HooksInvoker;->inspector:Lio/gsonfire/util/reflection/MethodInspector;

    return-void
.end method

.method private invokeAll(Ljava/lang/Object;Ljava/lang/Class;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/Class<",
            "+",
            "Ljava/lang/annotation/Annotation;",
            ">;)V"
        }
    .end annotation

    .line 31
    iget-object v0, p0, Lio/gsonfire/gson/HooksInvoker;->inspector:Lio/gsonfire/util/reflection/MethodInspector;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1, p2}, Lio/gsonfire/util/reflection/MethodInspector;->getAnnotatedMembers(Ljava/lang/Class;Ljava/lang/Class;)Ljava/util/Collection;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    :try_start_0
    new-array v1, v1, [Ljava/lang/Object;

    .line 33
    invoke-virtual {v0, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 37
    invoke-virtual {v0}, Ljava/lang/reflect/InvocationTargetException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception v0

    .line 35
    invoke-virtual {v0}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public postDeserialize(Ljava/lang/Object;)V
    .locals 1

    .line 27
    const-class v0, Lio/gsonfire/annotations/PostDeserialize;

    invoke-direct {p0, p1, v0}, Lio/gsonfire/gson/HooksInvoker;->invokeAll(Ljava/lang/Object;Ljava/lang/Class;)V

    return-void
.end method

.method public preSerialize(Ljava/lang/Object;)V
    .locals 1

    .line 23
    const-class v0, Lio/gsonfire/annotations/PreSerialize;

    invoke-direct {p0, p1, v0}, Lio/gsonfire/gson/HooksInvoker;->invokeAll(Ljava/lang/Object;Ljava/lang/Class;)V

    return-void
.end method
