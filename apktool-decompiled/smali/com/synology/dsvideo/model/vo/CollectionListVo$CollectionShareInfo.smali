.class public Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionShareInfo;
.super Ljava/lang/Object;
.source "CollectionListVo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/model/vo/CollectionListVo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CollectionShareInfo"
.end annotation


# instance fields
.field date_available:Ljava/lang/String;

.field date_expired:Ljava/lang/String;

.field enable_sharing:Z

.field sharing_id:Ljava/lang/String;

.field status:Ljava/lang/String;

.field url:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 106
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getDateAvailable()Ljava/lang/String;
    .locals 1

    .line 119
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionShareInfo;->date_available:Ljava/lang/String;

    return-object v0
.end method

.method public getDateExpired()Ljava/lang/String;
    .locals 1

    .line 123
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionShareInfo;->date_expired:Ljava/lang/String;

    return-object v0
.end method

.method public getStatus()Ljava/lang/String;
    .locals 1

    .line 131
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionShareInfo;->status:Ljava/lang/String;

    return-object v0
.end method

.method public getUrl()Ljava/lang/String;
    .locals 1

    .line 127
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionShareInfo;->url:Ljava/lang/String;

    return-object v0
.end method

.method public isEnableSharing()Z
    .locals 1

    .line 115
    iget-boolean v0, p0, Lcom/synology/dsvideo/model/vo/CollectionListVo$CollectionShareInfo;->enable_sharing:Z

    return v0
.end method
