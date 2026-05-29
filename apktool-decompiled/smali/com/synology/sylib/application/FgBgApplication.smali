.class public Lcom/synology/sylib/application/FgBgApplication;
.super Landroid/app/Application;
.source "FgBgApplication.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;,
        Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundListener;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "FgBgApplication"


# instance fields
.field private mForegroundBackgroundHelper:Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;

.field private mForegroundBackgroundListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 12
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    .line 15
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/synology/sylib/application/FgBgApplication;->mForegroundBackgroundListeners:Ljava/util/List;

    .line 22
    new-instance v0, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;-><init>(Lcom/synology/sylib/application/FgBgApplication;Lcom/synology/sylib/application/FgBgApplication$1;)V

    iput-object v0, p0, Lcom/synology/sylib/application/FgBgApplication;->mForegroundBackgroundHelper:Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;

    return-void
.end method

.method static synthetic access$200()Ljava/lang/String;
    .locals 1

    .line 12
    sget-object v0, Lcom/synology/sylib/application/FgBgApplication;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$300(Lcom/synology/sylib/application/FgBgApplication;)Ljava/util/List;
    .locals 0

    .line 12
    iget-object p0, p0, Lcom/synology/sylib/application/FgBgApplication;->mForegroundBackgroundListeners:Ljava/util/List;

    return-object p0
.end method


# virtual methods
.method public isForeground()Z
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/synology/sylib/application/FgBgApplication;->mForegroundBackgroundHelper:Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;

    invoke-static {v0}, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;->access$100(Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;)Z

    move-result v0

    return v0
.end method

.method public onCreate()V
    .locals 1

    .line 26
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    .line 28
    iget-object v0, p0, Lcom/synology/sylib/application/FgBgApplication;->mForegroundBackgroundHelper:Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;

    invoke-virtual {p0, v0}, Lcom/synology/sylib/application/FgBgApplication;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    return-void
.end method

.method public declared-synchronized registerForegroundBackgroundListener(Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundListener;)V
    .locals 1

    monitor-enter p0

    .line 37
    :try_start_0
    iget-object v0, p0, Lcom/synology/sylib/application/FgBgApplication;->mForegroundBackgroundListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 38
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized unregisterForegroundBackgroundListener(Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundListener;)V
    .locals 1

    monitor-enter p0

    .line 42
    :try_start_0
    iget-object v0, p0, Lcom/synology/sylib/application/FgBgApplication;->mForegroundBackgroundListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 43
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
