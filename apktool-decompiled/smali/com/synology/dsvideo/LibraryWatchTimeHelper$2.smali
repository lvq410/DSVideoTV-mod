.class final Lcom/synology/dsvideo/LibraryWatchTimeHelper$2;
.super Ljava/lang/Object;
.source "LibraryWatchTimeHelper.java"

# interfaces
.implements Ljava/util/Comparator;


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
        "Ljava/util/Comparator<",
        "Lcom/synology/dsvideo/model/vo/Library;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$watchTimeMap:Ljava/util/Map;


# direct methods
.method constructor <init>(Ljava/util/Map;)V
    .locals 0

    .line 95
    iput-object p1, p0, Lcom/synology/dsvideo/LibraryWatchTimeHelper$2;->val$watchTimeMap:Ljava/util/Map;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/synology/dsvideo/model/vo/Library;Lcom/synology/dsvideo/model/vo/Library;)I
    .locals 2

    .line 97
    iget-object v0, p0, Lcom/synology/dsvideo/LibraryWatchTimeHelper$2;->val$watchTimeMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    .line 98
    iget-object v0, p0, Lcom/synology/dsvideo/LibraryWatchTimeHelper$2;->val$watchTimeMap:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Long;

    .line 99
    const-wide/16 v0, 0x0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    if-nez p1, :cond_0

    move-object p1, v0

    .line 100
    :cond_0
    if-nez p2, :cond_1

    move-object p2, v0

    .line 101
    :cond_1
    invoke-virtual {p2, p1}, Ljava/lang/Long;->compareTo(Ljava/lang/Long;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 95
    check-cast p1, Lcom/synology/dsvideo/model/vo/Library;

    check-cast p2, Lcom/synology/dsvideo/model/vo/Library;

    invoke-virtual {p0, p1, p2}, Lcom/synology/dsvideo/LibraryWatchTimeHelper$2;->compare(Lcom/synology/dsvideo/model/vo/Library;Lcom/synology/dsvideo/model/vo/Library;)I

    move-result p1

    return p1
.end method
