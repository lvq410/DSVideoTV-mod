.class public Lcom/synology/dsvideo/model/FolderItems;
.super Lcom/synology/dsvideo/model/GeneralItems;
.source "FolderItems.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/synology/dsvideo/model/GeneralItems<",
        "Lcom/synology/dsvideo/model/FolderItem;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Lcom/synology/dsvideo/model/GeneralItems;-><init>()V

    return-void
.end method

.method public static createFromFolderContent(Lcom/synology/dsvideo/model/vo/FolderContentVo;Ljava/lang/String;)Lcom/synology/dsvideo/model/FolderItems;
    .locals 3

    .line 12
    new-instance v0, Lcom/synology/dsvideo/model/FolderItems;

    invoke-direct {v0}, Lcom/synology/dsvideo/model/FolderItems;-><init>()V

    .line 13
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/FolderContentVo;->getFolderContents()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/synology/dsvideo/model/vo/FolderContent;

    .line 14
    invoke-static {v2, p1}, Lcom/synology/dsvideo/model/FolderItem;->createFolderItem(Lcom/synology/dsvideo/model/vo/FolderContent;Ljava/lang/String;)Lcom/synology/dsvideo/model/FolderItem;

    move-result-object v2

    .line 15
    invoke-virtual {v0, v2}, Lcom/synology/dsvideo/model/FolderItems;->addItem(Ljava/lang/Object;)V

    goto :goto_0

    .line 17
    :cond_0
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/FolderContentVo;->getOffset()I

    move-result p1

    iput p1, v0, Lcom/synology/dsvideo/model/FolderItems;->offset:I

    .line 18
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/FolderContentVo;->getTotal()I

    move-result p0

    iput p0, v0, Lcom/synology/dsvideo/model/FolderItems;->total:I

    return-object v0
.end method
