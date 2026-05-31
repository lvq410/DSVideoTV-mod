.class public Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;
.super Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;
.source "PlaybackOverlayFragment.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;
.implements Lcom/synology/dsvideo/player/VideoPlayer$Listener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaControllerCallback;,
        Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$OpenStreamListener;,
        Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$NextVideoController;,
        Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$ItemViewClickedListener;,
        Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;
    }
.end annotation


# static fields
.field private static final AUTO_PLAY:Ljava/lang/String; = "auto_play"

.field private static final BACKGROUND_TYPE:I = 0x2

.field private static final DEBUG:Z = false

.field private static final TAG:Ljava/lang/String; = "PlaybackOverlayFragment"

.field private static final mAutoPlayExtras:Landroid/os/Bundle;


# instance fields
.field private mBroadcastReceiver:Landroid/content/BroadcastReceiver;

# [MOD] 进程死亡恢复标志：让生命周期继续到 onActivityResult
.field mProcessDiedRecovery:Z

.field private mGlue:Lcom/synology/dsvideo/player/PlaybackControlHelper;

.field private mIsFireTV:Z

.field private mIsMetadataSet:Z

.field private mIsUsingExoPlayer:Z

.field private mMediaController:Landroid/media/session/MediaController;

.field private final mMediaControllerCallback:Landroid/media/session/MediaController$Callback;

.field private mNextVideoView:Lcom/synology/dsvideo/ui/widget/NextVideoView;

.field private mOpenStreamListener:Lcom/synology/dsvideo/PlayControlHelper$OpenStreamListener;

.field private mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

.field private mPlayQueueHelper:Lcom/synology/dsvideo/PlayQueueHelper;

.field private mPlayRawFailed:Z

.field private mPlayer:Lcom/synology/dsvideo/player/VideoPlayer;

.field private mQueue:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/media/session/MediaSession$QueueItem;",
            ">;"
        }
    .end annotation
.end field

.field private mRowsAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

.field private mSelectedVideo:Lcom/synology/dsvideo/model/Video;

.field private mSession:Landroid/media/session/MediaSession;

.field private mSubTitleTextView:Landroid/widget/TextView;

.field private mSubtitleDisplayer:Lcom/synology/dsvideo/player/SubtitleDisplayer;

.field private mSurfaceTexture:Landroid/graphics/SurfaceTexture;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 116
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    sput-object v0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mAutoPlayExtras:Landroid/os/Bundle;

    const-string v1, "auto_play"

    const/4 v2, 0x1

    .line 119
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 110
    invoke-direct {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;-><init>()V

    .line 122
    new-instance v0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaControllerCallback;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaControllerCallback;-><init>(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$1;)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mMediaControllerCallback:Landroid/media/session/MediaController$Callback;

    const/4 v0, 0x0

    .line 130
    iput-boolean v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mIsMetadataSet:Z

    const/4 v2, 0x1

    .line 135
    iput-boolean v2, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mIsUsingExoPlayer:Z

    .line 136
    new-instance v2, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$OpenStreamListener;

    invoke-direct {v2, p0, v1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$OpenStreamListener;-><init>(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$1;)V

    iput-object v2, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mOpenStreamListener:Lcom/synology/dsvideo/PlayControlHelper$OpenStreamListener;

    .line 137
    iput-boolean v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayRawFailed:Z

    .line 142
    new-instance v1, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$1;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$1;-><init>(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)V

    iput-object v1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 162
    iput-boolean v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mIsFireTV:Z

    return-void
.end method

.method static synthetic access$1000(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Landroid/media/session/MediaSession;
    .locals 0

    .line 110
    iget-object p0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mSession:Landroid/media/session/MediaSession;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Lcom/synology/dsvideo/ui/widget/NextVideoView;
    .locals 0

    .line 110
    iget-object p0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mNextVideoView:Lcom/synology/dsvideo/ui/widget/NextVideoView;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Lcom/synology/dsvideo/PlayControlHelper;
    .locals 0

    .line 110
    iget-object p0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    return-object p0
.end method

.method static synthetic access$1400(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)V
    .locals 0

    .line 110
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->downloadAndDisplaySub()V

    return-void
.end method

.method static synthetic access$1500(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Lcom/synology/dsvideo/player/VideoPlayer;
    .locals 0

    .line 110
    iget-object p0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayer:Lcom/synology/dsvideo/player/VideoPlayer;

    return-object p0
.end method

.method static synthetic access$1600(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Lcom/synology/dsvideo/player/SubtitleDisplayer;
    .locals 0

    .line 110
    iget-object p0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mSubtitleDisplayer:Lcom/synology/dsvideo/player/SubtitleDisplayer;

    return-object p0
.end method

.method static synthetic access$1700(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)V
    .locals 0

    .line 110
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->hideSubtitle()V

    return-void
.end method

.method static synthetic access$1800(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;Ljava/lang/String;)V
    .locals 0

    .line 110
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->showSubtitle(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1900(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Lcom/synology/dsvideo/PlayControlHelper$OpenStreamListener;
    .locals 0

    .line 110
    iget-object p0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mOpenStreamListener:Lcom/synology/dsvideo/PlayControlHelper$OpenStreamListener;

    return-object p0
.end method

.method static synthetic access$200(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)V
    .locals 0

    .line 110
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->saveSubtitleOffset()V

    return-void
.end method

.method static synthetic access$2100(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;Z)V
    .locals 0

    .line 110
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->playPause(Z)V

    return-void
.end method

.method static synthetic access$2200(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Lcom/synology/dsvideo/PlayQueueHelper;
    .locals 0

    .line 110
    iget-object p0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayQueueHelper:Lcom/synology/dsvideo/PlayQueueHelper;

    return-object p0
.end method

.method static synthetic access$2300(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Z
    .locals 0

    .line 110
    iget-boolean p0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mIsUsingExoPlayer:Z

    return p0
.end method

.method static synthetic access$2302(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;Z)Z
    .locals 0

    .line 110
    iput-boolean p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mIsUsingExoPlayer:Z

    return p1
.end method

.method static synthetic access$2400(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Lcom/synology/dsvideo/model/Video;
    .locals 0

    .line 110
    iget-object p0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mSelectedVideo:Lcom/synology/dsvideo/model/Video;

    return-object p0
.end method

.method static synthetic access$2402(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;Lcom/synology/dsvideo/model/Video;)Lcom/synology/dsvideo/model/Video;
    .locals 0

    .line 110
    iput-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mSelectedVideo:Lcom/synology/dsvideo/model/Video;

    return-object p1
.end method

.method static synthetic access$2502(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;Z)Z
    .locals 0

    .line 110
    iput-boolean p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mIsMetadataSet:Z

    return p1
.end method

.method static synthetic access$2600(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Z
    .locals 0

    .line 110
    iget-boolean p0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayRawFailed:Z

    return p0
.end method

.method static synthetic access$2602(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;Z)Z
    .locals 0

    .line 110
    iput-boolean p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayRawFailed:Z

    return p1
.end method

.method static synthetic access$2700(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;I)V
    .locals 0

    .line 110
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->setPlaybackState(I)V

    return-void
.end method

.method static synthetic access$2800(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)I
    .locals 0

    .line 110
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getPlaybackState()I

    move-result p0

    return p0
.end method

.method static synthetic access$2900(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;J)V
    .locals 0

    .line 110
    invoke-direct {p0, p1, p2}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->setPosition(J)V

    return-void
.end method

.method static synthetic access$300(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)V
    .locals 0

    .line 110
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->updateSubStyle()V

    return-void
.end method

.method static synthetic access$3000(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;II)V
    .locals 0

    .line 110
    invoke-direct {p0, p1, p2}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->scaleTexture(II)V

    return-void
.end method

.method static synthetic access$3100()Landroid/os/Bundle;
    .locals 1

    .line 110
    sget-object v0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mAutoPlayExtras:Landroid/os/Bundle;

    return-object v0
.end method

.method static synthetic access$3200(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;Lcom/synology/dsvideo/model/Video;Landroid/os/Bundle;)V
    .locals 0

    .line 110
    invoke-direct {p0, p1, p2}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->playVideo(Lcom/synology/dsvideo/model/Video;Landroid/os/Bundle;)V

    return-void
.end method

.method static synthetic access$3300(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)V
    .locals 0

    .line 110
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->updatePlaybackRow()V

    return-void
.end method

.method static synthetic access$400(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)V
    .locals 0

    .line 110
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->displaySub()V

    return-void
.end method

.method static synthetic access$500(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)V
    .locals 0

    .line 110
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->onAudioTrackChanged()V

    return-void
.end method

.method static synthetic access$600(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Landroid/media/session/MediaController;
    .locals 0

    .line 110
    iget-object p0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mMediaController:Landroid/media/session/MediaController;

    return-object p0
.end method

.method static synthetic access$700(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Lcom/synology/dsvideo/player/PlaybackControlHelper;
    .locals 0

    .line 110
    iget-object p0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mGlue:Lcom/synology/dsvideo/player/PlaybackControlHelper;

    return-object p0
.end method

.method static synthetic access$800(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Ljava/util/List;
    .locals 0

    .line 110
    iget-object p0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mQueue:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$900(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;Lcom/synology/dsvideo/model/VideoItem;)Landroid/media/session/MediaSession$QueueItem;
    .locals 0

    .line 110
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getQueueItem(Lcom/synology/dsvideo/model/VideoItem;)Landroid/media/session/MediaSession$QueueItem;

    move-result-object p0

    return-object p0
.end method

.method private addOtherRows()V
    .locals 0

    return-void
.end method

.method private createMediaSession()V
    .locals 4

    .line 472
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mSession:Landroid/media/session/MediaSession;

    if-nez v0, :cond_0

    .line 473
    new-instance v0, Landroid/media/session/MediaSession;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    const-string v2, "LeanbackSampleApp"

    invoke-direct {v0, v1, v2}, Landroid/media/session/MediaSession;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mSession:Landroid/media/session/MediaSession;

    .line 474
    new-instance v1, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$MediaSessionCallback;-><init>(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$1;)V

    invoke-virtual {v0, v1}, Landroid/media/session/MediaSession;->setCallback(Landroid/media/session/MediaSession$Callback;)V

    .line 475
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mSession:Landroid/media/session/MediaSession;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/media/session/MediaSession;->setFlags(I)V

    .line 478
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    new-instance v1, Landroid/media/session/MediaController;

    .line 479
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    iget-object v3, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mSession:Landroid/media/session/MediaSession;

    invoke-virtual {v3}, Landroid/media/session/MediaSession;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/media/session/MediaController;-><init>(Landroid/content/Context;Landroid/media/session/MediaSession$Token;)V

    .line 478
    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentActivity;->setMediaController(Landroid/media/session/MediaController;)V

    const/4 v0, 0x0

    .line 480
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->setPlaybackState(I)V

    :cond_0
    return-void
.end method

.method private displaySub()V
    .locals 1

    .line 343
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->stopDisplaySub()V

    .line 344
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {v0}, Lcom/synology/dsvideo/PlayControlHelper;->getSelectedSubtitle()Lcom/synology/dsvideo/model/SubtitleItem;

    move-result-object v0

    if-nez v0, :cond_0

    .line 345
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->hideSubtitle()V

    return-void

    .line 348
    :cond_0
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getSubtitleOffSet()V

    return-void
.end method

.method private downloadAndDisplaySub()V
    .locals 3

    .line 395
    new-instance v0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$10;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$10;-><init>(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)V

    .line 401
    new-instance v1, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$11;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$11;-><init>(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnCompleteListener(Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;)V

    .line 418
    new-instance v1, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$12;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$12;-><init>(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnGenericExceptionListener(Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;)V

    .line 423
    sget-object v1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Void;

    invoke-virtual {v0, v1, v2}, Lcom/synology/sylib/net/NetworkTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method private getAvailableActions(I)J
    .locals 2

    const-wide/16 v0, 0xc36

    return-wide v0
.end method

.method private getPlaybackState()I
    .locals 2

    .line 756
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 759
    invoke-virtual {v0}, Landroid/app/Activity;->getMediaController()Landroid/media/session/MediaController;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 761
    invoke-virtual {v0}, Landroid/media/session/PlaybackState;->getState()I

    move-result v0

    return v0

    :cond_0
    return v1
.end method

.method private getQueueItem(Lcom/synology/dsvideo/model/VideoItem;)Landroid/media/session/MediaSession$QueueItem;
    .locals 4

    .line 485
    new-instance v0, Landroid/media/MediaDescription$Builder;

    invoke-direct {v0}, Landroid/media/MediaDescription$Builder;-><init>()V

    .line 486
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItem;->getDate()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/MediaDescription$Builder;->setDescription(Ljava/lang/CharSequence;)Landroid/media/MediaDescription$Builder;

    move-result-object v1

    .line 487
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItem;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/media/MediaDescription$Builder;->setMediaId(Ljava/lang/String;)Landroid/media/MediaDescription$Builder;

    move-result-object v1

    .line 488
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItem;->getPosterUrl()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/media/MediaDescription$Builder;->setIconUri(Landroid/net/Uri;)Landroid/media/MediaDescription$Builder;

    move-result-object v1

    .line 489
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItem;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/media/MediaDescription$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/media/MediaDescription$Builder;

    move-result-object v1

    .line 490
    invoke-virtual {v1}, Landroid/media/MediaDescription$Builder;->build()Landroid/media/MediaDescription;

    .line 491
    new-instance v1, Landroid/media/session/MediaSession$QueueItem;

    invoke-virtual {v0}, Landroid/media/MediaDescription$Builder;->build()Landroid/media/MediaDescription;

    move-result-object v0

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItem;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-direct {v1, v0, v2, v3}, Landroid/media/session/MediaSession$QueueItem;-><init>(Landroid/media/MediaDescription;J)V

    return-object v1
.end method

.method private getRendererBuilder()Lcom/synology/dsvideo/player/VideoPlayer$RendererBuilder;
    .locals 4

    .line 569
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const-string v1, "ExoVideoPlayer"

    invoke-static {v0, v1}, Lcom/google/android/exoplayer/util/Util;->getUserAgent(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 570
    iget-object v1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mSelectedVideo:Lcom/synology/dsvideo/model/Video;

    iget-object v1, v1, Lcom/synology/dsvideo/model/Video;->studio:Ljava/lang/String;

    const-string v2, "hls_remux"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mSelectedVideo:Lcom/synology/dsvideo/model/Video;

    iget-object v1, v1, Lcom/synology/dsvideo/model/Video;->studio:Ljava/lang/String;

    const-string v2, "hls"

    .line 571
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 574
    :cond_0
    iget-object v1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mSelectedVideo:Lcom/synology/dsvideo/model/Video;

    iget-object v1, v1, Lcom/synology/dsvideo/model/Video;->videoUrl:Ljava/lang/String;

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 575
    invoke-virtual {v1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/google/android/exoplayer/util/Util;->inferContentType(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x3

    if-ne v2, v3, :cond_1

    .line 579
    new-instance v2, Lcom/synology/dsvideo/player/ExtractorRendererBuilder;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v3

    invoke-direct {v2, v3, v0, v1}, Lcom/synology/dsvideo/player/ExtractorRendererBuilder;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/net/Uri;)V

    return-object v2

    .line 582
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Unsupported type: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 572
    :cond_2
    :goto_0
    new-instance v1, Lcom/synology/dsvideo/player/HlsRendererBuilder;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    iget-object v3, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mSelectedVideo:Lcom/synology/dsvideo/model/Video;

    iget-object v3, v3, Lcom/synology/dsvideo/model/Video;->videoUrl:Ljava/lang/String;

    invoke-direct {v1, v2, v0, v3}, Lcom/synology/dsvideo/player/HlsRendererBuilder;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method

.method private getSubtitleOffSet()V
    .locals 3

    .line 352
    invoke-static {}, Lcom/synology/dsvideo/Utils;->supportSaveSubtitleOffset()Z

    move-result v0

    if-nez v0, :cond_0

    const-wide/16 v0, 0x0

    .line 353
    invoke-static {v0, v1}, Lcom/synology/dsvideo/SubtitleOffsetManager;->setOffset(J)V

    .line 354
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->downloadAndDisplaySub()V

    return-void

    .line 357
    :cond_0
    new-instance v0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$6;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$6;-><init>(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)V

    .line 364
    new-instance v1, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$7;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$7;-><init>(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnCompleteListener(Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;)V

    .line 370
    new-instance v1, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$8;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$8;-><init>(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnGenericExceptionListener(Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;)V

    .line 376
    sget-object v1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Void;

    invoke-virtual {v0, v1, v2}, Lcom/synology/sylib/net/NetworkTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method private hideSubtitle()V
    .locals 2

    .line 434
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 435
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mSubTitleTextView:Landroid/widget/TextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 436
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mSubTitleTextView:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method private onAudioTrackChanged()V
    .locals 3

    .line 441
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mSelectedVideo:Lcom/synology/dsvideo/model/Video;

    iget-object v0, v0, Lcom/synology/dsvideo/model/Video;->studio:Ljava/lang/String;

    const-string v1, "raw"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {v0}, Lcom/synology/dsvideo/PlayControlHelper;->selectedTrackNeedRemux()Z

    move-result v0

    if-nez v0, :cond_0

    .line 442
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayer:Lcom/synology/dsvideo/player/VideoPlayer;

    iget-object v1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {v1}, Lcom/synology/dsvideo/PlayControlHelper;->getSelectedAudioTrackNumForExoPlayer()I

    move-result v1

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Lcom/synology/dsvideo/player/VideoPlayer;->setSelectedTrack(II)V

    goto :goto_0

    .line 444
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    new-instance v1, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$13;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$13;-><init>(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)V

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/PlayControlHelper;->reOpenStream(Lcom/synology/dsvideo/PlayControlHelper$OpenStreamListener;)V

    :goto_0
    return-void
.end method

.method private playPause(Z)V
    .locals 1

    .line 535
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayer:Lcom/synology/dsvideo/player/VideoPlayer;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    .line 536
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->setPlaybackState(I)V

    return-void

    :cond_0
    if-eqz p1, :cond_1

    .line 540
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getPlaybackState()I

    move-result p1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1

    .line 541
    iget-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayer:Lcom/synology/dsvideo/player/VideoPlayer;

    invoke-virtual {p1}, Lcom/synology/dsvideo/player/VideoPlayer;->getPlayerControl()Lcom/google/android/exoplayer/util/PlayerControl;

    move-result-object p1

    invoke-virtual {p1}, Lcom/google/android/exoplayer/util/PlayerControl;->start()V

    .line 542
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->setPlaybackState(I)V

    goto :goto_0

    .line 544
    :cond_1
    iget-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayer:Lcom/synology/dsvideo/player/VideoPlayer;

    invoke-virtual {p1}, Lcom/synology/dsvideo/player/VideoPlayer;->getPlayerControl()Lcom/google/android/exoplayer/util/PlayerControl;

    move-result-object p1

    invoke-virtual {p1}, Lcom/google/android/exoplayer/util/PlayerControl;->pause()V

    const/4 p1, 0x2

    .line 545
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->setPlaybackState(I)V

    :goto_0
    return-void
.end method

.method private playVideo(Lcom/synology/dsvideo/model/Video;Landroid/os/Bundle;)V
    .locals 1

    const/4 v0, 0x0

    .line 815
    iput-boolean v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayRawFailed:Z

    .line 816
    iput-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mSelectedVideo:Lcom/synology/dsvideo/model/Video;

    .line 817
    iget-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mGlue:Lcom/synology/dsvideo/player/PlaybackControlHelper;

    invoke-virtual {p1}, Lcom/synology/dsvideo/player/PlaybackControlHelper;->updateControlsRow()V

    const/4 p1, 0x1

    .line 818
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->preparePlayer(Z)V

    const/4 p1, 0x2

    .line 819
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->setPlaybackState(I)V

    const-string p1, "auto_play"

    .line 820
    invoke-virtual {p2, p1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->playPause(Z)V

    .line 821
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->displaySub()V

    return-void
.end method

.method private preparePlayer(Z)V
    .locals 6

    .line 588
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {v0}, Lcom/synology/dsvideo/PlayControlHelper;->getPlayPositionMilliSecs()J

    move-result-wide v0

    .line 589
    iget-object v2, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mSelectedVideo:Lcom/synology/dsvideo/model/Video;

    iget-object v2, v2, Lcom/synology/dsvideo/model/Video;->studio:Ljava/lang/String;

    const-string v3, "raw"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 590
    iget-object v2, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {v2}, Lcom/synology/dsvideo/PlayControlHelper;->getSelectedAudioTrackNumForExoPlayer()I

    move-result v2

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 591
    :goto_0
    iget-object v3, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayer:Lcom/synology/dsvideo/player/VideoPlayer;

    if-nez v3, :cond_1

    .line 592
    new-instance v3, Lcom/synology/dsvideo/player/VideoPlayer;

    invoke-direct {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getRendererBuilder()Lcom/synology/dsvideo/player/VideoPlayer$RendererBuilder;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/synology/dsvideo/player/VideoPlayer;-><init>(Lcom/synology/dsvideo/player/VideoPlayer$RendererBuilder;)V

    iput-object v3, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayer:Lcom/synology/dsvideo/player/VideoPlayer;

    .line 593
    invoke-virtual {v3, p0}, Lcom/synology/dsvideo/player/VideoPlayer;->addListener(Lcom/synology/dsvideo/player/VideoPlayer$Listener;)V

    .line 594
    iget-object v3, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    if-eqz v3, :cond_2

    .line 595
    iget-object v3, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayer:Lcom/synology/dsvideo/player/VideoPlayer;

    new-instance v4, Landroid/view/Surface;

    iget-object v5, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    invoke-direct {v4, v5}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    invoke-virtual {v3, v4}, Lcom/synology/dsvideo/player/VideoPlayer;->setSurface(Landroid/view/Surface;)V

    goto :goto_1

    .line 598
    :cond_1
    invoke-virtual {v3}, Lcom/synology/dsvideo/player/VideoPlayer;->stop()V

    .line 599
    iget-object v3, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayer:Lcom/synology/dsvideo/player/VideoPlayer;

    invoke-direct {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getRendererBuilder()Lcom/synology/dsvideo/player/VideoPlayer$RendererBuilder;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/synology/dsvideo/player/VideoPlayer;->setRendererBuilder(Lcom/synology/dsvideo/player/VideoPlayer$RendererBuilder;)V

    .line 601
    :cond_2
    :goto_1
    iget-object v3, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayer:Lcom/synology/dsvideo/player/VideoPlayer;

    invoke-virtual {v3, v0, v1}, Lcom/synology/dsvideo/player/VideoPlayer;->seekTo(J)V

    .line 602
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayer:Lcom/synology/dsvideo/player/VideoPlayer;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/synology/dsvideo/player/VideoPlayer;->setSelectedTrack(II)V

    .line 603
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayer:Lcom/synology/dsvideo/player/VideoPlayer;

    invoke-virtual {v0}, Lcom/synology/dsvideo/player/VideoPlayer;->prepare()V

    .line 604
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayer:Lcom/synology/dsvideo/player/VideoPlayer;

    invoke-virtual {v0, p1}, Lcom/synology/dsvideo/player/VideoPlayer;->setPlayWhenReady(Z)V

    return-void
.end method

.method private releasePlayer()V
    .locals 1

    .line 608
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayer:Lcom/synology/dsvideo/player/VideoPlayer;

    if-eqz v0, :cond_0

    .line 609
    invoke-virtual {v0}, Lcom/synology/dsvideo/player/VideoPlayer;->release()V

    const/4 v0, 0x0

    .line 610
    iput-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayer:Lcom/synology/dsvideo/player/VideoPlayer;

    :cond_0
    return-void
.end method

.method private saveSubtitleOffset()V
    .locals 3

    .line 380
    invoke-static {}, Lcom/synology/dsvideo/Utils;->supportSaveSubtitleOffset()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 383
    :cond_0
    new-instance v0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$9;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$9;-><init>(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)V

    .line 391
    sget-object v1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Void;

    invoke-virtual {v0, v1, v2}, Lcom/synology/sylib/net/NetworkTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method private scaleTexture(II)V
    .locals 5

    .line 690
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const v1, 0x7f0a0176

    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/TextureView;

    .line 691
    invoke-virtual {v0}, Landroid/view/TextureView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 692
    invoke-virtual {v0}, Landroid/view/TextureView;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    .line 693
    invoke-virtual {v0}, Landroid/view/TextureView;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v3

    const/4 v4, -0x1

    if-eqz p1, :cond_2

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    mul-int v3, v3, p1

    mul-int v2, v2, p2

    if-le v3, v2, :cond_1

    .line 699
    iput v4, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 700
    div-int/2addr v2, p1

    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    goto :goto_1

    .line 702
    :cond_1
    div-int/2addr v3, p2

    iput v3, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 703
    iput v4, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    goto :goto_1

    .line 695
    :cond_2
    :goto_0
    iput v4, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 696
    iput v4, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 706
    :goto_1
    invoke-virtual {v0, v1}, Landroid/view/TextureView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private setPlaybackState(I)V
    .locals 5

    .line 770
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getCurrentPosition()J

    move-result-wide v0

    .line 773
    new-instance v2, Landroid/media/session/PlaybackState$Builder;

    invoke-direct {v2}, Landroid/media/session/PlaybackState$Builder;-><init>()V

    .line 774
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getAvailableActions(I)J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Landroid/media/session/PlaybackState$Builder;->setActions(J)Landroid/media/session/PlaybackState$Builder;

    move-result-object v2

    const/high16 v3, 0x3f800000    # 1.0f

    .line 775
    invoke-virtual {v2, p1, v0, v1, v3}, Landroid/media/session/PlaybackState$Builder;->setState(IJF)Landroid/media/session/PlaybackState$Builder;

    .line 776
    iget-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mSession:Landroid/media/session/MediaSession;

    invoke-virtual {v2}, Landroid/media/session/PlaybackState$Builder;->build()Landroid/media/session/PlaybackState;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/media/session/MediaSession;->setPlaybackState(Landroid/media/session/PlaybackState;)V

    return-void
.end method

.method private setPosition(J)V
    .locals 3

    .line 462
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayer:Lcom/synology/dsvideo/player/VideoPlayer;

    invoke-virtual {v0}, Lcom/synology/dsvideo/player/VideoPlayer;->getDuration()J

    move-result-wide v0

    cmp-long v2, p1, v0

    if-lez v2, :cond_0

    .line 463
    iget-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayer:Lcom/synology/dsvideo/player/VideoPlayer;

    invoke-virtual {p1}, Lcom/synology/dsvideo/player/VideoPlayer;->getDuration()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/synology/dsvideo/player/VideoPlayer;->seekTo(J)V

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gez v2, :cond_1

    .line 465
    iget-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayer:Lcom/synology/dsvideo/player/VideoPlayer;

    invoke-virtual {p1, v0, v1}, Lcom/synology/dsvideo/player/VideoPlayer;->seekTo(J)V

    goto :goto_0

    .line 467
    :cond_1
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayer:Lcom/synology/dsvideo/player/VideoPlayer;

    invoke-virtual {v0, p1, p2}, Lcom/synology/dsvideo/player/VideoPlayer;->seekTo(J)V

    :goto_0
    return-void
.end method

.method private showPlayNextViewIfNeed()V
    .locals 2

    .line 742
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayQueueHelper:Lcom/synology/dsvideo/PlayQueueHelper;

    invoke-virtual {v0}, Lcom/synology/dsvideo/PlayQueueHelper;->getVideos()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_0

    .line 743
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->finish()V

    return-void

    .line 746
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayQueueHelper:Lcom/synology/dsvideo/PlayQueueHelper;

    invoke-virtual {v0}, Lcom/synology/dsvideo/PlayQueueHelper;->getCurrentPlayIndex()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    .line 747
    iget-object v1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayQueueHelper:Lcom/synology/dsvideo/PlayQueueHelper;

    invoke-virtual {v1}, Lcom/synology/dsvideo/PlayQueueHelper;->getVideos()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_1

    .line 748
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->finish()V

    return-void

    .line 751
    :cond_1
    iget-object v1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayQueueHelper:Lcom/synology/dsvideo/PlayQueueHelper;

    invoke-virtual {v1, v0}, Lcom/synology/dsvideo/PlayQueueHelper;->getVideoItem(I)Lcom/synology/dsvideo/model/VideoItem;

    move-result-object v0

    .line 752
    iget-object v1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mNextVideoView:Lcom/synology/dsvideo/ui/widget/NextVideoView;

    invoke-virtual {v1, v0}, Lcom/synology/dsvideo/ui/widget/NextVideoView;->show(Lcom/synology/dsvideo/model/VideoItem;)V

    return-void
.end method

.method private showSubtitle(Ljava/lang/String;)V
    .locals 1

    .line 427
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 428
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mSubTitleTextView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 429
    iget-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mSubTitleTextView:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method private stopDisplaySub()V
    .locals 1

    .line 615
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mSubtitleDisplayer:Lcom/synology/dsvideo/player/SubtitleDisplayer;

    invoke-virtual {v0}, Lcom/synology/dsvideo/player/SubtitleDisplayer;->stopDisplaySub()V

    .line 616
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->hideSubtitle()V

    return-void
.end method

.method private updateMetadata(Lcom/synology/dsvideo/model/Video;)V
    .locals 4

    .line 780
    new-instance v0, Landroid/media/MediaMetadata$Builder;

    invoke-direct {v0}, Landroid/media/MediaMetadata$Builder;-><init>()V

    .line 782
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v2, p1, Lcom/synology/dsvideo/model/Video;->id:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.media.metadata.MEDIA_ID"

    invoke-virtual {v0, v2, v1}, Landroid/media/MediaMetadata$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/media/MediaMetadata$Builder;

    const-string v1, "android.media.metadata.DISPLAY_TITLE"

    .line 783
    iget-object v2, p1, Lcom/synology/dsvideo/model/Video;->title:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaMetadata$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/media/MediaMetadata$Builder;

    const-string v1, "android.media.metadata.DISPLAY_SUBTITLE"

    .line 784
    iget-object v2, p1, Lcom/synology/dsvideo/model/Video;->studio:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaMetadata$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/media/MediaMetadata$Builder;

    const-string v1, "android.media.metadata.DISPLAY_DESCRIPTION"

    .line 785
    iget-object v2, p1, Lcom/synology/dsvideo/model/Video;->description:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaMetadata$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/media/MediaMetadata$Builder;

    const-string v1, "android.media.metadata.DISPLAY_ICON_URI"

    .line 787
    iget-object v2, p1, Lcom/synology/dsvideo/model/Video;->cardImageUrl:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaMetadata$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/media/MediaMetadata$Builder;

    const-wide/16 v1, 0x1f4

    const-string v3, "android.media.metadata.DURATION"

    .line 791
    invoke-virtual {v0, v3, v1, v2}, Landroid/media/MediaMetadata$Builder;->putLong(Ljava/lang/String;J)Landroid/media/MediaMetadata$Builder;

    const-string v1, "android.media.metadata.TITLE"

    .line 794
    iget-object v2, p1, Lcom/synology/dsvideo/model/Video;->title:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaMetadata$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/media/MediaMetadata$Builder;

    const-string v1, "android.media.metadata.ARTIST"

    .line 795
    iget-object v2, p1, Lcom/synology/dsvideo/model/Video;->studio:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaMetadata$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/media/MediaMetadata$Builder;

    .line 797
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f070198

    .line 798
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    const v3, 0x7f070197

    .line 799
    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 801
    invoke-static {}, Lcom/synology/dsvideo/App;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v3

    .line 802
    invoke-virtual {v3}, Lcom/bumptech/glide/RequestManager;->asBitmap()Lcom/bumptech/glide/RequestBuilder;

    move-result-object v3

    iget-object p1, p1, Lcom/synology/dsvideo/model/Video;->cardImageUrl:Ljava/lang/String;

    .line 803
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v3, p1}, Lcom/bumptech/glide/RequestBuilder;->load(Landroid/net/Uri;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object p1

    new-instance v3, Lcom/bumptech/glide/request/RequestOptions;

    invoke-direct {v3}, Lcom/bumptech/glide/request/RequestOptions;-><init>()V

    .line 804
    invoke-virtual {v3}, Lcom/bumptech/glide/request/RequestOptions;->centerCrop()Lcom/bumptech/glide/request/RequestOptions;

    move-result-object v3

    invoke-virtual {p1, v3}, Lcom/bumptech/glide/RequestBuilder;->apply(Lcom/bumptech/glide/request/RequestOptions;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object p1

    new-instance v3, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$16;

    invoke-direct {v3, p0, v2, v1, v0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$16;-><init>(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;IILandroid/media/MediaMetadata$Builder;)V

    .line 805
    invoke-virtual {p1, v3}, Lcom/bumptech/glide/RequestBuilder;->into(Lcom/bumptech/glide/request/target/Target;)Lcom/bumptech/glide/request/target/Target;

    return-void
.end method

.method private updatePlaybackRow()V
    .locals 3

    .line 550
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mRowsAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->notifyArrayItemRangeChanged(II)V

    return-void
.end method

.method private updateSubStyle()V
    .locals 2

    .line 338
    new-instance v0, Lcom/synology/dsvideo/SubtitleStyleSetter;

    iget-object v1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mSubTitleTextView:Landroid/widget/TextView;

    invoke-direct {v0, v1}, Lcom/synology/dsvideo/SubtitleStyleSetter;-><init>(Landroid/widget/TextView;)V

    .line 339
    invoke-virtual {v0}, Lcom/synology/dsvideo/SubtitleStyleSetter;->updateStyle()V

    return-void
.end method


# virtual methods
.method public getBufferedPosition()J
    .locals 2

    .line 499
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayer:Lcom/synology/dsvideo/player/VideoPlayer;

    if-eqz v0, :cond_0

    .line 500
    invoke-virtual {v0}, Lcom/synology/dsvideo/player/VideoPlayer;->getBufferedPosition()J

    move-result-wide v0

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getCurrentPosition()J
    .locals 2

    .line 506
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayer:Lcom/synology/dsvideo/player/VideoPlayer;

    if-eqz v0, :cond_0

    .line 507
    invoke-virtual {v0}, Lcom/synology/dsvideo/player/VideoPlayer;->getCurrentPosition()J

    move-result-wide v0

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getDuration()J
    .locals 2

    .line 513
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayer:Lcom/synology/dsvideo/player/VideoPlayer;

    if-eqz v0, :cond_0

    .line 514
    invoke-virtual {v0}, Lcom/synology/dsvideo/player/VideoPlayer;->getDuration()J

    move-result-wide v0

    return-wide v0

    :cond_0
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method public getPlayer()Lcom/synology/dsvideo/player/VideoPlayer;
    .locals 1

    .line 495
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayer:Lcom/synology/dsvideo/player/VideoPlayer;

    return-object v0
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 322
    invoke-super {p0, p1, p2, p3}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->onActivityResult(IILandroid/content/Intent;)V

    .line 323
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {v0, p1, p2, p3}, Lcom/synology/dsvideo/PlayControlHelper;->onActivityResult(IILandroid/content/Intent;)V

    if-nez p3, :cond_0

    .line 325
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v4/app/FragmentActivity;->finish()V

    return-void

    :cond_0
    const-string p1, "position"

    const/4 p2, -0x1

    .line 329
    invoke-virtual {p3, p1, p2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 330
    iget-object p2, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {p2, p1}, Lcom/synology/dsvideo/PlayControlHelper;->isVideoWatchToEnd(I)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 331
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->showPlayNextViewIfNeed()V

    goto :goto_0

    .line 333
    :cond_1
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v4/app/FragmentActivity;->finish()V

    :goto_0
    return-void
.end method

.method public onAttach(Landroid/app/Activity;)V
    .locals 1

    .line 173
    invoke-super {p0, p1}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->onAttach(Landroid/app/Activity;)V

    .line 176
    invoke-virtual {p1}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    const-string v0, "amazon.hardware.fire_tv"

    invoke-virtual {p1, v0}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mIsFireTV:Z

    .line 177
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->createMediaSession()V

    .line 179
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v4/app/FragmentActivity;->getMediaController()Landroid/media/session/MediaController;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mMediaController:Landroid/media/session/MediaController;

    .line 180
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mMediaControllerCallback:Landroid/media/session/MediaController$Callback;

    invoke-virtual {p1, v0}, Landroid/media/session/MediaController;->registerCallback(Landroid/media/session/MediaController$Callback;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 185
    invoke-super {p0, p1}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->onCreate(Landroid/os/Bundle;)V

    .line 188
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    const v0, 0x7f0a0176

    invoke-virtual {p1, v0}, Landroid/support/v4/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/TextureView;

    .line 189
    invoke-virtual {p1, p0}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 191
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    const v0, 0x7f0a016a

    invoke-virtual {p1, v0}, Landroid/support/v4/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mSubTitleTextView:Landroid/widget/TextView;

    .line 192
    new-instance p1, Lcom/synology/dsvideo/ui/widget/NextVideoView;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const v1, 0x7f0a010c

    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-direct {p1, v0, p0}, Lcom/synology/dsvideo/ui/widget/NextVideoView;-><init>(Landroid/view/View;Landroid/support/v4/app/Fragment;)V

    iput-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mNextVideoView:Lcom/synology/dsvideo/ui/widget/NextVideoView;

    .line 193
    new-instance v0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$2;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$2;-><init>(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)V

    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/ui/widget/NextVideoView;->setAutoPlayListener(Lcom/synology/dsvideo/ui/widget/NextVideoView$AutoPlayListener;)V

    .line 198
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->hideSubtitle()V

    .line 199
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->updateSubStyle()V

    .line 201
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v4/app/FragmentActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "Video"

    .line 202
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/model/Video;

    iput-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mSelectedVideo:Lcom/synology/dsvideo/model/Video;

    const-string v0, "tvshow_id"

    .line 203
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "collection_id"

    .line 204
    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 205
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mQueue:Ljava/util/List;

    const/4 v1, 0x2

    .line 208
    invoke-virtual {p0, v1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->setBackgroundType(I)V

    .line 210
    invoke-static {}, Lcom/synology/dsvideo/player/SubtitleDisplayer;->getsInstance()Lcom/synology/dsvideo/player/SubtitleDisplayer;

    move-result-object v1

    iput-object v1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mSubtitleDisplayer:Lcom/synology/dsvideo/player/SubtitleDisplayer;

    .line 212
    invoke-static {}, Lcom/synology/dsvideo/PlayControlHelper;->getInstance()Lcom/synology/dsvideo/PlayControlHelper;

    move-result-object v1

    # [MOD] 进程死亡后 PlayControlHelper 为 null → 设标志位返回早退，让生命周期继续到 onActivityResult
    if-nez v1, :cond_mod_helper_ok
    const/4 v1, 0x1
    iput-boolean v1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mProcessDiedRecovery:Z
    return-void
    :cond_mod_helper_ok
    # 重新获取确保类型正确（避免合并点 VerifyError）
    invoke-static {}, Lcom/synology/dsvideo/PlayControlHelper;->getInstance()Lcom/synology/dsvideo/PlayControlHelper;
    move-result-object v1

    iput-object v1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    .line 213
    invoke-virtual {v1, p0}, Lcom/synology/dsvideo/PlayControlHelper;->setBindFragment(Landroid/support/v4/app/Fragment;)V

    .line 215
    new-instance v1, Lcom/synology/dsvideo/PlayQueueHelper;

    iget-object v2, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {v2}, Lcom/synology/dsvideo/PlayControlHelper;->getVideoItem()Lcom/synology/dsvideo/model/VideoItem;

    move-result-object v2

    invoke-direct {v1, v2, v0, p1}, Lcom/synology/dsvideo/PlayQueueHelper;-><init>(Lcom/synology/dsvideo/model/VideoItem;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayQueueHelper:Lcom/synology/dsvideo/PlayQueueHelper;

    .line 216
    new-instance p1, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$3;

    invoke-direct {p1, p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$3;-><init>(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)V

    invoke-virtual {v1, p1}, Lcom/synology/dsvideo/PlayQueueHelper;->loadPlayQueueVideos(Lcom/synology/dsvideo/PlayQueueHelper$VideoLoadListener;)V

    .line 231
    new-instance p1, Lcom/synology/dsvideo/player/PlaybackControlHelper;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mSelectedVideo:Lcom/synology/dsvideo/model/Video;

    iget-object v2, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayQueueHelper:Lcom/synology/dsvideo/PlayQueueHelper;

    invoke-direct {p1, v0, p0, v1, v2}, Lcom/synology/dsvideo/player/PlaybackControlHelper;-><init>(Landroid/content/Context;Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;Lcom/synology/dsvideo/model/Video;Lcom/synology/dsvideo/PlayQueueHelper;)V

    iput-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mGlue:Lcom/synology/dsvideo/player/PlaybackControlHelper;

    .line 232
    invoke-virtual {p1}, Lcom/synology/dsvideo/player/PlaybackControlHelper;->createControlsRowAndPresenter()Landroid/support/v17/leanback/widget/PlaybackControlsRowPresenter;

    move-result-object p1

    .line 233
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mGlue:Lcom/synology/dsvideo/player/PlaybackControlHelper;

    invoke-virtual {v0}, Lcom/synology/dsvideo/player/PlaybackControlHelper;->getControlsRow()Landroid/support/v17/leanback/widget/PlaybackControlsRow;

    move-result-object v0

    .line 234
    iget-object v1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mGlue:Lcom/synology/dsvideo/player/PlaybackControlHelper;

    new-instance v2, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$4;

    invoke-direct {v2, p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$4;-><init>(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)V

    invoke-virtual {v1, v2}, Lcom/synology/dsvideo/player/PlaybackControlHelper;->setNextVideoControl(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$NextVideoController;)V

    .line 245
    new-instance v1, Landroid/support/v17/leanback/widget/ClassPresenterSelector;

    invoke-direct {v1}, Landroid/support/v17/leanback/widget/ClassPresenterSelector;-><init>()V

    .line 246
    const-class v2, Landroid/support/v17/leanback/widget/PlaybackControlsRow;

    invoke-virtual {v1, v2, p1}, Landroid/support/v17/leanback/widget/ClassPresenterSelector;->addClassPresenter(Ljava/lang/Class;Landroid/support/v17/leanback/widget/Presenter;)Landroid/support/v17/leanback/widget/ClassPresenterSelector;

    .line 247
    const-class p1, Landroid/support/v17/leanback/widget/ListRow;

    new-instance v2, Landroid/support/v17/leanback/widget/ListRowPresenter;

    invoke-direct {v2}, Landroid/support/v17/leanback/widget/ListRowPresenter;-><init>()V

    invoke-virtual {v1, p1, v2}, Landroid/support/v17/leanback/widget/ClassPresenterSelector;->addClassPresenter(Ljava/lang/Class;Landroid/support/v17/leanback/widget/Presenter;)Landroid/support/v17/leanback/widget/ClassPresenterSelector;

    .line 248
    new-instance p1, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    invoke-direct {p1, v1}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;-><init>(Landroid/support/v17/leanback/widget/PresenterSelector;)V

    iput-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mRowsAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    .line 249
    invoke-virtual {p1, v0}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->add(Ljava/lang/Object;)V

    .line 250
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->addOtherRows()V

    .line 251
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->updatePlaybackRow()V

    .line 252
    iget-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mRowsAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->setAdapter(Landroid/support/v17/leanback/widget/ObjectAdapter;)V

    .line 255
    new-instance p1, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$5;

    invoke-direct {p1, p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$5;-><init>(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)V

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->setOnItemViewSelectedListener(Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;)V

    .line 264
    new-instance p1, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$ItemViewClickedListener;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$ItemViewClickedListener;-><init>(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$1;)V

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->setOnItemViewClickedListener(Landroid/support/v17/leanback/widget/OnItemViewClickedListener;)V

    .line 266
    iget-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mOpenStreamListener:Lcom/synology/dsvideo/PlayControlHelper$OpenStreamListener;

    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/PlayControlHelper;->resumePlayBackThenOpenStream(Lcom/synology/dsvideo/PlayControlHelper$OpenStreamListener;)V

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 304
    invoke-super {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->onDestroy()V

    # [MOD] null 检查防止进程死亡恢复时 NPE
    .line 305
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;
    if-eqz v0, :cond_mod_skip_cleanup

    invoke-virtual {v0}, Lcom/synology/dsvideo/PlayControlHelper;->closeStream()V

    .line 307
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mSession:Landroid/media/session/MediaSession;
    if-eqz v0, :cond_mod_skip_session
    invoke-virtual {v0}, Landroid/media/session/MediaSession;->release()V
    :cond_mod_skip_session

    .line 308
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->releasePlayer()V

    .line 309
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->stopDisplaySub()V

    .line 310
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mNextVideoView:Lcom/synology/dsvideo/ui/widget/NextVideoView;
    if-eqz v0, :cond_mod_skip_cleanup
    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/widget/NextVideoView;->hide()V

    :cond_mod_skip_cleanup
    return-void
.end method

.method public onDetach()V
    .locals 2

    .line 315
    invoke-super {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->onDetach()V

    .line 316
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mMediaController:Landroid/media/session/MediaController;

    if-eqz v0, :cond_0

    .line 317
    iget-object v1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mMediaControllerCallback:Landroid/media/session/MediaController$Callback;

    invoke-virtual {v0, v1}, Landroid/media/session/MediaController;->unregisterCallback(Landroid/media/session/MediaController$Callback;)V

    :cond_0
    return-void
.end method

.method public onError(Ljava/lang/Exception;)V
    .locals 3

    .line 655
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "An error occurred: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PlaybackOverlayFragment"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 656
    instance-of v0, p1, Lcom/google/android/exoplayer/ExoPlaybackException;

    const v1, 0x7f100102

    if-eqz v0, :cond_3

    .line 657
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Lacing only supported in SimpleBlocks"

    .line 658
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    .line 659
    iput-boolean v2, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayRawFailed:Z

    .line 660
    iget-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mOpenStreamListener:Lcom/synology/dsvideo/PlayControlHelper$OpenStreamListener;

    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/PlayControlHelper;->reOpenRemuxStream(Lcom/synology/dsvideo/PlayControlHelper$OpenStreamListener;)V

    return-void

    :cond_0
    const-string v0, "None of the available extractors"

    .line 662
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "Decoder init failed"

    .line 663
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const-string v0, "Unable to connect to"

    .line 667
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 668
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v0, 0x7f10007d

    .line 669
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$14;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$14;-><init>(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)V

    .line 670
    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 675
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 664
    :cond_2
    :goto_0
    iput-boolean v2, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayRawFailed:Z

    .line 665
    iget-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mOpenStreamListener:Lcom/synology/dsvideo/PlayControlHelper$OpenStreamListener;

    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/PlayControlHelper;->reOpenRemuxStream(Lcom/synology/dsvideo/PlayControlHelper$OpenStreamListener;)V

    return-void

    .line 679
    :cond_3
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v0, 0x7f10007f

    .line 680
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$15;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$15;-><init>(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)V

    .line 681
    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 686
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public onResume()V
    .locals 1

    # [MOD] 进程死亡恢复模式：try-catch 保护 super，跳过 PlayControlHelper 操作
    iget-boolean v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mProcessDiedRecovery:Z
    if-eqz v0, :cond_normal_resume

    :try_start_recovery
    invoke-super {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->onResume()V
    :try_end_recovery
    .catch Ljava/lang/Exception; {:try_start_recovery .. :try_end_recovery} :catch_recovery
    goto :goto_recovery_done
    :catch_recovery
    :goto_recovery_done
    return-void

    :cond_normal_resume
    .line 282
    invoke-super {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->onResume()V

    .line 283
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {v0, p0}, Lcom/synology/dsvideo/PlayControlHelper;->setBindFragment(Landroid/support/v4/app/Fragment;)V

    return-void
.end method

.method public onStart()V
    .locals 3

    .line 270
    invoke-super {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->onStart()V

    # [MOD] 恢复模式：跳过广播注册，避免回调访问 null 的 mPlayControlHelper
    iget-boolean v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mProcessDiedRecovery:Z
    if-nez v0, :cond_skip_start

    .line 271
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "action_update_subtitle_style"

    .line 272
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "action_update_subtitle_offset"

    .line 273
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "action_update_selected_subtitle"

    .line 274
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "action_update_selected_audio"

    .line 275
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 276
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-static {v1}, Landroid/support/v4/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v1

    iget-object v2, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 277
    invoke-virtual {v1, v2, v0}, Landroid/support/v4/content/LocalBroadcastManager;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    :cond_skip_start
    return-void
.end method

.method public onStateChanged(ZI)V
    .locals 1

    const/4 p1, 0x2

    const/4 v0, 0x0

    if-eq p2, p1, :cond_5

    const/4 p1, 0x3

    if-eq p2, p1, :cond_4

    const/4 p1, 0x4

    if-eq p2, p1, :cond_2

    const/4 p1, 0x5

    if-eq p2, p1, :cond_0

    goto :goto_0

    .line 627
    :cond_0
    iget-boolean p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mIsMetadataSet:Z

    if-eqz p1, :cond_1

    .line 628
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->showPlayNextViewIfNeed()V

    .line 630
    :cond_1
    iput-boolean v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mIsMetadataSet:Z

    goto :goto_0

    .line 641
    :cond_2
    iget-boolean p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mIsMetadataSet:Z

    if-nez p1, :cond_3

    .line 642
    iget-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mSelectedVideo:Lcom/synology/dsvideo/model/Video;

    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->updateMetadata(Lcom/synology/dsvideo/model/Video;)V

    const/4 p1, 0x1

    .line 643
    iput-boolean p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mIsMetadataSet:Z

    .line 645
    :cond_3
    iget-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mNextVideoView:Lcom/synology/dsvideo/ui/widget/NextVideoView;

    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/NextVideoView;->hide()V

    goto :goto_0

    .line 624
    :cond_4
    iget-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mNextVideoView:Lcom/synology/dsvideo/ui/widget/NextVideoView;

    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/NextVideoView;->hide()V

    goto :goto_0

    .line 636
    :cond_5
    iput-boolean v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mIsMetadataSet:Z

    .line 637
    iget-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mNextVideoView:Lcom/synology/dsvideo/ui/widget/NextVideoView;

    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/NextVideoView;->hide()V

    :goto_0
    return-void
.end method

.method public onStop()V
    .locals 3

    .line 292
    invoke-super {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->onStop()V

    # [MOD] 进程死亡恢复模式：跳过 PlayControlHelper 和 mGlue 操作
    iget-boolean v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mProcessDiedRecovery:Z
    if-nez v0, :cond_skip_stop

    .line 293
    iget-boolean v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mIsUsingExoPlayer:Z

    if-eqz v0, :cond_0

    .line 294
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getCurrentPosition()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/synology/dsvideo/PlayControlHelper;->setWatchStatus(J)V

    .line 296
    :cond_0
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Landroid/support/v4/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/support/v4/content/LocalBroadcastManager;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 297
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getPlaybackState()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    .line 298
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mGlue:Lcom/synology/dsvideo/player/PlaybackControlHelper;

    invoke-virtual {v0}, Lcom/synology/dsvideo/player/PlaybackControlHelper;->onPlayPauseClick()V

    :cond_1
    :cond_skip_stop
    return-void
.end method

.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    .line 717
    iput-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    .line 718
    iget-object p2, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayer:Lcom/synology/dsvideo/player/VideoPlayer;

    if-eqz p2, :cond_0

    .line 719
    new-instance p3, Landroid/view/Surface;

    invoke-direct {p3, p1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    invoke-virtual {p2, p3}, Lcom/synology/dsvideo/player/VideoPlayer;->setSurface(Landroid/view/Surface;)V

    :cond_0
    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .locals 0

    .line 730
    iget-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mPlayer:Lcom/synology/dsvideo/player/VideoPlayer;

    if-eqz p1, :cond_0

    .line 731
    invoke-virtual {p1}, Lcom/synology/dsvideo/player/VideoPlayer;->blockingClearSurface()V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .locals 0

    return-void
.end method

.method public onVideoSizeChanged(IIIF)V
    .locals 0

    return-void
.end method

.method protected showControlsWhenOnResume()Z
    .locals 1

    .line 287
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->mNextVideoView:Lcom/synology/dsvideo/ui/widget/NextVideoView;

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/widget/NextVideoView;->isShow()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/synology/dsvideo/GeneralConfig;->isForceOpenThirdPartyPlayer()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
