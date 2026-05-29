.class public Lcom/synology/dsvideo/model/vo/VideoV2Vo;
.super Lcom/synology/dsvideo/model/vo/VideoVo;
.source "VideoV2Vo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/model/vo/VideoV2Vo$Additional;
    }
.end annotation


# instance fields
.field private additional:Lcom/synology/dsvideo/model/vo/VideoV2Vo$Additional;

.field private certificate:Ljava/lang/String;

.field private rating:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 11
    invoke-direct {p0}, Lcom/synology/dsvideo/model/vo/VideoVo;-><init>()V

    const/4 v0, -0x1

    .line 17
    iput v0, p0, Lcom/synology/dsvideo/model/vo/VideoV2Vo;->rating:I

    return-void
.end method


# virtual methods
.method public getAdditional()Lcom/synology/dsvideo/model/vo/VideoV2Vo$Additional;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoV2Vo;->additional:Lcom/synology/dsvideo/model/vo/VideoV2Vo$Additional;

    return-object v0
.end method

.method public getCertificate()Ljava/lang/String;
    .locals 1

    .line 34
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoV2Vo;->certificate:Ljava/lang/String;

    return-object v0
.end method

.method public getRating()F
    .locals 2

    .line 27
    iget v0, p0, Lcom/synology/dsvideo/model/vo/VideoV2Vo;->rating:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    const/high16 v0, -0x40800000    # -1.0f

    return v0

    :cond_0
    int-to-float v0, v0

    const/high16 v1, 0x41200000    # 10.0f

    div-float/2addr v0, v1

    return v0
.end method

.method public getWatchRatio()F
    .locals 1

    .line 20
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/VideoV2Vo;->additional:Lcom/synology/dsvideo/model/vo/VideoV2Vo$Additional;

    if-eqz v0, :cond_0

    .line 21
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/VideoV2Vo$Additional;->getWatchRatio()F

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
