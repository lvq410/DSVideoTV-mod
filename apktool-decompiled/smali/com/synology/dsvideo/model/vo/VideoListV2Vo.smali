.class public Lcom/synology/dsvideo/model/vo/VideoListV2Vo;
.super Ljava/lang/Object;
.source "VideoListV2Vo.java"


# instance fields
.field private episode:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/vo/VideoV2Vo;",
            ">;"
        }
    .end annotation
.end field

.field private episodes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/vo/VideoV2Vo;",
            ">;"
        }
    .end annotation
.end field

.field private movie:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/vo/VideoV2Vo;",
            ">;"
        }
    .end annotation
.end field

.field private movies:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/vo/VideoV2Vo;",
            ">;"
        }
    .end annotation
.end field

.field private offset:I

.field private recording:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/vo/VideoV2Vo;",
            ">;"
        }
    .end annotation
.end field

.field private recordings:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/vo/VideoV2Vo;",
            ">;"
        }
    .end annotation
.end field

.field private total:I

.field private tvshow:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/vo/VideoV2Vo;",
            ">;"
        }
    .end annotation
.end field

.field private tvshows:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/vo/VideoV2Vo;",
            ">;"
        }
    .end annotation
.end field

.field private video:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/vo/VideoV2Vo;",
            ">;"
        }
    .end annotation
.end field

.field private videos:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/vo/VideoV2Vo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getOffset()I
    .locals 1

    .line 53
    iget v0, p0, Lcom/synology/dsvideo/model/vo/VideoListV2Vo;->offset:I

    return v0
.end method

.method public getTotal()I
    .locals 1

    .line 59
    iget v0, p0, Lcom/synology/dsvideo/model/vo/VideoListV2Vo;->total:I

    return v0
.end method

.method public getVideos()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/vo/VideoV2Vo;",
            ">;"
        }
    .end annotation

    .line 26
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoListV2Vo;->movies:Ljava/util/List;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 28
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoListV2Vo;->tvshows:Ljava/util/List;

    if-eqz v0, :cond_1

    goto :goto_0

    .line 30
    :cond_1
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoListV2Vo;->videos:Ljava/util/List;

    if-eqz v0, :cond_2

    goto :goto_0

    .line 32
    :cond_2
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoListV2Vo;->recordings:Ljava/util/List;

    if-eqz v0, :cond_3

    goto :goto_0

    .line 34
    :cond_3
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoListV2Vo;->episodes:Ljava/util/List;

    if-eqz v0, :cond_4

    goto :goto_0

    .line 36
    :cond_4
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoListV2Vo;->movie:Ljava/util/List;

    if-eqz v0, :cond_5

    goto :goto_0

    .line 38
    :cond_5
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoListV2Vo;->tvshow:Ljava/util/List;

    if-eqz v0, :cond_6

    goto :goto_0

    .line 40
    :cond_6
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoListV2Vo;->video:Ljava/util/List;

    if-eqz v0, :cond_7

    goto :goto_0

    .line 42
    :cond_7
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoListV2Vo;->recording:Ljava/util/List;

    if-eqz v0, :cond_8

    goto :goto_0

    .line 44
    :cond_8
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoListV2Vo;->episode:Ljava/util/List;

    if-eqz v0, :cond_9

    goto :goto_0

    :cond_9
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method
