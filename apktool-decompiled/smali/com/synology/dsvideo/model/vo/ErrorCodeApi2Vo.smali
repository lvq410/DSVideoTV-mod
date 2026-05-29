.class public Lcom/synology/dsvideo/model/vo/ErrorCodeApi2Vo;
.super Lcom/synology/dsvideo/model/vo/ErrorCodeVo;
.source "ErrorCodeApi2Vo.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Lcom/synology/dsvideo/model/vo/ErrorCodeVo;-><init>()V

    return-void
.end method


# virtual methods
.method public getCode()I
    .locals 1

    .line 13
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/ErrorCodeApi2Vo;->getOriginalCode()I

    move-result v0

    invoke-static {v0}, Lcom/synology/dsvideo/model/ErrorCodeConvertor;->getErrorCode(I)I

    move-result v0

    return v0
.end method

.method public getOriginalCode()I
    .locals 1

    .line 8
    invoke-super {p0}, Lcom/synology/dsvideo/model/vo/ErrorCodeVo;->getCode()I

    move-result v0

    return v0
.end method
