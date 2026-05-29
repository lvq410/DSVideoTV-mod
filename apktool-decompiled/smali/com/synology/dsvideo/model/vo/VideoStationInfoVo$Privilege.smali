.class public Lcom/synology/dsvideo/model/vo/VideoStationInfoVo$Privilege;
.super Ljava/lang/Object;
.source "VideoStationInfoVo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/model/vo/VideoStationInfoVo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Privilege"
.end annotation


# instance fields
.field private dtv:Z

.field private offline_conversion:Z

.field private renderer:Z

.field private sharing:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 60
    iput-boolean v0, p0, Lcom/synology/dsvideo/model/vo/VideoStationInfoVo$Privilege;->sharing:Z

    .line 62
    iput-boolean v0, p0, Lcom/synology/dsvideo/model/vo/VideoStationInfoVo$Privilege;->offline_conversion:Z

    return-void
.end method


# virtual methods
.method public canOfflineConversion()Z
    .locals 1

    .line 85
    iget-boolean v0, p0, Lcom/synology/dsvideo/model/vo/VideoStationInfoVo$Privilege;->offline_conversion:Z

    return v0
.end method

.method public getIsSharing()Z
    .locals 1

    .line 81
    iget-boolean v0, p0, Lcom/synology/dsvideo/model/vo/VideoStationInfoVo$Privilege;->sharing:Z

    return v0
.end method

.method public isDtv()Z
    .locals 1

    .line 65
    iget-boolean v0, p0, Lcom/synology/dsvideo/model/vo/VideoStationInfoVo$Privilege;->dtv:Z

    return v0
.end method

.method public isRenderer()Z
    .locals 1

    .line 73
    iget-boolean v0, p0, Lcom/synology/dsvideo/model/vo/VideoStationInfoVo$Privilege;->renderer:Z

    return v0
.end method

.method public setDtv(Z)V
    .locals 0

    .line 69
    iput-boolean p1, p0, Lcom/synology/dsvideo/model/vo/VideoStationInfoVo$Privilege;->dtv:Z

    return-void
.end method

.method public setRenderer(Z)V
    .locals 0

    .line 77
    iput-boolean p1, p0, Lcom/synology/dsvideo/model/vo/VideoStationInfoVo$Privilege;->renderer:Z

    return-void
.end method
