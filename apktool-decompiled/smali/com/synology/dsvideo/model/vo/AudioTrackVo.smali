.class public Lcom/synology/dsvideo/model/vo/AudioTrackVo;
.super Ljava/lang/Object;
.source "AudioTrackVo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;
    }
.end annotation


# instance fields
.field trackinfo:[Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getTracks()[Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;
    .locals 1

    .line 12
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/AudioTrackVo;->trackinfo:[Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    return-object v0
.end method
