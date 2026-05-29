.class public Lcom/synology/dsvideo/model/vo/FolderContent$Addition;
.super Ljava/lang/Object;
.source "FolderContent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/model/vo/FolderContent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Addition"
.end annotation


# instance fields
.field metadata:Lcom/synology/dsvideo/model/vo/VideoV2Vo;

.field watched_ratio:F


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getVideo()Lcom/synology/dsvideo/model/vo/VideoV2Vo;
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/FolderContent$Addition;->metadata:Lcom/synology/dsvideo/model/vo/VideoV2Vo;

    return-object v0
.end method

.method public getWatchedRatio()F
    .locals 1

    .line 66
    iget v0, p0, Lcom/synology/dsvideo/model/vo/FolderContent$Addition;->watched_ratio:F

    return v0
.end method
