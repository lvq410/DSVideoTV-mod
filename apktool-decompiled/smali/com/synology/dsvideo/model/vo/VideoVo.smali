.class public Lcom/synology/dsvideo/model/vo/VideoVo;
.super Ljava/lang/Object;
.source "VideoVo.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/model/vo/VideoVo$Extra;,
        Lcom/synology/dsvideo/model/vo/VideoVo$FileVo;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcom/synology/dsvideo/model/vo/VideoVo;",
        ">;"
    }
.end annotation


# instance fields
.field private channel_name:Ljava/lang/String;

.field private episode:I

.field private id:Ljava/lang/String;

.field private last_watched:J

.field private library_id:Ljava/lang/String;

.field private mapper_id:Ljava/lang/String;

.field private original_available:Ljava/lang/String;

.field private record_date:Ljava/lang/String;

.field private season:I

.field private tagline:Ljava/lang/String;

.field private time:Ljava/lang/String;

.field private title:Ljava/lang/String;

.field private tvshow_id:Ljava/lang/String;

.field private tvshow_mapper_id:Ljava/lang/String;

.field private type:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compareTo(Lcom/synology/dsvideo/model/vo/VideoVo;)I
    .locals 1

    .line 17
    iget v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo;->episode:I

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/VideoVo;->getEpisode()I

    move-result p1

    sub-int/2addr v0, p1

    return v0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 13
    check-cast p1, Lcom/synology/dsvideo/model/vo/VideoVo;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/model/vo/VideoVo;->compareTo(Lcom/synology/dsvideo/model/vo/VideoVo;)I

    move-result p1

    return p1
.end method

.method public getChannelName()Ljava/lang/String;
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo;->channel_name:Ljava/lang/String;

    return-object v0
.end method

.method public getDate()Ljava/lang/String;
    .locals 2

    .line 56
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo;->original_available:Ljava/lang/String;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 58
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo;->record_date:Ljava/lang/String;

    if-eqz v0, :cond_1

    goto :goto_0

    .line 60
    :cond_1
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo;->time:Ljava/lang/String;

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_3

    const-string v1, "0"

    .line 63
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 64
    :cond_3
    invoke-static {}, Lcom/synology/dsvideo/App;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f100197

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    :cond_4
    return-object v0
.end method

.method public getEpisode()I
    .locals 1

    .line 77
    iget v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo;->episode:I

    return v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 22
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getLastWatched()J
    .locals 2

    .line 103
    iget-wide v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo;->last_watched:J

    return-wide v0
.end method

.method public getLibraryId()Ljava/lang/String;
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo;->library_id:Ljava/lang/String;

    return-object v0
.end method

.method public getMapperId()Ljava/lang/String;
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo;->mapper_id:Ljava/lang/String;

    return-object v0
.end method

.method public getSeason()I
    .locals 1

    .line 72
    iget v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo;->season:I

    return v0
.end method

.method public getTVShowId()Ljava/lang/String;
    .locals 1

    .line 92
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo;->tvshow_id:Ljava/lang/String;

    return-object v0
.end method

.method public getTVShowMapperId()Ljava/lang/String;
    .locals 1

    .line 87
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo;->tvshow_mapper_id:Ljava/lang/String;

    return-object v0
.end method

.method public getTagline()Ljava/lang/String;
    .locals 1

    .line 37
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo;->tagline:Ljava/lang/String;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 27
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo;->title:Ljava/lang/String;

    return-object v0
.end method

.method public getType()Ljava/lang/String;
    .locals 1

    .line 98
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoVo;->type:Ljava/lang/String;

    return-object v0
.end method
