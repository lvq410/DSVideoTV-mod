.class public abstract Lcom/synology/sylib/syhttp3/relay/RelayService;
.super Landroid/support/v4/app/JobIntentService;
.source "RelayService.java"

# interfaces
.implements Lcom/synology/sylib/syhttp3/relay/RelayResolveManager$Callback;


# static fields
.field private static final TAG:Ljava/lang/String; = "RelayService"


# instance fields
.field private mRelayResolveManager:Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;

.field mResolveCallback:Lcom/synology/sylib/syhttp3/relay/RelayResolveManager$Callback;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 11
    invoke-direct {p0}, Landroid/support/v4/app/JobIntentService;-><init>()V

    .line 16
    new-instance v0, Lcom/synology/sylib/syhttp3/relay/RelayService$1;

    invoke-direct {v0, p0}, Lcom/synology/sylib/syhttp3/relay/RelayService$1;-><init>(Lcom/synology/sylib/syhttp3/relay/RelayService;)V

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayService;->mResolveCallback:Lcom/synology/sylib/syhttp3/relay/RelayResolveManager$Callback;

    return-void
.end method


# virtual methods
.method public onConnectFail(Ljava/io/IOException;Ljava/lang/String;Lcom/synology/sylib/syhttp3/relay/RelayRecord;)V
    .locals 0

    return-void
.end method

.method public abstract onConnectivityChanged(Ljava/lang/String;Lcom/synology/sylib/syhttp3/relay/RelayRecord;Lcom/synology/sylib/syhttp3/relay/RelayRecord;)V
.end method

.method public onCreate()V
    .locals 2

    .line 35
    invoke-super {p0}, Landroid/support/v4/app/JobIntentService;->onCreate()V

    .line 37
    invoke-static {}, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->getInstance()Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayService;->mRelayResolveManager:Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;

    .line 38
    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/RelayService;->mResolveCallback:Lcom/synology/sylib/syhttp3/relay/RelayResolveManager$Callback;

    invoke-virtual {v0, v1}, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->registerCallback(Lcom/synology/sylib/syhttp3/relay/RelayResolveManager$Callback;)V

    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 43
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayService;->mRelayResolveManager:Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/RelayService;->mResolveCallback:Lcom/synology/sylib/syhttp3/relay/RelayResolveManager$Callback;

    invoke-virtual {v0, v1}, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->unregisterCallback(Lcom/synology/sylib/syhttp3/relay/RelayResolveManager$Callback;)V

    .line 44
    invoke-super {p0}, Landroid/support/v4/app/JobIntentService;->onDestroy()V

    return-void
.end method

.method protected onHandleWork(Landroid/content/Intent;)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    .line 52
    :cond_0
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 53
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-void

    :cond_1
    const-string v1, "noConnectivity"

    const/4 v2, 0x0

    .line 57
    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_2

    return-void

    .line 63
    :cond_2
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    const-string p1, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    const-string p1, "com.synology.sylib.syhttp3.UPDATE_RELAY"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_0

    .line 70
    :cond_3
    sget-object p1, Lcom/synology/sylib/syhttp3/relay/RelayService;->TAG:Ljava/lang/String;

    const-string v0, "resolve quick connect with check connection"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 71
    iget-object p1, p0, Lcom/synology/sylib/syhttp3/relay/RelayService;->mRelayResolveManager:Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->checkQuickConnect(Z)V

    goto :goto_0

    .line 65
    :cond_4
    sget-object p1, Lcom/synology/sylib/syhttp3/relay/RelayService;->TAG:Ljava/lang/String;

    const-string v0, "resolve quick connect"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    iget-object p1, p0, Lcom/synology/sylib/syhttp3/relay/RelayService;->mRelayResolveManager:Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;

    invoke-virtual {p1, v2}, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->checkQuickConnect(Z)V

    :goto_0
    return-void
.end method

.method public onPunchTimeout(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    return-void
.end method
