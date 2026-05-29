.class public Lcom/synology/dsvideo/ConnectivityService;
.super Lcom/synology/sylib/syhttp3/relay/RelayService;
.source "ConnectivityService.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Lcom/synology/sylib/syhttp3/relay/RelayService;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnectFail(Ljava/io/IOException;Ljava/lang/String;Lcom/synology/sylib/syhttp3/relay/RelayRecord;)V
    .locals 0

    .line 86
    invoke-virtual {p3}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->getServerId()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->clearRelayRecord(Ljava/lang/String;Ljava/lang/String;)V

    .line 87
    invoke-virtual {p3}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->getServerId2()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->clearRelayRecord(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onConnectivityChanged(Ljava/lang/String;Lcom/synology/sylib/syhttp3/relay/RelayRecord;Lcom/synology/sylib/syhttp3/relay/RelayRecord;)V
    .locals 4

    .line 36
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_6

    if-eqz p2, :cond_5

    if-eqz p3, :cond_4

    .line 46
    invoke-virtual {p0}, Lcom/synology/dsvideo/ConnectivityService;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 51
    invoke-static {p1}, Lcom/synology/sylib/syhttp3/SyHttpClient;->setContext(Landroid/content/Context;)V

    .line 53
    invoke-virtual {p2}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->getRealURL()Ljava/net/URL;

    move-result-object p2

    if-eqz p2, :cond_2

    .line 57
    invoke-virtual {p3}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->getRealURL()Ljava/net/URL;

    move-result-object p3

    if-eqz p3, :cond_1

    .line 63
    :try_start_0
    invoke-virtual {p2}, Ljava/net/URL;->toURI()Ljava/net/URI;

    move-result-object p2

    .line 64
    invoke-virtual {p3}, Ljava/net/URL;->toURI()Ljava/net/URI;

    move-result-object p3

    .line 67
    new-instance v0, Lcom/synology/sylib/syhttp3/cookieStore/CipherPersistentCookieStore;

    invoke-direct {v0, p1}, Lcom/synology/sylib/syhttp3/cookieStore/CipherPersistentCookieStore;-><init>(Landroid/content/Context;)V

    .line 68
    invoke-virtual {v0, p2}, Lcom/synology/sylib/syhttp3/cookieStore/CipherPersistentCookieStore;->get(Ljava/net/URI;)Ljava/util/List;

    move-result-object p1

    .line 69
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/net/HttpCookie;

    .line 70
    new-instance v1, Ljava/net/HttpCookie;

    invoke-virtual {p2}, Ljava/net/HttpCookie;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2}, Ljava/net/HttpCookie;->getValue()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Ljava/net/HttpCookie;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 71
    invoke-virtual {p3}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/net/HttpCookie;->setDomain(Ljava/lang/String;)V

    .line 72
    invoke-virtual {p2}, Ljava/net/HttpCookie;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/net/HttpCookie;->setPath(Ljava/lang/String;)V

    .line 73
    invoke-virtual {p2}, Ljava/net/HttpCookie;->getVersion()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/net/HttpCookie;->setVersion(I)V

    .line 74
    invoke-virtual {p2}, Ljava/net/HttpCookie;->getMaxAge()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/net/HttpCookie;->setMaxAge(J)V

    .line 75
    invoke-virtual {p2}, Ljava/net/HttpCookie;->getDiscard()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/net/HttpCookie;->setDiscard(Z)V

    .line 76
    invoke-virtual {p2}, Ljava/net/HttpCookie;->getSecure()Z

    move-result p2

    invoke-virtual {v1, p2}, Ljava/net/HttpCookie;->setSecure(Z)V

    .line 77
    invoke-virtual {v0, p3, v1}, Lcom/synology/sylib/syhttp3/cookieStore/CipherPersistentCookieStore;->add(Ljava/net/URI;Ljava/net/HttpCookie;)V
    :try_end_0
    .catch Ljava/net/URISyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 80
    invoke-virtual {p1}, Ljava/net/URISyntaxException;->printStackTrace()V

    :cond_0
    return-void

    .line 59
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "newURL == null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 55
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "oldURL == null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 48
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "context = null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 43
    :cond_4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "newRecord == null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 40
    :cond_5
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "oldRecord == null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 37
    :cond_6
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "serverId is empty"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public onPunchTimeout(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 1

    .line 92
    invoke-static {}, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;->getInstance()Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;->stop(Ljava/lang/String;Ljava/lang/String;I)V

    .line 93
    invoke-static {p1, p2}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->clearRelayRecord(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
