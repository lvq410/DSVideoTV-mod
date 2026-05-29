.class Lcom/synology/sylib/history/ShareHistoryManager$DefaultFilter;
.super Ljava/lang/Object;
.source "ShareHistoryManager.java"

# interfaces
.implements Lcom/synology/sylib/history/ShareHistoryManager$HistoryFilter;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/sylib/history/ShareHistoryManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DefaultFilter"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/sylib/history/ShareHistoryManager;


# direct methods
.method private constructor <init>(Lcom/synology/sylib/history/ShareHistoryManager;)V
    .locals 0

    .line 96
    iput-object p1, p0, Lcom/synology/sylib/history/ShareHistoryManager$DefaultFilter;->this$0:Lcom/synology/sylib/history/ShareHistoryManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/synology/sylib/history/ShareHistoryManager;Lcom/synology/sylib/history/ShareHistoryManager$1;)V
    .locals 0

    .line 96
    invoke-direct {p0, p1}, Lcom/synology/sylib/history/ShareHistoryManager$DefaultFilter;-><init>(Lcom/synology/sylib/history/ShareHistoryManager;)V

    return-void
.end method


# virtual methods
.method public filterHistory(Ljava/util/List;)Ljava/util/List;
    .locals 3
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

    .line 99
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 100
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/synology/sylib/history/HistoryRecord;

    .line 101
    invoke-virtual {v1}, Lcom/synology/sylib/history/HistoryRecord;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Lcom/synology/sylib/history/HistoryRecord;->getAccount()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 102
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method
