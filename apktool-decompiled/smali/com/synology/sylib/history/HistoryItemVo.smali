.class public Lcom/synology/sylib/history/HistoryItemVo;
.super Ljava/lang/Object;
.source "HistoryItemVo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/sylib/history/HistoryItemVo$HistoryItem;
    }
.end annotation


# instance fields
.field private data:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/sylib/history/HistoryItemVo$HistoryItem;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/synology/sylib/history/HistoryItemVo;->data:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getData()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/synology/sylib/history/HistoryItemVo$HistoryItem;",
            ">;"
        }
    .end annotation

    .line 14
    iget-object v0, p0, Lcom/synology/sylib/history/HistoryItemVo;->data:Ljava/util/List;

    return-object v0
.end method

.method public setData(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/synology/sylib/history/HistoryItemVo$HistoryItem;",
            ">;)V"
        }
    .end annotation

    .line 18
    iput-object p1, p0, Lcom/synology/sylib/history/HistoryItemVo;->data:Ljava/util/List;

    return-void
.end method
