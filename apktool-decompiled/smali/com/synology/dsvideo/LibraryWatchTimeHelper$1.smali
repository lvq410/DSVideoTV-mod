.class final Lcom/synology/dsvideo/LibraryWatchTimeHelper$1;
.super Ljava/lang/Object;
.source "LibraryWatchTimeHelper.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/LibraryWatchTimeHelper;->sortLibrariesByLastWatched(Lcom/synology/dsvideo/net/WebApiConnectionManager;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/Long;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$cm:Lcom/synology/dsvideo/net/WebApiConnectionManager;

.field final synthetic val$lib:Lcom/synology/dsvideo/model/vo/Library;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/net/WebApiConnectionManager;Lcom/synology/dsvideo/model/vo/Library;)V
    .locals 0

    .line 74
    iput-object p1, p0, Lcom/synology/dsvideo/LibraryWatchTimeHelper$1;->val$cm:Lcom/synology/dsvideo/net/WebApiConnectionManager;

    iput-object p2, p0, Lcom/synology/dsvideo/LibraryWatchTimeHelper$1;->val$lib:Lcom/synology/dsvideo/model/vo/Library;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call()Ljava/lang/Long;
    .locals 2

    .line 76
    iget-object v0, p0, Lcom/synology/dsvideo/LibraryWatchTimeHelper$1;->val$cm:Lcom/synology/dsvideo/net/WebApiConnectionManager;

    iget-object v1, p0, Lcom/synology/dsvideo/LibraryWatchTimeHelper$1;->val$lib:Lcom/synology/dsvideo/model/vo/Library;

    invoke-static {v0, v1}, Lcom/synology/dsvideo/LibraryWatchTimeHelper;->getLastWatchedTime(Lcom/synology/dsvideo/net/WebApiConnectionManager;Lcom/synology/dsvideo/model/vo/Library;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 74
    invoke-virtual {p0}, Lcom/synology/dsvideo/LibraryWatchTimeHelper$1;->call()Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method
