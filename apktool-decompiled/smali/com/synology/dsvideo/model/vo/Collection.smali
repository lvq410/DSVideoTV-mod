.class public Lcom/synology/dsvideo/model/vo/Collection;
.super Ljava/lang/Object;
.source "Collection.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcom/synology/dsvideo/model/vo/Collection;",
        ">;"
    }
.end annotation


# static fields
.field private static final FAVORITE_ID:Ljava/lang/String; = "-1"

.field public static final FAVORITE_NAME:Ljava/lang/String; = "syno_favorite"

.field private static final SHARE_LIST_ID:Ljava/lang/String; = "-3"

.field public static final SHARE_LIST_NAME:Ljava/lang/String; = "syno_default_shared"

.field private static TYPE_ORIGIN:Ljava/lang/String; = "original"

.field private static TYPE_SMART:Ljava/lang/String; = "smart"

.field private static final WATCHLIST_ID:Ljava/lang/String; = "-2"

.field public static final WATCHLIST_NAME:Ljava/lang/String; = "syno_watchlist"


# instance fields
.field additional:Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionAdditional;

.field id:Ljava/lang/String;

.field library_type:Ljava/lang/String;

.field preview_video:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/vo/PreviewVideo;",
            ">;"
        }
    .end annotation
.end field

.field title:Ljava/lang/String;

.field type:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/synology/dsvideo/model/vo/Collection;->id:Ljava/lang/String;

    .line 33
    iput-object p2, p0, Lcom/synology/dsvideo/model/vo/Collection;->title:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public compareTo(Lcom/synology/dsvideo/model/vo/Collection;)I
    .locals 1

    .line 184
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/Collection;->getTitle()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/Collection;->getTitle()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 12
    check-cast p1, Lcom/synology/dsvideo/model/vo/Collection;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/model/vo/Collection;->compareTo(Lcom/synology/dsvideo/model/vo/Collection;)I

    move-result p1

    return p1
.end method

.method public getAddtional()Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionAdditional;
    .locals 1

    .line 141
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/Collection;->additional:Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionAdditional;

    return-object v0
.end method

.method public getAvailableDate()Ljava/lang/String;
    .locals 1

    .line 159
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/Collection;->additional:Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionAdditional;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionAdditional;->getSharingInfo()Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionShareInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/Collection;->additional:Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionAdditional;

    .line 160
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionAdditional;->getSharingInfo()Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionShareInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionShareInfo;->getDateAvailable()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 161
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/Collection;->additional:Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionAdditional;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionAdditional;->getSharingInfo()Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionShareInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionShareInfo;->getDateAvailable()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const-string v0, "0"

    return-object v0
.end method

.method public getDefaultPoster()I
    .locals 2

    const-string v0, "syno_favorite"

    .line 126
    iget-object v1, p0, Lcom/synology/dsvideo/model/vo/Collection;->title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0x7f080067

    return v0

    :cond_0
    const-string v0, "syno_watchlist"

    .line 128
    iget-object v1, p0, Lcom/synology/dsvideo/model/vo/Collection;->title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const v0, 0x7f08006b

    return v0

    :cond_1
    const-string v0, "syno_default_shared"

    .line 130
    iget-object v1, p0, Lcom/synology/dsvideo/model/vo/Collection;->title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const v0, 0x7f08006a

    return v0

    :cond_2
    const v0, 0x7f080069

    return v0
.end method

.method public getDisplayTitle()Ljava/lang/String;
    .locals 3

    .line 77
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/Collection;->title:Ljava/lang/String;

    const-string v1, "syno_favorite"

    .line 78
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 79
    invoke-static {}, Lcom/synology/dsvideo/App;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f10010e

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v1, "syno_watchlist"

    .line 80
    iget-object v2, p0, Lcom/synology/dsvideo/model/vo/Collection;->title:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 81
    invoke-static {}, Lcom/synology/dsvideo/App;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f100111

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    const-string v1, "syno_default_shared"

    .line 82
    iget-object v2, p0, Lcom/synology/dsvideo/model/vo/Collection;->title:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 83
    invoke-static {}, Lcom/synology/dsvideo/App;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f10010f

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    :cond_2
    :goto_0
    return-object v0
.end method

.method public getExpireDate()Ljava/lang/String;
    .locals 1

    .line 167
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/Collection;->additional:Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionAdditional;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionAdditional;->getSharingInfo()Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionShareInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/Collection;->additional:Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionAdditional;

    .line 168
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionAdditional;->getSharingInfo()Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionShareInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionShareInfo;->getDateExpired()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 169
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/Collection;->additional:Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionAdditional;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionAdditional;->getSharingInfo()Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionShareInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionShareInfo;->getDateExpired()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const-string v0, "0"

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .locals 2

    const-string v0, "syno_favorite"

    .line 37
    iget-object v1, p0, Lcom/synology/dsvideo/model/vo/Collection;->title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "-1"

    return-object v0

    :cond_0
    const-string v0, "syno_watchlist"

    .line 39
    iget-object v1, p0, Lcom/synology/dsvideo/model/vo/Collection;->title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "-2"

    return-object v0

    :cond_1
    const-string v0, "syno_default_shared"

    .line 41
    iget-object v1, p0, Lcom/synology/dsvideo/model/vo/Collection;->title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "-3"

    return-object v0

    .line 44
    :cond_2
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/Collection;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getPreviewUrls()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 65
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/Collection;->preview_video:Ljava/util/List;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 68
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 69
    :goto_0
    iget-object v2, p0, Lcom/synology/dsvideo/model/vo/Collection;->preview_video:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 70
    iget-object v2, p0, Lcom/synology/dsvideo/model/vo/Collection;->preview_video:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/synology/dsvideo/model/vo/PreviewVideo;

    .line 71
    invoke-static {}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getInstance()Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object v3

    invoke-virtual {v2}, Lcom/synology/dsvideo/model/vo/PreviewVideo;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2}, Lcom/synology/dsvideo/model/vo/PreviewVideo;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v4, v2}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getPosterUri(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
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

    .line 61
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/Collection;->preview_video:Ljava/util/List;

    return-object v0
.end method

.method public getShareStatus()Ljava/lang/String;
    .locals 1

    .line 152
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/Collection;->additional:Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionAdditional;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionAdditional;->getSharingInfo()Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionShareInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 153
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/Collection;->additional:Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionAdditional;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionAdditional;->getSharingInfo()Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionShareInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionShareInfo;->getStatus()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const-string v0, "none"

    return-object v0
.end method

.method public getShareUrl()Ljava/lang/String;
    .locals 1

    .line 175
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/Collection;->additional:Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionAdditional;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionAdditional;->getSharingInfo()Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionShareInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/Collection;->additional:Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionAdditional;

    .line 176
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionAdditional;->getSharingInfo()Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionShareInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionShareInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 177
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/Collection;->additional:Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionAdditional;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionAdditional;->getSharingInfo()Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionShareInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionShareInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const-string v0, ""

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/Collection;->title:Ljava/lang/String;

    return-object v0
.end method

.method public isBuildInCollection()Z
    .locals 3

    const-string v0, "syno_favorite"

    .line 89
    iget-object v1, p0, Lcom/synology/dsvideo/model/vo/Collection;->title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const-string v0, "syno_watchlist"

    .line 91
    iget-object v2, p0, Lcom/synology/dsvideo/model/vo/Collection;->title:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    :cond_1
    const-string v0, "syno_default_shared"

    .line 93
    iget-object v2, p0, Lcom/synology/dsvideo/model/vo/Collection;->title:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    return v1

    :cond_2
    const/4 v0, 0x0

    return v0
.end method

.method public isEnableSharing()Z
    .locals 1

    .line 145
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/Collection;->additional:Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionAdditional;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionAdditional;->getSharingInfo()Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionShareInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 146
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/Collection;->additional:Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionAdditional;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionAdditional;->getSharingInfo()Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionShareInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionShareInfo;->isEnableSharing()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isShareListCollection()Z
    .locals 2

    const-string v0, "syno_default_shared"

    .line 100
    iget-object v1, p0, Lcom/synology/dsvideo/model/vo/Collection;->title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public isSmartCollection()Z
    .locals 2

    .line 137
    sget-object v0, Lcom/synology/dsvideo/model/vo/Collection;->TYPE_SMART:Ljava/lang/String;

    iget-object v1, p0, Lcom/synology/dsvideo/model/vo/Collection;->type:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public setId(Ljava/lang/String;)V
    .locals 0

    .line 48
    iput-object p1, p0, Lcom/synology/dsvideo/model/vo/Collection;->id:Ljava/lang/String;

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 57
    iput-object p1, p0, Lcom/synology/dsvideo/model/vo/Collection;->title:Ljava/lang/String;

    return-void
.end method
