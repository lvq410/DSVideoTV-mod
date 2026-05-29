.class public Lcom/synology/dsvideo/model/vo/CollectionListVo;
.super Lcom/synology/dsvideo/model/GeneralItems;
.source "CollectionListVo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionFilterInfo;,
        Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionShareInfo;,
        Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionAdditional;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/synology/dsvideo/model/GeneralItems<",
        "Lcom/synology/dsvideo/model/vo/Collection;",
        ">;"
    }
.end annotation


# instance fields
.field collections:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/vo/Collection;",
            ">;"
        }
    .end annotation
.end field

.field isBuildInRemoved:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 8
    invoke-direct {p0}, Lcom/synology/dsvideo/model/GeneralItems;-><init>()V

    const/4 v0, 0x0

    .line 20
    iput-boolean v0, p0, Lcom/synology/dsvideo/model/vo/CollectionListVo;->isBuildInRemoved:Z

    return-void
.end method

.method private bringBuildInToFront()V
    .locals 7

    .line 37
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/CollectionListVo;->collections:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move-object v2, v1

    move-object v3, v2

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/synology/dsvideo/model/vo/Collection;

    .line 38
    invoke-virtual {v4}, Lcom/synology/dsvideo/model/vo/Collection;->getTitle()Ljava/lang/String;

    move-result-object v5

    const-string v6, "syno_favorite"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    move-object v3, v4

    goto :goto_0

    .line 40
    :cond_1
    invoke-virtual {v4}, Lcom/synology/dsvideo/model/vo/Collection;->getTitle()Ljava/lang/String;

    move-result-object v5

    const-string v6, "syno_watchlist"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    move-object v2, v4

    goto :goto_0

    .line 42
    :cond_2
    invoke-virtual {v4}, Lcom/synology/dsvideo/model/vo/Collection;->getTitle()Ljava/lang/String;

    move-result-object v5

    const-string v6, "syno_default_shared"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    move-object v1, v4

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    if-eqz v1, :cond_4

    .line 47
    iget-object v4, p0, Lcom/synology/dsvideo/model/vo/CollectionListVo;->collections:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 48
    iget-object v4, p0, Lcom/synology/dsvideo/model/vo/CollectionListVo;->collections:Ljava/util/List;

    invoke-interface {v4, v0, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    :cond_4
    if-eqz v2, :cond_5

    .line 51
    iget-object v1, p0, Lcom/synology/dsvideo/model/vo/CollectionListVo;->collections:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 52
    iget-object v1, p0, Lcom/synology/dsvideo/model/vo/CollectionListVo;->collections:Ljava/util/List;

    invoke-interface {v1, v0, v2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    :cond_5
    if-eqz v3, :cond_6

    .line 55
    iget-object v1, p0, Lcom/synology/dsvideo/model/vo/CollectionListVo;->collections:Ljava/util/List;

    invoke-interface {v1, v3}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 56
    iget-object v1, p0, Lcom/synology/dsvideo/model/vo/CollectionListVo;->collections:Ljava/util/List;

    invoke-interface {v1, v0, v3}, Ljava/util/List;->add(ILjava/lang/Object;)V

    :cond_6
    return-void
.end method


# virtual methods
.method public addCollection(Lcom/synology/dsvideo/model/vo/Collection;)V
    .locals 1

    .line 23
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/CollectionListVo;->collections:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 24
    iget p1, p0, Lcom/synology/dsvideo/model/vo/CollectionListVo;->total:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/synology/dsvideo/model/vo/CollectionListVo;->total:I

    .line 25
    iget-object p1, p0, Lcom/synology/dsvideo/model/vo/CollectionListVo;->collections:Ljava/util/List;

    invoke-static {p1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 26
    iget-boolean p1, p0, Lcom/synology/dsvideo/model/vo/CollectionListVo;->isBuildInRemoved:Z

    if-nez p1, :cond_0

    .line 27
    invoke-direct {p0}, Lcom/synology/dsvideo/model/vo/CollectionListVo;->bringBuildInToFront()V

    :cond_0
    return-void
.end method

.method public getCollections()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/vo/Collection;",
            ">;"
        }
    .end annotation

    .line 13
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/CollectionListVo;->collections:Ljava/util/List;

    return-object v0
.end method

.method public getItems()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/vo/Collection;",
            ">;"
        }
    .end annotation

    .line 17
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/CollectionListVo;->collections:Ljava/util/List;

    return-object v0
.end method

.method public removeBuildInCollection()V
    .locals 5

    .line 72
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/CollectionListVo;->collections:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 73
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    .line 74
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/synology/dsvideo/model/vo/Collection;

    .line 75
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/Collection;->getTitle()Ljava/lang/String;

    move-result-object v3

    const-string v4, "syno_favorite"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/Collection;->getTitle()Ljava/lang/String;

    move-result-object v3

    const-string v4, "syno_watchlist"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 76
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/Collection;->getTitle()Ljava/lang/String;

    move-result-object v1

    const-string v3, "syno_default_shared"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 77
    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    .line 78
    iget v1, p0, Lcom/synology/dsvideo/model/vo/CollectionListVo;->total:I

    sub-int/2addr v1, v2

    iput v1, p0, Lcom/synology/dsvideo/model/vo/CollectionListVo;->total:I

    goto :goto_0

    .line 81
    :cond_2
    iput-boolean v2, p0, Lcom/synology/dsvideo/model/vo/CollectionListVo;->isBuildInRemoved:Z

    return-void
.end method

.method public removeShareList()V
    .locals 3

    .line 61
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/CollectionListVo;->collections:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 62
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 63
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/synology/dsvideo/model/vo/Collection;

    .line 64
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/Collection;->getTitle()Ljava/lang/String;

    move-result-object v1

    const-string v2, "syno_default_shared"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 65
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    .line 66
    iget v1, p0, Lcom/synology/dsvideo/model/vo/CollectionListVo;->total:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/synology/dsvideo/model/vo/CollectionListVo;->total:I

    goto :goto_0

    :cond_1
    return-void
.end method

.method public removeSmartCollection()V
    .locals 2

    .line 85
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/CollectionListVo;->collections:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 86
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 87
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/synology/dsvideo/model/vo/Collection;

    .line 88
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/Collection;->isSmartCollection()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 89
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    .line 90
    iget v1, p0, Lcom/synology/dsvideo/model/vo/CollectionListVo;->total:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/synology/dsvideo/model/vo/CollectionListVo;->total:I

    goto :goto_0

    :cond_1
    return-void
.end method
