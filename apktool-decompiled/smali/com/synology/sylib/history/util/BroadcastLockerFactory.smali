.class public Lcom/synology/sylib/history/util/BroadcastLockerFactory;
.super Ljava/lang/Object;
.source "BroadcastLockerFactory.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getMulticastLock(Landroid/app/Activity;)Lcom/synology/sylib/history/util/BroadcastLocker;
    .locals 1

    .line 12
    invoke-static {}, Lcom/synology/sylib/history/util/Utilities;->isSupportMulticastLock()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 13
    new-instance v0, Lcom/synology/sylib/history/util/MulticastLocker;

    invoke-direct {v0, p0}, Lcom/synology/sylib/history/util/MulticastLocker;-><init>(Landroid/app/Activity;)V

    return-object v0

    .line 15
    :cond_0
    new-instance v0, Lcom/synology/sylib/history/util/BroadcastLocker;

    invoke-direct {v0, p0}, Lcom/synology/sylib/history/util/BroadcastLocker;-><init>(Landroid/app/Activity;)V

    return-object v0
.end method
