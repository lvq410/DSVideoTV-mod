.class public Lcom/synology/dsvideo/model/vo/VideoStationInfoVo;
.super Ljava/lang/Object;
.source "VideoStationInfoVo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/model/vo/VideoStationInfoVo$Privilege;
    }
.end annotation


# instance fields
.field is_dtv_enabled:Z

.field is_manager:Z

.field is_subtitle_search_enabled:Z

.field private privilege:Lcom/synology/dsvideo/model/vo/VideoStationInfoVo$Privilege;

.field support_appletv_os:Z

.field support_dtv_transcode:Z

.field support_hardware_transcode:Z

.field support_remux:Z

.field support_software_transcode:Z

.field support_transcode:Z

.field version:Ljava/lang/String;

.field version_string:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 5
    iput-boolean v0, p0, Lcom/synology/dsvideo/model/vo/VideoStationInfoVo;->is_subtitle_search_enabled:Z

    return-void
.end method


# virtual methods
.method public getPrivilege()Lcom/synology/dsvideo/model/vo/VideoStationInfoVo$Privilege;
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoStationInfoVo;->privilege:Lcom/synology/dsvideo/model/vo/VideoStationInfoVo$Privilege;

    return-object v0
.end method

.method public getVersion()Ljava/lang/String;
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoStationInfoVo;->version:Ljava/lang/String;

    return-object v0
.end method

.method public getVersionString()Ljava/lang/String;
    .locals 1

    .line 37
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoStationInfoVo;->version_string:Ljava/lang/String;

    return-object v0
.end method

.method public isManager()Z
    .locals 1

    .line 21
    iget-boolean v0, p0, Lcom/synology/dsvideo/model/vo/VideoStationInfoVo;->is_manager:Z

    return v0
.end method

.method public isSubtitleSearchEnabled()Z
    .locals 1

    .line 41
    iget-boolean v0, p0, Lcom/synology/dsvideo/model/vo/VideoStationInfoVo;->is_subtitle_search_enabled:Z

    return v0
.end method

.method public isSupportAppletvOS()Z
    .locals 1

    .line 53
    iget-boolean v0, p0, Lcom/synology/dsvideo/model/vo/VideoStationInfoVo;->support_appletv_os:Z

    return v0
.end method

.method public isSupportRemux()Z
    .locals 1

    .line 29
    iget-boolean v0, p0, Lcom/synology/dsvideo/model/vo/VideoStationInfoVo;->support_remux:Z

    return v0
.end method

.method public isSupportTranscode()Z
    .locals 1

    .line 25
    iget-boolean v0, p0, Lcom/synology/dsvideo/model/vo/VideoStationInfoVo;->support_transcode:Z

    return v0
.end method

.method public setPrivilege(Lcom/synology/dsvideo/model/vo/VideoStationInfoVo$Privilege;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/synology/dsvideo/model/vo/VideoStationInfoVo;->privilege:Lcom/synology/dsvideo/model/vo/VideoStationInfoVo$Privilege;

    return-void
.end method
