.class public Lcom/synology/dsvideo/model/vo/GroupVo;
.super Ljava/lang/Object;
.source "GroupVo.java"


# instance fields
.field private preview_video:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/vo/PreviewVideo;",
            ">;"
        }
    .end annotation
.end field

.field private title:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getPreviewUrls(Ljava/lang/String;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 27
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/GroupVo;->preview_video:Ljava/util/List;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 30
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 31
    :goto_0
    iget-object v2, p0, Lcom/synology/dsvideo/model/vo/GroupVo;->preview_video:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 32
    iget-object v2, p0, Lcom/synology/dsvideo/model/vo/GroupVo;->preview_video:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/synology/dsvideo/model/vo/PreviewVideo;

    .line 33
    invoke-virtual {v2}, Lcom/synology/dsvideo/model/vo/PreviewVideo;->getType()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    move-object v3, p1

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Lcom/synology/dsvideo/model/vo/PreviewVideo;->getType()Ljava/lang/String;

    move-result-object v3

    .line 34
    :goto_1
    invoke-static {}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getInstance()Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object v4

    invoke-virtual {v2}, Lcom/synology/dsvideo/model/vo/PreviewVideo;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2, v3}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getPosterUri(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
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

    .line 23
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/GroupVo;->preview_video:Ljava/util/List;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 15
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/GroupVo;->title:Ljava/lang/String;

    return-object v0
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 19
    iput-object p1, p0, Lcom/synology/dsvideo/model/vo/GroupVo;->title:Ljava/lang/String;

    return-void
.end method
