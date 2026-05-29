.class public Lcom/synology/sylib/data/SynoURL;
.super Ljava/lang/Object;
.source "SynoURL.java"


# static fields
.field public static final PROTOCOL_HTTP:Ljava/lang/String; = "http://"

.field public static final PROTOCOL_HTTPS:Ljava/lang/String; = "https://"

.field public static final SCHEME_HTTP:Ljava/lang/String; = "http"

.field public static final SCHEME_HTTPS:Ljava/lang/String; = "https"


# instance fields
.field private final url:Ljava/net/URL;

.field private useDefaultPort:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/MalformedURLException;
        }
    .end annotation

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    invoke-direct {p0, p1}, Lcom/synology/sylib/data/SynoURL;->getUnifiedAddress(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 61
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/synology/sylib/data/SynoURL;->url:Ljava/net/URL;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/MalformedURLException;
        }
    .end annotation

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    new-instance v0, Lcom/synology/sylib/data/SynoURL;

    invoke-direct {v0, p2}, Lcom/synology/sylib/data/SynoURL;-><init>(Ljava/lang/String;)V

    .line 66
    invoke-virtual {v0}, Lcom/synology/sylib/data/SynoURL;->getPort()I

    move-result p2

    if-lez p2, :cond_0

    goto :goto_0

    :cond_0
    move p2, p3

    :goto_0
    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    .line 68
    invoke-virtual {v0}, Lcom/synology/sylib/data/SynoURL;->getHost()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x1

    aput-object p1, v1, v3

    const/4 p1, 0x2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v1, p1

    const/4 p1, 0x3

    invoke-virtual {v0}, Lcom/synology/sylib/data/SynoURL;->getPath()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, p1

    const/4 p1, 0x0

    const-string v0, "%s://%s:%d%s"

    invoke-static {p1, v0, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 69
    invoke-direct {p0, p1}, Lcom/synology/sylib/data/SynoURL;->getUnifiedAddress(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 70
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/synology/sylib/data/SynoURL;->url:Ljava/net/URL;

    if-ne p2, p3, :cond_1

    const/4 v2, 0x1

    .line 71
    :cond_1
    iput-boolean v2, p0, Lcom/synology/sylib/data/SynoURL;->useDefaultPort:Z

    return-void
.end method

.method public static compareUrlIgnoreHttps(Lcom/synology/sylib/data/SynoURL;Lcom/synology/sylib/data/SynoURL;)Z
    .locals 4

    const/4 v0, 0x1

    if-nez p0, :cond_0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p0, :cond_4

    if-nez p1, :cond_1

    goto :goto_1

    .line 116
    :cond_1
    invoke-virtual {p0}, Lcom/synology/sylib/data/SynoURL;->getOriginalHost()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/synology/sylib/data/SynoURL;->getOriginalHost()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    .line 118
    invoke-virtual {p0}, Lcom/synology/sylib/data/SynoURL;->isUseDefaultPort()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {p1}, Lcom/synology/sylib/data/SynoURL;->isUseDefaultPort()Z

    move-result v3

    if-eqz v3, :cond_2

    return v2

    :cond_2
    if-eqz v2, :cond_3

    .line 121
    invoke-virtual {p0}, Lcom/synology/sylib/data/SynoURL;->getPort()I

    move-result p0

    invoke-virtual {p1}, Lcom/synology/sylib/data/SynoURL;->getPort()I

    move-result p1

    if-ne p0, p1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_4
    :goto_1
    return v1
.end method

.method public static composeValidURL(Ljava/lang/String;ZII)Lcom/synology/sylib/data/SynoURL;
    .locals 1

    if-eqz p1, :cond_0

    const-string v0, "https"

    goto :goto_0

    :cond_0
    const-string v0, "http"

    :goto_0
    if-eqz p1, :cond_1

    move p2, p3

    .line 102
    :cond_1
    :try_start_0
    new-instance p1, Lcom/synology/sylib/data/SynoURL;

    invoke-direct {p1, v0, p0, p2}, Lcom/synology/sylib/data/SynoURL;-><init>(Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private getIDNEncodedAddress(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/MalformedURLException;
        }
    .end annotation

    const-string v0, "/"

    .line 35
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    .line 36
    array-length v3, v1

    if-gt v2, v3, :cond_0

    const/4 p1, 0x2

    .line 38
    aget-object v2, v1, p1

    invoke-direct {p0, v2}, Lcom/synology/sylib/data/SynoURL;->getIDNEncodedHostname(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, p1

    .line 39
    invoke-static {v1, v0}, Lorg/apache/commons/lang3/StringUtils;->join([Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method private getIDNEncodedHostname(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/MalformedURLException;
        }
    .end annotation

    const-string v0, ":"

    .line 22
    :try_start_0
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    .line 23
    aget-object v2, p1, v1

    invoke-static {v2}, Ljava/net/IDN;->toASCII(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, p1, v1

    .line 24
    invoke-static {p1, v0}, Lorg/apache/commons/lang3/StringUtils;->join([Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 28
    invoke-virtual {p1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    .line 29
    new-instance p1, Ljava/net/MalformedURLException;

    invoke-direct {p1}, Ljava/net/MalformedURLException;-><init>()V

    throw p1
.end method

.method private getUnifiedAddress(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/MalformedURLException;
        }
    .end annotation

    const-string v0, "http://"

    .line 46
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "https://"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x1

    :goto_1
    if-nez v1, :cond_3

    const-string v1, "["

    .line 48
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, ":"

    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v2, v2

    const/4 v3, 0x2

    if-ge v3, v2, :cond_2

    .line 50
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "]"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 52
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 55
    :cond_3
    invoke-direct {p0, p1}, Lcom/synology/sylib/data/SynoURL;->getIDNEncodedAddress(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public getHost()Ljava/lang/String;
    .locals 1

    .line 83
    iget-object v0, p0, Lcom/synology/sylib/data/SynoURL;->url:Ljava/net/URL;

    invoke-virtual {v0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getOriginalHost()Ljava/lang/String;
    .locals 1

    .line 95
    invoke-virtual {p0}, Lcom/synology/sylib/data/SynoURL;->getHost()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/net/IDN;->toUnicode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPath()Ljava/lang/String;
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/synology/sylib/data/SynoURL;->url:Ljava/net/URL;

    invoke-virtual {v0}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPort()I
    .locals 1

    .line 87
    iget-object v0, p0, Lcom/synology/sylib/data/SynoURL;->url:Ljava/net/URL;

    invoke-virtual {v0}, Ljava/net/URL;->getPort()I

    move-result v0

    return v0
.end method

.method public getURL()Ljava/net/URL;
    .locals 1

    .line 79
    iget-object v0, p0, Lcom/synology/sylib/data/SynoURL;->url:Ljava/net/URL;

    return-object v0
.end method

.method public isUseDefaultPort()Z
    .locals 1

    .line 75
    iget-boolean v0, p0, Lcom/synology/sylib/data/SynoURL;->useDefaultPort:Z

    return v0
.end method
