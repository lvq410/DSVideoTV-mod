.class public Lcom/synology/dsvideo/model/GroupItems;
.super Lcom/synology/dsvideo/model/GeneralItems;
.source "GroupItems.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/synology/dsvideo/model/GeneralItems<",
        "Lcom/synology/dsvideo/model/GroupItem;",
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

.method public static createFromGroupListVo(Lcom/synology/dsvideo/model/vo/GroupListVo;Ljava/lang/String;Ljava/lang/String;)Lcom/synology/dsvideo/model/GroupItems;
    .locals 3

    .line 12
    new-instance v0, Lcom/synology/dsvideo/model/GroupItems;

    invoke-direct {v0}, Lcom/synology/dsvideo/model/GroupItems;-><init>()V

    .line 13
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/GroupListVo;->getGroups()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/synology/dsvideo/model/vo/GroupVo;

    .line 14
    invoke-static {v2, p1, p2}, Lcom/synology/dsvideo/model/GroupItem;->createFromGroupVo(Lcom/synology/dsvideo/model/vo/GroupVo;Ljava/lang/String;Ljava/lang/String;)Lcom/synology/dsvideo/model/GroupItem;

    move-result-object v2

    .line 15
    invoke-virtual {v0, v2}, Lcom/synology/dsvideo/model/GroupItems;->addItem(Ljava/lang/Object;)V

    goto :goto_0

    .line 17
    :cond_0
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/GroupListVo;->getOffset()I

    move-result p1

    iput p1, v0, Lcom/synology/dsvideo/model/GroupItems;->offset:I

    .line 18
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/GroupListVo;->getTotal()I

    move-result p0

    iput p0, v0, Lcom/synology/dsvideo/model/GroupItems;->total:I

    return-object v0
.end method
