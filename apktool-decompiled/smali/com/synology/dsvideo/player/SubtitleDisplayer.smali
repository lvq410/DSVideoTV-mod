.class public Lcom/synology/dsvideo/player/SubtitleDisplayer;
.super Ljava/lang/Object;
.source "SubtitleDisplayer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/player/SubtitleDisplayer$SubtitleUpdateListener;,
        Lcom/synology/dsvideo/player/SubtitleDisplayer$UpdateSubtitleTask;
    }
.end annotation


# static fields
.field private static final PERIOD:J = 0x64L

.field private static sInstance:Lcom/synology/dsvideo/player/SubtitleDisplayer;


# instance fields
.field private final mHandler:Landroid/os/Handler;

.field private mListener:Lcom/synology/dsvideo/player/SubtitleDisplayer$SubtitleUpdateListener;

.field private mPlayer:Lcom/synology/dsvideo/player/VideoPlayer;

.field private mSubtitle:Lcom/synology/dsvideo/player/Subtitle;

.field private mTimer:Ljava/util/Timer;

.field private mTimerTask:Ljava/util/TimerTask;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/synology/dsvideo/player/SubtitleDisplayer;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method static synthetic access$100(Lcom/synology/dsvideo/player/SubtitleDisplayer;)Lcom/synology/dsvideo/player/VideoPlayer;
    .locals 0

    .line 11
    iget-object p0, p0, Lcom/synology/dsvideo/player/SubtitleDisplayer;->mPlayer:Lcom/synology/dsvideo/player/VideoPlayer;

    return-object p0
.end method

.method static synthetic access$200(Lcom/synology/dsvideo/player/SubtitleDisplayer;)Lcom/synology/dsvideo/player/Subtitle;
    .locals 0

    .line 11
    iget-object p0, p0, Lcom/synology/dsvideo/player/SubtitleDisplayer;->mSubtitle:Lcom/synology/dsvideo/player/Subtitle;

    return-object p0
.end method

.method static synthetic access$300(Lcom/synology/dsvideo/player/SubtitleDisplayer;)Lcom/synology/dsvideo/player/SubtitleDisplayer$SubtitleUpdateListener;
    .locals 0

    .line 11
    iget-object p0, p0, Lcom/synology/dsvideo/player/SubtitleDisplayer;->mListener:Lcom/synology/dsvideo/player/SubtitleDisplayer$SubtitleUpdateListener;

    return-object p0
.end method

.method static synthetic access$400(Lcom/synology/dsvideo/player/SubtitleDisplayer;)Landroid/os/Handler;
    .locals 0

    .line 11
    iget-object p0, p0, Lcom/synology/dsvideo/player/SubtitleDisplayer;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method public static getsInstance()Lcom/synology/dsvideo/player/SubtitleDisplayer;
    .locals 2

    .line 25
    sget-object v0, Lcom/synology/dsvideo/player/SubtitleDisplayer;->sInstance:Lcom/synology/dsvideo/player/SubtitleDisplayer;

    if-nez v0, :cond_1

    .line 26
    const-class v0, Lcom/synology/dsvideo/player/SubtitleDisplayer;

    monitor-enter v0

    .line 27
    :try_start_0
    sget-object v1, Lcom/synology/dsvideo/player/SubtitleDisplayer;->sInstance:Lcom/synology/dsvideo/player/SubtitleDisplayer;

    if-nez v1, :cond_0

    .line 28
    new-instance v1, Lcom/synology/dsvideo/player/SubtitleDisplayer;

    invoke-direct {v1}, Lcom/synology/dsvideo/player/SubtitleDisplayer;-><init>()V

    sput-object v1, Lcom/synology/dsvideo/player/SubtitleDisplayer;->sInstance:Lcom/synology/dsvideo/player/SubtitleDisplayer;

    .line 30
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 32
    :cond_1
    :goto_0
    sget-object v0, Lcom/synology/dsvideo/player/SubtitleDisplayer;->sInstance:Lcom/synology/dsvideo/player/SubtitleDisplayer;

    return-object v0
.end method


# virtual methods
.method public init(Lcom/synology/dsvideo/player/VideoPlayer;Lcom/synology/dsvideo/player/Subtitle;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/synology/dsvideo/player/SubtitleDisplayer;->mPlayer:Lcom/synology/dsvideo/player/VideoPlayer;

    .line 41
    iput-object p2, p0, Lcom/synology/dsvideo/player/SubtitleDisplayer;->mSubtitle:Lcom/synology/dsvideo/player/Subtitle;

    return-void
.end method

.method public setListener(Lcom/synology/dsvideo/player/SubtitleDisplayer$SubtitleUpdateListener;)V
    .locals 0

    .line 45
    iput-object p1, p0, Lcom/synology/dsvideo/player/SubtitleDisplayer;->mListener:Lcom/synology/dsvideo/player/SubtitleDisplayer$SubtitleUpdateListener;

    return-void
.end method

.method public startDisplaySub()V
    .locals 7

    .line 49
    iget-object v0, p0, Lcom/synology/dsvideo/player/SubtitleDisplayer;->mTimer:Ljava/util/Timer;

    if-eqz v0, :cond_0

    .line 50
    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    .line 52
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/player/SubtitleDisplayer;->mTimerTask:Ljava/util/TimerTask;

    if-eqz v0, :cond_1

    .line 53
    invoke-virtual {v0}, Ljava/util/TimerTask;->cancel()Z

    .line 55
    :cond_1
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    iput-object v0, p0, Lcom/synology/dsvideo/player/SubtitleDisplayer;->mTimer:Ljava/util/Timer;

    .line 56
    new-instance v2, Lcom/synology/dsvideo/player/SubtitleDisplayer$UpdateSubtitleTask;

    const/4 v0, 0x0

    invoke-direct {v2, p0, v0}, Lcom/synology/dsvideo/player/SubtitleDisplayer$UpdateSubtitleTask;-><init>(Lcom/synology/dsvideo/player/SubtitleDisplayer;Lcom/synology/dsvideo/player/SubtitleDisplayer$1;)V

    iput-object v2, p0, Lcom/synology/dsvideo/player/SubtitleDisplayer;->mTimerTask:Ljava/util/TimerTask;

    .line 57
    iget-object v1, p0, Lcom/synology/dsvideo/player/SubtitleDisplayer;->mTimer:Ljava/util/Timer;

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x64

    invoke-virtual/range {v1 .. v6}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    return-void
.end method

.method public stopDisplaySub()V
    .locals 2

    .line 61
    iget-object v0, p0, Lcom/synology/dsvideo/player/SubtitleDisplayer;->mTimer:Ljava/util/Timer;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 62
    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    .line 63
    iput-object v1, p0, Lcom/synology/dsvideo/player/SubtitleDisplayer;->mTimer:Ljava/util/Timer;

    .line 65
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/player/SubtitleDisplayer;->mTimerTask:Ljava/util/TimerTask;

    if-eqz v0, :cond_1

    .line 66
    invoke-virtual {v0}, Ljava/util/TimerTask;->cancel()Z

    .line 67
    iput-object v1, p0, Lcom/synology/dsvideo/player/SubtitleDisplayer;->mTimerTask:Ljava/util/TimerTask;

    .line 69
    :cond_1
    iget-object v0, p0, Lcom/synology/dsvideo/player/SubtitleDisplayer;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 70
    iput-object v1, p0, Lcom/synology/dsvideo/player/SubtitleDisplayer;->mPlayer:Lcom/synology/dsvideo/player/VideoPlayer;

    .line 71
    iput-object v1, p0, Lcom/synology/dsvideo/player/SubtitleDisplayer;->mSubtitle:Lcom/synology/dsvideo/player/Subtitle;

    return-void
.end method
