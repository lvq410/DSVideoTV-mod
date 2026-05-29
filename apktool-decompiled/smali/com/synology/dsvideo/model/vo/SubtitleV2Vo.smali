.class public Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;
.super Ljava/lang/Object;
.source "SubtitleV2Vo.java"


# instance fields
.field embedded:Z

.field format:Ljava/lang/String;

.field id:Ljava/lang/String;

.field lang:Ljava/lang/String;

.field need_preview:Z

.field title:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private getInnerSubtitleName()Ljava/lang/String;
    .locals 3

    .line 63
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;->getTitle()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 64
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;->getTitle()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 66
    :cond_0
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;->getLang()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 67
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;->getLang()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 69
    :cond_1
    invoke-static {}, Lcom/synology/dsvideo/App;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f100194

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const/4 v0, 0x1

    .line 70
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;->getId()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v0

    const-string v0, "%s #%s"

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getOuterSubtitleName()Ljava/lang/String;
    .locals 2

    .line 54
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;->getLang()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 55
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;->getLang()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 57
    :cond_0
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;->getId()Ljava/lang/String;

    move-result-object v0

    const-string v1, "/"

    .line 58
    invoke-virtual {v0, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    .line 59
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public getFormat()Ljava/lang/String;
    .locals 1

    .line 18
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;->format:Ljava/lang/String;

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 24
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getLang()Ljava/lang/String;
    .locals 1

    .line 30
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;->lang:Ljava/lang/String;

    return-object v0
.end method

.method public getSubtitleName()Ljava/lang/String;
    .locals 1

    .line 46
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;->isEmbedded()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 47
    invoke-direct {p0}, Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;->getInnerSubtitleName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 49
    :cond_0
    invoke-direct {p0}, Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;->getOuterSubtitleName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;->title:Ljava/lang/String;

    return-object v0
.end method

.method public isEmbedded()Z
    .locals 1

    .line 12
    iget-boolean v0, p0, Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;->embedded:Z

    return v0
.end method

.method public isNeedPreview()Z
    .locals 1

    .line 36
    iget-boolean v0, p0, Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;->need_preview:Z

    return v0
.end method
