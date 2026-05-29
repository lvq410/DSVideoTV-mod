.class public interface abstract Lcom/synology/sylib/history/HistoryOperation;
.super Ljava/lang/Object;
.source "HistoryOperation.java"


# virtual methods
.method public abstract deleteAllHistory()V
.end method

.method public abstract deleteHistory(Lcom/synology/sylib/history/HistoryRecord;)V
.end method

.method public abstract getAllHistory(Ljava/lang/String;Z)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z)",
            "Ljava/util/List<",
            "Lcom/synology/sylib/history/HistoryRecord;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getHistory(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/synology/sylib/history/HistoryRecord;
.end method

.method public abstract getLatestLoginFullInfo(Ljava/lang/String;)Lcom/synology/sylib/history/HistoryRecord;
.end method

.method public abstract queryHistoryFromOtherApp(Ljava/lang/String;Lcom/synology/sylib/history/HistoryQueryListener;)V
.end method

.method public abstract saveLoginInfo(Ljava/lang/String;Lcom/synology/sylib/history/HistoryRecord;Z)V
.end method
