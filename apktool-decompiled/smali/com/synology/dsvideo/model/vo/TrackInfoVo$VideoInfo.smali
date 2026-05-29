.class public Lcom/synology/dsvideo/model/vo/TrackInfoVo$VideoInfo;
.super Ljava/lang/Object;
.source "TrackInfoVo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/model/vo/TrackInfoVo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "VideoInfo"
.end annotation


# instance fields
.field profile:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getProfile()Ljava/lang/String;
    .locals 1

    .line 19
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/TrackInfoVo$VideoInfo;->profile:Ljava/lang/String;

    return-object v0
.end method
