.class public Lcom/synology/dsvideo/model/VideoItem;
.super Ljava/lang/Object;
.source "VideoItem.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/model/VideoItem$Additional;,
        Lcom/synology/dsvideo/model/VideoItem$File;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcom/synology/dsvideo/model/VideoItem;",
        ">;"
    }
.end annotation


# instance fields
.field private additional:Lcom/synology/dsvideo/model/VideoItem$Additional;

.field private backdropUrl:Ljava/lang/String;

.field private certificate:Ljava/lang/String;

.field private channel_name:Ljava/lang/String;

.field private date:Ljava/lang/String;

.field private episode:I

.field private id:Ljava/lang/String;

.field private isFromCollection:Z

.field private isPublicShare:Z

.field private lastWatchedId:Ljava/lang/String;

.field private last_watched:J

.field private libraryId:Ljava/lang/String;

.field private mapper_id:Ljava/lang/String;

.field private posterUrl:Ljava/lang/String;

.field private rating:F

.field private season:I

.field private tagline:Ljava/lang/String;

.field private title:Ljava/lang/String;

.field private tvshow_id:Ljava/lang/String;

.field private tvshow_mapper_id:Ljava/lang/String;

.field private type:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createFromVideoV2Vo(Lcom/synology/dsvideo/model/vo/VideoV2Vo;Ljava/lang/String;)Lcom/synology/dsvideo/model/VideoItem;
    .locals 4

    .line 48
    new-instance v0, Lcom/synology/dsvideo/model/VideoItem;

    invoke-direct {v0}, Lcom/synology/dsvideo/model/VideoItem;-><init>()V

    .line 49
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoV2Vo;->getId()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/synology/dsvideo/model/VideoItem;->id:Ljava/lang/String;

    .line 50
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoV2Vo;->getLibraryId()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/synology/dsvideo/model/VideoItem;->libraryId:Ljava/lang/String;

    .line 51
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoV2Vo;->getTitle()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/synology/dsvideo/model/VideoItem;->title:Ljava/lang/String;

    .line 52
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoV2Vo;->getTagline()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/synology/dsvideo/model/VideoItem;->tagline:Ljava/lang/String;

    .line 53
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoV2Vo;->getDate()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/synology/dsvideo/model/VideoItem;->date:Ljava/lang/String;

    .line 54
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoV2Vo;->getSeason()I

    move-result v1

    iput v1, v0, Lcom/synology/dsvideo/model/VideoItem;->season:I

    .line 55
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoV2Vo;->getEpisode()I

    move-result v1

    iput v1, v0, Lcom/synology/dsvideo/model/VideoItem;->episode:I

    .line 56
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoV2Vo;->getChannelName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/synology/dsvideo/model/VideoItem;->channel_name:Ljava/lang/String;

    .line 57
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoV2Vo;->getTVShowId()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/synology/dsvideo/model/VideoItem;->tvshow_id:Ljava/lang/String;

    .line 58
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoV2Vo;->getAdditional()Lcom/synology/dsvideo/model/vo/VideoV2Vo$Additional;

    move-result-object v1

    invoke-static {v1}, Lcom/synology/dsvideo/model/VideoItem$Additional;->createFromVideoV2Vo(Lcom/synology/dsvideo/model/vo/VideoV2Vo$Additional;)Lcom/synology/dsvideo/model/VideoItem$Additional;

    move-result-object v1

    iput-object v1, v0, Lcom/synology/dsvideo/model/VideoItem;->additional:Lcom/synology/dsvideo/model/VideoItem$Additional;

    .line 59
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoV2Vo;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    move-object v1, p1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoV2Vo;->getType()Ljava/lang/String;

    move-result-object v1

    :goto_0
    iput-object v1, v0, Lcom/synology/dsvideo/model/VideoItem;->type:Ljava/lang/String;

    .line 60
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoV2Vo;->getLastWatched()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/synology/dsvideo/model/VideoItem;->last_watched:J

    .line 61
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoV2Vo;->getCertificate()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/synology/dsvideo/model/VideoItem;->certificate:Ljava/lang/String;

    .line 62
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoV2Vo;->getMapperId()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/synology/dsvideo/model/VideoItem;->mapper_id:Ljava/lang/String;

    .line 63
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoV2Vo;->getTVShowMapperId()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/synology/dsvideo/model/VideoItem;->tvshow_mapper_id:Ljava/lang/String;

    .line 64
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoV2Vo;->getRating()F

    move-result v1

    iput v1, v0, Lcom/synology/dsvideo/model/VideoItem;->rating:F

    .line 65
    invoke-static {}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getInstance()Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object v1

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem;->getType()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getPosterUri(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/synology/dsvideo/model/VideoItem;->posterUrl:Ljava/lang/String;

    .line 66
    invoke-static {}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getInstance()Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object v1

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem;->getMapperId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getBackDropUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/synology/dsvideo/model/VideoItem;->backdropUrl:Ljava/lang/String;

    .line 67
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoV2Vo;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 68
    iput-object p1, v0, Lcom/synology/dsvideo/model/VideoItem;->type:Ljava/lang/String;

    const/4 p0, 0x0

    .line 69
    iput-boolean p0, v0, Lcom/synology/dsvideo/model/VideoItem;->isFromCollection:Z

    goto :goto_1

    .line 71
    :cond_1
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoV2Vo;->getType()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/synology/dsvideo/model/VideoItem;->type:Ljava/lang/String;

    const/4 p0, 0x1

    .line 72
    iput-boolean p0, v0, Lcom/synology/dsvideo/model/VideoItem;->isFromCollection:Z

    :goto_1
    return-object v0
.end method


# virtual methods
.method public compareTo(Lcom/synology/dsvideo/model/VideoItem;)I
    .locals 1

    .line 79
    iget v0, p0, Lcom/synology/dsvideo/model/VideoItem;->episode:I

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItem;->getEpisode()I

    move-result p1

    sub-int/2addr v0, p1

    return v0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 24
    check-cast p1, Lcom/synology/dsvideo/model/VideoItem;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/model/VideoItem;->compareTo(Lcom/synology/dsvideo/model/VideoItem;)I

    move-result p1

    return p1
.end method

.method public getAdditional()Lcom/synology/dsvideo/model/VideoItem$Additional;
    .locals 1

    .line 119
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem;->additional:Lcom/synology/dsvideo/model/VideoItem$Additional;

    return-object v0
.end method

.method public getBackdropUrl()Ljava/lang/String;
    .locals 1

    .line 179
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem;->backdropUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getCertificate()Ljava/lang/String;
    .locals 1

    .line 135
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem;->certificate:Ljava/lang/String;

    return-object v0
.end method

.method public getChannelName()Ljava/lang/String;
    .locals 1

    .line 111
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem;->channel_name:Ljava/lang/String;

    return-object v0
.end method

.method public getDate()Ljava/lang/String;
    .locals 1

    .line 99
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem;->date:Ljava/lang/String;

    return-object v0
.end method

.method public getDescription()Ljava/lang/String;
    .locals 3

    const-string v0, "tvshow_episode"

    .line 227
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/VideoItem;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 228
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/VideoItem;->getEpisode()I

    move-result v0

    if-lez v0, :cond_0

    .line 229
    invoke-static {}, Lcom/synology/dsvideo/App;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f10003f

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 230
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/VideoItem;->getEpisode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "{0}"

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 231
    :cond_0
    invoke-static {}, Lcom/synology/dsvideo/App;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f100197

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    .line 233
    :cond_1
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/VideoItem;->getDate()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDisplayTitle()Ljava/lang/String;
    .locals 2

    const-string v0, "tvshow_episode"

    .line 218
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/VideoItem;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 219
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/VideoItem;->getTagline()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/VideoItem;->getTitle()Ljava/lang/String;

    move-result-object v0

    .line 220
    :goto_0
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 221
    invoke-static {}, Lcom/synology/dsvideo/App;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f100197

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    :cond_1
    return-object v0
.end method

.method public getEpisode()I
    .locals 1

    .line 107
    iget v0, p0, Lcom/synology/dsvideo/model/VideoItem;->episode:I

    return v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 83
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getLastWatched()J
    .locals 2

    .line 131
    iget-wide v0, p0, Lcom/synology/dsvideo/model/VideoItem;->last_watched:J

    return-wide v0
.end method

.method public getLibraryId()Ljava/lang/String;
    .locals 1

    .line 87
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem;->libraryId:Ljava/lang/String;

    return-object v0
.end method

.method public getMapperId()Ljava/lang/String;
    .locals 2

    const-string v0, "tvshow_episode"

    .line 191
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/VideoItem;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 192
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem;->tvshow_mapper_id:Ljava/lang/String;

    return-object v0

    .line 194
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem;->mapper_id:Ljava/lang/String;

    return-object v0
.end method

.method public getPosterUrl()Ljava/lang/String;
    .locals 1

    .line 175
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem;->posterUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getRating()F
    .locals 3

    .line 162
    iget v0, p0, Lcom/synology/dsvideo/model/VideoItem;->rating:F

    const/high16 v1, -0x40800000    # -1.0f

    cmpl-float v2, v0, v1

    if-eqz v2, :cond_0

    return v0

    .line 167
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem;->additional:Lcom/synology/dsvideo/model/VideoItem$Additional;

    if-eqz v0, :cond_1

    .line 168
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem$Additional;->getRating()F

    move-result v0

    return v0

    :cond_1
    return v1
.end method

.method public getSeason()I
    .locals 1

    .line 103
    iget v0, p0, Lcom/synology/dsvideo/model/VideoItem;->season:I

    return v0
.end method

.method public getTVShowId()Ljava/lang/String;
    .locals 1

    .line 115
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem;->tvshow_id:Ljava/lang/String;

    return-object v0
.end method

.method public getTagline()Ljava/lang/String;
    .locals 1

    .line 95
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem;->tagline:Ljava/lang/String;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem;->title:Ljava/lang/String;

    return-object v0
.end method

.method public getType()Ljava/lang/String;
    .locals 1

    .line 127
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem;->type:Ljava/lang/String;

    return-object v0
.end method

.method public getWatchRatio()F
    .locals 1

    .line 145
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem;->additional:Lcom/synology/dsvideo/model/VideoItem$Additional;

    if-eqz v0, :cond_0

    .line 146
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem$Additional;->getWatchRatio()F

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isFromCollection()Z
    .locals 1

    .line 206
    iget-boolean v0, p0, Lcom/synology/dsvideo/model/VideoItem;->isFromCollection:Z

    return v0
.end method

.method public isLastWatchedVideoInTVShow()Z
    .locals 2

    .line 214
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem;->id:Ljava/lang/String;

    iget-object v1, p0, Lcom/synology/dsvideo/model/VideoItem;->lastWatchedId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public isPublicShare()Z
    .locals 1

    .line 202
    iget-boolean v0, p0, Lcom/synology/dsvideo/model/VideoItem;->isPublicShare:Z

    return v0
.end method

.method public isUnWatched()Z
    .locals 2

    .line 152
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem;->additional:Lcom/synology/dsvideo/model/VideoItem$Additional;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem$Additional;->getWatchRatio()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isWatched()Z
    .locals 2

    .line 156
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem;->additional:Lcom/synology/dsvideo/model/VideoItem$Additional;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem$Additional;->getWatchRatio()F

    move-result v0

    # [MOD] 判断阈值改为 > 0：有任何进度都算"已观看"，避免自动播放过的集按钮文案仍为"标记为已观看"
    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public setAdditional(Lcom/synology/dsvideo/model/VideoItem$Additional;)V
    .locals 0

    .line 123
    iput-object p1, p0, Lcom/synology/dsvideo/model/VideoItem;->additional:Lcom/synology/dsvideo/model/VideoItem$Additional;

    return-void
.end method

.method public setIsPublicShare(Z)V
    .locals 0

    .line 198
    iput-boolean p1, p0, Lcom/synology/dsvideo/model/VideoItem;->isPublicShare:Z

    return-void
.end method

.method public setLastWatchedId(Ljava/lang/String;)V
    .locals 0

    .line 210
    iput-object p1, p0, Lcom/synology/dsvideo/model/VideoItem;->lastWatchedId:Ljava/lang/String;

    return-void
.end method

.method public setWatchRatio(F)V
    .locals 1

    .line 139
    iget-object v0, p0, Lcom/synology/dsvideo/model/VideoItem;->additional:Lcom/synology/dsvideo/model/VideoItem$Additional;

    if-eqz v0, :cond_0

    .line 140
    invoke-virtual {v0, p1}, Lcom/synology/dsvideo/model/VideoItem$Additional;->setWatchRatio(F)V

    :cond_0
    return-void
.end method
