.class public abstract Lcom/synology/dsvideo/model/vo/prarms/AbsTranscodeParam;
.super Ljava/lang/Object;
.source "AbsTranscodeParam.java"


# instance fields
.field private audio_format:Ljava/lang/String;

.field private audio_track:I

.field private device:Ljava/lang/String;

.field private subtitle_id:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAudioFormat()Ljava/lang/String;
    .locals 1

    .line 34
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/prarms/AbsTranscodeParam;->audio_format:Ljava/lang/String;

    return-object v0
.end method

.method public getAudioTrack()I
    .locals 1

    .line 10
    iget v0, p0, Lcom/synology/dsvideo/model/vo/prarms/AbsTranscodeParam;->audio_track:I

    return v0
.end method

.method public getDevice()Ljava/lang/String;
    .locals 1

    .line 26
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/prarms/AbsTranscodeParam;->device:Ljava/lang/String;

    return-object v0
.end method

.method public getSubtitleId()Ljava/lang/String;
    .locals 1

    .line 18
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/prarms/AbsTranscodeParam;->subtitle_id:Ljava/lang/String;

    return-object v0
.end method

.method public setAudioFormat(Ljava/lang/String;)V
    .locals 0

    .line 38
    iput-object p1, p0, Lcom/synology/dsvideo/model/vo/prarms/AbsTranscodeParam;->audio_format:Ljava/lang/String;

    return-void
.end method

.method public setAudioTrack(I)V
    .locals 0

    .line 14
    iput p1, p0, Lcom/synology/dsvideo/model/vo/prarms/AbsTranscodeParam;->audio_track:I

    return-void
.end method

.method public setDevice(Ljava/lang/String;)V
    .locals 0

    .line 30
    iput-object p1, p0, Lcom/synology/dsvideo/model/vo/prarms/AbsTranscodeParam;->device:Ljava/lang/String;

    return-void
.end method

.method public setSubtitleId(Ljava/lang/String;)V
    .locals 0

    .line 22
    iput-object p1, p0, Lcom/synology/dsvideo/model/vo/prarms/AbsTranscodeParam;->subtitle_id:Ljava/lang/String;

    return-void
.end method
