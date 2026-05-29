.class public Lcom/synology/dsvideo/model/vo/WatchStatusVo;
.super Ljava/lang/Object;
.source "WatchStatusVo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/model/vo/WatchStatusVo$WatchStatus;
    }
.end annotation


# instance fields
.field watch_status:Lcom/synology/dsvideo/model/vo/WatchStatusVo$WatchStatus;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getWatchStatus()Lcom/synology/dsvideo/model/vo/WatchStatusVo$WatchStatus;
    .locals 1

    .line 7
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/WatchStatusVo;->watch_status:Lcom/synology/dsvideo/model/vo/WatchStatusVo$WatchStatus;

    return-object v0
.end method
