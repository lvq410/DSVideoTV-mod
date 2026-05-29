.class public Lcom/synology/sylib/syhttp3/util/CgiEncryption;
.super Ljava/lang/Object;
.source "CgiEncryption.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/sylib/syhttp3/util/CgiEncryption$TestingConfig;
    }
.end annotation


# instance fields
.field private mCipherText:Ljava/lang/String;

.field private mCipherToken:Ljava/lang/String;

.field private mPubKey:Ljava/security/PublicKey;

.field private mTestingConfig:Lcom/synology/sylib/syhttp3/util/CgiEncryption$TestingConfig;

.field private mTimeBias:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    const-string p1, "ISO-8859-1"

    .line 114
    :goto_0
    invoke-static {p0, p1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 117
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method private encryptFromByte([B)[B
    .locals 4

    .line 141
    :try_start_0
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/util/CgiEncryption;->mTestingConfig:Lcom/synology/sylib/syhttp3/util/CgiEncryption$TestingConfig;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v1, 0x1

    const-string v2, "RSA/ECB/PKCS1Padding"

    if-eqz v0, :cond_0

    .line 142
    :try_start_1
    invoke-static {v0}, Lcom/synology/sylib/syhttp3/util/CgiEncryption$TestingConfig;->access$000(Lcom/synology/sylib/syhttp3/util/CgiEncryption$TestingConfig;)Ljava/security/Provider;

    move-result-object v0

    invoke-static {v2, v0}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;Ljava/security/Provider;)Ljavax/crypto/Cipher;

    move-result-object v0

    .line 143
    iget-object v2, p0, Lcom/synology/sylib/syhttp3/util/CgiEncryption;->mPubKey:Ljava/security/PublicKey;

    iget-object v3, p0, Lcom/synology/sylib/syhttp3/util/CgiEncryption;->mTestingConfig:Lcom/synology/sylib/syhttp3/util/CgiEncryption$TestingConfig;

    invoke-static {v3}, Lcom/synology/sylib/syhttp3/util/CgiEncryption$TestingConfig;->access$100(Lcom/synology/sylib/syhttp3/util/CgiEncryption$TestingConfig;)Ljava/security/SecureRandom;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/SecureRandom;)V

    goto :goto_0

    .line 145
    :cond_0
    invoke-static {v2}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v0

    .line 146
    iget-object v2, p0, Lcom/synology/sylib/syhttp3/util/CgiEncryption;->mPubKey:Ljava/security/PublicKey;

    invoke-virtual {v0, v1, v2}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    .line 148
    :goto_0
    invoke-virtual {v0, p1}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 150
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p1, 0x0

    :goto_1
    return-object p1
.end method

.method private encryptFromString(Ljava/lang/String;I)Ljava/lang/String;
    .locals 3

    .line 124
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/util/CgiEncryption;->mCipherText:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/synology/sylib/syhttp3/util/CgiEncryption;->mCipherToken:Ljava/lang/String;

    if-nez v0, :cond_0

    goto :goto_0

    .line 127
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/synology/sylib/syhttp3/util/CgiEncryption;->mCipherToken:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "&"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 128
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/synology/sylib/syhttp3/util/CgiEncryption;->encryptFromByte([B)[B

    move-result-object p1

    if-nez p1, :cond_1

    return-object v1

    .line 133
    :cond_1
    invoke-static {p1}, Lcom/synology/sylib/syhttp3/util/Base64;->byteArrayToBase64([B)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_2
    :goto_0
    return-object v1
.end method

.method private format(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 96
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 97
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    .line 98
    iget-object v2, v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;->first:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-static {v2, p2}, Lcom/synology/sylib/syhttp3/util/CgiEncryption;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 99
    iget-object v1, v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;->second:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 100
    invoke-static {v1, p2}, Lcom/synology/sylib/syhttp3/util/CgiEncryption;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_0
    const-string v1, ""

    .line 101
    :goto_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_1

    const-string v3, "&"

    .line 102
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 104
    :cond_1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "="

    .line 105
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 106
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 108
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public encryptFromParamList(Ljava/util/List;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 78
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    long-to-int v1, v0

    iget v0, p0, Lcom/synology/sylib/syhttp3/util/CgiEncryption;->mTimeBias:I

    add-int/2addr v1, v0

    .line 79
    invoke-virtual {p0, p1, v1}, Lcom/synology/sylib/syhttp3/util/CgiEncryption;->encryptFromParamList(Ljava/util/List;I)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public encryptFromParamList(Ljava/util/List;I)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;",
            ">;I)",
            "Ljava/util/List<",
            "Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;",
            ">;"
        }
    .end annotation

    const-string v0, "UTF-8"

    .line 83
    invoke-direct {p0, p1, v0}, Lcom/synology/sylib/syhttp3/util/CgiEncryption;->format(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 84
    invoke-direct {p0, v0, p2}, Lcom/synology/sylib/syhttp3/util/CgiEncryption;->encryptFromString(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_0

    return-object p1

    .line 90
    :cond_0
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 91
    new-instance v0, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/util/CgiEncryption;->mCipherText:Ljava/lang/String;

    invoke-direct {v0, v1, p2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p1
.end method

.method public getCipherText()Ljava/lang/String;
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/util/CgiEncryption;->mCipherText:Ljava/lang/String;

    return-object v0
.end method

.method public getCipherToken()Ljava/lang/String;
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/util/CgiEncryption;->mCipherToken:Ljava/lang/String;

    return-object v0
.end method

.method public getTimeBias()I
    .locals 1

    .line 38
    iget v0, p0, Lcom/synology/sylib/syhttp3/util/CgiEncryption;->mTimeBias:I

    return v0
.end method

.method public setCipherText(Ljava/lang/String;)V
    .locals 0

    .line 48
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/util/CgiEncryption;->mCipherText:Ljava/lang/String;

    return-void
.end method

.method public setCipherToken(Ljava/lang/String;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/util/CgiEncryption;->mCipherToken:Ljava/lang/String;

    return-void
.end method

.method public setPublicKeyFromB64PKCS(Ljava/lang/String;)Z
    .locals 1

    .line 60
    invoke-static {p1}, Lcom/synology/sylib/syhttp3/util/Base64;->base64ToByteArray(Ljava/lang/String;)[B

    move-result-object p1

    .line 61
    new-instance v0, Ljava/security/spec/X509EncodedKeySpec;

    invoke-direct {v0, p1}, Ljava/security/spec/X509EncodedKeySpec;-><init>([B)V

    const/4 p1, 0x0

    .line 64
    :try_start_0
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/util/CgiEncryption;->mPubKey:Ljava/security/PublicKey;

    const-string p1, "RSA"

    .line 65
    invoke-static {p1}, Ljava/security/KeyFactory;->getInstance(Ljava/lang/String;)Ljava/security/KeyFactory;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/security/KeyFactory;->generatePublic(Ljava/security/spec/KeySpec;)Ljava/security/PublicKey;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/sylib/syhttp3/util/CgiEncryption;->mPubKey:Ljava/security/PublicKey;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    .line 68
    :goto_0
    iget-object p1, p0, Lcom/synology/sylib/syhttp3/util/CgiEncryption;->mPubKey:Ljava/security/PublicKey;

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_1

    :cond_0
    const/4 p1, 0x0

    :goto_1
    return p1
.end method

.method public final setTestingConfig(Lcom/synology/sylib/syhttp3/util/CgiEncryption$TestingConfig;)V
    .locals 0

    .line 73
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/util/CgiEncryption;->mTestingConfig:Lcom/synology/sylib/syhttp3/util/CgiEncryption$TestingConfig;

    return-void
.end method

.method public setTimeBias(I)V
    .locals 0

    .line 41
    iput p1, p0, Lcom/synology/sylib/syhttp3/util/CgiEncryption;->mTimeBias:I

    return-void
.end method
