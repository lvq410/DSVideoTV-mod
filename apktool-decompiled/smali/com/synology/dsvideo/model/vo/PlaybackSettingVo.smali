.class public Lcom/synology/dsvideo/model/vo/PlaybackSettingVo;
.super Ljava/lang/Object;
.source "PlaybackSettingVo.java"


# static fields
.field public static final AUTO_DOWNLOAD_SUBTITLE_ID:Ljava/lang/String; = "discover"

.field private static final INIT_STATE:Ljava/lang/String; = "__init_state__"


# instance fields
.field private audio_track:Ljava/lang/String;

.field private subtitle_id:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "__init_state__"

    .line 10
    iput-object v0, p0, Lcom/synology/dsvideo/model/vo/PlaybackSettingVo;->subtitle_id:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getAudioTrack()Ljava/lang/String;
    .locals 1

    .line 26
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/PlaybackSettingVo;->audio_track:Ljava/lang/String;

    return-object v0
.end method

.method public getSubtitleId()Ljava/lang/String;
    .locals 1

    .line 14
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/PlaybackSettingVo;->subtitle_id:Ljava/lang/String;

    return-object v0
.end method

.method public isShowSubtitle()Z
    .locals 1

    .line 18
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/PlaybackSettingVo;->subtitle_id:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public neverSelectSubtitle()Z
    .locals 2

    const-string v0, "__init_state__"

    .line 22
    iget-object v1, p0, Lcom/synology/dsvideo/model/vo/PlaybackSettingVo;->subtitle_id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method
