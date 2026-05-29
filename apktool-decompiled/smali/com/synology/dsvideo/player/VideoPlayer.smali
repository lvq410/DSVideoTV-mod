.class public Lcom/synology/dsvideo/player/VideoPlayer;
.super Ljava/lang/Object;
.source "VideoPlayer.java"

# interfaces
.implements Lcom/google/android/exoplayer/ExoPlayer$Listener;
.implements Lcom/google/android/exoplayer/chunk/ChunkSampleSource$EventListener;
.implements Lcom/google/android/exoplayer/hls/HlsSampleSource$EventListener;
.implements Lcom/google/android/exoplayer/upstream/BandwidthMeter$EventListener;
.implements Lcom/google/android/exoplayer/MediaCodecVideoTrackRenderer$EventListener;
.implements Lcom/google/android/exoplayer/MediaCodecAudioTrackRenderer$EventListener;
.implements Lcom/google/android/exoplayer/drm/StreamingDrmSessionManager$EventListener;
.implements Lcom/google/android/exoplayer/dash/DashChunkSource$EventListener;
.implements Lcom/google/android/exoplayer/text/TextRenderer;
.implements Lcom/google/android/exoplayer/metadata/MetadataTrackRenderer$MetadataRenderer;
.implements Lcom/google/android/exoplayer/util/DebugTextViewHelper$Provider;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/player/VideoPlayer$RendererBuilder;,
        Lcom/synology/dsvideo/player/VideoPlayer$InternalErrorListener;,
        Lcom/synology/dsvideo/player/VideoPlayer$InfoListener;,
        Lcom/synology/dsvideo/player/VideoPlayer$CaptionListener;,
        Lcom/synology/dsvideo/player/VideoPlayer$Id3MetadataListener;,
        Lcom/synology/dsvideo/player/VideoPlayer$Listener;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/exoplayer/ExoPlayer$Listener;",
        "Lcom/google/android/exoplayer/chunk/ChunkSampleSource$EventListener;",
        "Lcom/google/android/exoplayer/hls/HlsSampleSource$EventListener;",
        "Lcom/google/android/exoplayer/upstream/BandwidthMeter$EventListener;",
        "Lcom/google/android/exoplayer/MediaCodecVideoTrackRenderer$EventListener;",
        "Lcom/google/android/exoplayer/MediaCodecAudioTrackRenderer$EventListener;",
        "Lcom/google/android/exoplayer/drm/StreamingDrmSessionManager$EventListener;",
        "Lcom/google/android/exoplayer/dash/DashChunkSource$EventListener;",
        "Lcom/google/android/exoplayer/text/TextRenderer;",
        "Lcom/google/android/exoplayer/metadata/MetadataTrackRenderer$MetadataRenderer<",
        "Ljava/util/List<",
        "Lcom/google/android/exoplayer/metadata/id3/Id3Frame;",
        ">;>;",
        "Lcom/google/android/exoplayer/util/DebugTextViewHelper$Provider;"
    }
.end annotation


# static fields
.field private static final RENDERER_BUILDING_STATE_BUILDING:I = 0x2

.field private static final RENDERER_BUILDING_STATE_BUILT:I = 0x3

.field private static final RENDERER_BUILDING_STATE_IDLE:I = 0x1

.field public static final RENDERER_COUNT:I = 0x4

.field public static final STATE_BUFFERING:I = 0x3

.field public static final STATE_ENDED:I = 0x5

.field public static final STATE_IDLE:I = 0x1

.field public static final STATE_PREPARING:I = 0x2

.field public static final STATE_READY:I = 0x4

.field public static final TRACK_DEFAULT:I = 0x0

.field public static final TRACK_DISABLED:I = -0x1

.field public static final TYPE_AUDIO:I = 0x1

.field public static final TYPE_METADATA:I = 0x3

.field public static final TYPE_TEXT:I = 0x2

.field public static final TYPE_VIDEO:I


# instance fields
.field private backgrounded:Z

.field private bandwidthMeter:Lcom/google/android/exoplayer/upstream/BandwidthMeter;

.field private captionListener:Lcom/synology/dsvideo/player/VideoPlayer$CaptionListener;

.field private codecCounters:Lcom/google/android/exoplayer/CodecCounters;

.field private id3MetadataListener:Lcom/synology/dsvideo/player/VideoPlayer$Id3MetadataListener;

.field private infoListener:Lcom/synology/dsvideo/player/VideoPlayer$InfoListener;

.field private internalErrorListener:Lcom/synology/dsvideo/player/VideoPlayer$InternalErrorListener;

.field private lastReportedPlayWhenReady:Z

.field private lastReportedPlaybackState:I

.field private final listeners:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/synology/dsvideo/player/VideoPlayer$Listener;",
            ">;"
        }
    .end annotation
.end field

.field private final mainHandler:Landroid/os/Handler;

.field private final player:Lcom/google/android/exoplayer/ExoPlayer;

.field private final playerControl:Lcom/google/android/exoplayer/util/PlayerControl;

.field private rendererBuilder:Lcom/synology/dsvideo/player/VideoPlayer$RendererBuilder;

.field private rendererBuildingState:I

.field private surface:Landroid/view/Surface;

.field private videoFormat:Lcom/google/android/exoplayer/chunk/Format;

.field private videoRenderer:Lcom/google/android/exoplayer/TrackRenderer;

.field private videoTrackToRestore:I


# direct methods
.method public constructor <init>(Lcom/synology/dsvideo/player/VideoPlayer$RendererBuilder;)V
    .locals 2

    .line 212
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 213
    iput-object p1, p0, Lcom/synology/dsvideo/player/VideoPlayer;->rendererBuilder:Lcom/synology/dsvideo/player/VideoPlayer$RendererBuilder;

    const/16 p1, 0x3e8

    const/16 v0, 0x1388

    const/4 v1, 0x4

    .line 214
    invoke-static {v1, p1, v0}, Lcom/google/android/exoplayer/ExoPlayer$Factory;->newInstance(III)Lcom/google/android/exoplayer/ExoPlayer;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/player/VideoPlayer;->player:Lcom/google/android/exoplayer/ExoPlayer;

    .line 215
    invoke-interface {p1, p0}, Lcom/google/android/exoplayer/ExoPlayer;->addListener(Lcom/google/android/exoplayer/ExoPlayer$Listener;)V

    .line 216
    new-instance v0, Lcom/google/android/exoplayer/util/PlayerControl;

    invoke-direct {v0, p1}, Lcom/google/android/exoplayer/util/PlayerControl;-><init>(Lcom/google/android/exoplayer/ExoPlayer;)V

    iput-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->playerControl:Lcom/google/android/exoplayer/util/PlayerControl;

    .line 217
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->mainHandler:Landroid/os/Handler;

    .line 218
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->listeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    const/4 v0, 0x1

    .line 219
    iput v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->lastReportedPlaybackState:I

    .line 220
    iput v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->rendererBuildingState:I

    const/4 v0, 0x2

    const/4 v1, -0x1

    .line 222
    invoke-interface {p1, v0, v1}, Lcom/google/android/exoplayer/ExoPlayer;->setSelectedTrack(II)V

    return-void
.end method

.method private maybeReportPlayerState()V
    .locals 4

    .line 618
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->player:Lcom/google/android/exoplayer/ExoPlayer;

    invoke-interface {v0}, Lcom/google/android/exoplayer/ExoPlayer;->getPlayWhenReady()Z

    move-result v0

    .line 619
    invoke-virtual {p0}, Lcom/synology/dsvideo/player/VideoPlayer;->getPlaybackState()I

    move-result v1

    .line 620
    iget-boolean v2, p0, Lcom/synology/dsvideo/player/VideoPlayer;->lastReportedPlayWhenReady:Z

    if-ne v2, v0, :cond_0

    iget v2, p0, Lcom/synology/dsvideo/player/VideoPlayer;->lastReportedPlaybackState:I

    if-eq v2, v1, :cond_2

    .line 622
    :cond_0
    iget-object v2, p0, Lcom/synology/dsvideo/player/VideoPlayer;->listeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/synology/dsvideo/player/VideoPlayer$Listener;

    .line 623
    invoke-interface {v3, v0, v1}, Lcom/synology/dsvideo/player/VideoPlayer$Listener;->onStateChanged(ZI)V

    goto :goto_0

    .line 625
    :cond_1
    iput-boolean v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->lastReportedPlayWhenReady:Z

    .line 626
    iput v1, p0, Lcom/synology/dsvideo/player/VideoPlayer;->lastReportedPlaybackState:I

    :cond_2
    return-void
.end method

.method private pushSurface(Z)V
    .locals 3

    .line 631
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->videoRenderer:Lcom/google/android/exoplayer/TrackRenderer;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x1

    if-eqz p1, :cond_1

    .line 636
    iget-object p1, p0, Lcom/synology/dsvideo/player/VideoPlayer;->player:Lcom/google/android/exoplayer/ExoPlayer;

    iget-object v2, p0, Lcom/synology/dsvideo/player/VideoPlayer;->surface:Landroid/view/Surface;

    invoke-interface {p1, v0, v1, v2}, Lcom/google/android/exoplayer/ExoPlayer;->blockingSendMessage(Lcom/google/android/exoplayer/ExoPlayer$ExoPlayerComponent;ILjava/lang/Object;)V

    goto :goto_0

    .line 639
    :cond_1
    iget-object p1, p0, Lcom/synology/dsvideo/player/VideoPlayer;->player:Lcom/google/android/exoplayer/ExoPlayer;

    iget-object v2, p0, Lcom/synology/dsvideo/player/VideoPlayer;->surface:Landroid/view/Surface;

    invoke-interface {p1, v0, v1, v2}, Lcom/google/android/exoplayer/ExoPlayer;->sendMessage(Lcom/google/android/exoplayer/ExoPlayer$ExoPlayerComponent;ILjava/lang/Object;)V

    :goto_0
    return-void
.end method


# virtual methods
.method public addListener(Lcom/synology/dsvideo/player/VideoPlayer$Listener;)V
    .locals 1

    .line 234
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->listeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public blockingClearSurface()V
    .locals 1

    const/4 v0, 0x0

    .line 267
    iput-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->surface:Landroid/view/Surface;

    const/4 v0, 0x1

    .line 268
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/player/VideoPlayer;->pushSurface(Z)V

    return-void
.end method

.method public getBackgrounded()Z
    .locals 1

    .line 291
    iget-boolean v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->backgrounded:Z

    return v0
.end method

.method public getBandwidthMeter()Lcom/google/android/exoplayer/upstream/BandwidthMeter;
    .locals 1

    .line 399
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->bandwidthMeter:Lcom/google/android/exoplayer/upstream/BandwidthMeter;

    return-object v0
.end method

.method public getBufferedPercentage()I
    .locals 1

    .line 417
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->player:Lcom/google/android/exoplayer/ExoPlayer;

    invoke-interface {v0}, Lcom/google/android/exoplayer/ExoPlayer;->getBufferedPercentage()I

    move-result v0

    return v0
.end method

.method public getBufferedPosition()J
    .locals 2

    .line 425
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->player:Lcom/google/android/exoplayer/ExoPlayer;

    invoke-interface {v0}, Lcom/google/android/exoplayer/ExoPlayer;->getBufferedPosition()J

    move-result-wide v0

    return-wide v0
.end method

.method public getCodecCounters()Lcom/google/android/exoplayer/CodecCounters;
    .locals 1

    .line 404
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->codecCounters:Lcom/google/android/exoplayer/CodecCounters;

    return-object v0
.end method

.method public getCurrentPosition()J
    .locals 2

    .line 409
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->player:Lcom/google/android/exoplayer/ExoPlayer;

    invoke-interface {v0}, Lcom/google/android/exoplayer/ExoPlayer;->getCurrentPosition()J

    move-result-wide v0

    return-wide v0
.end method

.method public getDuration()J
    .locals 2

    .line 413
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->player:Lcom/google/android/exoplayer/ExoPlayer;

    invoke-interface {v0}, Lcom/google/android/exoplayer/ExoPlayer;->getDuration()J

    move-result-wide v0

    return-wide v0
.end method

.method public getFormat()Lcom/google/android/exoplayer/chunk/Format;
    .locals 1

    .line 394
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->videoFormat:Lcom/google/android/exoplayer/chunk/Format;

    return-object v0
.end method

.method getMainHandler()Landroid/os/Handler;
    .locals 1

    .line 437
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->mainHandler:Landroid/os/Handler;

    return-object v0
.end method

.method public getPlayWhenReady()Z
    .locals 1

    .line 429
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->player:Lcom/google/android/exoplayer/ExoPlayer;

    invoke-interface {v0}, Lcom/google/android/exoplayer/ExoPlayer;->getPlayWhenReady()Z

    move-result v0

    return v0
.end method

.method getPlaybackLooper()Landroid/os/Looper;
    .locals 1

    .line 433
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->player:Lcom/google/android/exoplayer/ExoPlayer;

    invoke-interface {v0}, Lcom/google/android/exoplayer/ExoPlayer;->getPlaybackLooper()Landroid/os/Looper;

    move-result-object v0

    return-object v0
.end method

.method public getPlaybackState()I
    .locals 4

    .line 380
    iget v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->rendererBuildingState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    return v1

    .line 383
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->player:Lcom/google/android/exoplayer/ExoPlayer;

    invoke-interface {v0}, Lcom/google/android/exoplayer/ExoPlayer;->getPlaybackState()I

    move-result v0

    .line 384
    iget v2, p0, Lcom/synology/dsvideo/player/VideoPlayer;->rendererBuildingState:I

    const/4 v3, 0x3

    if-ne v2, v3, :cond_1

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    return v1

    :cond_1
    return v0
.end method

.method public getPlayerControl()Lcom/google/android/exoplayer/util/PlayerControl;
    .locals 1

    .line 230
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->playerControl:Lcom/google/android/exoplayer/util/PlayerControl;

    return-object v0
.end method

.method public getSelectedTrack(I)I
    .locals 1

    .line 280
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->player:Lcom/google/android/exoplayer/ExoPlayer;

    invoke-interface {v0, p1}, Lcom/google/android/exoplayer/ExoPlayer;->getSelectedTrack(I)I

    move-result p1

    return p1
.end method

.method public getSurface()Landroid/view/Surface;
    .locals 1

    .line 263
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->surface:Landroid/view/Surface;

    return-object v0
.end method

.method public getTrackCount(I)I
    .locals 1

    .line 272
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->player:Lcom/google/android/exoplayer/ExoPlayer;

    invoke-interface {v0, p1}, Lcom/google/android/exoplayer/ExoPlayer;->getTrackCount(I)I

    move-result p1

    return p1
.end method

.method public getTrackFormat(II)Lcom/google/android/exoplayer/MediaFormat;
    .locals 1

    .line 276
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->player:Lcom/google/android/exoplayer/ExoPlayer;

    invoke-interface {v0, p1, p2}, Lcom/google/android/exoplayer/ExoPlayer;->getTrackFormat(II)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object p1

    return-object p1
.end method

.method public onAudioTrackInitializationError(Lcom/google/android/exoplayer/audio/AudioTrack$InitializationException;)V
    .locals 1

    .line 511
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->internalErrorListener:Lcom/synology/dsvideo/player/VideoPlayer$InternalErrorListener;

    if-eqz v0, :cond_0

    .line 512
    invoke-interface {v0, p1}, Lcom/synology/dsvideo/player/VideoPlayer$InternalErrorListener;->onAudioTrackInitializationError(Lcom/google/android/exoplayer/audio/AudioTrack$InitializationException;)V

    :cond_0
    return-void
.end method

.method public onAudioTrackUnderrun(IJJ)V
    .locals 6

    .line 526
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->internalErrorListener:Lcom/synology/dsvideo/player/VideoPlayer$InternalErrorListener;

    if-eqz v0, :cond_0

    move v1, p1

    move-wide v2, p2

    move-wide v4, p4

    .line 527
    invoke-interface/range {v0 .. v5}, Lcom/synology/dsvideo/player/VideoPlayer$InternalErrorListener;->onAudioTrackUnderrun(IJJ)V

    :cond_0
    return-void
.end method

.method public onAudioTrackWriteError(Lcom/google/android/exoplayer/audio/AudioTrack$WriteException;)V
    .locals 1

    .line 518
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->internalErrorListener:Lcom/synology/dsvideo/player/VideoPlayer$InternalErrorListener;

    if-eqz v0, :cond_0

    .line 519
    invoke-interface {v0, p1}, Lcom/synology/dsvideo/player/VideoPlayer$InternalErrorListener;->onAudioTrackWriteError(Lcom/google/android/exoplayer/audio/AudioTrack$WriteException;)V

    :cond_0
    return-void
.end method

.method public onAvailableRangeChanged(ILcom/google/android/exoplayer/TimeRange;)V
    .locals 1

    .line 571
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->infoListener:Lcom/synology/dsvideo/player/VideoPlayer$InfoListener;

    if-eqz v0, :cond_0

    .line 572
    invoke-interface {v0, p1, p2}, Lcom/synology/dsvideo/player/VideoPlayer$InfoListener;->onAvailableRangeChanged(ILcom/google/android/exoplayer/TimeRange;)V

    :cond_0
    return-void
.end method

.method public onBandwidthSample(IJJ)V
    .locals 6

    .line 471
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->infoListener:Lcom/synology/dsvideo/player/VideoPlayer$InfoListener;

    if-eqz v0, :cond_0

    move v1, p1

    move-wide v2, p2

    move-wide v4, p4

    .line 472
    invoke-interface/range {v0 .. v5}, Lcom/synology/dsvideo/player/VideoPlayer$InfoListener;->onBandwidthSample(IJJ)V

    :cond_0
    return-void
.end method

.method public onCryptoError(Landroid/media/MediaCodec$CryptoException;)V
    .locals 1

    .line 534
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->internalErrorListener:Lcom/synology/dsvideo/player/VideoPlayer$InternalErrorListener;

    if-eqz v0, :cond_0

    .line 535
    invoke-interface {v0, p1}, Lcom/synology/dsvideo/player/VideoPlayer$InternalErrorListener;->onCryptoError(Landroid/media/MediaCodec$CryptoException;)V

    :cond_0
    return-void
.end method

.method public onCues(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/google/android/exoplayer/text/Cue;",
            ">;)V"
        }
    .end annotation

    .line 557
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->captionListener:Lcom/synology/dsvideo/player/VideoPlayer$CaptionListener;

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/player/VideoPlayer;->getSelectedTrack(I)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 558
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->captionListener:Lcom/synology/dsvideo/player/VideoPlayer$CaptionListener;

    invoke-interface {v0, p1}, Lcom/synology/dsvideo/player/VideoPlayer$CaptionListener;->onCues(Ljava/util/List;)V

    :cond_0
    return-void
.end method

.method public onDecoderInitializationError(Lcom/google/android/exoplayer/MediaCodecTrackRenderer$DecoderInitializationException;)V
    .locals 1

    .line 504
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->internalErrorListener:Lcom/synology/dsvideo/player/VideoPlayer$InternalErrorListener;

    if-eqz v0, :cond_0

    .line 505
    invoke-interface {v0, p1}, Lcom/synology/dsvideo/player/VideoPlayer$InternalErrorListener;->onDecoderInitializationError(Lcom/google/android/exoplayer/MediaCodecTrackRenderer$DecoderInitializationException;)V

    :cond_0
    return-void
.end method

.method public onDecoderInitialized(Ljava/lang/String;JJ)V
    .locals 6

    .line 542
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->infoListener:Lcom/synology/dsvideo/player/VideoPlayer$InfoListener;

    if-eqz v0, :cond_0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    .line 543
    invoke-interface/range {v0 .. v5}, Lcom/synology/dsvideo/player/VideoPlayer$InfoListener;->onDecoderInitialized(Ljava/lang/String;JJ)V

    :cond_0
    return-void
.end method

.method public onDownstreamFormatChanged(ILcom/google/android/exoplayer/chunk/Format;IJ)V
    .locals 2

    .line 479
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->infoListener:Lcom/synology/dsvideo/player/VideoPlayer$InfoListener;

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-nez p1, :cond_1

    .line 483
    iput-object p2, p0, Lcom/synology/dsvideo/player/VideoPlayer;->videoFormat:Lcom/google/android/exoplayer/chunk/Format;

    .line 484
    invoke-interface {v0, p2, p3, p4, p5}, Lcom/synology/dsvideo/player/VideoPlayer$InfoListener;->onVideoFormatEnabled(Lcom/google/android/exoplayer/chunk/Format;IJ)V

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    if-ne p1, v1, :cond_2

    .line 486
    invoke-interface {v0, p2, p3, p4, p5}, Lcom/synology/dsvideo/player/VideoPlayer$InfoListener;->onAudioFormatEnabled(Lcom/google/android/exoplayer/chunk/Format;IJ)V

    :cond_2
    :goto_0
    return-void
.end method

.method public onDrawnToSurface(Landroid/view/Surface;)V
    .locals 0

    return-void
.end method

.method public onDrmKeysLoaded()V
    .locals 0

    return-void
.end method

.method public onDrmSessionManagerError(Ljava/lang/Exception;)V
    .locals 1

    .line 497
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->internalErrorListener:Lcom/synology/dsvideo/player/VideoPlayer$InternalErrorListener;

    if-eqz v0, :cond_0

    .line 498
    invoke-interface {v0, p1}, Lcom/synology/dsvideo/player/VideoPlayer$InternalErrorListener;->onDrmSessionManagerError(Ljava/lang/Exception;)V

    :cond_0
    return-void
.end method

.method public onDroppedFrames(IJ)V
    .locals 1

    .line 464
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->infoListener:Lcom/synology/dsvideo/player/VideoPlayer$InfoListener;

    if-eqz v0, :cond_0

    .line 465
    invoke-interface {v0, p1, p2, p3}, Lcom/synology/dsvideo/player/VideoPlayer$InfoListener;->onDroppedFrames(IJ)V

    :cond_0
    return-void
.end method

.method public onLoadCanceled(IJ)V
    .locals 0

    return-void
.end method

.method public onLoadCompleted(IJIILcom/google/android/exoplayer/chunk/Format;JJJJ)V
    .locals 16

    move-object/from16 v0, p0

    .line 600
    iget-object v1, v0, Lcom/synology/dsvideo/player/VideoPlayer;->infoListener:Lcom/synology/dsvideo/player/VideoPlayer$InfoListener;

    if-eqz v1, :cond_0

    move/from16 v2, p1

    move-wide/from16 v3, p2

    move/from16 v5, p4

    move/from16 v6, p5

    move-object/from16 v7, p6

    move-wide/from16 v8, p7

    move-wide/from16 v10, p9

    move-wide/from16 v12, p11

    move-wide/from16 v14, p13

    .line 601
    invoke-interface/range {v1 .. v15}, Lcom/synology/dsvideo/player/VideoPlayer$InfoListener;->onLoadCompleted(IJIILcom/google/android/exoplayer/chunk/Format;JJJJ)V

    :cond_0
    return-void
.end method

.method public onLoadError(ILjava/io/IOException;)V
    .locals 1

    .line 550
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->internalErrorListener:Lcom/synology/dsvideo/player/VideoPlayer$InternalErrorListener;

    if-eqz v0, :cond_0

    .line 551
    invoke-interface {v0, p1, p2}, Lcom/synology/dsvideo/player/VideoPlayer$InternalErrorListener;->onLoadError(ILjava/io/IOException;)V

    :cond_0
    return-void
.end method

.method public onLoadStarted(IJIILcom/google/android/exoplayer/chunk/Format;JJ)V
    .locals 12

    move-object v0, p0

    .line 589
    iget-object v1, v0, Lcom/synology/dsvideo/player/VideoPlayer;->infoListener:Lcom/synology/dsvideo/player/VideoPlayer$InfoListener;

    if-eqz v1, :cond_0

    move v2, p1

    move-wide v3, p2

    move/from16 v5, p4

    move/from16 v6, p5

    move-object/from16 v7, p6

    move-wide/from16 v8, p7

    move-wide/from16 v10, p9

    .line 590
    invoke-interface/range {v1 .. v11}, Lcom/synology/dsvideo/player/VideoPlayer$InfoListener;->onLoadStarted(IJIILcom/google/android/exoplayer/chunk/Format;JJ)V

    :cond_0
    return-void
.end method

.method public bridge synthetic onMetadata(Ljava/lang/Object;)V
    .locals 0

    .line 62
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/player/VideoPlayer;->onMetadata(Ljava/util/List;)V

    return-void
.end method

.method public onMetadata(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/google/android/exoplayer/metadata/id3/Id3Frame;",
            ">;)V"
        }
    .end annotation

    .line 564
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->id3MetadataListener:Lcom/synology/dsvideo/player/VideoPlayer$Id3MetadataListener;

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/player/VideoPlayer;->getSelectedTrack(I)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 565
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->id3MetadataListener:Lcom/synology/dsvideo/player/VideoPlayer$Id3MetadataListener;

    invoke-interface {v0, p1}, Lcom/synology/dsvideo/player/VideoPlayer$Id3MetadataListener;->onId3Metadata(Ljava/util/List;)V

    :cond_0
    return-void
.end method

.method public onPlayWhenReadyCommitted()V
    .locals 0

    return-void
.end method

.method public onPlayerError(Lcom/google/android/exoplayer/ExoPlaybackException;)V
    .locals 2

    const/4 v0, 0x1

    .line 447
    iput v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->rendererBuildingState:I

    .line 448
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->listeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/synology/dsvideo/player/VideoPlayer$Listener;

    .line 449
    invoke-interface {v1, p1}, Lcom/synology/dsvideo/player/VideoPlayer$Listener;->onError(Ljava/lang/Exception;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public onPlayerStateChanged(ZI)V
    .locals 0

    .line 442
    invoke-direct {p0}, Lcom/synology/dsvideo/player/VideoPlayer;->maybeReportPlayerState()V

    return-void
.end method

.method onRenderers([Lcom/google/android/exoplayer/TrackRenderer;Lcom/google/android/exoplayer/upstream/BandwidthMeter;)V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x4

    if-ge v1, v2, :cond_1

    .line 331
    aget-object v2, p1, v1

    if-nez v2, :cond_0

    .line 333
    new-instance v2, Lcom/google/android/exoplayer/DummyTrackRenderer;

    invoke-direct {v2}, Lcom/google/android/exoplayer/DummyTrackRenderer;-><init>()V

    aput-object v2, p1, v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 337
    :cond_1
    aget-object v1, p1, v0

    iput-object v1, p0, Lcom/synology/dsvideo/player/VideoPlayer;->videoRenderer:Lcom/google/android/exoplayer/TrackRenderer;

    .line 338
    instance-of v2, v1, Lcom/google/android/exoplayer/MediaCodecTrackRenderer;

    if-eqz v2, :cond_2

    .line 339
    check-cast v1, Lcom/google/android/exoplayer/MediaCodecTrackRenderer;

    iget-object v1, v1, Lcom/google/android/exoplayer/MediaCodecTrackRenderer;->codecCounters:Lcom/google/android/exoplayer/CodecCounters;

    goto :goto_1

    :cond_2
    const/4 v1, 0x1

    .line 340
    aget-object v1, p1, v1

    instance-of v2, v1, Lcom/google/android/exoplayer/MediaCodecTrackRenderer;

    if-eqz v2, :cond_3

    .line 341
    check-cast v1, Lcom/google/android/exoplayer/MediaCodecTrackRenderer;

    iget-object v1, v1, Lcom/google/android/exoplayer/MediaCodecTrackRenderer;->codecCounters:Lcom/google/android/exoplayer/CodecCounters;

    goto :goto_1

    :cond_3
    const/4 v1, 0x0

    :goto_1
    iput-object v1, p0, Lcom/synology/dsvideo/player/VideoPlayer;->codecCounters:Lcom/google/android/exoplayer/CodecCounters;

    .line 342
    iput-object p2, p0, Lcom/synology/dsvideo/player/VideoPlayer;->bandwidthMeter:Lcom/google/android/exoplayer/upstream/BandwidthMeter;

    .line 343
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/player/VideoPlayer;->pushSurface(Z)V

    .line 344
    iget-object p2, p0, Lcom/synology/dsvideo/player/VideoPlayer;->player:Lcom/google/android/exoplayer/ExoPlayer;

    invoke-interface {p2, p1}, Lcom/google/android/exoplayer/ExoPlayer;->prepare([Lcom/google/android/exoplayer/TrackRenderer;)V

    const/4 p1, 0x3

    .line 345
    iput p1, p0, Lcom/synology/dsvideo/player/VideoPlayer;->rendererBuildingState:I

    return-void
.end method

.method onRenderersError(Ljava/lang/Exception;)V
    .locals 2

    .line 354
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->internalErrorListener:Lcom/synology/dsvideo/player/VideoPlayer$InternalErrorListener;

    if-eqz v0, :cond_0

    .line 355
    invoke-interface {v0, p1}, Lcom/synology/dsvideo/player/VideoPlayer$InternalErrorListener;->onRendererInitializationError(Ljava/lang/Exception;)V

    .line 357
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->listeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/synology/dsvideo/player/VideoPlayer$Listener;

    .line 358
    invoke-interface {v1, p1}, Lcom/synology/dsvideo/player/VideoPlayer$Listener;->onError(Ljava/lang/Exception;)V

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    .line 360
    iput p1, p0, Lcom/synology/dsvideo/player/VideoPlayer;->rendererBuildingState:I

    .line 361
    invoke-direct {p0}, Lcom/synology/dsvideo/player/VideoPlayer;->maybeReportPlayerState()V

    return-void
.end method

.method public onUpstreamDiscarded(IJJ)V
    .locals 0

    return-void
.end method

.method public onVideoSizeChanged(IIIF)V
    .locals 2

    .line 456
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->listeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/synology/dsvideo/player/VideoPlayer$Listener;

    .line 457
    invoke-interface {v1, p1, p2, p3, p4}, Lcom/synology/dsvideo/player/VideoPlayer$Listener;->onVideoSizeChanged(IIIF)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public prepare()V
    .locals 2

    .line 309
    iget v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->rendererBuildingState:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    .line 310
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->player:Lcom/google/android/exoplayer/ExoPlayer;

    invoke-interface {v0}, Lcom/google/android/exoplayer/ExoPlayer;->stop()V

    .line 312
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->rendererBuilder:Lcom/synology/dsvideo/player/VideoPlayer$RendererBuilder;

    invoke-interface {v0}, Lcom/synology/dsvideo/player/VideoPlayer$RendererBuilder;->cancel()V

    const/4 v0, 0x0

    .line 313
    iput-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->videoFormat:Lcom/google/android/exoplayer/chunk/Format;

    .line 314
    iput-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->videoRenderer:Lcom/google/android/exoplayer/TrackRenderer;

    const/4 v0, 0x2

    .line 315
    iput v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->rendererBuildingState:I

    .line 316
    invoke-direct {p0}, Lcom/synology/dsvideo/player/VideoPlayer;->maybeReportPlayerState()V

    .line 317
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->rendererBuilder:Lcom/synology/dsvideo/player/VideoPlayer$RendererBuilder;

    invoke-interface {v0, p0}, Lcom/synology/dsvideo/player/VideoPlayer$RendererBuilder;->buildRenderers(Lcom/synology/dsvideo/player/VideoPlayer;)V

    return-void
.end method

.method public release()V
    .locals 1

    .line 373
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->rendererBuilder:Lcom/synology/dsvideo/player/VideoPlayer$RendererBuilder;

    invoke-interface {v0}, Lcom/synology/dsvideo/player/VideoPlayer$RendererBuilder;->cancel()V

    const/4 v0, 0x1

    .line 374
    iput v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->rendererBuildingState:I

    const/4 v0, 0x0

    .line 375
    iput-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->surface:Landroid/view/Surface;

    .line 376
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->player:Lcom/google/android/exoplayer/ExoPlayer;

    invoke-interface {v0}, Lcom/google/android/exoplayer/ExoPlayer;->release()V

    return-void
.end method

.method public removeListener(Lcom/synology/dsvideo/player/VideoPlayer$Listener;)V
    .locals 1

    .line 238
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->listeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public seekTo(J)V
    .locals 1

    .line 369
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->player:Lcom/google/android/exoplayer/ExoPlayer;

    invoke-interface {v0, p1, p2}, Lcom/google/android/exoplayer/ExoPlayer;->seekTo(J)V

    return-void
.end method

.method public setBackgrounded(Z)V
    .locals 1

    .line 295
    iget-boolean v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->backgrounded:Z

    if-ne v0, p1, :cond_0

    return-void

    .line 298
    :cond_0
    iput-boolean p1, p0, Lcom/synology/dsvideo/player/VideoPlayer;->backgrounded:Z

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 300
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/player/VideoPlayer;->getSelectedTrack(I)I

    move-result p1

    iput p1, p0, Lcom/synology/dsvideo/player/VideoPlayer;->videoTrackToRestore:I

    const/4 p1, -0x1

    .line 301
    invoke-virtual {p0, v0, p1}, Lcom/synology/dsvideo/player/VideoPlayer;->setSelectedTrack(II)V

    .line 302
    invoke-virtual {p0}, Lcom/synology/dsvideo/player/VideoPlayer;->blockingClearSurface()V

    goto :goto_0

    .line 304
    :cond_1
    iget p1, p0, Lcom/synology/dsvideo/player/VideoPlayer;->videoTrackToRestore:I

    invoke-virtual {p0, v0, p1}, Lcom/synology/dsvideo/player/VideoPlayer;->setSelectedTrack(II)V

    :goto_0
    return-void
.end method

.method public setCaptionListener(Lcom/synology/dsvideo/player/VideoPlayer$CaptionListener;)V
    .locals 0

    .line 250
    iput-object p1, p0, Lcom/synology/dsvideo/player/VideoPlayer;->captionListener:Lcom/synology/dsvideo/player/VideoPlayer$CaptionListener;

    return-void
.end method

.method public setInfoListener(Lcom/synology/dsvideo/player/VideoPlayer$InfoListener;)V
    .locals 0

    .line 246
    iput-object p1, p0, Lcom/synology/dsvideo/player/VideoPlayer;->infoListener:Lcom/synology/dsvideo/player/VideoPlayer$InfoListener;

    return-void
.end method

.method public setInternalErrorListener(Lcom/synology/dsvideo/player/VideoPlayer$InternalErrorListener;)V
    .locals 0

    .line 242
    iput-object p1, p0, Lcom/synology/dsvideo/player/VideoPlayer;->internalErrorListener:Lcom/synology/dsvideo/player/VideoPlayer$InternalErrorListener;

    return-void
.end method

.method public setMetadataListener(Lcom/synology/dsvideo/player/VideoPlayer$Id3MetadataListener;)V
    .locals 0

    .line 254
    iput-object p1, p0, Lcom/synology/dsvideo/player/VideoPlayer;->id3MetadataListener:Lcom/synology/dsvideo/player/VideoPlayer$Id3MetadataListener;

    return-void
.end method

.method public setPlayWhenReady(Z)V
    .locals 1

    .line 365
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->player:Lcom/google/android/exoplayer/ExoPlayer;

    invoke-interface {v0, p1}, Lcom/google/android/exoplayer/ExoPlayer;->setPlayWhenReady(Z)V

    return-void
.end method

.method public setRendererBuilder(Lcom/synology/dsvideo/player/VideoPlayer$RendererBuilder;)V
    .locals 0

    .line 226
    iput-object p1, p0, Lcom/synology/dsvideo/player/VideoPlayer;->rendererBuilder:Lcom/synology/dsvideo/player/VideoPlayer$RendererBuilder;

    return-void
.end method

.method public setSelectedTrack(II)V
    .locals 1

    .line 284
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->player:Lcom/google/android/exoplayer/ExoPlayer;

    invoke-interface {v0, p1, p2}, Lcom/google/android/exoplayer/ExoPlayer;->setSelectedTrack(II)V

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    if-gez p2, :cond_0

    .line 285
    iget-object p1, p0, Lcom/synology/dsvideo/player/VideoPlayer;->captionListener:Lcom/synology/dsvideo/player/VideoPlayer$CaptionListener;

    if-eqz p1, :cond_0

    .line 286
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/synology/dsvideo/player/VideoPlayer$CaptionListener;->onCues(Ljava/util/List;)V

    :cond_0
    return-void
.end method

.method public setSurface(Landroid/view/Surface;)V
    .locals 0

    .line 258
    iput-object p1, p0, Lcom/synology/dsvideo/player/VideoPlayer;->surface:Landroid/view/Surface;

    const/4 p1, 0x0

    .line 259
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/player/VideoPlayer;->pushSurface(Z)V

    return-void
.end method

.method public stop()V
    .locals 1

    .line 421
    iget-object v0, p0, Lcom/synology/dsvideo/player/VideoPlayer;->player:Lcom/google/android/exoplayer/ExoPlayer;

    invoke-interface {v0}, Lcom/google/android/exoplayer/ExoPlayer;->stop()V

    return-void
.end method
