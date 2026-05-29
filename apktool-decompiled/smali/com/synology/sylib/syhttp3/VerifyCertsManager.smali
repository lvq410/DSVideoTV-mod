.class public Lcom/synology/sylib/syhttp3/VerifyCertsManager;
.super Ljava/lang/Object;
.source "VerifyCertsManager.java"

# interfaces
.implements Ljavax/net/ssl/X509TrustManager;


# static fields
.field private static final TAG:Ljava/lang/String; = "VerifyCertsManager"

.field private static sInstanceStrict:Lcom/synology/sylib/syhttp3/VerifyCertsManager;

.field private static sInstanceUnSafe:Lcom/synology/sylib/syhttp3/VerifyCertsManager;

.field private static sLegalCertFingerPrintSet:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mCurrentHost:Ljava/lang/String;

.field private mIsLegalCertificate:Z

.field private mNeedToVerifyCertificate:Z

.field private mTrustManager:Ljavax/net/ssl/X509TrustManager;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 30
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/synology/sylib/syhttp3/VerifyCertsManager;->sLegalCertFingerPrintSet:Ljava/util/HashSet;

    return-void
.end method

.method private constructor <init>(Z)V
    .locals 4

    const-string v0, ""

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v1, 0x0

    .line 80
    iput-object v1, p0, Lcom/synology/sylib/syhttp3/VerifyCertsManager;->mTrustManager:Ljavax/net/ssl/X509TrustManager;

    const/4 v2, 0x1

    .line 82
    iput-boolean v2, p0, Lcom/synology/sylib/syhttp3/VerifyCertsManager;->mIsLegalCertificate:Z

    .line 86
    iput-boolean p1, p0, Lcom/synology/sylib/syhttp3/VerifyCertsManager;->mNeedToVerifyCertificate:Z

    .line 90
    :try_start_0
    invoke-static {}, Ljavax/net/ssl/TrustManagerFactory;->getDefaultAlgorithm()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljavax/net/ssl/TrustManagerFactory;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/TrustManagerFactory;

    move-result-object p1

    .line 91
    move-object v2, v1

    check-cast v2, Ljava/security/KeyStore;

    invoke-virtual {p1, v1}, Ljavax/net/ssl/TrustManagerFactory;->init(Ljava/security/KeyStore;)V

    .line 92
    invoke-virtual {p1}, Ljavax/net/ssl/TrustManagerFactory;->getTrustManagers()[Ljavax/net/ssl/TrustManager;

    move-result-object p1

    const/4 v1, 0x0

    .line 93
    aget-object p1, p1, v1

    check-cast p1, Ljavax/net/ssl/X509TrustManager;

    iput-object p1, p0, Lcom/synology/sylib/syhttp3/VerifyCertsManager;->mTrustManager:Ljavax/net/ssl/X509TrustManager;
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/security/KeyStoreException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 98
    invoke-virtual {p1}, Ljava/security/KeyStoreException;->getMessage()Ljava/lang/String;

    move-result-object p1

    .line 99
    sget-object v1, Lcom/synology/sylib/syhttp3/VerifyCertsManager;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "KeyStoreException: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_0

    move-object v0, p1

    :cond_0
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :catch_1
    move-exception p1

    .line 95
    invoke-virtual {p1}, Ljava/security/NoSuchAlgorithmException;->getMessage()Ljava/lang/String;

    move-result-object p1

    .line 96
    sget-object v1, Lcom/synology/sylib/syhttp3/VerifyCertsManager;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "NoSuchAlgorithmException: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_1

    move-object v0, p1

    :cond_1
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method private static declared-synchronized addLegalCertFingerPrint(Ljava/lang/String;Ljava/security/cert/X509Certificate;)V
    .locals 1

    const-class v0, Lcom/synology/sylib/syhttp3/VerifyCertsManager;

    monitor-enter v0

    .line 64
    :try_start_0
    invoke-static {p0, p1}, Lcom/synology/sylib/syhttp3/VerifyCertsManager;->getLegalCertFingerprintKey(Ljava/lang/String;Ljava/security/cert/X509Certificate;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 66
    sget-object p1, Lcom/synology/sylib/syhttp3/VerifyCertsManager;->sLegalCertFingerPrintSet:Ljava/util/HashSet;

    invoke-virtual {p1, p0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 68
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private declared-synchronized getCurrentHost()Ljava/lang/String;
    .locals 1

    monitor-enter p0

    .line 146
    :try_start_0
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/VerifyCertsManager;->mCurrentHost:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public static getInstance(Z)Lcom/synology/sylib/syhttp3/VerifyCertsManager;
    .locals 0

    if-eqz p0, :cond_0

    .line 33
    invoke-static {}, Lcom/synology/sylib/syhttp3/VerifyCertsManager;->getStrictInstance()Lcom/synology/sylib/syhttp3/VerifyCertsManager;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/synology/sylib/syhttp3/VerifyCertsManager;->getUnSafeInstance()Lcom/synology/sylib/syhttp3/VerifyCertsManager;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private static getLegalCertFingerprintKey(Ljava/lang/String;Ljava/security/cert/X509Certificate;)Ljava/lang/String;
    .locals 1

    .line 73
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " - "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/synology/sylib/syhttp3/util/StringUtil;->getCertificateSHA1String(Ljava/security/cert/X509Certificate;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getStrictInstance()Lcom/synology/sylib/syhttp3/VerifyCertsManager;
    .locals 3

    .line 37
    sget-object v0, Lcom/synology/sylib/syhttp3/VerifyCertsManager;->sInstanceStrict:Lcom/synology/sylib/syhttp3/VerifyCertsManager;

    if-nez v0, :cond_1

    .line 38
    const-class v0, Lcom/synology/sylib/syhttp3/VerifyCertsManager;

    monitor-enter v0

    .line 39
    :try_start_0
    sget-object v1, Lcom/synology/sylib/syhttp3/VerifyCertsManager;->sInstanceStrict:Lcom/synology/sylib/syhttp3/VerifyCertsManager;

    if-nez v1, :cond_0

    .line 40
    new-instance v1, Lcom/synology/sylib/syhttp3/VerifyCertsManager;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Lcom/synology/sylib/syhttp3/VerifyCertsManager;-><init>(Z)V

    sput-object v1, Lcom/synology/sylib/syhttp3/VerifyCertsManager;->sInstanceStrict:Lcom/synology/sylib/syhttp3/VerifyCertsManager;

    .line 42
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 44
    :cond_1
    :goto_0
    sget-object v0, Lcom/synology/sylib/syhttp3/VerifyCertsManager;->sInstanceStrict:Lcom/synology/sylib/syhttp3/VerifyCertsManager;

    return-object v0
.end method

.method public static getUnSafeInstance()Lcom/synology/sylib/syhttp3/VerifyCertsManager;
    .locals 3

    .line 48
    sget-object v0, Lcom/synology/sylib/syhttp3/VerifyCertsManager;->sInstanceUnSafe:Lcom/synology/sylib/syhttp3/VerifyCertsManager;

    if-nez v0, :cond_1

    .line 49
    const-class v0, Lcom/synology/sylib/syhttp3/VerifyCertsManager;

    monitor-enter v0

    .line 50
    :try_start_0
    sget-object v1, Lcom/synology/sylib/syhttp3/VerifyCertsManager;->sInstanceUnSafe:Lcom/synology/sylib/syhttp3/VerifyCertsManager;

    if-nez v1, :cond_0

    .line 51
    new-instance v1, Lcom/synology/sylib/syhttp3/VerifyCertsManager;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/synology/sylib/syhttp3/VerifyCertsManager;-><init>(Z)V

    sput-object v1, Lcom/synology/sylib/syhttp3/VerifyCertsManager;->sInstanceUnSafe:Lcom/synology/sylib/syhttp3/VerifyCertsManager;

    .line 53
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 55
    :cond_1
    :goto_0
    sget-object v0, Lcom/synology/sylib/syhttp3/VerifyCertsManager;->sInstanceUnSafe:Lcom/synology/sylib/syhttp3/VerifyCertsManager;

    return-object v0
.end method

.method public static declared-synchronized isLegalCertFingerPrint(Ljava/lang/String;Ljava/security/cert/X509Certificate;)Z
    .locals 1

    const-class v0, Lcom/synology/sylib/syhttp3/VerifyCertsManager;

    monitor-enter v0

    .line 59
    :try_start_0
    invoke-static {p0, p1}, Lcom/synology/sylib/syhttp3/VerifyCertsManager;->getLegalCertFingerprintKey(Ljava/lang/String;Ljava/security/cert/X509Certificate;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 60
    sget-object p1, Lcom/synology/sylib/syhttp3/VerifyCertsManager;->sLegalCertFingerPrintSet:Ljava/util/HashSet;

    invoke-virtual {p1, p0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method


# virtual methods
.method public checkClientTrusted([Ljava/security/cert/X509Certificate;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/cert/CertificateException;
        }
    .end annotation

    .line 113
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/VerifyCertsManager;->mTrustManager:Ljavax/net/ssl/X509TrustManager;

    if-eqz v0, :cond_1

    .line 115
    :try_start_0
    invoke-interface {v0, p1, p2}, Ljavax/net/ssl/X509TrustManager;->checkClientTrusted([Ljava/security/cert/X509Certificate;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/security/cert/CertificateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 117
    iget-boolean p2, p0, Lcom/synology/sylib/syhttp3/VerifyCertsManager;->mNeedToVerifyCertificate:Z

    if-nez p2, :cond_0

    goto :goto_0

    .line 118
    :cond_0
    throw p1

    :cond_1
    :goto_0
    return-void
.end method

.method public checkServerTrusted([Ljava/security/cert/X509Certificate;Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/cert/CertificateException;
        }
    .end annotation

    .line 126
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/VerifyCertsManager;->mTrustManager:Ljavax/net/ssl/X509TrustManager;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    .line 128
    :try_start_0
    invoke-interface {v0, p1, p2}, Ljavax/net/ssl/X509TrustManager;->checkServerTrusted([Ljava/security/cert/X509Certificate;Ljava/lang/String;)V

    .line 129
    array-length p2, p1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p2, :cond_1

    aget-object v2, p1, v0

    .line 130
    invoke-direct {p0}, Lcom/synology/sylib/syhttp3/VerifyCertsManager;->getCurrentHost()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v2}, Lcom/synology/sylib/syhttp3/VerifyCertsManager;->addLegalCertFingerPrint(Ljava/lang/String;Ljava/security/cert/X509Certificate;)V
    :try_end_0
    .catch Ljava/security/cert/CertificateException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 133
    iput-boolean v1, p0, Lcom/synology/sylib/syhttp3/VerifyCertsManager;->mIsLegalCertificate:Z

    .line 134
    iget-boolean p2, p0, Lcom/synology/sylib/syhttp3/VerifyCertsManager;->mNeedToVerifyCertificate:Z

    if-nez p2, :cond_0

    goto :goto_1

    .line 135
    :cond_0
    throw p1

    :cond_1
    :goto_1
    return-void
.end method

.method public getAcceptedIssuers()[Ljava/security/cert/X509Certificate;
    .locals 1

    .line 151
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/VerifyCertsManager;->mTrustManager:Ljavax/net/ssl/X509TrustManager;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljavax/net/ssl/X509TrustManager;->getAcceptedIssuers()[Ljava/security/cert/X509Certificate;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/security/cert/X509Certificate;

    :goto_0
    return-object v0
.end method

.method public isLegalCertificate()Z
    .locals 1

    .line 108
    iget-boolean v0, p0, Lcom/synology/sylib/syhttp3/VerifyCertsManager;->mIsLegalCertificate:Z

    return v0
.end method

.method public declared-synchronized setCurrentHost(Ljava/lang/String;)V
    .locals 0

    monitor-enter p0

    .line 142
    :try_start_0
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/VerifyCertsManager;->mCurrentHost:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 143
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public setIsLegalCertificate(Ljava/lang/Boolean;)V
    .locals 0

    .line 104
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iput-boolean p1, p0, Lcom/synology/sylib/syhttp3/VerifyCertsManager;->mIsLegalCertificate:Z

    return-void
.end method
