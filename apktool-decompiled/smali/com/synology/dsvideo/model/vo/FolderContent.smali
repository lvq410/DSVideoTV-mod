.class public Lcom/synology/dsvideo/model/vo/FolderContent;
.super Ljava/lang/Object;
.source "FolderContent.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/model/vo/FolderContent$Addition;
    }
.end annotation


# instance fields
.field additional:Lcom/synology/dsvideo/model/vo/FolderContent$Addition;

.field file_count:I

.field id:Ljava/lang/String;

.field path:Ljava/lang/String;

.field preview_video:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/vo/PreviewVideo;",
            ">;"
        }
    .end annotation
.end field

.field sharepath:Ljava/lang/String;

.field title:Ljava/lang/String;

.field type:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAddition()Lcom/synology/dsvideo/model/vo/FolderContent$Addition;
    .locals 1

    .line 35
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/FolderContent;->additional:Lcom/synology/dsvideo/model/vo/FolderContent$Addition;

    return-object v0
.end method

.method public getFileCount()I
    .locals 1

    .line 31
    iget v0, p0, Lcom/synology/dsvideo/model/vo/FolderContent;->file_count:I

    return v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 23
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/FolderContent;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getPreviewVideos()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/vo/PreviewVideo;",
            ">;"
        }
    .end annotation

    .line 53
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/FolderContent;->preview_video:Ljava/util/List;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 27
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/FolderContent;->title:Ljava/lang/String;

    return-object v0
.end method

.method public getType()Ljava/lang/String;
    .locals 1

    .line 19
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/FolderContent;->type:Ljava/lang/String;

    return-object v0
.end method

.method public getVideoId()Ljava/lang/String;
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/FolderContent;->additional:Lcom/synology/dsvideo/model/vo/FolderContent$Addition;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/FolderContent$Addition;->getVideo()Lcom/synology/dsvideo/model/vo/VideoV2Vo;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 47
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/FolderContent;->additional:Lcom/synology/dsvideo/model/vo/FolderContent$Addition;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/FolderContent$Addition;->getVideo()Lcom/synology/dsvideo/model/vo/VideoV2Vo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/VideoV2Vo;->getId()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getWatchRatio()F
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/FolderContent;->additional:Lcom/synology/dsvideo/model/vo/FolderContent$Addition;

    if-eqz v0, :cond_0

    .line 40
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/FolderContent$Addition;->getWatchedRatio()F

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
