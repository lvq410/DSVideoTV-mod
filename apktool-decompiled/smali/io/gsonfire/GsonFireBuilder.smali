.class public final Lio/gsonfire/GsonFireBuilder;
.super Ljava/lang/Object;
.source "GsonFireBuilder.java"


# instance fields
.field private final classConfigMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Class;",
            "Lio/gsonfire/ClassConfig;",
            ">;"
        }
    .end annotation
.end field

.field private dateDeserializationStrict:Z

.field private dateSerializationPolicy:Lio/gsonfire/DateSerializationPolicy;

.field private enableExclusionByValueStrategies:Z

.field private enableExposeMethodResults:Z

.field private final fieldInspector:Lio/gsonfire/util/reflection/FieldInspector;

.field private final orderedClasses:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Class;",
            ">;"
        }
    .end annotation
.end field

.field private final serializationExclusions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/gsonfire/gson/FireExclusionStrategy;",
            ">;"
        }
    .end annotation
.end field

.field private serializeTimeZone:Ljava/util/TimeZone;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lio/gsonfire/GsonFireBuilder;->classConfigMap:Ljava/util/Map;

    .line 18
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/gsonfire/GsonFireBuilder;->orderedClasses:Ljava/util/List;

    .line 19
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/gsonfire/GsonFireBuilder;->serializationExclusions:Ljava/util/List;

    .line 20
    new-instance v0, Lio/gsonfire/util/reflection/FieldInspector;

    invoke-direct {v0}, Lio/gsonfire/util/reflection/FieldInspector;-><init>()V

    iput-object v0, p0, Lio/gsonfire/GsonFireBuilder;->fieldInspector:Lio/gsonfire/util/reflection/FieldInspector;

    const/4 v0, 0x1

    .line 23
    iput-boolean v0, p0, Lio/gsonfire/GsonFireBuilder;->dateDeserializationStrict:Z

    .line 24
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v0

    iput-object v0, p0, Lio/gsonfire/GsonFireBuilder;->serializeTimeZone:Ljava/util/TimeZone;

    const/4 v0, 0x0

    .line 25
    iput-boolean v0, p0, Lio/gsonfire/GsonFireBuilder;->enableExposeMethodResults:Z

    .line 26
    iput-boolean v0, p0, Lio/gsonfire/GsonFireBuilder;->enableExclusionByValueStrategies:Z

    return-void
.end method

.method private getClassConfig(Ljava/lang/Class;)Lio/gsonfire/ClassConfig;
    .locals 2

    .line 29
    iget-object v0, p0, Lio/gsonfire/GsonFireBuilder;->classConfigMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/gsonfire/ClassConfig;

    if-nez v0, :cond_0

    .line 31
    new-instance v0, Lio/gsonfire/ClassConfig;

    invoke-direct {v0, p1}, Lio/gsonfire/ClassConfig;-><init>(Ljava/lang/Class;)V

    .line 32
    iget-object v1, p0, Lio/gsonfire/GsonFireBuilder;->classConfigMap:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 33
    iget-object v1, p0, Lio/gsonfire/GsonFireBuilder;->orderedClasses:Ljava/util/List;

    invoke-static {v1, p1}, Lio/gsonfire/GsonFireBuilder;->insertOrdered(Ljava/util/List;Ljava/lang/Class;)V

    :cond_0
    return-object v0
.end method

.method private static insertOrdered(Ljava/util/List;Ljava/lang/Class;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Class;",
            ">;",
            "Ljava/lang/Class;",
            ")V"
        }
    .end annotation

    .line 39
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_1

    .line 40
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Class;

    .line 41
    invoke-virtual {v1, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    .line 42
    invoke-interface {p0, v0, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    return-void

    :cond_0
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 46
    invoke-interface {p0, v0, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public addSerializationExclusionStrategy(Lio/gsonfire/gson/FireExclusionStrategy;)Lio/gsonfire/GsonFireBuilder;
    .locals 1

    .line 166
    iget-object v0, p0, Lio/gsonfire/GsonFireBuilder;->serializationExclusions:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public createGson()Lcom/google/gson/Gson;
    .locals 1

    .line 208
    invoke-virtual {p0}, Lio/gsonfire/GsonFireBuilder;->createGsonBuilder()Lcom/google/gson/GsonBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/gson/GsonBuilder;->create()Lcom/google/gson/Gson;

    move-result-object v0

    return-object v0
.end method

.method public createGsonBuilder()Lcom/google/gson/GsonBuilder;
    .locals 4

    .line 175
    new-instance v0, Lcom/google/gson/GsonBuilder;

    invoke-direct {v0}, Lcom/google/gson/GsonBuilder;-><init>()V

    .line 177
    iget-boolean v1, p0, Lio/gsonfire/GsonFireBuilder;->enableExposeMethodResults:Z

    if-eqz v1, :cond_0

    .line 178
    new-instance v1, Lio/gsonfire/gson/FireExclusionStrategyComposite;

    iget-object v2, p0, Lio/gsonfire/GsonFireBuilder;->serializationExclusions:Ljava/util/List;

    invoke-direct {v1, v2}, Lio/gsonfire/gson/FireExclusionStrategyComposite;-><init>(Ljava/util/Collection;)V

    .line 179
    const-class v2, Ljava/lang/Object;

    new-instance v3, Lio/gsonfire/postprocessors/methodinvoker/MethodInvokerPostProcessor;

    invoke-direct {v3, v1}, Lio/gsonfire/postprocessors/methodinvoker/MethodInvokerPostProcessor;-><init>(Lio/gsonfire/gson/FireExclusionStrategy;)V

    invoke-virtual {p0, v2, v3}, Lio/gsonfire/GsonFireBuilder;->registerPostProcessor(Ljava/lang/Class;Lio/gsonfire/PostProcessor;)Lio/gsonfire/GsonFireBuilder;

    .line 182
    :cond_0
    iget-boolean v1, p0, Lio/gsonfire/GsonFireBuilder;->enableExclusionByValueStrategies:Z

    if-eqz v1, :cond_1

    .line 183
    new-instance v1, Lio/gsonfire/gson/ExcludeByValueTypeAdapterFactory;

    iget-object v2, p0, Lio/gsonfire/GsonFireBuilder;->fieldInspector:Lio/gsonfire/util/reflection/FieldInspector;

    invoke-direct {v1, v2}, Lio/gsonfire/gson/ExcludeByValueTypeAdapterFactory;-><init>(Lio/gsonfire/util/reflection/FieldInspector;)V

    invoke-virtual {v0, v1}, Lcom/google/gson/GsonBuilder;->registerTypeAdapterFactory(Lcom/google/gson/TypeAdapterFactory;)Lcom/google/gson/GsonBuilder;

    .line 186
    :cond_1
    iget-object v1, p0, Lio/gsonfire/GsonFireBuilder;->orderedClasses:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Class;

    .line 187
    iget-object v3, p0, Lio/gsonfire/GsonFireBuilder;->classConfigMap:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/gsonfire/ClassConfig;

    .line 188
    invoke-virtual {v2}, Lio/gsonfire/ClassConfig;->getTypeSelector()Lio/gsonfire/TypeSelector;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 189
    new-instance v3, Lio/gsonfire/gson/TypeSelectorTypeAdapterFactory;

    invoke-direct {v3, v2}, Lio/gsonfire/gson/TypeSelectorTypeAdapterFactory;-><init>(Lio/gsonfire/ClassConfig;)V

    invoke-virtual {v0, v3}, Lcom/google/gson/GsonBuilder;->registerTypeAdapterFactory(Lcom/google/gson/TypeAdapterFactory;)Lcom/google/gson/GsonBuilder;

    .line 191
    :cond_2
    new-instance v3, Lio/gsonfire/gson/FireTypeAdapterFactory;

    invoke-direct {v3, v2}, Lio/gsonfire/gson/FireTypeAdapterFactory;-><init>(Lio/gsonfire/ClassConfig;)V

    invoke-virtual {v0, v3}, Lcom/google/gson/GsonBuilder;->registerTypeAdapterFactory(Lcom/google/gson/TypeAdapterFactory;)Lcom/google/gson/GsonBuilder;

    goto :goto_0

    .line 194
    :cond_3
    iget-object v1, p0, Lio/gsonfire/GsonFireBuilder;->dateSerializationPolicy:Lio/gsonfire/DateSerializationPolicy;

    if-eqz v1, :cond_4

    .line 195
    const-class v2, Ljava/util/Date;

    iget-object v3, p0, Lio/gsonfire/GsonFireBuilder;->serializeTimeZone:Ljava/util/TimeZone;

    invoke-virtual {v1, v3}, Lio/gsonfire/DateSerializationPolicy;->createTypeAdapter(Ljava/util/TimeZone;)Lcom/google/gson/TypeAdapter;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lcom/google/gson/GsonBuilder;->registerTypeAdapter(Ljava/lang/reflect/Type;Ljava/lang/Object;)Lcom/google/gson/GsonBuilder;

    .line 198
    :cond_4
    new-instance v1, Lio/gsonfire/gson/SimpleIterableTypeAdapterFactory;

    invoke-direct {v1}, Lio/gsonfire/gson/SimpleIterableTypeAdapterFactory;-><init>()V

    invoke-virtual {v0, v1}, Lcom/google/gson/GsonBuilder;->registerTypeAdapterFactory(Lcom/google/gson/TypeAdapterFactory;)Lcom/google/gson/GsonBuilder;

    return-object v0
.end method

.method public dateSerializationPolicy(Lio/gsonfire/DateSerializationPolicy;)Lio/gsonfire/GsonFireBuilder;
    .locals 0

    .line 105
    iput-object p1, p0, Lio/gsonfire/GsonFireBuilder;->dateSerializationPolicy:Lio/gsonfire/DateSerializationPolicy;

    return-object p0
.end method

.method public enableExclusionByValue()Lio/gsonfire/GsonFireBuilder;
    .locals 1

    const/4 v0, 0x1

    .line 125
    iput-boolean v0, p0, Lio/gsonfire/GsonFireBuilder;->enableExclusionByValueStrategies:Z

    return-object p0
.end method

.method public enableExposeMethodResult()Lio/gsonfire/GsonFireBuilder;
    .locals 1

    const/4 v0, 0x1

    .line 115
    iput-boolean v0, p0, Lio/gsonfire/GsonFireBuilder;->enableExposeMethodResults:Z

    return-object p0
.end method

.method public enableHooks(Ljava/lang/Class;)Lio/gsonfire/GsonFireBuilder;
    .locals 1

    .line 135
    invoke-direct {p0, p1}, Lio/gsonfire/GsonFireBuilder;->getClassConfig(Ljava/lang/Class;)Lio/gsonfire/ClassConfig;

    move-result-object p1

    const/4 v0, 0x1

    .line 136
    invoke-virtual {p1, v0}, Lio/gsonfire/ClassConfig;->setHooksEnabled(Z)V

    return-object p0
.end method

.method public enableMergeMaps(Ljava/lang/Class;)Lio/gsonfire/GsonFireBuilder;
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 150
    new-instance v0, Lio/gsonfire/postprocessors/MergeMapPostProcessor;

    iget-object v1, p0, Lio/gsonfire/GsonFireBuilder;->fieldInspector:Lio/gsonfire/util/reflection/FieldInspector;

    invoke-direct {v0, v1}, Lio/gsonfire/postprocessors/MergeMapPostProcessor;-><init>(Lio/gsonfire/util/reflection/FieldInspector;)V

    invoke-virtual {p0, p1, v0}, Lio/gsonfire/GsonFireBuilder;->registerPostProcessor(Ljava/lang/Class;Lio/gsonfire/PostProcessor;)Lio/gsonfire/GsonFireBuilder;

    return-object p0
.end method

.method public registerPostProcessor(Ljava/lang/Class;Lio/gsonfire/PostProcessor;)Lio/gsonfire/GsonFireBuilder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;",
            "Lio/gsonfire/PostProcessor<",
            "-TT;>;)",
            "Lio/gsonfire/GsonFireBuilder;"
        }
    .end annotation

    .line 77
    invoke-direct {p0, p1}, Lio/gsonfire/GsonFireBuilder;->getClassConfig(Ljava/lang/Class;)Lio/gsonfire/ClassConfig;

    move-result-object p1

    .line 78
    invoke-virtual {p1}, Lio/gsonfire/ClassConfig;->getPostProcessors()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1, p2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public registerPreProcessor(Ljava/lang/Class;Lio/gsonfire/PreProcessor;)Lio/gsonfire/GsonFireBuilder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;",
            "Lio/gsonfire/PreProcessor<",
            "-TT;>;)",
            "Lio/gsonfire/GsonFireBuilder;"
        }
    .end annotation

    .line 94
    invoke-direct {p0, p1}, Lio/gsonfire/GsonFireBuilder;->getClassConfig(Ljava/lang/Class;)Lio/gsonfire/ClassConfig;

    move-result-object p1

    .line 95
    invoke-virtual {p1}, Lio/gsonfire/ClassConfig;->getPreProcessors()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1, p2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public registerTypeSelector(Ljava/lang/Class;Lio/gsonfire/TypeSelector;)Lio/gsonfire/GsonFireBuilder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;",
            "Lio/gsonfire/TypeSelector<",
            "TT;>;)",
            "Lio/gsonfire/GsonFireBuilder;"
        }
    .end annotation

    .line 60
    invoke-direct {p0, p1}, Lio/gsonfire/GsonFireBuilder;->getClassConfig(Ljava/lang/Class;)Lio/gsonfire/ClassConfig;

    move-result-object p1

    .line 61
    invoke-virtual {p1, p2}, Lio/gsonfire/ClassConfig;->setTypeSelector(Lio/gsonfire/TypeSelector;)V

    return-object p0
.end method

.method public serializeTimeZone(Ljava/util/TimeZone;)Lio/gsonfire/GsonFireBuilder;
    .locals 0

    .line 161
    iput-object p1, p0, Lio/gsonfire/GsonFireBuilder;->serializeTimeZone:Ljava/util/TimeZone;

    return-object p0
.end method
