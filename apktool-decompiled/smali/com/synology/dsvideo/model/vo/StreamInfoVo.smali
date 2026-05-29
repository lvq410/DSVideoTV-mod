.class public Lcom/synology/dsvideo/model/vo/StreamInfoVo;
.super Ljava/lang/Object;
.source "StreamInfoVo.java"


# instance fields
.field private format:Ljava/lang/String;

.field private stream_id:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getFormat()Ljava/lang/String;
    .locals 1

    .line 7
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/StreamInfoVo;->format:Ljava/lang/String;

    return-object v0
.end method

.method public getStreamId()Ljava/lang/String;
    .locals 1

    .line 13
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/StreamInfoVo;->stream_id:Ljava/lang/String;

    return-object v0
.end method
