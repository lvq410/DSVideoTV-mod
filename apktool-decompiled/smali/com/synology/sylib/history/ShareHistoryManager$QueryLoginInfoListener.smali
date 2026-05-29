.class public interface abstract Lcom/synology/sylib/history/ShareHistoryManager$QueryLoginInfoListener;
.super Ljava/lang/Object;
.source "ShareHistoryManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/sylib/history/ShareHistoryManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "QueryLoginInfoListener"
.end annotation


# virtual methods
.method public abstract onGetAutoLoginInfo(Lcom/synology/sylib/history/HistoryRecord;)V
.end method

.method public abstract onGetLatestLoginFullInfo(Lcom/synology/sylib/history/HistoryRecord;)V
.end method

.method public abstract onGetLatestLoginInfo(Lcom/synology/sylib/history/HistoryRecord;)V
.end method

.method public abstract onQueryLoginInfoFail()V
.end method
