.class public abstract Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;
.super Ljava/lang/Object;
.source "CustomPlaybackControlGlue.java"

# interfaces
.implements Landroid/support/v17/leanback/widget/OnActionClickedListener;
.implements Landroid/view/View$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$SkipNextAction;,
        Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$SkipPreviousAction;
    }
.end annotation


# static fields
.field public static final ACTION_CUSTOM_LEFT_FIRST:I = 0x1

.field public static final ACTION_CUSTOM_RIGHT_FIRST:I = 0x1000

.field public static final ACTION_FAST_FORWARD:I = 0x80

.field public static final ACTION_PLAY_PAUSE:I = 0x40

.field public static final ACTION_REWIND:I = 0x20

.field public static final ACTION_SKIP_TO_NEXT:I = 0x100

.field public static final ACTION_SKIP_TO_PREVIOUS:I = 0x10

.field private static final DEBUG:Z = false

.field private static final MSG_UPDATE_PLAYBACK_STATE:I = 0x64

.field private static final NUMBER_OF_SEEK_SPEEDS:I = 0x5

.field public static final PLAYBACK_SPEED_FAST_L0:I = 0xa

.field public static final PLAYBACK_SPEED_FAST_L1:I = 0xb

.field public static final PLAYBACK_SPEED_FAST_L2:I = 0xc

.field public static final PLAYBACK_SPEED_FAST_L3:I = 0xd

.field public static final PLAYBACK_SPEED_FAST_L4:I = 0xe

.field public static final PLAYBACK_SPEED_INVALID:I = -0x1

.field public static final PLAYBACK_SPEED_NORMAL:I = 0x1

.field public static final PLAYBACK_SPEED_PAUSED:I = 0x0

.field private static final TAG:Ljava/lang/String; = "PlaybackControlGlue"

.field private static final UPDATE_PLAYBACK_STATE_DELAY_MS:I = 0x7d0


# instance fields
.field private final mContext:Landroid/content/Context;

.field private mControlsRow:Landroid/support/v17/leanback/widget/PlaybackControlsRow;

.field private mExternalOnItemViewClickedListener:Landroid/support/v17/leanback/widget/OnItemViewClickedListener;

.field private mFadeWhenPlaying:Z

.field private mFastForwardAction:Landroid/support/v17/leanback/widget/PlaybackControlsRow$FastForwardAction;

.field private final mFastForwardSpeeds:[I

.field private final mFragment:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;

.field private final mHandler:Landroid/os/Handler;

.field private final mOnInputEventHandler:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$InputEventHandler;

.field private final mOnItemViewClickedListener:Landroid/support/v17/leanback/widget/OnItemViewClickedListener;

.field private mPlayPauseAction:Landroid/support/v17/leanback/widget/PlaybackControlsRow$PlayPauseAction;

.field private mPlaybackSpeed:I

.field private mPrimaryActionsAdapter:Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;

.field private mRewindAction:Landroid/support/v17/leanback/widget/PlaybackControlsRow$RewindAction;

.field private final mRewindSpeeds:[I

.field private mSkipNextAction:Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$SkipNextAction;

.field private mSkipPreviousAction:Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$SkipPreviousAction;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;[I)V
    .locals 0

    .line 244
    invoke-direct {p0, p1, p2, p3, p3}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;-><init>(Landroid/content/Context;Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;[I[I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;[I[I)V
    .locals 1

    .line 258
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 182
    iput v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mPlaybackSpeed:I

    .line 183
    iput-boolean v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mFadeWhenPlaying:Z

    .line 185
    new-instance v0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$1;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$1;-><init>(Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;)V

    iput-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mHandler:Landroid/os/Handler;

    .line 194
    new-instance v0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$2;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$2;-><init>(Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;)V

    iput-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mOnItemViewClickedListener:Landroid/support/v17/leanback/widget/OnItemViewClickedListener;

    .line 274
    new-instance v0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$3;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$3;-><init>(Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;)V

    iput-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mOnInputEventHandler:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$InputEventHandler;

    .line 259
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mContext:Landroid/content/Context;

    .line 260
    iput-object p2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mFragment:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;

    if-eqz p2, :cond_0

    .line 262
    invoke-direct {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->attachToFragment()V

    .line 264
    :cond_0
    array-length p1, p3

    if-eqz p1, :cond_2

    array-length p1, p3

    const/4 p2, 0x5

    if-gt p1, p2, :cond_2

    .line 267
    iput-object p3, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mFastForwardSpeeds:[I

    .line 268
    array-length p1, p4

    if-eqz p1, :cond_1

    array-length p1, p4

    if-gt p1, p2, :cond_1

    .line 271
    iput-object p4, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mRewindSpeeds:[I

    return-void

    .line 269
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "invalid rewindSpeeds array size"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 265
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "invalid fastForwardSpeeds array size"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public constructor <init>(Landroid/content/Context;[I)V
    .locals 1

    const/4 v0, 0x0

    .line 218
    invoke-direct {p0, p1, v0, p2, p2}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;-><init>(Landroid/content/Context;Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;[I[I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;[I[I)V
    .locals 1

    const/4 v0, 0x0

    .line 231
    invoke-direct {p0, p1, v0, p2, p3}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;-><init>(Landroid/content/Context;Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;[I[I)V

    return-void
.end method

.method static synthetic access$000(Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;)V
    .locals 0

    .line 79
    invoke-direct {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->updatePlaybackState()V

    return-void
.end method

.method static synthetic access$100(Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;Landroid/support/v17/leanback/widget/Action;Landroid/view/KeyEvent;)Z
    .locals 0

    .line 79
    invoke-direct {p0, p1, p2}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->dispatchAction(Landroid/support/v17/leanback/widget/Action;Landroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$200(Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;)Landroid/support/v17/leanback/widget/OnItemViewClickedListener;
    .locals 0

    .line 79
    iget-object p0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mExternalOnItemViewClickedListener:Landroid/support/v17/leanback/widget/OnItemViewClickedListener;

    return-object p0
.end method

.method static synthetic access$300(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 79
    invoke-static {p0, p1}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->getStyledDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method private attachToFragment()V
    .locals 2

    .line 287
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mFragment:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;

    iget-object v1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mOnInputEventHandler:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$InputEventHandler;

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->setInputEventHandler(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$InputEventHandler;)V

    return-void
.end method

.method private dispatchAction(Landroid/support/v17/leanback/widget/Action;Landroid/view/KeyEvent;)Z
    .locals 4

    .line 491
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mPlayPauseAction:Landroid/support/v17/leanback/widget/PlaybackControlsRow$PlayPauseAction;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne p1, v0, :cond_6

    const/16 p1, 0x55

    if-eqz p2, :cond_1

    .line 493
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    if-eq v0, p1, :cond_1

    .line 494
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/16 v3, 0x7e

    if-ne v0, v3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    if-eqz p2, :cond_3

    .line 496
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v3

    if-eq v3, p1, :cond_3

    .line 497
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    const/16 p2, 0x7f

    if-ne p1, p2, :cond_2

    goto :goto_2

    :cond_2
    const/4 p1, 0x0

    goto :goto_3

    :cond_3
    :goto_2
    const/4 p1, 0x1

    .line 498
    :goto_3
    iget p2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mPlaybackSpeed:I

    if-eq p2, v1, :cond_4

    if-eqz v0, :cond_5

    .line 500
    iput v1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mPlaybackSpeed:I

    .line 501
    invoke-virtual {p0, v1}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->startPlayback(I)V

    goto :goto_4

    :cond_4
    if-eqz p1, :cond_5

    .line 504
    iput v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mPlaybackSpeed:I

    .line 505
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->pausePlayback()V

    .line 507
    :cond_5
    :goto_4
    invoke-direct {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->updatePlaybackStatusAfterUserAction()V

    goto :goto_5

    .line 509
    :cond_6
    iget-object p2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mSkipNextAction:Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$SkipNextAction;

    if-ne p1, p2, :cond_7

    .line 510
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->skipToNext()V

    goto :goto_5

    .line 512
    :cond_7
    iget-object p2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mSkipPreviousAction:Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$SkipPreviousAction;

    if-ne p1, p2, :cond_8

    .line 513
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->skipToPrevious()V

    goto :goto_5

    .line 515
    :cond_8
    iget-object p2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mFastForwardAction:Landroid/support/v17/leanback/widget/PlaybackControlsRow$FastForwardAction;

    if-ne p1, p2, :cond_9

    const/16 p1, 0xa

    .line 516
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->startPlayback(I)V

    goto :goto_5

    .line 518
    :cond_9
    iget-object p2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mRewindAction:Landroid/support/v17/leanback/widget/PlaybackControlsRow$RewindAction;

    if-ne p1, p2, :cond_a

    const/16 p1, -0xa

    .line 519
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->startPlayback(I)V

    goto :goto_5

    :cond_a
    const/4 v1, 0x0

    :goto_5
    return v1
.end method

.method private getMaxForwardSpeedId()I
    .locals 1

    .line 526
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mFastForwardSpeeds:[I

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    add-int/lit8 v0, v0, 0xa

    return v0
.end method

.method private getMaxRewindSpeedId()I
    .locals 1

    .line 530
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mRewindSpeeds:[I

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    add-int/lit8 v0, v0, 0xa

    return v0
.end method

.method private static getSpeedString(I)Ljava/lang/String;
    .locals 1

    const/4 v0, -0x1

    if-eq p0, v0, :cond_2

    if-eqz p0, :cond_1

    const/4 v0, 0x1

    if-eq p0, v0, :cond_0

    packed-switch p0, :pswitch_data_0

    packed-switch p0, :pswitch_data_1

    const/4 p0, 0x0

    return-object p0

    :pswitch_0
    const-string p0, "PLAYBACK_SPEED_FAST_L4"

    return-object p0

    :pswitch_1
    const-string p0, "PLAYBACK_SPEED_FAST_L3"

    return-object p0

    :pswitch_2
    const-string p0, "PLAYBACK_SPEED_FAST_L2"

    return-object p0

    :pswitch_3
    const-string p0, "PLAYBACK_SPEED_FAST_L1"

    return-object p0

    :pswitch_4
    const-string p0, "PLAYBACK_SPEED_FAST_L0"

    return-object p0

    :pswitch_5
    const-string p0, "-PLAYBACK_SPEED_FAST_L0"

    return-object p0

    :pswitch_6
    const-string p0, "-PLAYBACK_SPEED_FAST_L1"

    return-object p0

    :pswitch_7
    const-string p0, "-PLAYBACK_SPEED_FAST_L2"

    return-object p0

    :pswitch_8
    const-string p0, "-PLAYBACK_SPEED_FAST_L3"

    return-object p0

    :pswitch_9
    const-string p0, "-PLAYBACK_SPEED_FAST_L4"

    return-object p0

    :cond_0
    const-string p0, "PLAYBACK_SPEED_NORMAL"

    return-object p0

    :cond_1
    const-string p0, "PLAYBACK_SPEED_PAUSED"

    return-object p0

    :cond_2
    const-string p0, "PLAYBACK_SPEED_INVALID"

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch -0xe
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0xa
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static getStyledDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    .locals 4

    .line 908
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 909
    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const v2, 0x7f040159

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 913
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    iget v0, v0, Landroid/util/TypedValue;->data:I

    sget-object v1, Landroid/support/v17/leanback/R$styleable;->lbPlaybackControlsActionIcons:[I

    invoke-virtual {p0, v0, v1}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    move-result-object p0

    .line 915
    invoke-virtual {p0, p1}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 916
    invoke-virtual {p0}, Landroid/content/res/TypedArray;->recycle()V

    return-object p1
.end method

.method private static notifyItemChanged(Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;Ljava/lang/Object;)V
    .locals 1

    .line 700
    invoke-virtual {p0, p1}, Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;->indexOf(Ljava/lang/Object;)I

    move-result p1

    if-ltz p1, :cond_0

    const/4 v0, 0x1

    .line 702
    invoke-virtual {p0, p1, v0}, Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;->notifyArrayItemRangeChanged(II)V

    :cond_0
    return-void
.end method

.method private updatePlaybackState()V
    .locals 1

    .line 568
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->hasValidMedia()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 569
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->getCurrentSpeedId()I

    move-result v0

    iput v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mPlaybackSpeed:I

    .line 570
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->updatePlaybackState(I)V

    :cond_0
    return-void
.end method

.method private updatePlaybackState(I)V
    .locals 12

    .line 575
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mControlsRow:Landroid/support/v17/leanback/widget/PlaybackControlsRow;

    if-nez v0, :cond_0

    return-void

    .line 579
    :cond_0
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->getSupportedActions()J

    move-result-wide v0

    const-wide/16 v2, 0x10

    and-long/2addr v2, v0

    const/16 v4, 0x10

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    cmp-long v8, v2, v5

    if-eqz v8, :cond_2

    .line 581
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mSkipPreviousAction:Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$SkipPreviousAction;

    if-nez v2, :cond_1

    .line 582
    new-instance v2, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$SkipPreviousAction;

    iget-object v3, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mContext:Landroid/content/Context;

    invoke-direct {v2, v3}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$SkipPreviousAction;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mSkipPreviousAction:Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$SkipPreviousAction;

    .line 584
    :cond_1
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mPrimaryActionsAdapter:Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;

    iget-object v3, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mSkipPreviousAction:Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$SkipPreviousAction;

    invoke-virtual {v2, v4, v3}, Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;->set(ILjava/lang/Object;)V

    goto :goto_0

    .line 586
    :cond_2
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mPrimaryActionsAdapter:Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;

    invoke-virtual {v2, v4}, Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;->clear(I)V

    .line 587
    iput-object v7, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mSkipPreviousAction:Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$SkipPreviousAction;

    :goto_0
    const-wide/16 v2, 0x20

    and-long/2addr v2, v0

    const/16 v4, 0x20

    const/4 v8, 0x0

    cmp-long v9, v2, v5

    if-eqz v9, :cond_5

    .line 590
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mRewindAction:Landroid/support/v17/leanback/widget/PlaybackControlsRow$RewindAction;

    if-nez v2, :cond_4

    .line 591
    new-instance v2, Landroid/support/v17/leanback/widget/PlaybackControlsRow$RewindAction;

    iget-object v3, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mContext:Landroid/content/Context;

    iget-object v9, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mRewindSpeeds:[I

    array-length v9, v9

    invoke-direct {v2, v3, v9}, Landroid/support/v17/leanback/widget/PlaybackControlsRow$RewindAction;-><init>(Landroid/content/Context;I)V

    iput-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mRewindAction:Landroid/support/v17/leanback/widget/PlaybackControlsRow$RewindAction;

    .line 595
    invoke-virtual {v2}, Landroid/support/v17/leanback/widget/PlaybackControlsRow$RewindAction;->getActionCount()I

    move-result v2

    new-array v3, v2, [Landroid/graphics/drawable/Drawable;

    const/4 v9, 0x0

    :goto_1
    if-ge v9, v2, :cond_3

    .line 597
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-virtual {v10}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    const v11, 0x7f0800b2

    invoke-virtual {v10, v11, v7}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    aput-object v10, v3, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 599
    :cond_3
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mRewindAction:Landroid/support/v17/leanback/widget/PlaybackControlsRow$RewindAction;

    invoke-virtual {v2, v3}, Landroid/support/v17/leanback/widget/PlaybackControlsRow$RewindAction;->setDrawables([Landroid/graphics/drawable/Drawable;)V

    .line 601
    :cond_4
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mPrimaryActionsAdapter:Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;

    iget-object v3, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mRewindAction:Landroid/support/v17/leanback/widget/PlaybackControlsRow$RewindAction;

    invoke-virtual {v2, v4, v3}, Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;->set(ILjava/lang/Object;)V

    goto :goto_2

    .line 603
    :cond_5
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mPrimaryActionsAdapter:Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;

    invoke-virtual {v2, v4}, Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;->clear(I)V

    .line 604
    iput-object v7, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mRewindAction:Landroid/support/v17/leanback/widget/PlaybackControlsRow$RewindAction;

    :goto_2
    const-wide/16 v2, 0x40

    and-long/2addr v2, v0

    const/16 v4, 0x40

    cmp-long v9, v2, v5

    if-eqz v9, :cond_7

    .line 607
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mPlayPauseAction:Landroid/support/v17/leanback/widget/PlaybackControlsRow$PlayPauseAction;

    if-nez v2, :cond_6

    .line 608
    new-instance v2, Landroid/support/v17/leanback/widget/PlaybackControlsRow$PlayPauseAction;

    iget-object v3, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mContext:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/support/v17/leanback/widget/PlaybackControlsRow$PlayPauseAction;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mPlayPauseAction:Landroid/support/v17/leanback/widget/PlaybackControlsRow$PlayPauseAction;

    .line 610
    :cond_6
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mPrimaryActionsAdapter:Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;

    iget-object v3, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mPlayPauseAction:Landroid/support/v17/leanback/widget/PlaybackControlsRow$PlayPauseAction;

    invoke-virtual {v2, v4, v3}, Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;->set(ILjava/lang/Object;)V

    goto :goto_3

    .line 612
    :cond_7
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mPrimaryActionsAdapter:Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;

    invoke-virtual {v2, v4}, Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;->clear(I)V

    .line 613
    iput-object v7, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mPlayPauseAction:Landroid/support/v17/leanback/widget/PlaybackControlsRow$PlayPauseAction;

    :goto_3
    const-wide/16 v2, 0x80

    and-long/2addr v2, v0

    const/16 v4, 0x80

    cmp-long v9, v2, v5

    if-eqz v9, :cond_a

    .line 616
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mFastForwardAction:Landroid/support/v17/leanback/widget/PlaybackControlsRow$FastForwardAction;

    if-nez v2, :cond_9

    .line 617
    new-instance v2, Landroid/support/v17/leanback/widget/PlaybackControlsRow$FastForwardAction;

    iget-object v3, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mContext:Landroid/content/Context;

    iget-object v9, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mFastForwardSpeeds:[I

    array-length v9, v9

    invoke-direct {v2, v3, v9}, Landroid/support/v17/leanback/widget/PlaybackControlsRow$FastForwardAction;-><init>(Landroid/content/Context;I)V

    iput-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mFastForwardAction:Landroid/support/v17/leanback/widget/PlaybackControlsRow$FastForwardAction;

    .line 621
    invoke-virtual {v2}, Landroid/support/v17/leanback/widget/PlaybackControlsRow$FastForwardAction;->getActionCount()I

    move-result v2

    new-array v3, v2, [Landroid/graphics/drawable/Drawable;

    const/4 v9, 0x0

    :goto_4
    if-ge v9, v2, :cond_8

    .line 623
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-virtual {v10}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    const v11, 0x7f0800b1

    invoke-virtual {v10, v11, v7}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    aput-object v10, v3, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_4

    .line 625
    :cond_8
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mFastForwardAction:Landroid/support/v17/leanback/widget/PlaybackControlsRow$FastForwardAction;

    invoke-virtual {v2, v3}, Landroid/support/v17/leanback/widget/PlaybackControlsRow$FastForwardAction;->setDrawables([Landroid/graphics/drawable/Drawable;)V

    .line 627
    :cond_9
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mPrimaryActionsAdapter:Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;

    iget-object v3, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mFastForwardAction:Landroid/support/v17/leanback/widget/PlaybackControlsRow$FastForwardAction;

    invoke-virtual {v2, v4, v3}, Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;->set(ILjava/lang/Object;)V

    goto :goto_5

    .line 629
    :cond_a
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mPrimaryActionsAdapter:Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;

    invoke-virtual {v2, v4}, Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;->clear(I)V

    .line 630
    iput-object v7, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mFastForwardAction:Landroid/support/v17/leanback/widget/PlaybackControlsRow$FastForwardAction;

    :goto_5
    const-wide/16 v2, 0x100

    and-long/2addr v0, v2

    const/16 v2, 0x100

    cmp-long v3, v0, v5

    if-eqz v3, :cond_c

    .line 633
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mSkipNextAction:Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$SkipNextAction;

    if-nez v0, :cond_b

    .line 634
    new-instance v0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$SkipNextAction;

    iget-object v1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$SkipNextAction;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mSkipNextAction:Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$SkipNextAction;

    .line 636
    :cond_b
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mPrimaryActionsAdapter:Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;

    iget-object v1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mSkipNextAction:Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$SkipNextAction;

    invoke-virtual {v0, v2, v1}, Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;->set(ILjava/lang/Object;)V

    goto :goto_6

    .line 638
    :cond_c
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mPrimaryActionsAdapter:Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;

    invoke-virtual {v0, v2}, Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;->clear(I)V

    .line 639
    iput-object v7, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mSkipNextAction:Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$SkipNextAction;

    .line 642
    :goto_6
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mFastForwardAction:Landroid/support/v17/leanback/widget/PlaybackControlsRow$FastForwardAction;

    if-eqz v0, :cond_f

    const/16 v0, 0xa

    if-lt p1, v0, :cond_d

    add-int/lit8 v0, p1, -0xa

    .line 646
    invoke-direct {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->getMaxForwardSpeedId()I

    move-result v1

    if-ge p1, v1, :cond_e

    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    :cond_d
    const/4 v0, 0x0

    .line 650
    :cond_e
    :goto_7
    iget-object v1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mFastForwardAction:Landroid/support/v17/leanback/widget/PlaybackControlsRow$FastForwardAction;

    invoke-virtual {v1}, Landroid/support/v17/leanback/widget/PlaybackControlsRow$FastForwardAction;->getIndex()I

    move-result v1

    if-eq v1, v0, :cond_f

    .line 651
    iget-object v1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mFastForwardAction:Landroid/support/v17/leanback/widget/PlaybackControlsRow$FastForwardAction;

    invoke-virtual {v1, v0}, Landroid/support/v17/leanback/widget/PlaybackControlsRow$FastForwardAction;->setIndex(I)V

    .line 652
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mPrimaryActionsAdapter:Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;

    iget-object v1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mFastForwardAction:Landroid/support/v17/leanback/widget/PlaybackControlsRow$FastForwardAction;

    invoke-static {v0, v1}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->notifyItemChanged(Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;Ljava/lang/Object;)V

    .line 655
    :cond_f
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mRewindAction:Landroid/support/v17/leanback/widget/PlaybackControlsRow$RewindAction;

    if-eqz v0, :cond_12

    const/16 v0, -0xa

    if-gt p1, v0, :cond_10

    neg-int v0, p1

    add-int/lit8 v1, v0, -0xa

    .line 659
    invoke-direct {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->getMaxRewindSpeedId()I

    move-result v2

    if-ge v0, v2, :cond_11

    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_10
    const/4 v1, 0x0

    .line 663
    :cond_11
    :goto_8
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mRewindAction:Landroid/support/v17/leanback/widget/PlaybackControlsRow$RewindAction;

    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/PlaybackControlsRow$RewindAction;->getIndex()I

    move-result v0

    if-eq v0, v1, :cond_12

    .line 664
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mRewindAction:Landroid/support/v17/leanback/widget/PlaybackControlsRow$RewindAction;

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/PlaybackControlsRow$RewindAction;->setIndex(I)V

    .line 665
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mPrimaryActionsAdapter:Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;

    iget-object v1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mRewindAction:Landroid/support/v17/leanback/widget/PlaybackControlsRow$RewindAction;

    invoke-static {v0, v1}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->notifyItemChanged(Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;Ljava/lang/Object;)V

    :cond_12
    const/4 v0, 0x1

    if-nez p1, :cond_13

    .line 670
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->updateProgress()V

    .line 671
    invoke-virtual {p0, v8}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->enableProgressUpdating(Z)V

    goto :goto_9

    .line 673
    :cond_13
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->enableProgressUpdating(Z)V

    .line 676
    :goto_9
    iget-boolean v1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mFadeWhenPlaying:Z

    if-eqz v1, :cond_15

    iget-object v1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mFragment:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;

    if-eqz v1, :cond_15

    if-ne p1, v0, :cond_14

    const/4 v8, 0x1

    .line 677
    :cond_14
    invoke-virtual {v1, v8}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->setFadingEnabled(Z)V

    .line 680
    :cond_15
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mPlayPauseAction:Landroid/support/v17/leanback/widget/PlaybackControlsRow$PlayPauseAction;

    if-eqz v0, :cond_17

    if-nez p1, :cond_16

    .line 682
    sget p1, Landroid/support/v17/leanback/widget/PlaybackControlsRow$PlayPauseAction;->PLAY:I

    goto :goto_a

    .line 683
    :cond_16
    sget p1, Landroid/support/v17/leanback/widget/PlaybackControlsRow$PlayPauseAction;->PAUSE:I

    .line 684
    :goto_a
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mPlayPauseAction:Landroid/support/v17/leanback/widget/PlaybackControlsRow$PlayPauseAction;

    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/PlaybackControlsRow$PlayPauseAction;->getIndex()I

    move-result v0

    if-eq v0, p1, :cond_17

    .line 685
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mPlayPauseAction:Landroid/support/v17/leanback/widget/PlaybackControlsRow$PlayPauseAction;

    invoke-virtual {v0, p1}, Landroid/support/v17/leanback/widget/PlaybackControlsRow$PlayPauseAction;->setIndex(I)V

    .line 686
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mPrimaryActionsAdapter:Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;

    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mPlayPauseAction:Landroid/support/v17/leanback/widget/PlaybackControlsRow$PlayPauseAction;

    invoke-static {p1, v0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->notifyItemChanged(Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;Ljava/lang/Object;)V

    .line 689
    :cond_17
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mSkipPreviousAction:Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$SkipPreviousAction;

    if-eqz p1, :cond_18

    .line 690
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->hasPrevious()Z

    move-result v0

    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$SkipPreviousAction;->setEnable(Z)V

    .line 691
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mPrimaryActionsAdapter:Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;

    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mSkipPreviousAction:Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$SkipPreviousAction;

    invoke-static {p1, v0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->notifyItemChanged(Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;Ljava/lang/Object;)V

    .line 693
    :cond_18
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mSkipNextAction:Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$SkipNextAction;

    if-eqz p1, :cond_19

    .line 694
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->hasNext()Z

    move-result v0

    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$SkipNextAction;->setEnable(Z)V

    .line 695
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mPrimaryActionsAdapter:Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;

    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mSkipNextAction:Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$SkipNextAction;

    invoke-static {p1, v0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->notifyItemChanged(Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;Ljava/lang/Object;)V

    :cond_19
    return-void
.end method

.method private updatePlaybackStatusAfterUserAction()V
    .locals 4

    .line 540
    iget v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mPlaybackSpeed:I

    invoke-direct {p0, v0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->updatePlaybackState(I)V

    .line 542
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mHandler:Landroid/os/Handler;

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 543
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mHandler:Landroid/os/Handler;

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void
.end method

.method private updateRowMetadata()V
    .locals 2

    .line 548
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mControlsRow:Landroid/support/v17/leanback/widget/PlaybackControlsRow;

    if-nez v0, :cond_0

    return-void

    .line 554
    :cond_0
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->hasValidMedia()Z

    move-result v0

    if-nez v0, :cond_1

    .line 555
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mControlsRow:Landroid/support/v17/leanback/widget/PlaybackControlsRow;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/PlaybackControlsRow;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 556
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mControlsRow:Landroid/support/v17/leanback/widget/PlaybackControlsRow;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/PlaybackControlsRow;->setTotalTime(I)V

    .line 557
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mControlsRow:Landroid/support/v17/leanback/widget/PlaybackControlsRow;

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/PlaybackControlsRow;->setCurrentTime(I)V

    goto :goto_0

    .line 559
    :cond_1
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mControlsRow:Landroid/support/v17/leanback/widget/PlaybackControlsRow;

    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->getMediaArt()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/PlaybackControlsRow;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 560
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mControlsRow:Landroid/support/v17/leanback/widget/PlaybackControlsRow;

    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->getMediaDuration()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/PlaybackControlsRow;->setTotalTime(I)V

    .line 561
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mControlsRow:Landroid/support/v17/leanback/widget/PlaybackControlsRow;

    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->getCurrentPosition()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/PlaybackControlsRow;->setCurrentTime(I)V

    .line 564
    :goto_0
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mControlsRow:Landroid/support/v17/leanback/widget/PlaybackControlsRow;

    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->onRowChanged(Landroid/support/v17/leanback/widget/PlaybackControlsRow;)V

    return-void
.end method


# virtual methods
.method public createControlsRowAndPresenter()Landroid/support/v17/leanback/widget/PlaybackControlsRowPresenter;
    .locals 2

    .line 296
    new-instance v0, Landroid/support/v17/leanback/widget/PlaybackControlsRow;

    invoke-direct {v0, p0}, Landroid/support/v17/leanback/widget/PlaybackControlsRow;-><init>(Ljava/lang/Object;)V

    .line 297
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->setControlsRow(Landroid/support/v17/leanback/widget/PlaybackControlsRow;)V

    .line 299
    new-instance v0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$4;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$4;-><init>(Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;)V

    .line 314
    new-instance v1, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$5;

    invoke-direct {v1, p0, v0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$5;-><init>(Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;Landroid/support/v17/leanback/widget/Presenter;)V

    return-object v1
.end method

.method protected createPrimaryActionsAdapter(Landroid/support/v17/leanback/widget/PresenterSelector;)Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;
    .locals 1

    .line 823
    new-instance v0, Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;

    invoke-direct {v0, p1}, Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;-><init>(Landroid/support/v17/leanback/widget/PresenterSelector;)V

    return-object v0
.end method

.method public enableProgressUpdating(Z)V
    .locals 0

    return-void
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    .line 339
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method public getControlsRow()Landroid/support/v17/leanback/widget/PlaybackControlsRow;
    .locals 1

    .line 411
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mControlsRow:Landroid/support/v17/leanback/widget/PlaybackControlsRow;

    return-object v0
.end method

.method public abstract getCurrentPosition()I
.end method

.method public abstract getCurrentSpeedId()I
.end method

.method public getFastForwardSpeeds()[I
    .locals 1

    .line 346
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mFastForwardSpeeds:[I

    return-object v0
.end method

.method public getFragment()Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;
    .locals 1

    .line 332
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mFragment:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;

    return-object v0
.end method

.method public abstract getMediaArt()Landroid/graphics/drawable/Drawable;
.end method

.method public abstract getMediaDuration()I
.end method

.method public abstract getMediaSubtitle()Ljava/lang/CharSequence;
.end method

.method public abstract getMediaTitle()Ljava/lang/CharSequence;
.end method

.method public getOnItemViewClickedListener()Landroid/support/v17/leanback/widget/OnItemViewClickedListener;
    .locals 1

    .line 391
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mExternalOnItemViewClickedListener:Landroid/support/v17/leanback/widget/OnItemViewClickedListener;

    return-object v0
.end method

.method protected getPlayPauseAction()Landroid/support/v17/leanback/widget/Action;
    .locals 1

    .line 860
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mPlayPauseAction:Landroid/support/v17/leanback/widget/PlaybackControlsRow$PlayPauseAction;

    return-object v0
.end method

.method public getRewindSpeeds()[I
    .locals 1

    .line 353
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mRewindSpeeds:[I

    return-object v0
.end method

.method public abstract getSupportedActions()J
.end method

.method public getUpdatePeriod()I
    .locals 1

    const/16 v0, 0x1f4

    return v0
.end method

.method protected abstract hasNext()Z
.end method

.method protected abstract hasPrevious()Z
.end method

.method public abstract hasValidMedia()Z
.end method

.method public isFadingEnabled()Z
    .locals 1

    .line 370
    iget-boolean v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mFadeWhenPlaying:Z

    return v0
.end method

.method public abstract isMediaPlaying()Z
.end method

.method public onActionClicked(Landroid/support/v17/leanback/widget/Action;)V
    .locals 1

    const/4 v0, 0x0

    .line 444
    invoke-direct {p0, p1, v0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->dispatchAction(Landroid/support/v17/leanback/widget/Action;Landroid/view/KeyEvent;)Z

    return-void
.end method

.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 4

    const/16 p1, 0x6f

    const/4 v0, 0x4

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq p2, v0, :cond_3

    if-eq p2, p1, :cond_3

    packed-switch p2, :pswitch_data_0

    .line 470
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mControlsRow:Landroid/support/v17/leanback/widget/PlaybackControlsRow;

    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mPrimaryActionsAdapter:Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;

    invoke-virtual {p1, v0, p2}, Landroid/support/v17/leanback/widget/PlaybackControlsRow;->getActionForKeyCode(Landroid/support/v17/leanback/widget/ObjectAdapter;I)Landroid/support/v17/leanback/widget/Action;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 472
    iget-object p2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mPrimaryActionsAdapter:Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;

    const/16 v0, 0x40

    invoke-virtual {p2, v0}, Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;->lookup(I)Ljava/lang/Object;

    move-result-object p2

    if-eq p1, p2, :cond_0

    iget-object p2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mPrimaryActionsAdapter:Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;

    const/16 v0, 0x20

    .line 473
    invoke-virtual {p2, v0}, Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;->lookup(I)Ljava/lang/Object;

    move-result-object p2

    if-eq p1, p2, :cond_0

    iget-object p2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mPrimaryActionsAdapter:Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;

    const/16 v0, 0x80

    .line 474
    invoke-virtual {p2, v0}, Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;->lookup(I)Ljava/lang/Object;

    move-result-object p2

    if-eq p1, p2, :cond_0

    iget-object p2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mPrimaryActionsAdapter:Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;

    const/16 v0, 0x10

    .line 475
    invoke-virtual {p2, v0}, Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;->lookup(I)Ljava/lang/Object;

    move-result-object p2

    if-eq p1, p2, :cond_0

    iget-object p2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mPrimaryActionsAdapter:Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;

    const/16 v0, 0x100

    .line 476
    invoke-virtual {p2, v0}, Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;->lookup(I)Ljava/lang/Object;

    move-result-object p2

    if-ne p1, p2, :cond_2

    .line 477
    :cond_0
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    if-nez p2, :cond_1

    .line 478
    invoke-direct {p0, p1, p3}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->dispatchAction(Landroid/support/v17/leanback/widget/Action;Landroid/view/KeyEvent;)Z

    :cond_1
    return v2

    :cond_2
    return v1

    .line 460
    :cond_3
    :pswitch_0
    iget p3, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mPlaybackSpeed:I

    const/16 v3, 0xa

    if-ge p3, v3, :cond_5

    const/16 v3, -0xa

    if-gt p3, v3, :cond_4

    goto :goto_0

    :cond_4
    const/4 p3, 0x0

    goto :goto_1

    :cond_5
    :goto_0
    const/4 p3, 0x1

    :goto_1
    if-eqz p3, :cond_7

    .line 463
    iput v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mPlaybackSpeed:I

    .line 464
    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->startPlayback(I)V

    .line 465
    invoke-direct {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->updatePlaybackStatusAfterUserAction()V

    if-eq p2, v0, :cond_6

    if-ne p2, p1, :cond_7

    :cond_6
    const/4 v1, 0x1

    :cond_7
    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x13
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method protected onMetadataChanged()V
    .locals 0

    .line 856
    invoke-direct {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->updateRowMetadata()V

    return-void
.end method

.method protected abstract onRowChanged(Landroid/support/v17/leanback/widget/PlaybackControlsRow;)V
.end method

.method protected onStateChanged()V
    .locals 4

    .line 833
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->hasValidMedia()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 836
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mHandler:Landroid/os/Handler;

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 837
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 838
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->getCurrentSpeedId()I

    move-result v0

    iget v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mPlaybackSpeed:I

    if-eq v0, v2, :cond_1

    .line 840
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mHandler:Landroid/os/Handler;

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_0

    .line 844
    :cond_1
    invoke-direct {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->updatePlaybackState()V

    goto :goto_0

    .line 847
    :cond_2
    invoke-direct {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->updatePlaybackState()V

    :goto_0
    return-void
.end method

.method protected abstract pausePlayback()V
.end method

.method public setControlsRow(Landroid/support/v17/leanback/widget/PlaybackControlsRow;)V
    .locals 1

    .line 400
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mControlsRow:Landroid/support/v17/leanback/widget/PlaybackControlsRow;

    .line 401
    new-instance p1, Landroid/support/v17/leanback/widget/ControlButtonPresenterSelector;

    invoke-direct {p1}, Landroid/support/v17/leanback/widget/ControlButtonPresenterSelector;-><init>()V

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->createPrimaryActionsAdapter(Landroid/support/v17/leanback/widget/PresenterSelector;)Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mPrimaryActionsAdapter:Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;

    .line 403
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mControlsRow:Landroid/support/v17/leanback/widget/PlaybackControlsRow;

    invoke-virtual {v0, p1}, Landroid/support/v17/leanback/widget/PlaybackControlsRow;->setPrimaryActionsAdapter(Landroid/support/v17/leanback/widget/ObjectAdapter;)V

    .line 404
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->updateControlsRow()V

    return-void
.end method

.method public setFadingEnabled(Z)V
    .locals 1

    .line 360
    iput-boolean p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mFadeWhenPlaying:Z

    if-nez p1, :cond_0

    .line 361
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mFragment:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    .line 362
    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->setFadingEnabled(Z)V

    :cond_0
    return-void
.end method

.method public setOnItemViewClickedListener(Landroid/support/v17/leanback/widget/OnItemViewClickedListener;)V
    .locals 1

    .line 381
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mExternalOnItemViewClickedListener:Landroid/support/v17/leanback/widget/OnItemViewClickedListener;

    .line 382
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mFragment:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;

    if-eqz p1, :cond_0

    .line 383
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mOnItemViewClickedListener:Landroid/support/v17/leanback/widget/OnItemViewClickedListener;

    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->setOnItemViewClickedListener(Landroid/support/v17/leanback/widget/OnItemViewClickedListener;)V

    :cond_0
    return-void
.end method

.method protected abstract skipToNext()V
.end method

.method protected abstract skipToPrevious()V
.end method

.method protected abstract startPlayback(I)V
.end method

.method public updateControlsRow()V
    .locals 2

    .line 534
    invoke-direct {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->updateRowMetadata()V

    .line 535
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mHandler:Landroid/os/Handler;

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 536
    invoke-direct {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->updatePlaybackState()V

    return-void
.end method

.method public updateProgress()V
    .locals 2

    .line 434
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->getCurrentPosition()I

    move-result v0

    .line 436
    iget-object v1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->mControlsRow:Landroid/support/v17/leanback/widget/PlaybackControlsRow;

    invoke-virtual {v1, v0}, Landroid/support/v17/leanback/widget/PlaybackControlsRow;->setCurrentTime(I)V

    return-void
.end method
