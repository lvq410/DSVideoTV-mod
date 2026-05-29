.class public interface abstract Lcom/synology/sylib/history/ShareHistoryManager$HistoryFilter;
.super Ljava/lang/Object;
.source "ShareHistoryManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/sylib/history/ShareHistoryManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "HistoryFilter"
.end annotation


# virtual methods
.method public abstract filterHistory(Ljava/util/List;)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/synology/sylib/history/HistoryRecord;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/synology/sylib/history/HistoryRecord;",
            ">;"
        }
    .end annotation
.end method
