.class public Lcom/synology/sylib/history/ShareHistoryVo;
.super Ljava/lang/Object;
.source "ShareHistoryVo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;
    }
.end annotation


# instance fields
.field private mShareHistories:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 18
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {p0, v0}, Lcom/synology/sylib/history/ShareHistoryVo;-><init>(Ljava/util/List;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;",
            ">;)V"
        }
    .end annotation

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-object p1, p0, Lcom/synology/sylib/history/ShareHistoryVo;->mShareHistories:Ljava/util/List;

    return-void
.end method

.method private updateHistoryData(Ljava/lang/String;Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;Z)V
    .locals 2

    if-eqz p4, :cond_0

    .line 98
    invoke-virtual {p3}, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->getPassword()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2, p4}, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->setPassword(Ljava/lang/String;)V

    .line 100
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->setTimeStamp(J)V

    .line 101
    invoke-virtual {p3}, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->getExtraData()Lcom/synology/sylib/history/HistoryExtraData;

    move-result-object p3

    invoke-virtual {p2, p1, p3}, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->updateExtra(Ljava/lang/String;Lcom/synology/sylib/history/HistoryExtraData;)V

    return-void
.end method


# virtual methods
.method public addOrUpdateHistoryData(Ljava/lang/String;Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;Z)V
    .locals 1

    .line 45
    invoke-virtual {p0, p2}, Lcom/synology/sylib/history/ShareHistoryVo;->getShareHistoryData(Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;)Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 48
    invoke-direct {p0, p1, v0, p2, p3}, Lcom/synology/sylib/history/ShareHistoryVo;->updateHistoryData(Ljava/lang/String;Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;Z)V

    goto :goto_0

    .line 51
    :cond_0
    iget-object p1, p0, Lcom/synology/sylib/history/ShareHistoryVo;->mShareHistories:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 53
    :goto_0
    iget-object p1, p0, Lcom/synology/sylib/history/ShareHistoryVo;->mShareHistories:Ljava/util/List;

    invoke-static {p1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    return-void
.end method

.method public clear()V
    .locals 1

    .line 113
    iget-object v0, p0, Lcom/synology/sylib/history/ShareHistoryVo;->mShareHistories:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public decryptSensitiveData(Landroid/content/Context;)V
    .locals 5

    .line 57
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 58
    :goto_0
    invoke-static {p1}, Lcom/synology/sylib/history/ShareHistoryManager;->getKeyStore(Landroid/content/Context;)Lcom/synology/sylib/security/KeyStoreHelper;

    move-result-object p1

    .line 59
    iget-object v0, p0, Lcom/synology/sylib/history/ShareHistoryVo;->mShareHistories:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;

    .line 60
    invoke-virtual {v1}, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->getPassword()Ljava/lang/String;

    move-result-object v2

    .line 61
    invoke-static {v2}, Lcom/synology/sylib/security/data/CipherData;->fromEncoded(Ljava/lang/String;)Lcom/synology/sylib/security/data/CipherData;

    move-result-object v3

    invoke-virtual {p1, v3, v2}, Lcom/synology/sylib/security/KeyStoreHelper;->decryptAsString(Lcom/synology/sylib/security/data/CipherData;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 62
    invoke-virtual {v1, v2}, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->setPassword(Ljava/lang/String;)V

    .line 64
    :try_start_0
    invoke-virtual {v1}, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->getExtraData()Lcom/synology/sylib/history/HistoryExtraData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/synology/sylib/history/HistoryExtraData;->listAppLoginData()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;

    .line 65
    invoke-virtual {v2}, Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;->getSession()Ljava/lang/String;

    move-result-object v3

    .line 66
    invoke-static {v3}, Lcom/synology/sylib/security/data/CipherData;->fromEncoded(Ljava/lang/String;)Lcom/synology/sylib/security/data/CipherData;

    move-result-object v4

    invoke-virtual {p1, v4, v3}, Lcom/synology/sylib/security/KeyStoreHelper;->decryptAsString(Lcom/synology/sylib/security/data/CipherData;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 67
    invoke-virtual {v2, v3}, Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;->setSession(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    nop

    goto :goto_1

    :cond_2
    return-void
.end method

.method public deleteHistoryData(Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;)V
    .locals 1

    .line 105
    invoke-virtual {p0, p1}, Lcom/synology/sylib/history/ShareHistoryVo;->getShareHistoryData(Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;)Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 107
    iget-object v0, p0, Lcom/synology/sylib/history/ShareHistoryVo;->mShareHistories:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 109
    :cond_0
    iget-object p1, p0, Lcom/synology/sylib/history/ShareHistoryVo;->mShareHistories:Ljava/util/List;

    invoke-static {p1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    return-void
.end method

.method public encryptSensitiveData(Landroid/content/Context;)V
    .locals 4

    .line 75
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 76
    :goto_0
    invoke-static {p1}, Lcom/synology/sylib/history/ShareHistoryManager;->getKeyStore(Landroid/content/Context;)Lcom/synology/sylib/security/KeyStoreHelper;

    move-result-object p1

    .line 77
    iget-object v0, p0, Lcom/synology/sylib/history/ShareHistoryVo;->mShareHistories:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;

    .line 78
    invoke-virtual {v1}, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->getPassword()Ljava/lang/String;

    move-result-object v2

    .line 79
    invoke-virtual {p1, v2}, Lcom/synology/sylib/security/KeyStoreHelper;->encrypt(Ljava/lang/String;)Lcom/synology/sylib/security/data/CipherData;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 81
    invoke-virtual {v2}, Lcom/synology/sylib/security/data/CipherData;->getEncoded()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->setPassword(Ljava/lang/String;)V

    .line 84
    :cond_2
    :try_start_0
    invoke-virtual {v1}, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->getExtraData()Lcom/synology/sylib/history/HistoryExtraData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/synology/sylib/history/HistoryExtraData;->listAppLoginData()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_3
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;

    .line 85
    invoke-virtual {v2}, Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;->getSession()Ljava/lang/String;

    move-result-object v3

    .line 86
    invoke-virtual {p1, v3}, Lcom/synology/sylib/security/KeyStoreHelper;->encrypt(Ljava/lang/String;)Lcom/synology/sylib/security/data/CipherData;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 88
    invoke-virtual {v3}, Lcom/synology/sylib/security/data/CipherData;->getEncoded()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;->setSession(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    nop

    goto :goto_1

    :cond_4
    return-void
.end method

.method public getShareHistories()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;",
            ">;"
        }
    .end annotation

    .line 26
    iget-object v0, p0, Lcom/synology/sylib/history/ShareHistoryVo;->mShareHistories:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 27
    iget-object v0, p0, Lcom/synology/sylib/history/ShareHistoryVo;->mShareHistories:Ljava/util/List;

    return-object v0
.end method

.method public getShareHistoryData(Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;)Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;
    .locals 2

    .line 31
    invoke-virtual {p1}, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->getAddress()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->getAccount()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, v1, p1}, Lcom/synology/sylib/history/ShareHistoryVo;->getShareHistoryData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;

    move-result-object p1

    return-object p1
.end method

.method public getShareHistoryData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;
    .locals 3

    .line 35
    iget-object v0, p0, Lcom/synology/sylib/history/ShareHistoryVo;->mShareHistories:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;

    .line 36
    invoke-virtual {v1}, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->getAddress()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->getAccount()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 37
    invoke-virtual {v1}, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method
