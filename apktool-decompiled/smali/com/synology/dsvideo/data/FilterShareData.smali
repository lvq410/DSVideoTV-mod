.class public Lcom/synology/dsvideo/data/FilterShareData;
.super Ljava/lang/Object;
.source "FilterShareData.java"


# static fields
.field private static volatile sInstance:Lcom/synology/dsvideo/data/FilterShareData;


# instance fields
.field private mLibrary:Lcom/synology/dsvideo/model/vo/Library;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/synology/dsvideo/data/FilterShareData;
    .locals 2

    .line 10
    sget-object v0, Lcom/synology/dsvideo/data/FilterShareData;->sInstance:Lcom/synology/dsvideo/data/FilterShareData;

    if-nez v0, :cond_1

    .line 11
    const-class v0, Lcom/synology/dsvideo/data/FilterShareData;

    monitor-enter v0

    .line 12
    :try_start_0
    sget-object v1, Lcom/synology/dsvideo/data/FilterShareData;->sInstance:Lcom/synology/dsvideo/data/FilterShareData;

    if-nez v1, :cond_0

    .line 13
    new-instance v1, Lcom/synology/dsvideo/data/FilterShareData;

    invoke-direct {v1}, Lcom/synology/dsvideo/data/FilterShareData;-><init>()V

    sput-object v1, Lcom/synology/dsvideo/data/FilterShareData;->sInstance:Lcom/synology/dsvideo/data/FilterShareData;

    .line 15
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 17
    :cond_1
    :goto_0
    sget-object v0, Lcom/synology/dsvideo/data/FilterShareData;->sInstance:Lcom/synology/dsvideo/data/FilterShareData;

    return-object v0
.end method


# virtual methods
.method public getLibrary()Lcom/synology/dsvideo/model/vo/Library;
    .locals 1

    .line 25
    iget-object v0, p0, Lcom/synology/dsvideo/data/FilterShareData;->mLibrary:Lcom/synology/dsvideo/model/vo/Library;

    return-object v0
.end method

.method public setLibrary(Lcom/synology/dsvideo/model/vo/Library;)V
    .locals 0

    .line 21
    iput-object p1, p0, Lcom/synology/dsvideo/data/FilterShareData;->mLibrary:Lcom/synology/dsvideo/model/vo/Library;

    return-void
.end method
