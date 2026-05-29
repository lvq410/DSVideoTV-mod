.class public Lcom/synology/dsvideo/player/HlsRendererBuilder;
.super Ljava/lang/Object;
.source "HlsRendererBuilder.java"

# interfaces
.implements Lcom/synology/dsvideo/player/VideoPlayer$RendererBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/player/HlsRendererBuilder$AsyncRendererBuilder;
    }
.end annotation


# static fields
.field private static final AUDIO_BUFFER_SEGMENTS:I = 0x36

.field private static final BUFFER_SEGMENT_SIZE:I = 0x10000

.field private static final MAIN_BUFFER_SEGMENTS:I = 0xfe

.field private static final TEXT_BUFFER_SEGMENTS:I = 0x2


# instance fields
.field private final context:Landroid/content/Context;

.field private currentAsyncBuilder:Lcom/synology/dsvideo/player/HlsRendererBuilder$AsyncRendererBuilder;

.field private final url:Ljava/lang/String;

.field private final userAgent:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    iput-object p1, p0, Lcom/synology/dsvideo/player/HlsRendererBuilder;->context:Landroid/content/Context;

    .line 68
    iput-object p2, p0, Lcom/synology/dsvideo/player/HlsRendererBuilder;->userAgent:Ljava/lang/String;

    .line 69
    iput-object p3, p0, Lcom/synology/dsvideo/player/HlsRendererBuilder;->url:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public buildRenderers(Lcom/synology/dsvideo/player/VideoPlayer;)V
    .locals 4

    .line 74
    new-instance v0, Lcom/synology/dsvideo/player/HlsRendererBuilder$AsyncRendererBuilder;

    iget-object v1, p0, Lcom/synology/dsvideo/player/HlsRendererBuilder;->context:Landroid/content/Context;

    iget-object v2, p0, Lcom/synology/dsvideo/player/HlsRendererBuilder;->userAgent:Ljava/lang/String;

    iget-object v3, p0, Lcom/synology/dsvideo/player/HlsRendererBuilder;->url:Ljava/lang/String;

    invoke-direct {v0, v1, v2, v3, p1}, Lcom/synology/dsvideo/player/HlsRendererBuilder$AsyncRendererBuilder;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/synology/dsvideo/player/VideoPlayer;)V

    iput-object v0, p0, Lcom/synology/dsvideo/player/HlsRendererBuilder;->currentAsyncBuilder:Lcom/synology/dsvideo/player/HlsRendererBuilder$AsyncRendererBuilder;

    .line 75
    invoke-virtual {v0}, Lcom/synology/dsvideo/player/HlsRendererBuilder$AsyncRendererBuilder;->init()V

    return-void
.end method

.method public cancel()V
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/synology/dsvideo/player/HlsRendererBuilder;->currentAsyncBuilder:Lcom/synology/dsvideo/player/HlsRendererBuilder$AsyncRendererBuilder;

    if-eqz v0, :cond_0

    .line 81
    invoke-virtual {v0}, Lcom/synology/dsvideo/player/HlsRendererBuilder$AsyncRendererBuilder;->cancel()V

    const/4 v0, 0x0

    .line 82
    iput-object v0, p0, Lcom/synology/dsvideo/player/HlsRendererBuilder;->currentAsyncBuilder:Lcom/synology/dsvideo/player/HlsRendererBuilder$AsyncRendererBuilder;

    :cond_0
    return-void
.end method
