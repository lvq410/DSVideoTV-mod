.class public Lcom/synology/dsvideo/model/VideoItems;
.super Lcom/synology/dsvideo/model/GeneralItems;
.source "VideoItems.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/synology/dsvideo/model/GeneralItems<",
        "Lcom/synology/dsvideo/model/VideoItem;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Lcom/synology/dsvideo/model/GeneralItems;-><init>()V

    return-void
.end method

.method public static createFromVideoListV2Vo(Lcom/synology/dsvideo/model/vo/VideoListV2Vo;Ljava/lang/String;)Lcom/synology/dsvideo/model/VideoItems;
    .locals 3

    .line 9
    new-instance v0, Lcom/synology/dsvideo/model/VideoItems;

    invoke-direct {v0}, Lcom/synology/dsvideo/model/VideoItems;-><init>()V

    .line 10
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoListV2Vo;->getVideos()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/synology/dsvideo/model/vo/VideoV2Vo;

    .line 11
    invoke-static {v2, p1}, Lcom/synology/dsvideo/model/VideoItem;->createFromVideoV2Vo(Lcom/synology/dsvideo/model/vo/VideoV2Vo;Ljava/lang/String;)Lcom/synology/dsvideo/model/VideoItem;

    move-result-object v2

    .line 12
    invoke-virtual {v0, v2}, Lcom/synology/dsvideo/model/VideoItems;->addItem(Ljava/lang/Object;)V

    goto :goto_0

    .line 14
    :cond_0
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoListV2Vo;->getOffset()I

    move-result p1

    iput p1, v0, Lcom/synology/dsvideo/model/VideoItems;->offset:I

    .line 15
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/VideoListV2Vo;->getTotal()I

    move-result p0

    iput p0, v0, Lcom/synology/dsvideo/model/VideoItems;->total:I

    return-object v0
.end method
