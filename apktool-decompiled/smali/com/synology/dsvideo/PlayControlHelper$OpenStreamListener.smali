.class public interface abstract Lcom/synology/dsvideo/PlayControlHelper$OpenStreamListener;
.super Ljava/lang/Object;
.source "PlayControlHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/PlayControlHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OpenStreamListener"
.end annotation


# virtual methods
.method public abstract onGiveUpInputPinCode()V
.end method

.method public abstract onStreamOpenFailed()V
.end method

.method public abstract onStreamOpened(Lcom/synology/dsvideo/model/vo/StreamInfoVo;)V
.end method
