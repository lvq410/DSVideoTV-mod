.class public Lio/gsonfire/gson/TypeSelectorTypeAdapterFactory;
.super Ljava/lang/Object;
.source "TypeSelectorTypeAdapterFactory.java"

# interfaces
.implements Lcom/google/gson/TypeAdapterFactory;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/gsonfire/gson/TypeSelectorTypeAdapterFactory$TypeSelectorTypeAdapter;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/google/gson/TypeAdapterFactory;"
    }
.end annotation


# instance fields
.field private final classConfig:Lio/gsonfire/ClassConfig;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/gsonfire/ClassConfig<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lio/gsonfire/ClassConfig;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/gsonfire/ClassConfig<",
            "TT;>;)V"
        }
    .end annotation

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-object p1, p0, Lio/gsonfire/gson/TypeSelectorTypeAdapterFactory;->classConfig:Lio/gsonfire/ClassConfig;

    return-void
.end method


# virtual methods
.method public create(Lcom/google/gson/Gson;Lcom/google/gson/reflect/TypeToken;)Lcom/google/gson/TypeAdapter;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/google/gson/Gson;",
            "Lcom/google/gson/reflect/TypeToken<",
            "TT;>;)",
            "Lcom/google/gson/TypeAdapter<",
            "TT;>;"
        }
    .end annotation

    .line 26
    iget-object v0, p0, Lio/gsonfire/gson/TypeSelectorTypeAdapterFactory;->classConfig:Lio/gsonfire/ClassConfig;

    invoke-virtual {v0}, Lio/gsonfire/ClassConfig;->getConfiguredClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p2}, Lcom/google/gson/reflect/TypeToken;->getRawType()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 27
    new-instance v0, Lio/gsonfire/gson/TypeSelectorTypeAdapterFactory$TypeSelectorTypeAdapter;

    invoke-virtual {p2}, Lcom/google/gson/reflect/TypeToken;->getRawType()Ljava/lang/Class;

    move-result-object v3

    iget-object p2, p0, Lio/gsonfire/gson/TypeSelectorTypeAdapterFactory;->classConfig:Lio/gsonfire/ClassConfig;

    invoke-virtual {p2}, Lio/gsonfire/ClassConfig;->getTypeSelector()Lio/gsonfire/TypeSelector;

    move-result-object v4

    const/4 v6, 0x0

    move-object v1, v0

    move-object v2, p0

    move-object v5, p1

    invoke-direct/range {v1 .. v6}, Lio/gsonfire/gson/TypeSelectorTypeAdapterFactory$TypeSelectorTypeAdapter;-><init>(Lio/gsonfire/gson/TypeSelectorTypeAdapterFactory;Ljava/lang/Class;Lio/gsonfire/TypeSelector;Lcom/google/gson/Gson;Lio/gsonfire/gson/TypeSelectorTypeAdapterFactory$1;)V

    return-object v0

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method
