.class public interface abstract Lcom/synology/sylib/history/HistoryEventReceiver$HistoryEventListener;
.super Ljava/lang/Object;
.source "HistoryEventReceiver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/sylib/history/HistoryEventReceiver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "HistoryEventListener"
.end annotation


# virtual methods
.method public abstract onReceiveAddOrUpdate(Ljava/lang/String;Lcom/synology/sylib/history/HistoryRecord;Z)V
.end method

.method public abstract onReceiveDeleteAll()V
.end method

.method public abstract onReceiveDeleteOne(Lcom/synology/sylib/history/HistoryRecord;)V
.end method

.method public abstract onReceiveRequestAll(Ljava/lang/String;)V
.end method

.method public abstract onReceiveSendAll(Lcom/synology/sylib/history/ShareHistoryVo;)V
.end method
