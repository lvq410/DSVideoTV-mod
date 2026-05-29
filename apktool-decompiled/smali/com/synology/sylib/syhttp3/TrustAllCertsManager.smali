.class public Lcom/synology/sylib/syhttp3/TrustAllCertsManager;
.super Ljava/lang/Object;
.source "TrustAllCertsManager.java"

# interfaces
.implements Ljavax/net/ssl/X509TrustManager;


# static fields
.field private static sInstance:Lcom/synology/sylib/syhttp3/TrustAllCertsManager;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/synology/sylib/syhttp3/TrustAllCertsManager;
    .locals 2

    .line 13
    sget-object v0, Lcom/synology/sylib/syhttp3/TrustAllCertsManager;->sInstance:Lcom/synology/sylib/syhttp3/TrustAllCertsManager;

    if-nez v0, :cond_1

    .line 14
    const-class v0, Lcom/synology/sylib/syhttp3/TrustAllCertsManager;

    monitor-enter v0

    .line 15
    :try_start_0
    sget-object v1, Lcom/synology/sylib/syhttp3/TrustAllCertsManager;->sInstance:Lcom/synology/sylib/syhttp3/TrustAllCertsManager;

    if-nez v1, :cond_0

    .line 16
    new-instance v1, Lcom/synology/sylib/syhttp3/TrustAllCertsManager;

    invoke-direct {v1}, Lcom/synology/sylib/syhttp3/TrustAllCertsManager;-><init>()V

    sput-object v1, Lcom/synology/sylib/syhttp3/TrustAllCertsManager;->sInstance:Lcom/synology/sylib/syhttp3/TrustAllCertsManager;

    .line 18
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 20
    :cond_1
    :goto_0
    sget-object v0, Lcom/synology/sylib/syhttp3/TrustAllCertsManager;->sInstance:Lcom/synology/sylib/syhttp3/TrustAllCertsManager;

    return-object v0
.end method


# virtual methods
.method public checkClientTrusted([Ljava/security/cert/X509Certificate;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/cert/CertificateException;
        }
    .end annotation

    return-void
.end method

.method public checkServerTrusted([Ljava/security/cert/X509Certificate;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/cert/CertificateException;
        }
    .end annotation

    return-void
.end method

.method public getAcceptedIssuers()[Ljava/security/cert/X509Certificate;
    .locals 1

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/security/cert/X509Certificate;

    return-object v0
.end method
