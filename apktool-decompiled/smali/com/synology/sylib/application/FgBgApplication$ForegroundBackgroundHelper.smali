.class Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;
.super Ljava/lang/Object;
.source "FgBgApplication.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/sylib/application/FgBgApplication;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ForegroundBackgroundHelper"
.end annotation


# static fields
.field private static final DELAYED_DURATION_TO_DETERMINE_BACKGROUND:I = 0x7d0


# instance fields
.field private mHandler:Landroid/os/Handler;

.field private mIsForeground:Z

.field private mIsPossibleBackground:Z

.field private mPaused:I

.field private mResumed:I

.field private mStarted:I

.field private mStopped:I

.field final synthetic this$0:Lcom/synology/sylib/application/FgBgApplication;


# direct methods
.method private constructor <init>(Lcom/synology/sylib/application/FgBgApplication;)V
    .locals 0

    .line 45
    iput-object p1, p0, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;->this$0:Lcom/synology/sylib/application/FgBgApplication;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 53
    iput-boolean p1, p0, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;->mIsForeground:Z

    .line 54
    iput-boolean p1, p0, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;->mIsPossibleBackground:Z

    .line 56
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method synthetic constructor <init>(Lcom/synology/sylib/application/FgBgApplication;Lcom/synology/sylib/application/FgBgApplication$1;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;-><init>(Lcom/synology/sylib/application/FgBgApplication;)V

    return-void
.end method

.method static synthetic access$100(Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;)Z
    .locals 0

    .line 45
    invoke-direct {p0}, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;->isForeground()Z

    move-result p0

    return p0
.end method

.method static synthetic access$400(Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;)Z
    .locals 0

    .line 45
    iget-boolean p0, p0, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;->mIsPossibleBackground:Z

    return p0
.end method

.method static synthetic access$402(Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;Z)Z
    .locals 0

    .line 45
    iput-boolean p1, p0, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;->mIsPossibleBackground:Z

    return p1
.end method

.method static synthetic access$502(Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;Z)Z
    .locals 0

    .line 45
    iput-boolean p1, p0, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;->mIsForeground:Z

    return p1
.end method

.method static synthetic access$600(Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;)V
    .locals 0

    .line 45
    invoke-direct {p0}, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;->notifyOnBackground()V

    return-void
.end method

.method private checkForegroundBackground()V
    .locals 3

    .line 93
    invoke-direct {p0}, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;->isForeground()Z

    move-result v0

    .line 94
    iget-boolean v1, p0, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;->mIsForeground:Z

    const/4 v2, 0x1

    if-nez v1, :cond_0

    if-eqz v0, :cond_0

    .line 95
    invoke-static {}, Lcom/synology/sylib/application/FgBgApplication;->access$200()Ljava/lang/String;

    move-result-object v0

    const-string v1, "background -> foreground"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    iput-boolean v2, p0, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;->mIsForeground:Z

    const/4 v0, 0x0

    .line 97
    iput-boolean v0, p0, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;->mIsPossibleBackground:Z

    .line 100
    invoke-direct {p0}, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;->notifyOnForeground()V

    goto :goto_0

    :cond_0
    if-eqz v1, :cond_1

    if-nez v0, :cond_1

    .line 106
    iput-boolean v2, p0, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;->mIsPossibleBackground:Z

    .line 107
    invoke-direct {p0}, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;->delayToDetermineBackground()V

    :cond_1
    :goto_0
    return-void
.end method

.method private delayToDetermineBackground()V
    .locals 4

    .line 130
    iget-object v0, p0, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper$1;

    invoke-direct {v1, p0}, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper$1;-><init>(Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;)V

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private isForeground()Z
    .locals 2

    .line 114
    iget v0, p0, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;->mResumed:I

    iget v1, p0, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;->mPaused:I

    if-le v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private notifyOnBackground()V
    .locals 2

    .line 124
    iget-object v0, p0, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;->this$0:Lcom/synology/sylib/application/FgBgApplication;

    invoke-static {v0}, Lcom/synology/sylib/application/FgBgApplication;->access$300(Lcom/synology/sylib/application/FgBgApplication;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundListener;

    .line 125
    invoke-interface {v1}, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundListener;->onBackground()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private notifyOnForeground()V
    .locals 2

    .line 118
    iget-object v0, p0, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;->this$0:Lcom/synology/sylib/application/FgBgApplication;

    invoke-static {v0}, Lcom/synology/sylib/application/FgBgApplication;->access$300(Lcom/synology/sylib/application/FgBgApplication;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundListener;

    .line 119
    invoke-interface {v1}, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundListener;->onForeground()V

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .locals 0

    .line 75
    iget p1, p0, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;->mPaused:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;->mPaused:I

    .line 76
    invoke-direct {p0}, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;->checkForegroundBackground()V

    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .locals 0

    .line 69
    iget p1, p0, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;->mResumed:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;->mResumed:I

    .line 70
    invoke-direct {p0}, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;->checkForegroundBackground()V

    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .locals 0

    .line 64
    iget p1, p0, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;->mStarted:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;->mStarted:I

    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .locals 0

    .line 81
    iget p1, p0, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;->mStopped:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundHelper;->mStopped:I

    return-void
.end method
