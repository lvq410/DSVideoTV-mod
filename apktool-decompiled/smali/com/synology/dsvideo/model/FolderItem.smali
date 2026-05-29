.class public Lcom/synology/dsvideo/model/FolderItem;
.super Ljava/lang/Object;
.source "FolderItem.java"


# static fields
.field public static final FOLDER:Ljava/lang/String; = "folder"


# instance fields
.field fileCount:I

.field folderId:Ljava/lang/String;

.field posterUrl:Ljava/lang/String;

.field previewUrls:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field title:Ljava/lang/String;

.field type:Ljava/lang/String;

.field videoId:Ljava/lang/String;

.field videoType:Ljava/lang/String;

.field watchRatio:F


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createFolderItem(Lcom/synology/dsvideo/model/vo/FolderContent;Ljava/lang/String;)Lcom/synology/dsvideo/model/FolderItem;
    .locals 5

    .line 28
    new-instance v0, Lcom/synology/dsvideo/model/FolderItem;

    invoke-direct {v0}, Lcom/synology/dsvideo/model/FolderItem;-><init>()V

    .line 29
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/FolderContent;->getType()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/synology/dsvideo/model/FolderItem;->type:Ljava/lang/String;

    .line 30
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/FolderContent;->getId()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/synology/dsvideo/model/FolderItem;->folderId:Ljava/lang/String;

    .line 31
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/FolderContent;->getTitle()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/synology/dsvideo/model/FolderItem;->title:Ljava/lang/String;

    .line 32
    iput-object p1, v0, Lcom/synology/dsvideo/model/FolderItem;->videoType:Ljava/lang/String;

    .line 33
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/FolderContent;->getFileCount()I

    move-result v1

    iput v1, v0, Lcom/synology/dsvideo/model/FolderItem;->fileCount:I

    .line 34
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/FolderContent;->getWatchRatio()F

    move-result v1

    iput v1, v0, Lcom/synology/dsvideo/model/FolderItem;->watchRatio:F

    .line 35
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/FolderContent;->getVideoId()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/synology/dsvideo/model/FolderItem;->videoId:Ljava/lang/String;

    .line 36
    invoke-static {}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getInstance()Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object v1

    iget-object v2, v0, Lcom/synology/dsvideo/model/FolderItem;->videoId:Ljava/lang/String;

    invoke-virtual {v1, v2, p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getPosterUri(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/synology/dsvideo/model/FolderItem;->posterUrl:Ljava/lang/String;

    .line 37
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/FolderContent;->getPreviewVideos()Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 39
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/synology/dsvideo/model/FolderItem;->previewUrls:Ljava/util/List;

    const/4 v1, 0x0

    .line 40
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 41
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/synology/dsvideo/model/vo/PreviewVideo;

    .line 42
    iget-object v3, v0, Lcom/synology/dsvideo/model/FolderItem;->previewUrls:Ljava/util/List;

    invoke-static {}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getInstance()Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object v4

    invoke-virtual {v2}, Lcom/synology/dsvideo/model/vo/PreviewVideo;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2, p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getPosterUri(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method


# virtual methods
.method public getFileCount()I
    .locals 1

    .line 65
    iget v0, p0, Lcom/synology/dsvideo/model/FolderItem;->fileCount:I

    return v0
.end method

.method public getFolderId()Ljava/lang/String;
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/synology/dsvideo/model/FolderItem;->folderId:Ljava/lang/String;

    return-object v0
.end method

.method public getPosterUrl()Ljava/lang/String;
    .locals 1

    .line 89
    iget-object v0, p0, Lcom/synology/dsvideo/model/FolderItem;->posterUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getPreviewUrls()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 85
    iget-object v0, p0, Lcom/synology/dsvideo/model/FolderItem;->previewUrls:Ljava/util/List;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 61
    iget-object v0, p0, Lcom/synology/dsvideo/model/FolderItem;->title:Ljava/lang/String;

    return-object v0
.end method

.method public getType()Ljava/lang/String;
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/synology/dsvideo/model/FolderItem;->type:Ljava/lang/String;

    return-object v0
.end method

.method public getVideoId()Ljava/lang/String;
    .locals 1

    .line 73
    iget-object v0, p0, Lcom/synology/dsvideo/model/FolderItem;->videoId:Ljava/lang/String;

    return-object v0
.end method

.method public getVideoType()Ljava/lang/String;
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/synology/dsvideo/model/FolderItem;->videoType:Ljava/lang/String;

    return-object v0
.end method

.method public getWatchRatio()F
    .locals 1

    .line 77
    iget v0, p0, Lcom/synology/dsvideo/model/FolderItem;->watchRatio:F

    return v0
.end method

.method public isFolder()Z
    .locals 2

    const-string v0, "folder"

    .line 53
    iget-object v1, p0, Lcom/synology/dsvideo/model/FolderItem;->type:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public isUnWatched()Z
    .locals 2

    .line 81
    iget v0, p0, Lcom/synology/dsvideo/model/FolderItem;->watchRatio:F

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
