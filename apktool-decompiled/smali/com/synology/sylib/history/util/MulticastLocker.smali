.class public Lcom/synology/sylib/history/util/MulticastLocker;
.super Lcom/synology/sylib/history/util/BroadcastLocker;
.source "MulticastLocker.java"


# instance fields
.field private mLock:Landroid/net/wifi/WifiManager$MulticastLock;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 1

    .line 17
    invoke-direct {p0, p1}, Lcom/synology/sylib/history/util/BroadcastLocker;-><init>(Landroid/app/Activity;)V

    const/4 v0, 0x0

    .line 14
    iput-object v0, p0, Lcom/synology/sylib/history/util/MulticastLocker;->mLock:Landroid/net/wifi/WifiManager$MulticastLock;

    .line 19
    invoke-virtual {p1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "wifi"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/WifiManager;

    const-string v0, "mylock"

    .line 20
    invoke-virtual {p1, v0}, Landroid/net/wifi/WifiManager;->createMulticastLock(Ljava/lang/String;)Landroid/net/wifi/WifiManager$MulticastLock;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/sylib/history/util/MulticastLocker;->mLock:Landroid/net/wifi/WifiManager$MulticastLock;

    return-void
.end method


# virtual methods
.method public acquire()V
    .locals 1

    .line 25
    iget-object v0, p0, Lcom/synology/sylib/history/util/MulticastLocker;->mLock:Landroid/net/wifi/WifiManager$MulticastLock;

    if-eqz v0, :cond_0

    .line 26
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$MulticastLock;->acquire()V

    :cond_0
    return-void
.end method

.method public release()V
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/synology/sylib/history/util/MulticastLocker;->mLock:Landroid/net/wifi/WifiManager$MulticastLock;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$MulticastLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 33
    iget-object v0, p0, Lcom/synology/sylib/history/util/MulticastLocker;->mLock:Landroid/net/wifi/WifiManager$MulticastLock;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$MulticastLock;->release()V

    :cond_0
    return-void
.end method
