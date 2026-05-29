.class Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist$FileInfoGuidance;
.super Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;
.source "PlayFileSettingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "FileInfoGuidance"
.end annotation


# instance fields
.field private mAudioCodec:Ljava/lang/String;

.field private mBitrate:Ljava/lang/String;

.field private mContainer:Ljava/lang/String;

.field private mDuration:Ljava/lang/String;

.field private mFileName:Ljava/lang/String;

.field private mResolution:Ljava/lang/String;

.field private mSize:Ljava/lang/String;

.field private mVideoCodec:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const-string v0, ""

    const/4 v1, 0x0

    .line 294
    invoke-direct {p0, v0, v0, v0, v1}, Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V

    .line 295
    iput-object p1, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist$FileInfoGuidance;->mFileName:Ljava/lang/String;

    .line 296
    iput-object p2, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist$FileInfoGuidance;->mContainer:Ljava/lang/String;

    .line 297
    iput-object p3, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist$FileInfoGuidance;->mDuration:Ljava/lang/String;

    .line 298
    iput-object p4, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist$FileInfoGuidance;->mResolution:Ljava/lang/String;

    .line 299
    iput-object p5, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist$FileInfoGuidance;->mSize:Ljava/lang/String;

    .line 300
    iput-object p6, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist$FileInfoGuidance;->mBitrate:Ljava/lang/String;

    .line 301
    iput-object p7, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist$FileInfoGuidance;->mVideoCodec:Ljava/lang/String;

    .line 302
    iput-object p8, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist$FileInfoGuidance;->mAudioCodec:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getAudioCodec()Ljava/lang/String;
    .locals 1

    .line 322
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist$FileInfoGuidance;->mAudioCodec:Ljava/lang/String;

    return-object v0
.end method

.method public getBitrate()Ljava/lang/String;
    .locals 1

    .line 326
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist$FileInfoGuidance;->mBitrate:Ljava/lang/String;

    return-object v0
.end method

.method public getContainer()Ljava/lang/String;
    .locals 1

    .line 330
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist$FileInfoGuidance;->mContainer:Ljava/lang/String;

    return-object v0
.end method

.method public getDuration()Ljava/lang/String;
    .locals 1

    .line 310
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist$FileInfoGuidance;->mDuration:Ljava/lang/String;

    return-object v0
.end method

.method public getFileName()Ljava/lang/String;
    .locals 1

    .line 306
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist$FileInfoGuidance;->mFileName:Ljava/lang/String;

    return-object v0
.end method

.method public getResolution()Ljava/lang/String;
    .locals 1

    .line 314
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist$FileInfoGuidance;->mResolution:Ljava/lang/String;

    return-object v0
.end method

.method public getSize()Ljava/lang/String;
    .locals 1

    .line 318
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist$FileInfoGuidance;->mSize:Ljava/lang/String;

    return-object v0
.end method

.method public getVideoCodec()Ljava/lang/String;
    .locals 1

    .line 334
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist$FileInfoGuidance;->mVideoCodec:Ljava/lang/String;

    return-object v0
.end method
