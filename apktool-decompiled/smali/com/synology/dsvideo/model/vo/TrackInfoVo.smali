.class public Lcom/synology/dsvideo/model/vo/TrackInfoVo;
.super Ljava/lang/Object;
.source "TrackInfoVo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/model/vo/TrackInfoVo$VideoInfo;,
        Lcom/synology/dsvideo/model/vo/TrackInfoVo$AudioInfo;
    }
.end annotation


# instance fields
.field private audio:[Lcom/synology/dsvideo/model/vo/TrackInfoVo$AudioInfo;

.field private video:[Lcom/synology/dsvideo/model/vo/TrackInfoVo$VideoInfo;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getVideo()Lcom/synology/dsvideo/model/vo/TrackInfoVo$VideoInfo;
    .locals 2

    .line 8
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/TrackInfoVo;->video:[Lcom/synology/dsvideo/model/vo/TrackInfoVo$VideoInfo;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    return-object v0
.end method
