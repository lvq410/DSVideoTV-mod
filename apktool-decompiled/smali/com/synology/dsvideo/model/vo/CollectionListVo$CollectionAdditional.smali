.class public Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionAdditional;
.super Ljava/lang/Object;
.source "CollectionListVo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/model/vo/CollectionListVo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CollectionAdditional"
.end annotation


# instance fields
.field filter_info:Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionFilterInfo;

.field sharing_info:Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionShareInfo;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getSharingInfo()Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionShareInfo;
    .locals 1

    .line 102
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionAdditional;->sharing_info:Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionShareInfo;

    return-object v0
.end method
