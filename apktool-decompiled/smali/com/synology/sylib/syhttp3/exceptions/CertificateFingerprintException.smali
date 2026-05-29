.class public Lcom/synology/sylib/syhttp3/exceptions/CertificateFingerprintException;
.super Ljavax/net/ssl/SSLHandshakeException;
.source "CertificateFingerprintException.java"


# instance fields
.field private final mExpectedFingerprint:Ljava/lang/String;

.field private final mHostname:Ljava/lang/String;

.field private final mReceivedFingerprint:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const-string v0, "Fingerprint not match"

    .line 16
    invoke-direct {p0, v0}, Ljavax/net/ssl/SSLHandshakeException;-><init>(Ljava/lang/String;)V

    .line 17
    new-instance v0, Ljava/security/cert/CertificateException;

    invoke-direct {v0}, Ljava/security/cert/CertificateException;-><init>()V

    invoke-virtual {p0, v0}, Lcom/synology/sylib/syhttp3/exceptions/CertificateFingerprintException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 18
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/exceptions/CertificateFingerprintException;->mHostname:Ljava/lang/String;

    .line 19
    iput-object p2, p0, Lcom/synology/sylib/syhttp3/exceptions/CertificateFingerprintException;->mExpectedFingerprint:Ljava/lang/String;

    .line 20
    iput-object p3, p0, Lcom/synology/sylib/syhttp3/exceptions/CertificateFingerprintException;->mReceivedFingerprint:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getExpectedFingerprint()Ljava/lang/String;
    .locals 1

    .line 28
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/exceptions/CertificateFingerprintException;->mExpectedFingerprint:Ljava/lang/String;

    return-object v0
.end method

.method public getHostname()Ljava/lang/String;
    .locals 1

    .line 24
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/exceptions/CertificateFingerprintException;->mHostname:Ljava/lang/String;

    return-object v0
.end method

.method public getReceivedFingerprint()Ljava/lang/String;
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/exceptions/CertificateFingerprintException;->mReceivedFingerprint:Ljava/lang/String;

    return-object v0
.end method
