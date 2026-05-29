.class public Lcom/synology/dsvideo/player/PlaybackControlHelper;
.super Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;
.source "PlaybackControlHelper.java"


# static fields
.field private static final DEFAULT_UPDATE_PERIOD:I = 0x1f4

.field private static final SEEK_SPEEDS:[I

.field private static final UPDATE_PERIOD:I = 0x10


# instance fields
.field private mFastForwardAction:Landroid/support/v17/leanback/widget/PlaybackControlsRow$FastForwardAction;

.field private mFragment:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

.field private mHandler:Landroid/os/Handler;

.field private mIsForceThirdPartyPlayer:Z

.field private mIsLongClicking:Z

.field private mIsPlaying:Z

.field private mLongClickRunnable:Ljava/lang/Runnable;

.field mMediaArt:Landroid/graphics/drawable/Drawable;

.field private mNextVideoControl:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$NextVideoController;

.field private mPlayQueueHelper:Lcom/synology/dsvideo/PlayQueueHelper;

.field private mRewindAction:Landroid/support/v17/leanback/widget/PlaybackControlsRow$RewindAction;

.field private mSelectedAction:Landroid/support/v17/leanback/widget/Action;

.field private mSpeed:I

.field private mStartLongClick:Z

.field private mSubtitleSettingAction:Landroid/support/v17/leanback/widget/Action;

.field private mTransportControls:Landroid/media/session/MediaController$TransportControls;

.field private mUpdateProgressRunnable:Ljava/lang/Runnable;

.field private mVideo:Lcom/synology/dsvideo/model/Video;

.field private mVideoSettingAction:Landroid/support/v17/leanback/widget/Action;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [I

    const/4 v1, 0x0

    const/4 v2, 0x2

    aput v2, v0, v1

    .line 32
    sput-object v0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->SEEK_SPEEDS:[I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;Lcom/synology/dsvideo/model/Video;Lcom/synology/dsvideo/PlayQueueHelper;)V
    .locals 15

    move-object v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 60
    sget-object v3, Lcom/synology/dsvideo/player/PlaybackControlHelper;->SEEK_SPEEDS:[I

    invoke-direct {p0, v1, v2, v3}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;-><init>(Landroid/content/Context;Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;[I)V

    .line 45
    new-instance v3, Landroid/os/Handler;

    invoke-direct {v3}, Landroid/os/Handler;-><init>()V

    iput-object v3, v0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mHandler:Landroid/os/Handler;

    .line 52
    new-instance v3, Lcom/synology/dsvideo/player/PlaybackControlHelper$1;

    invoke-direct {v3, p0}, Lcom/synology/dsvideo/player/PlaybackControlHelper$1;-><init>(Lcom/synology/dsvideo/player/PlaybackControlHelper;)V

    iput-object v3, v0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mLongClickRunnable:Ljava/lang/Runnable;

    .line 61
    iput-object v2, v0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mFragment:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    move-object/from16 v3, p3

    .line 62
    iput-object v3, v0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mVideo:Lcom/synology/dsvideo/model/Video;

    move-object/from16 v3, p4

    .line 63
    iput-object v3, v0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mPlayQueueHelper:Lcom/synology/dsvideo/PlayQueueHelper;

    .line 64
    invoke-virtual/range {p2 .. p2}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    invoke-virtual {v2}, Landroid/support/v4/app/FragmentActivity;->getMediaController()Landroid/media/session/MediaController;

    move-result-object v2

    invoke-virtual {v2}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object v2

    iput-object v2, v0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mTransportControls:Landroid/media/session/MediaController$TransportControls;

    const/4 v2, 0x1

    .line 65
    iput-boolean v2, v0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mIsPlaying:Z

    .line 66
    iput v2, v0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mSpeed:I

    .line 67
    invoke-static {}, Lcom/synology/dsvideo/GeneralConfig;->isForceOpenThirdPartyPlayer()Z

    move-result v2

    iput-boolean v2, v0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mIsForceThirdPartyPlayer:Z

    .line 69
    new-instance v2, Landroid/support/v17/leanback/widget/Action;

    const-wide/16 v4, -0x1

    const v3, 0x7f10012e

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-string v7, ""

    const v3, 0x7f08008b

    .line 70
    invoke-virtual {v1, v3}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v8

    move-object v3, v2

    invoke-direct/range {v3 .. v8}, Landroid/support/v17/leanback/widget/Action;-><init>(JLjava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;)V

    iput-object v2, v0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mVideoSettingAction:Landroid/support/v17/leanback/widget/Action;

    .line 71
    new-instance v2, Landroid/support/v17/leanback/widget/Action;

    const-wide/16 v10, -0x1

    const v3, 0x7f10012d

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v12

    const-string v13, ""

    const v3, 0x7f080088

    .line 72
    invoke-virtual {v1, v3}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v14

    move-object v9, v2

    invoke-direct/range {v9 .. v14}, Landroid/support/v17/leanback/widget/Action;-><init>(JLjava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;)V

    iput-object v2, v0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mSubtitleSettingAction:Landroid/support/v17/leanback/widget/Action;

    return-void
.end method

.method static synthetic access$002(Lcom/synology/dsvideo/player/PlaybackControlHelper;Z)Z
    .locals 0

    .line 31
    iput-boolean p1, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mIsLongClicking:Z

    return p1
.end method

.method static synthetic access$100(Lcom/synology/dsvideo/player/PlaybackControlHelper;)Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mFragment:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    return-object p0
.end method

.method static synthetic access$200(Lcom/synology/dsvideo/player/PlaybackControlHelper;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Lcom/synology/dsvideo/player/PlaybackControlHelper;->stopProgressAnimation()V

    return-void
.end method

.method private cancelLongClick()V
    .locals 2

    .line 111
    iget-object v0, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mLongClickRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    .line 112
    iput-boolean v0, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mStartLongClick:Z

    .line 113
    iput-boolean v0, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mIsLongClicking:Z

    return-void
.end method

.method private getPrimaryActionsAdapter()Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;
    .locals 1

    .line 368
    invoke-virtual {p0}, Lcom/synology/dsvideo/player/PlaybackControlHelper;->getControlsRow()Landroid/support/v17/leanback/widget/PlaybackControlsRow;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/PlaybackControlsRow;->getPrimaryActionsAdapter()Landroid/support/v17/leanback/widget/ObjectAdapter;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;

    return-object v0
.end method

.method private getSecondaryActionsAdapter()Landroid/support/v17/leanback/widget/ArrayObjectAdapter;
    .locals 1

    .line 372
    invoke-virtual {p0}, Lcom/synology/dsvideo/player/PlaybackControlHelper;->getControlsRow()Landroid/support/v17/leanback/widget/PlaybackControlsRow;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/PlaybackControlsRow;->getSecondaryActionsAdapter()Landroid/support/v17/leanback/widget/ObjectAdapter;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    return-object v0
.end method

.method private notifyActionChanged(Landroid/support/v17/leanback/widget/PlaybackControlsRow$MultiAction;)V
    .locals 2

    .line 349
    invoke-direct {p0}, Lcom/synology/dsvideo/player/PlaybackControlHelper;->getPrimaryActionsAdapter()Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;->indexOf(Ljava/lang/Object;)I

    move-result v0

    const/4 v1, 0x1

    if-ltz v0, :cond_0

    .line 351
    invoke-direct {p0}, Lcom/synology/dsvideo/player/PlaybackControlHelper;->getPrimaryActionsAdapter()Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;

    move-result-object p1

    invoke-virtual {p1, v0, v1}, Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;->notifyArrayItemRangeChanged(II)V

    goto :goto_0

    .line 353
    :cond_0
    invoke-direct {p0}, Lcom/synology/dsvideo/player/PlaybackControlHelper;->getSecondaryActionsAdapter()Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->indexOf(Ljava/lang/Object;)I

    move-result p1

    if-ltz p1, :cond_1

    .line 355
    invoke-direct {p0}, Lcom/synology/dsvideo/player/PlaybackControlHelper;->getSecondaryActionsAdapter()Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    move-result-object v0

    invoke-virtual {v0, p1, v1}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->notifyArrayItemRangeChanged(II)V

    :cond_1
    :goto_0
    return-void
.end method

.method private startLongClickCountDown()V
    .locals 4

    .line 104
    iget-boolean v0, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mStartLongClick:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 105
    iput-boolean v0, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mStartLongClick:Z

    .line 106
    iget-object v0, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mLongClickRunnable:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method private stopProgressAnimation()V
    .locals 2

    .line 361
    iget-object v0, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mHandler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mUpdateProgressRunnable:Ljava/lang/Runnable;

    if-eqz v1, :cond_0

    .line 362
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    .line 363
    iput-object v0, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mUpdateProgressRunnable:Ljava/lang/Runnable;

    :cond_0
    return-void
.end method


# virtual methods
.method public createControlsRowAndPresenter()Landroid/support/v17/leanback/widget/PlaybackControlsRowPresenter;
    .locals 4

    .line 77
    invoke-super {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->createControlsRowAndPresenter()Landroid/support/v17/leanback/widget/PlaybackControlsRowPresenter;

    move-result-object v0

    .line 79
    new-instance v1, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    new-instance v2, Landroid/support/v17/leanback/widget/ControlButtonPresenterSelector;

    invoke-direct {v2}, Landroid/support/v17/leanback/widget/ControlButtonPresenterSelector;-><init>()V

    invoke-direct {v1, v2}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;-><init>(Landroid/support/v17/leanback/widget/PresenterSelector;)V

    .line 80
    invoke-virtual {p0}, Lcom/synology/dsvideo/player/PlaybackControlHelper;->getControlsRow()Landroid/support/v17/leanback/widget/PlaybackControlsRow;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/support/v17/leanback/widget/PlaybackControlsRow;->setSecondaryActionsAdapter(Landroid/support/v17/leanback/widget/ObjectAdapter;)V

    .line 82
    invoke-direct {p0}, Lcom/synology/dsvideo/player/PlaybackControlHelper;->getPrimaryActionsAdapter()Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;

    move-result-object v2

    const/16 v3, 0x80

    .line 83
    invoke-virtual {v2, v3}, Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;->lookup(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/support/v17/leanback/widget/PlaybackControlsRow$FastForwardAction;

    iput-object v2, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mFastForwardAction:Landroid/support/v17/leanback/widget/PlaybackControlsRow$FastForwardAction;

    .line 85
    invoke-direct {p0}, Lcom/synology/dsvideo/player/PlaybackControlHelper;->getPrimaryActionsAdapter()Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;

    move-result-object v2

    const/16 v3, 0x20

    .line 86
    invoke-virtual {v2, v3}, Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;->lookup(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/support/v17/leanback/widget/PlaybackControlsRow$RewindAction;

    iput-object v2, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mRewindAction:Landroid/support/v17/leanback/widget/PlaybackControlsRow$RewindAction;

    .line 88
    iget-object v2, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mSubtitleSettingAction:Landroid/support/v17/leanback/widget/Action;

    invoke-virtual {v1, v2}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->add(Ljava/lang/Object;)V

    .line 89
    iget-object v2, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mVideoSettingAction:Landroid/support/v17/leanback/widget/Action;

    invoke-virtual {v1, v2}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->add(Ljava/lang/Object;)V

    .line 91
    new-instance v1, Lcom/synology/dsvideo/player/PlaybackControlHelper$2;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/player/PlaybackControlHelper$2;-><init>(Lcom/synology/dsvideo/player/PlaybackControlHelper;)V

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/PlaybackControlsRowPresenter;->setOnActionClickedListener(Landroid/support/v17/leanback/widget/OnActionClickedListener;)V

    .line 97
    invoke-virtual {p0}, Lcom/synology/dsvideo/player/PlaybackControlHelper;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f060098

    invoke-static {v1, v2}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    .line 98
    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/PlaybackControlsRowPresenter;->setBackgroundColor(I)V

    return-object v0
.end method

.method public dispatchAction(Landroid/support/v17/leanback/widget/Action;)V
    .locals 2

    .line 326
    instance-of v0, p1, Landroid/support/v17/leanback/widget/PlaybackControlsRow$MultiAction;

    if-eqz v0, :cond_0

    .line 327
    move-object v0, p1

    check-cast v0, Landroid/support/v17/leanback/widget/PlaybackControlsRow$MultiAction;

    .line 328
    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/PlaybackControlsRow$MultiAction;->nextIndex()V

    .line 329
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/player/PlaybackControlHelper;->notifyActionChanged(Landroid/support/v17/leanback/widget/PlaybackControlsRow$MultiAction;)V

    .line 332
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mFastForwardAction:Landroid/support/v17/leanback/widget/PlaybackControlsRow$FastForwardAction;

    if-ne p1, v0, :cond_1

    .line 333
    iget-object p1, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mTransportControls:Landroid/media/session/MediaController$TransportControls;

    invoke-virtual {p1}, Landroid/media/session/MediaController$TransportControls;->fastForward()V

    goto :goto_0

    .line 334
    :cond_1
    iget-object v0, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mRewindAction:Landroid/support/v17/leanback/widget/PlaybackControlsRow$RewindAction;

    if-ne p1, v0, :cond_2

    .line 335
    iget-object p1, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mTransportControls:Landroid/media/session/MediaController$TransportControls;

    invoke-virtual {p1}, Landroid/media/session/MediaController$TransportControls;->rewind()V

    goto :goto_0

    .line 336
    :cond_2
    iget-object v0, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mVideoSettingAction:Landroid/support/v17/leanback/widget/Action;

    if-ne p1, v0, :cond_3

    .line 337
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/synology/dsvideo/player/PlaybackControlHelper;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lcom/synology/dsvideo/ui/AudioSubtitleChooseActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 338
    invoke-virtual {p0}, Lcom/synology/dsvideo/player/PlaybackControlHelper;->getFragment()Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 339
    :cond_3
    iget-object v0, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mSubtitleSettingAction:Landroid/support/v17/leanback/widget/Action;

    if-ne p1, v0, :cond_4

    .line 340
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/synology/dsvideo/player/PlaybackControlHelper;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lcom/synology/dsvideo/ui/SubtitleStyleSettingsActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 341
    invoke-virtual {p0}, Lcom/synology/dsvideo/player/PlaybackControlHelper;->getFragment()Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 343
    :cond_4
    invoke-super {p0, p1}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->onActionClicked(Landroid/support/v17/leanback/widget/Action;)V

    :goto_0
    return-void
.end method

.method public enableProgressUpdating(Z)V
    .locals 2

    .line 159
    iget-object v0, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mUpdateProgressRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    if-eqz p1, :cond_0

    .line 161
    iget-object p1, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mHandler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mUpdateProgressRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public getCurrentPosition()I
    .locals 2

    .line 241
    iget-object v0, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mFragment:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getCurrentPosition()J

    move-result-wide v0

    long-to-int v1, v0

    return v1
.end method

.method public getCurrentSpeedId()I
    .locals 1

    .line 236
    iget v0, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mSpeed:I

    return v0
.end method

.method public getMediaArt()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 222
    iget-object v0, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mMediaArt:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public getMediaDuration()I
    .locals 2

    .line 217
    iget-object v0, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mFragment:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getDuration()J

    move-result-wide v0

    long-to-int v1, v0

    return v1
.end method

.method public getMediaSubtitle()Ljava/lang/CharSequence;
    .locals 1

    .line 212
    iget-object v0, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mVideo:Lcom/synology/dsvideo/model/Video;

    iget-object v0, v0, Lcom/synology/dsvideo/model/Video;->description:Ljava/lang/String;

    return-object v0
.end method

.method public getMediaTitle()Ljava/lang/CharSequence;
    .locals 1

    .line 207
    iget-object v0, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mVideo:Lcom/synology/dsvideo/model/Video;

    iget-object v0, v0, Lcom/synology/dsvideo/model/Video;->title:Ljava/lang/String;

    return-object v0
.end method

.method public getSupportedActions()J
    .locals 2

    .line 228
    iget-object v0, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mPlayQueueHelper:Lcom/synology/dsvideo/PlayQueueHelper;

    invoke-virtual {v0}, Lcom/synology/dsvideo/PlayQueueHelper;->hasPreviousVideo()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mPlayQueueHelper:Lcom/synology/dsvideo/PlayQueueHelper;

    invoke-virtual {v0}, Lcom/synology/dsvideo/PlayQueueHelper;->hasNextVideo()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0xe0

    goto :goto_1

    :cond_1
    :goto_0
    const-wide/16 v0, 0x1f0

    :goto_1
    return-wide v0
.end method

.method public getUpdatePeriod()I
    .locals 1

    const/16 v0, 0x1f4

    return v0
.end method

.method protected hasNext()Z
    .locals 1

    .line 289
    iget-object v0, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mPlayQueueHelper:Lcom/synology/dsvideo/PlayQueueHelper;

    invoke-virtual {v0}, Lcom/synology/dsvideo/PlayQueueHelper;->hasNextVideo()Z

    move-result v0

    return v0
.end method

.method protected hasPrevious()Z
    .locals 1

    .line 293
    iget-object v0, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mPlayQueueHelper:Lcom/synology/dsvideo/PlayQueueHelper;

    invoke-virtual {v0}, Lcom/synology/dsvideo/PlayQueueHelper;->hasPreviousVideo()Z

    move-result v0

    return v0
.end method

.method public hasValidMedia()Z
    .locals 1

    .line 197
    iget-object v0, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mVideo:Lcom/synology/dsvideo/model/Video;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isMediaPlaying()Z
    .locals 1

    .line 202
    iget-boolean v0, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mIsPlaying:Z

    return v0
.end method

.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 118
    invoke-super {p0, p1, p2, p3}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    return v0

    .line 123
    :cond_0
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_2

    .line 124
    invoke-direct {p0}, Lcom/synology/dsvideo/player/PlaybackControlHelper;->startLongClickCountDown()V

    .line 125
    iget-boolean p1, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mIsLongClicking:Z

    if-eqz p1, :cond_3

    .line 126
    iget-object p1, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mSelectedAction:Landroid/support/v17/leanback/widget/Action;

    iget-object v1, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mFastForwardAction:Landroid/support/v17/leanback/widget/PlaybackControlsRow$FastForwardAction;

    if-ne p1, v1, :cond_1

    .line 127
    iget-object p1, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mTransportControls:Landroid/media/session/MediaController$TransportControls;

    invoke-virtual {p1}, Landroid/media/session/MediaController$TransportControls;->fastForward()V

    goto :goto_0

    .line 128
    :cond_1
    iget-object v1, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mRewindAction:Landroid/support/v17/leanback/widget/PlaybackControlsRow$RewindAction;

    if-ne p1, v1, :cond_3

    .line 129
    iget-object p1, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mTransportControls:Landroid/media/session/MediaController$TransportControls;

    invoke-virtual {p1}, Landroid/media/session/MediaController$TransportControls;->rewind()V

    goto :goto_0

    .line 132
    :cond_2
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-ne p1, v0, :cond_3

    .line 133
    invoke-direct {p0}, Lcom/synology/dsvideo/player/PlaybackControlHelper;->cancelLongClick()V

    :cond_3
    :goto_0
    packed-switch p2, :pswitch_data_0

    goto :goto_1

    .line 138
    :pswitch_0
    iget-object p1, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mNextVideoControl:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$NextVideoController;

    if-eqz p1, :cond_5

    invoke-interface {p1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$NextVideoController;->needHandlePlayNext()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 139
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_4

    .line 140
    iget-object p1, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mNextVideoControl:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$NextVideoController;

    invoke-interface {p1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$NextVideoController;->onPlayNextVideo()V

    :cond_4
    return v0

    .line 149
    :pswitch_1
    iget-boolean p1, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mIsForceThirdPartyPlayer:Z

    if-eqz p1, :cond_5

    return v0

    :cond_5
    :goto_1
    const/4 p1, 0x0

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x13
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onMetadataChanged()V
    .locals 4

    .line 298
    iget-object v0, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mFragment:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->getMediaController()Landroid/media/session/MediaController;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 300
    new-instance v1, Lcom/synology/dsvideo/model/Video$VideoBuilder;

    invoke-direct {v1}, Lcom/synology/dsvideo/model/Video$VideoBuilder;-><init>()V

    invoke-virtual {v0}, Landroid/media/MediaMetadata;->getDescription()Landroid/media/MediaDescription;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/synology/dsvideo/model/Video$VideoBuilder;->buildFromMediaDesc(Landroid/media/MediaDescription;)Lcom/synology/dsvideo/model/Video;

    move-result-object v1

    iput-object v1, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mVideo:Lcom/synology/dsvideo/model/Video;

    const-string v1, "android.media.metadata.DURATION"

    .line 301
    invoke-virtual {v0, v1}, Landroid/media/MediaMetadata;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    long-to-int v2, v1

    .line 302
    invoke-virtual {p0}, Lcom/synology/dsvideo/player/PlaybackControlHelper;->getControlsRow()Landroid/support/v17/leanback/widget/PlaybackControlsRow;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/support/v17/leanback/widget/PlaybackControlsRow;->setTotalTime(I)V

    .line 303
    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v2, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mFragment:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-virtual {v2}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "android.media.metadata.ART"

    .line 304
    invoke-virtual {v0, v3}, Landroid/media/MediaMetadata;->getBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    iput-object v1, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mMediaArt:Landroid/graphics/drawable/Drawable;

    .line 306
    :cond_0
    invoke-super {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->onMetadataChanged()V

    return-void
.end method

.method public onPlayPauseClick()V
    .locals 1

    .line 322
    invoke-virtual {p0}, Lcom/synology/dsvideo/player/PlaybackControlHelper;->getPlayPauseAction()Landroid/support/v17/leanback/widget/Action;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/player/PlaybackControlHelper;->onActionClicked(Landroid/support/v17/leanback/widget/Action;)V

    return-void
.end method

.method protected onRowChanged(Landroid/support/v17/leanback/widget/PlaybackControlsRow;)V
    .locals 0

    return-void
.end method

.method protected pausePlayback()V
    .locals 1

    const/4 v0, 0x0

    .line 264
    iput v0, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mSpeed:I

    .line 265
    iput-boolean v0, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mIsPlaying:Z

    .line 266
    iget-object v0, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mTransportControls:Landroid/media/session/MediaController$TransportControls;

    invoke-virtual {v0}, Landroid/media/session/MediaController$TransportControls;->pause()V

    return-void
.end method

.method public setNextVideoControl(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$NextVideoController;)V
    .locals 0

    .line 310
    iput-object p1, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mNextVideoControl:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$NextVideoController;

    return-void
.end method

.method public setSelectedAction(Landroid/support/v17/leanback/widget/Action;)V
    .locals 0

    .line 314
    iput-object p1, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mSelectedAction:Landroid/support/v17/leanback/widget/Action;

    return-void
.end method

.method public setVideo(Lcom/synology/dsvideo/model/Video;)V
    .locals 0

    .line 318
    iput-object p1, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mVideo:Lcom/synology/dsvideo/model/Video;

    return-void
.end method

.method protected skipToNext()V
    .locals 1

    const/4 v0, 0x1

    .line 271
    iput v0, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mSpeed:I

    .line 272
    iput-boolean v0, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mIsPlaying:Z

    .line 273
    iget-object v0, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mTransportControls:Landroid/media/session/MediaController$TransportControls;

    invoke-virtual {v0}, Landroid/media/session/MediaController$TransportControls;->skipToNext()V

    return-void
.end method

.method protected skipToPrevious()V
    .locals 1

    const/4 v0, 0x1

    .line 278
    iput v0, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mSpeed:I

    .line 279
    iput-boolean v0, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mIsPlaying:Z

    .line 280
    iget-object v0, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mTransportControls:Landroid/media/session/MediaController$TransportControls;

    invoke-virtual {v0}, Landroid/media/session/MediaController$TransportControls;->skipToPrevious()V

    return-void
.end method

.method protected startPlayback(I)V
    .locals 1

    const/16 v0, 0xa

    if-ne p1, v0, :cond_0

    .line 247
    iget-object p1, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mTransportControls:Landroid/media/session/MediaController$TransportControls;

    invoke-virtual {p1}, Landroid/media/session/MediaController$TransportControls;->fastForward()V

    return-void

    :cond_0
    const/16 v0, -0xa

    if-ne p1, v0, :cond_1

    .line 250
    iget-object p1, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mTransportControls:Landroid/media/session/MediaController$TransportControls;

    invoke-virtual {p1}, Landroid/media/session/MediaController$TransportControls;->rewind()V

    return-void

    .line 253
    :cond_1
    iget v0, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mSpeed:I

    if-ne v0, p1, :cond_2

    return-void

    .line 257
    :cond_2
    iput p1, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mSpeed:I

    const/4 p1, 0x1

    .line 258
    iput-boolean p1, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mIsPlaying:Z

    .line 259
    iget-object p1, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mTransportControls:Landroid/media/session/MediaController$TransportControls;

    invoke-virtual {p1}, Landroid/media/session/MediaController$TransportControls;->play()V

    return-void
.end method

.method public updateProgress()V
    .locals 4

    .line 172
    iget-object v0, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mUpdateProgressRunnable:Ljava/lang/Runnable;

    if-nez v0, :cond_0

    .line 173
    new-instance v0, Lcom/synology/dsvideo/player/PlaybackControlHelper$3;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/player/PlaybackControlHelper$3;-><init>(Lcom/synology/dsvideo/player/PlaybackControlHelper;)V

    iput-object v0, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mUpdateProgressRunnable:Ljava/lang/Runnable;

    .line 192
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper;->mUpdateProgressRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0}, Lcom/synology/dsvideo/player/PlaybackControlHelper;->getUpdatePeriod()I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
