.class public interface abstract Lcom/synology/dsvideo/PlayControlHelper$DownloadSubtitleListener;
.super Ljava/lang/Object;
.source "PlayControlHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/PlayControlHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "DownloadSubtitleListener"
.end annotation


# virtual methods
.method public abstract onDownloadFail(Ljava/lang/Exception;)V
.end method

.method public abstract onSubtitleDownload(Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;)V
.end method
