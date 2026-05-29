.class public Lcom/synology/sylib/syhttp3/interceptors/CertificateInterceptor;
.super Ljava/lang/Object;
.source "CertificateInterceptor.java"

# interfaces
.implements Lokhttp3/Interceptor;


# static fields
.field private static final TAG:Ljava/lang/String; = "CertificateInterceptor"


# instance fields
.field private mVerifyFingerprint:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 25
    iput-boolean v0, p0, Lcom/synology/sylib/syhttp3/interceptors/CertificateInterceptor;->mVerifyFingerprint:Z

    return-void
.end method


# virtual methods
.method public intercept(Lokhttp3/Interceptor$Chain;)Lokhttp3/Response;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 40
    invoke-interface {p1}, Lokhttp3/Interceptor$Chain;->request()Lokhttp3/Request;

    move-result-object v0

    .line 41
    iget-boolean v1, p0, Lcom/synology/sylib/syhttp3/interceptors/CertificateInterceptor;->mVerifyFingerprint:Z

    if-eqz v1, :cond_5

    invoke-virtual {v0}, Lokhttp3/Request;->isHttps()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    const-string v1, "SYNO-REQUEST-HOST"

    .line 45
    invoke-virtual {v0, v1}, Lokhttp3/Request;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 47
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 49
    invoke-virtual {v0}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v1

    invoke-virtual {v1}, Lokhttp3/HttpUrl;->url()Ljava/net/URL;

    move-result-object v1

    invoke-virtual {v1}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v1

    .line 52
    :cond_1
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 53
    invoke-interface {p1}, Lokhttp3/Interceptor$Chain;->connection()Lokhttp3/Connection;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 55
    invoke-interface {v2}, Lokhttp3/Connection;->handshake()Lokhttp3/Handshake;

    move-result-object v3

    .line 56
    invoke-virtual {v3}, Lokhttp3/Handshake;->peerCertificates()Ljava/util/List;

    move-result-object v3

    .line 57
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    if-lez v4, :cond_4

    .line 58
    invoke-static {v1}, Lcom/synology/sylib/syhttp3/util/CertificateUtil;->getFingerprint(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    .line 59
    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/security/cert/X509Certificate;

    .line 60
    invoke-static {v3}, Lcom/synology/sylib/syhttp3/util/StringUtil;->getCertificateSHA1String(Ljava/security/cert/X509Certificate;)Ljava/lang/String;

    move-result-object v5

    .line 62
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 64
    invoke-static {v1, v5}, Lcom/synology/sylib/syhttp3/util/CertificateUtil;->putFingerprint(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 65
    :cond_2
    invoke-static {v4, v5}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_4

    .line 66
    invoke-static {v1, v3}, Lcom/synology/sylib/syhttp3/VerifyCertsManager;->isLegalCertFingerPrint(Ljava/lang/String;Ljava/security/cert/X509Certificate;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 67
    invoke-static {v1, v5}, Lcom/synology/sylib/syhttp3/util/CertificateUtil;->putFingerprint(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 70
    :cond_3
    invoke-interface {v2}, Lokhttp3/Connection;->socket()Ljava/net/Socket;

    move-result-object p1

    invoke-static {p1}, Lcom/synology/sylib/util/IOUtils;->closeSilently(Ljava/net/Socket;)V

    .line 73
    new-instance p1, Lcom/synology/sylib/syhttp3/exceptions/CertificateFingerprintException;

    invoke-direct {p1, v1, v4, v5}, Lcom/synology/sylib/syhttp3/exceptions/CertificateFingerprintException;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    throw p1

    .line 79
    :cond_4
    :goto_0
    invoke-interface {p1, v0}, Lokhttp3/Interceptor$Chain;->proceed(Lokhttp3/Request;)Lokhttp3/Response;

    move-result-object p1

    return-object p1

    .line 42
    :cond_5
    :goto_1
    invoke-interface {p1, v0}, Lokhttp3/Interceptor$Chain;->proceed(Lokhttp3/Request;)Lokhttp3/Response;

    move-result-object p1

    return-object p1
.end method

.method public isVerifyFingerprint()Z
    .locals 1

    .line 31
    iget-boolean v0, p0, Lcom/synology/sylib/syhttp3/interceptors/CertificateInterceptor;->mVerifyFingerprint:Z

    return v0
.end method

.method public setVerifyFingerprint(Z)V
    .locals 0

    .line 35
    iput-boolean p1, p0, Lcom/synology/sylib/syhttp3/interceptors/CertificateInterceptor;->mVerifyFingerprint:Z

    return-void
.end method
