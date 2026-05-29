.class public Lcom/synology/dsvideo/player/ExtractorRendererBuilder;
.super Ljava/lang/Object;
.source "ExtractorRendererBuilder.java"

# interfaces
.implements Lcom/synology/dsvideo/player/VideoPlayer$RendererBuilder;


# static fields
.field private static final BUFFER_SEGMENT_COUNT:I = 0x100

.field private static final BUFFER_SEGMENT_SIZE:I = 0x10000


# instance fields
.field private final context:Landroid/content/Context;

.field private final uri:Landroid/net/Uri;

.field private final userAgent:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Landroid/net/Uri;)V
    .locals 0

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    iput-object p1, p0, Lcom/synology/dsvideo/player/ExtractorRendererBuilder;->context:Landroid/content/Context;

    .line 54
    iput-object p2, p0, Lcom/synology/dsvideo/player/ExtractorRendererBuilder;->userAgent:Ljava/lang/String;

    .line 55
    iput-object p3, p0, Lcom/synology/dsvideo/player/ExtractorRendererBuilder;->uri:Landroid/net/Uri;

    return-void
.end method


# virtual methods
.method public buildRenderers(Lcom/synology/dsvideo/player/VideoPlayer;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v11, p1

    .line 60
    new-instance v4, Lcom/google/android/exoplayer/upstream/DefaultAllocator;

    const/high16 v1, 0x10000

    invoke-direct {v4, v1}, Lcom/google/android/exoplayer/upstream/DefaultAllocator;-><init>(I)V

    .line 63
    new-instance v12, Lcom/google/android/exoplayer/upstream/DefaultBandwidthMeter;

    invoke-virtual/range {p1 .. p1}, Lcom/synology/dsvideo/player/VideoPlayer;->getMainHandler()Landroid/os/Handler;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v12, v1, v2}, Lcom/google/android/exoplayer/upstream/DefaultBandwidthMeter;-><init>(Landroid/os/Handler;Lcom/google/android/exoplayer/upstream/BandwidthMeter$EventListener;)V

    .line 65
    new-instance v3, Lcom/google/android/exoplayer/upstream/DefaultUriDataSource;

    iget-object v1, v0, Lcom/synology/dsvideo/player/ExtractorRendererBuilder;->context:Landroid/content/Context;

    iget-object v2, v0, Lcom/synology/dsvideo/player/ExtractorRendererBuilder;->userAgent:Ljava/lang/String;

    invoke-direct {v3, v1, v12, v2}, Lcom/google/android/exoplayer/upstream/DefaultUriDataSource;-><init>(Landroid/content/Context;Lcom/google/android/exoplayer/upstream/TransferListener;Ljava/lang/String;)V

    .line 66
    new-instance v13, Lcom/google/android/exoplayer/extractor/ExtractorSampleSource;

    iget-object v2, v0, Lcom/synology/dsvideo/player/ExtractorRendererBuilder;->uri:Landroid/net/Uri;

    const/high16 v5, 0x1000000

    const/4 v14, 0x0

    new-array v6, v14, [Lcom/google/android/exoplayer/extractor/Extractor;

    move-object v1, v13

    invoke-direct/range {v1 .. v6}, Lcom/google/android/exoplayer/extractor/ExtractorSampleSource;-><init>(Landroid/net/Uri;Lcom/google/android/exoplayer/upstream/DataSource;Lcom/google/android/exoplayer/upstream/Allocator;I[Lcom/google/android/exoplayer/extractor/Extractor;)V

    .line 68
    new-instance v15, Lcom/google/android/exoplayer/MediaCodecVideoTrackRenderer;

    iget-object v2, v0, Lcom/synology/dsvideo/player/ExtractorRendererBuilder;->context:Landroid/content/Context;

    sget-object v4, Lcom/google/android/exoplayer/MediaCodecSelector;->DEFAULT:Lcom/google/android/exoplayer/MediaCodecSelector;

    const/4 v5, 0x1

    const-wide/16 v6, 0x1388

    .line 71
    invoke-virtual/range {p1 .. p1}, Lcom/synology/dsvideo/player/VideoPlayer;->getMainHandler()Landroid/os/Handler;

    move-result-object v8

    const/16 v10, 0x32

    move-object v1, v15

    move-object v3, v13

    move-object/from16 v9, p1

    invoke-direct/range {v1 .. v10}, Lcom/google/android/exoplayer/MediaCodecVideoTrackRenderer;-><init>(Landroid/content/Context;Lcom/google/android/exoplayer/SampleSource;Lcom/google/android/exoplayer/MediaCodecSelector;IJLandroid/os/Handler;Lcom/google/android/exoplayer/MediaCodecVideoTrackRenderer$EventListener;I)V

    .line 72
    new-instance v10, Lcom/google/android/exoplayer/MediaCodecAudioTrackRenderer;

    sget-object v3, Lcom/google/android/exoplayer/MediaCodecSelector;->DEFAULT:Lcom/google/android/exoplayer/MediaCodecSelector;

    const/4 v4, 0x0

    .line 73
    invoke-virtual/range {p1 .. p1}, Lcom/synology/dsvideo/player/VideoPlayer;->getMainHandler()Landroid/os/Handler;

    move-result-object v6

    iget-object v1, v0, Lcom/synology/dsvideo/player/ExtractorRendererBuilder;->context:Landroid/content/Context;

    .line 74
    invoke-static {v1}, Lcom/google/android/exoplayer/audio/AudioCapabilities;->getCapabilities(Landroid/content/Context;)Lcom/google/android/exoplayer/audio/AudioCapabilities;

    move-result-object v8

    const/4 v9, 0x3

    move-object v1, v10

    move-object v2, v13

    move-object/from16 v7, p1

    invoke-direct/range {v1 .. v9}, Lcom/google/android/exoplayer/MediaCodecAudioTrackRenderer;-><init>(Lcom/google/android/exoplayer/SampleSource;Lcom/google/android/exoplayer/MediaCodecSelector;Lcom/google/android/exoplayer/drm/DrmSessionManager;ZLandroid/os/Handler;Lcom/google/android/exoplayer/MediaCodecAudioTrackRenderer$EventListener;Lcom/google/android/exoplayer/audio/AudioCapabilities;I)V

    .line 76
    new-instance v1, Lcom/google/android/exoplayer/text/TextTrackRenderer;

    .line 77
    invoke-virtual/range {p1 .. p1}, Lcom/synology/dsvideo/player/VideoPlayer;->getMainHandler()Landroid/os/Handler;

    move-result-object v2

    invoke-virtual {v2}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v2

    new-array v3, v14, [Lcom/google/android/exoplayer/text/SubtitleParser;

    invoke-direct {v1, v13, v11, v2, v3}, Lcom/google/android/exoplayer/text/TextTrackRenderer;-><init>(Lcom/google/android/exoplayer/SampleSource;Lcom/google/android/exoplayer/text/TextRenderer;Landroid/os/Looper;[Lcom/google/android/exoplayer/text/SubtitleParser;)V

    const/4 v2, 0x4

    new-array v2, v2, [Lcom/google/android/exoplayer/TrackRenderer;

    aput-object v15, v2, v14

    const/4 v3, 0x1

    aput-object v10, v2, v3

    const/4 v3, 0x2

    aput-object v1, v2, v3

    .line 97
    invoke-virtual {v11, v2, v12}, Lcom/synology/dsvideo/player/VideoPlayer;->onRenderers([Lcom/google/android/exoplayer/TrackRenderer;Lcom/google/android/exoplayer/upstream/BandwidthMeter;)V

    return-void
.end method

.method public cancel()V
    .locals 0

    return-void
.end method
