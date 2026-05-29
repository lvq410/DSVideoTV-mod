.class public Lcom/synology/sylib/security/KeyStoreHelper;
.super Ljava/lang/Object;
.source "KeyStoreHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/sylib/security/KeyStoreHelper$Method;
    }
.end annotation


# static fields
.field private static final AES_BLOCK_MODE:Ljava/lang/String;

.field private static final AES_IV_BITS:I = 0x80

.field private static final AES_KEY_BITS:I = 0x100

.field private static final AES_PADDING_MODE:Ljava/lang/String;

.field private static final CIPHER_ALGORITHM_AES:Ljava/lang/String;

.field private static final CIPHER_ALGORITHM_RSA:Ljava/lang/String; = "RSA/ECB/PKCS1Padding"

.field private static final DEBUG:Z = false

.field private static final KEYSTORE_ALGORITHM_AES:Ljava/lang/String; = "AES"

.field private static final KEYSTORE_ALGORITHM_RSA:Ljava/lang/String; = "RSA"

.field private static final KEYSTORE_ALIAS:Ljava/lang/String; = "SYNOKEY"

.field private static final KEYSTORE_PROVIDER:Ljava/lang/String; = "AndroidKeyStore"

.field private static final KEY_GEN_ALGORITHM_AES:Ljava/lang/String; = "AES"

.field private static final MAGIC_BYTE:B = -0x55t

.field public static final METADATA_DEFAULT_ALIAS:Ljava/lang/String; = "keystoreHelper.default.alias"

.field public static final METADATA_RSA_STRONG:Ljava/lang/String; = "keystoreHelper.rsa.strong.key"

.field private static final PREF_KEY_DATA:Ljava/lang/String; = "data"

.field private static final PREF_KEY_METHOD:Ljava/lang/String; = "method"

.field private static final RSA_KEY_BITS_NORMAL:I = 0x800

.field private static final RSA_KEY_BITS_STRONG:I = 0x1000

.field private static final SZ_PREFS_PREFIX:Ljava/lang/String; = "libHelper_"

.field private static final TAG:Ljava/lang/String; = "KeystoreHelper"

.field private static sDefaultInstance:Lcom/synology/sylib/security/KeyStoreHelper;


# instance fields
.field private mCachedMethod:Lcom/synology/sylib/security/KeyStoreHelper$Method;

.field private mCachedPrefAesKey:Ljava/lang/String;

.field private mContext:Landroid/content/Context;

.field private mFutureTaskLock:Ljava/util/concurrent/FutureTask;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/FutureTask<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private mKeyAliasName:Ljava/lang/String;

.field private mKeyStore:Ljava/security/KeyStore;

.field private mNeedInit:Z

.field private mPrefs:Landroid/content/SharedPreferences;

.field private mRSABitLength:I

.field private mUseStrongRSA:Z


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const-string v0, "CTR"

    .line 131
    sput-object v0, Lcom/synology/sylib/security/KeyStoreHelper;->AES_BLOCK_MODE:Ljava/lang/String;

    const-string v1, "NoPadding"

    .line 134
    sput-object v1, Lcom/synology/sylib/security/KeyStoreHelper;->AES_PADDING_MODE:Ljava/lang/String;

    .line 138
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "AES/"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/synology/sylib/security/KeyStoreHelper;->CIPHER_ALGORITHM_AES:Ljava/lang/String;

    const/4 v0, 0x0

    .line 181
    sput-object v0, Lcom/synology/sylib/security/KeyStoreHelper;->sDefaultInstance:Lcom/synology/sylib/security/KeyStoreHelper;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 238
    invoke-direct {p0, p1, v0, v1}, Lcom/synology/sylib/security/KeyStoreHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Z)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 251
    invoke-direct {p0, p1, p2, v0}, Lcom/synology/sylib/security/KeyStoreHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Z)V

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;Ljava/lang/String;Z)V
    .locals 4

    .line 254
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 226
    iput-boolean v0, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mNeedInit:Z

    .line 256
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    :goto_0
    iput-object p1, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mContext:Landroid/content/Context;

    const/4 p1, 0x0

    .line 257
    iput-boolean p1, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mUseStrongRSA:Z

    .line 259
    invoke-direct {p0}, Lcom/synology/sylib/security/KeyStoreHelper;->getMetaData()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "keystoreHelper.default.alias"

    const-string v2, "SYNOKEY"

    .line 260
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez p2, :cond_1

    move-object p2, v1

    :cond_1
    const-string v3, "keystoreHelper.rsa.strong.key"

    .line 264
    invoke-virtual {v0, v3, p1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mUseStrongRSA:Z

    .line 266
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    move-object v2, p2

    :goto_1
    iput-object v2, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mKeyAliasName:Ljava/lang/String;

    .line 267
    iget-object p2, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mContext:Landroid/content/Context;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "libHelper_"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mKeyAliasName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0, p1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mPrefs:Landroid/content/SharedPreferences;

    .line 268
    iget-boolean p1, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mUseStrongRSA:Z

    if-eqz p1, :cond_3

    const/16 p1, 0x1000

    goto :goto_2

    :cond_3
    const/16 p1, 0x800

    :goto_2
    iput p1, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mRSABitLength:I

    if-nez p3, :cond_5

    .line 270
    iget-object p1, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mKeyAliasName:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_3

    .line 271
    :cond_4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Default KeyStore alias can only be create by KeyStoreHelper.initDefaultSingleton(context) or KeyStoreHelper.get(context)"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 276
    :cond_5
    :goto_3
    invoke-direct {p0}, Lcom/synology/sylib/security/KeyStoreHelper;->initWithFutureTask()V

    return-void
.end method

.method static synthetic access$100(Lcom/synology/sylib/security/KeyStoreHelper;)V
    .locals 0

    .line 69
    invoke-direct {p0}, Lcom/synology/sylib/security/KeyStoreHelper;->initKeyStore()V

    return-void
.end method

.method private checkNeedInit()V
    .locals 1

    .line 850
    iget-boolean v0, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mNeedInit:Z

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/synology/sylib/security/KeyStoreHelper;->needCreateKey()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 851
    :cond_0
    invoke-direct {p0}, Lcom/synology/sylib/security/KeyStoreHelper;->initKeyStore()V

    :cond_1
    return-void
.end method

.method private static createAESKey(I)Ljavax/crypto/SecretKey;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/NoSuchAlgorithmException;
        }
    .end annotation

    const-string v0, "AES"

    .line 947
    invoke-static {v0}, Ljavax/crypto/KeyGenerator;->getInstance(Ljava/lang/String;)Ljavax/crypto/KeyGenerator;

    move-result-object v0

    .line 949
    invoke-virtual {v0, p0}, Ljavax/crypto/KeyGenerator;->init(I)V

    .line 950
    invoke-virtual {v0}, Ljavax/crypto/KeyGenerator;->generateKey()Ljavax/crypto/SecretKey;

    move-result-object p0

    return-object p0
.end method

.method private static createInitialVector(I)[B
    .locals 1

    .line 942
    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    .line 943
    div-int/lit8 p0, p0, 0x8

    invoke-virtual {v0, p0}, Ljava/security/SecureRandom;->generateSeed(I)[B

    move-result-object p0

    return-object p0
.end method

.method private cryptRSA(I[B)[B
    .locals 8

    const/4 v0, 0x0

    .line 511
    :try_start_0
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 512
    new-instance v2, Ljava/io/ByteArrayInputStream;

    invoke-direct {v2, p2}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    const/4 p2, 0x1

    if-ne p1, p2, :cond_0

    .line 517
    iget-object v3, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mKeyStore:Ljava/security/KeyStore;

    iget-object v4, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mKeyAliasName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/security/KeyStore;->getCertificate(Ljava/lang/String;)Ljava/security/cert/Certificate;

    move-result-object v3

    invoke-virtual {v3}, Ljava/security/cert/Certificate;->getPublicKey()Ljava/security/PublicKey;

    move-result-object v3

    .line 518
    move-object v4, v3

    check-cast v4, Ljava/security/interfaces/RSAPublicKey;

    invoke-interface {v4}, Ljava/security/interfaces/RSAPublicKey;->getModulus()Ljava/math/BigInteger;

    move-result-object v4

    invoke-virtual {v4}, Ljava/math/BigInteger;->bitLength()I

    move-result v4

    goto :goto_0

    .line 520
    :cond_0
    iget-object v3, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mKeyStore:Ljava/security/KeyStore;

    iget-object v4, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mKeyAliasName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/security/KeyStore;->getCertificate(Ljava/lang/String;)Ljava/security/cert/Certificate;

    move-result-object v3

    invoke-virtual {v3}, Ljava/security/cert/Certificate;->getPublicKey()Ljava/security/PublicKey;

    move-result-object v3

    .line 521
    iget-object v4, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mKeyStore:Ljava/security/KeyStore;

    iget-object v5, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mKeyAliasName:Ljava/lang/String;

    invoke-virtual {v4, v5, v0}, Ljava/security/KeyStore;->getKey(Ljava/lang/String;[C)Ljava/security/Key;

    move-result-object v4

    .line 522
    check-cast v3, Ljava/security/interfaces/RSAPublicKey;

    invoke-interface {v3}, Ljava/security/interfaces/RSAPublicKey;->getModulus()Ljava/math/BigInteger;

    move-result-object v3

    invoke-virtual {v3}, Ljava/math/BigInteger;->bitLength()I

    move-result v3

    move-object v7, v4

    move v4, v3

    move-object v3, v7

    :goto_0
    const-string v5, "RSA/ECB/PKCS1Padding"

    .line 525
    invoke-static {v5}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v5

    .line 526
    invoke-virtual {v5, p1, v3}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    .line 528
    div-int/lit8 v4, v4, 0x8

    const/4 v3, 0x0

    if-ne p1, p2, :cond_1

    const/16 p2, 0xb

    goto :goto_1

    :cond_1
    const/4 p2, 0x0

    :goto_1
    sub-int/2addr v4, p2

    .line 529
    new-array p2, v4, [B

    .line 531
    :goto_2
    array-length v4, p2

    invoke-virtual {v2, p2, v3, v4}, Ljava/io/ByteArrayInputStream;->read([BII)I

    move-result v4

    const/4 v6, -0x1

    if-eq v4, v6, :cond_3

    .line 532
    array-length v6, p2

    if-eq v4, v6, :cond_2

    .line 533
    invoke-static {p2, v3, v4}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p2

    .line 535
    :cond_2
    invoke-virtual {v5, p2}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object v4

    .line 536
    array-length v6, v4

    invoke-virtual {v1, v4, v3, v6}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_2

    .line 538
    :cond_3
    invoke-virtual {v2}, Ljava/io/ByteArrayInputStream;->close()V

    .line 539
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V

    .line 540
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p2

    .line 542
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "crypt with RSA fail, mode : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "KeystoreHelper"

    invoke-static {v1, p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v0
.end method

.method private decryptDataWithAES(Ljava/security/Key;Lcom/synology/sylib/security/data/CipherData;)[B
    .locals 5

    const-string v0, "Key is null with method "

    const-string v1, "KeystoreHelper"

    const/4 v2, 0x0

    if-nez p1, :cond_0

    .line 496
    :try_start_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/synology/sylib/security/KeyStoreHelper;->getMethod()Lcom/synology/sylib/security/KeyStoreHelper$Method;

    move-result-object p2

    invoke-static {p2}, Lcom/synology/sylib/security/KeyStoreHelper$Method;->access$000(Lcom/synology/sylib/security/KeyStoreHelper$Method;)I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " when decrypt"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    .line 499
    :cond_0
    sget-object v0, Lcom/synology/sylib/security/KeyStoreHelper;->CIPHER_ALGORITHM_AES:Ljava/lang/String;

    invoke-static {v0}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v0

    .line 500
    new-instance v3, Ljavax/crypto/spec/IvParameterSpec;

    invoke-virtual {p2}, Lcom/synology/sylib/security/data/CipherData;->getIVBytes()[B

    move-result-object v4

    invoke-direct {v3, v4}, Ljavax/crypto/spec/IvParameterSpec;-><init>([B)V

    const/4 v4, 0x2

    invoke-virtual {v0, v4, p1, v3}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 501
    invoke-virtual {p2}, Lcom/synology/sylib/security/data/CipherData;->getDateBytes()[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 503
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Decrypt With AES fail : "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-object v2
.end method

.method private encryptDataWithAES(Ljava/security/Key;[B)Lcom/synology/sylib/security/data/CipherData;
    .locals 6

    const-string v0, "Key is null with method "

    const-string v1, "KeystoreHelper"

    const/4 v2, 0x0

    if-nez p1, :cond_0

    .line 465
    :try_start_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/synology/sylib/security/KeyStoreHelper;->getMethod()Lcom/synology/sylib/security/KeyStoreHelper$Method;

    move-result-object p2

    invoke-static {p2}, Lcom/synology/sylib/security/KeyStoreHelper$Method;->access$000(Lcom/synology/sylib/security/KeyStoreHelper$Method;)I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " when encrypt"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    .line 469
    :cond_0
    sget-object v0, Lcom/synology/sylib/security/KeyStoreHelper;->CIPHER_ALGORITHM_AES:Ljava/lang/String;

    invoke-static {v0}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v0

    const/16 v3, 0x80

    .line 471
    invoke-static {v3}, Lcom/synology/sylib/security/KeyStoreHelper;->createInitialVector(I)[B

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    const/4 v4, 0x1

    .line 474
    :try_start_1
    new-instance v5, Ljavax/crypto/spec/IvParameterSpec;

    invoke-direct {v5, v3}, Ljavax/crypto/spec/IvParameterSpec;-><init>([B)V

    invoke-virtual {v0, v4, p1, v5}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V
    :try_end_1
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    goto :goto_0

    .line 478
    :catch_0
    :try_start_2
    invoke-virtual {v0, v4, p1}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    .line 480
    invoke-virtual {v0}, Ljavax/crypto/Cipher;->getParameters()Ljava/security/AlgorithmParameters;

    move-result-object p1

    const-class v3, Ljavax/crypto/spec/IvParameterSpec;

    invoke-virtual {p1, v3}, Ljava/security/AlgorithmParameters;->getParameterSpec(Ljava/lang/Class;)Ljava/security/spec/AlgorithmParameterSpec;

    move-result-object p1

    check-cast p1, Ljavax/crypto/spec/IvParameterSpec;

    .line 481
    invoke-virtual {p1}, Ljavax/crypto/spec/IvParameterSpec;->getIV()[B

    move-result-object v3

    .line 483
    :goto_0
    new-instance p1, Lcom/synology/sylib/security/data/CipherData;

    invoke-direct {p1}, Lcom/synology/sylib/security/data/CipherData;-><init>()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 484
    :try_start_3
    invoke-virtual {v0, p2}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/synology/sylib/security/data/CipherData;->setData([B)Lcom/synology/sylib/security/data/CipherData;

    move-result-object p2

    invoke-virtual {p2, v3}, Lcom/synology/sylib/security/data/CipherData;->setIV([B)Lcom/synology/sylib/security/data/CipherData;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_2

    :catch_1
    move-exception p2

    move-object v2, p1

    move-object p1, p2

    goto :goto_1

    :catch_2
    move-exception p1

    .line 486
    :goto_1
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Encrypt With AES fail : "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object p1, v2

    :goto_2
    return-object p1
.end method

.method public static get()Lcom/synology/sylib/security/KeyStoreHelper;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NullPointerException;
        }
    .end annotation

    .line 217
    sget-object v0, Lcom/synology/sylib/security/KeyStoreHelper;->sDefaultInstance:Lcom/synology/sylib/security/KeyStoreHelper;

    if-eqz v0, :cond_0

    return-object v0

    .line 218
    :cond_0
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Please call KeyStoreHelper.initDefaultSingleton(context) before calling KeyStoreHelper.get()"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static get(Landroid/content/Context;)Lcom/synology/sylib/security/KeyStoreHelper;
    .locals 2

    .line 200
    sget-object v0, Lcom/synology/sylib/security/KeyStoreHelper;->sDefaultInstance:Lcom/synology/sylib/security/KeyStoreHelper;

    if-nez v0, :cond_1

    .line 201
    const-class v0, Lcom/synology/sylib/security/KeyStoreHelper;

    monitor-enter v0

    .line 202
    :try_start_0
    sget-object v1, Lcom/synology/sylib/security/KeyStoreHelper;->sDefaultInstance:Lcom/synology/sylib/security/KeyStoreHelper;

    if-nez v1, :cond_0

    .line 203
    new-instance v1, Lcom/synology/sylib/security/KeyStoreHelper;

    invoke-direct {v1, p0}, Lcom/synology/sylib/security/KeyStoreHelper;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/synology/sylib/security/KeyStoreHelper;->sDefaultInstance:Lcom/synology/sylib/security/KeyStoreHelper;

    .line 205
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 207
    :cond_1
    :goto_0
    sget-object p0, Lcom/synology/sylib/security/KeyStoreHelper;->sDefaultInstance:Lcom/synology/sylib/security/KeyStoreHelper;

    return-object p0
.end method

.method private getAesKey()Ljava/security/Key;
    .locals 10

    .line 550
    sget-object v0, Lcom/synology/sylib/security/KeyStoreHelper$2;->$SwitchMap$com$synology$sylib$security$KeyStoreHelper$Method:[I

    invoke-direct {p0}, Lcom/synology/sylib/security/KeyStoreHelper;->getMethod()Lcom/synology/sylib/security/KeyStoreHelper$Method;

    move-result-object v1

    invoke-virtual {v1}, Lcom/synology/sylib/security/KeyStoreHelper$Method;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const-string v1, "AES"

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x2

    if-eq v0, v2, :cond_5

    if-eq v0, v4, :cond_4

    .line 573
    iget-object v0, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v3, "android_id"

    invoke-static {v0, v3}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v3, 0x20

    new-array v5, v3, [B

    .line 576
    invoke-static {v0}, Lcom/synology/sylib/security/KeyStoreHelper;->hexStringToBytes(Ljava/lang/String;)[B

    move-result-object v0

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v3, :cond_3

    .line 578
    array-length v7, v0

    rem-int v7, v6, v7

    .line 579
    array-length v8, v0

    div-int v8, v6, v8

    if-eq v8, v2, :cond_2

    if-eq v8, v4, :cond_1

    const/4 v9, 0x3

    if-eq v8, v9, :cond_0

    .line 590
    aget-byte v7, v0, v7

    aput-byte v7, v5, v6

    goto :goto_1

    .line 587
    :cond_0
    aget-byte v7, v0, v7

    or-int/lit8 v7, v7, -0x55

    int-to-byte v7, v7

    aput-byte v7, v5, v6

    goto :goto_1

    .line 584
    :cond_1
    aget-byte v7, v0, v7

    and-int/lit8 v7, v7, -0x55

    int-to-byte v7, v7

    aput-byte v7, v5, v6

    goto :goto_1

    .line 581
    :cond_2
    aget-byte v7, v0, v7

    xor-int/lit8 v7, v7, -0x55

    int-to-byte v7, v7

    aput-byte v7, v5, v6

    :goto_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 593
    :cond_3
    new-instance v0, Ljavax/crypto/spec/SecretKeySpec;

    invoke-direct {v0, v5, v1}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    return-object v0

    .line 564
    :cond_4
    :try_start_0
    iget-object v0, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mKeyStore:Ljava/security/KeyStore;

    iget-object v1, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mKeyAliasName:Ljava/lang/String;

    invoke-virtual {v0, v1, v3}, Ljava/security/KeyStore;->getEntry(Ljava/lang/String;Ljava/security/KeyStore$ProtectionParameter;)Ljava/security/KeyStore$Entry;

    move-result-object v0

    check-cast v0, Ljava/security/KeyStore$SecretKeyEntry;

    .line 565
    invoke-virtual {v0}, Ljava/security/KeyStore$SecretKeyEntry;->getSecretKey()Ljavax/crypto/SecretKey;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 567
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    return-object v3

    .line 552
    :cond_5
    invoke-direct {p0}, Lcom/synology/sylib/security/KeyStoreHelper;->getPrefAESKey()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_6

    return-object v3

    .line 556
    :cond_6
    invoke-static {v0, v4}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v0

    invoke-direct {p0, v4, v0}, Lcom/synology/sylib/security/KeyStoreHelper;->cryptRSA(I[B)[B

    move-result-object v0

    if-nez v0, :cond_7

    return-object v3

    .line 560
    :cond_7
    new-instance v2, Ljavax/crypto/spec/SecretKeySpec;

    invoke-direct {v2, v0, v1}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    return-object v2
.end method

.method private getKeyStoreAlgorithm()Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    .line 631
    :try_start_0
    iget-object v1, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mKeyStore:Ljava/security/KeyStore;

    iget-object v2, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mKeyAliasName:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Ljava/security/KeyStore;->getEntry(Ljava/lang/String;Ljava/security/KeyStore$ProtectionParameter;)Ljava/security/KeyStore$Entry;

    move-result-object v1

    check-cast v1, Ljava/security/KeyStore$SecretKeyEntry;

    .line 632
    invoke-virtual {v1}, Ljava/security/KeyStore$SecretKeyEntry;->getSecretKey()Ljavax/crypto/SecretKey;

    move-result-object v1

    invoke-interface {v1}, Ljavax/crypto/SecretKey;->getAlgorithm()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 637
    :catch_0
    :try_start_1
    iget-object v1, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mKeyStore:Ljava/security/KeyStore;

    iget-object v2, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mKeyAliasName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/security/KeyStore;->getCertificate(Ljava/lang/String;)Ljava/security/cert/Certificate;

    move-result-object v1

    invoke-virtual {v1}, Ljava/security/cert/Certificate;->getPublicKey()Ljava/security/PublicKey;

    move-result-object v1

    invoke-interface {v1}, Ljava/security/PublicKey;->getAlgorithm()Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    return-object v0
.end method

.method private getMetaData()Landroid/os/Bundle;
    .locals 4

    .line 281
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 283
    :try_start_0
    iget-object v1, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    iget-object v2, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x80

    invoke-virtual {v1, v2, v3}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    .line 284
    iget-object v2, v1, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    if-eqz v2, :cond_0

    iget-object v0, v1, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    const-string v2, "KeystoreHelper"

    const-string v3, "Can not get meta-data, use default setting."

    .line 286
    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    :goto_0
    return-object v0
.end method

.method private getMethod()Lcom/synology/sylib/security/KeyStoreHelper$Method;
    .locals 3

    .line 602
    iget-object v0, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mCachedMethod:Lcom/synology/sylib/security/KeyStoreHelper$Method;

    if-nez v0, :cond_0

    .line 603
    iget-object v0, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mPrefs:Landroid/content/SharedPreferences;

    sget-object v1, Lcom/synology/sylib/security/KeyStoreHelper$Method;->NOT_SPECIFIC:Lcom/synology/sylib/security/KeyStoreHelper$Method;

    invoke-static {v1}, Lcom/synology/sylib/security/KeyStoreHelper$Method;->access$000(Lcom/synology/sylib/security/KeyStoreHelper$Method;)I

    move-result v1

    const-string v2, "method"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Lcom/synology/sylib/security/KeyStoreHelper$Method;->get(I)Lcom/synology/sylib/security/KeyStoreHelper$Method;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mCachedMethod:Lcom/synology/sylib/security/KeyStoreHelper$Method;

    .line 605
    :cond_0
    iget-object v0, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mCachedMethod:Lcom/synology/sylib/security/KeyStoreHelper$Method;

    return-object v0
.end method

.method private getPrefAESKey()Ljava/lang/String;
    .locals 3

    .line 610
    iget-object v0, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mCachedPrefAesKey:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 611
    iget-object v0, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mPrefs:Landroid/content/SharedPreferences;

    const-string v1, "data"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mCachedPrefAesKey:Ljava/lang/String;

    .line 613
    :cond_0
    iget-object v0, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mCachedPrefAesKey:Ljava/lang/String;

    return-object v0
.end method

.method private static hexStringToBytes(Ljava/lang/String;)[B
    .locals 7

    .line 954
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    .line 955
    rem-int/lit8 v1, v0, 0x2

    if-eqz v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    .line 957
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "0"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 959
    :cond_0
    div-int/lit8 v1, v0, 0x2

    new-array v1, v1, [B

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 961
    div-int/lit8 v3, v2, 0x2

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x10

    invoke-static {v4, v5}, Ljava/lang/Character;->digit(CI)I

    move-result v4

    shl-int/lit8 v4, v4, 0x4

    add-int/lit8 v6, v2, 0x1

    .line 962
    invoke-virtual {p0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6, v5}, Ljava/lang/Character;->digit(CI)I

    move-result v5

    add-int/2addr v4, v5

    int-to-byte v4, v4

    aput-byte v4, v1, v3

    add-int/lit8 v2, v2, 0x2

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method public static initDefaultSingleton(Landroid/content/Context;)Lcom/synology/sylib/security/KeyStoreHelper;
    .locals 0

    .line 190
    invoke-static {p0}, Lcom/synology/sylib/security/KeyStoreHelper;->get(Landroid/content/Context;)Lcom/synology/sylib/security/KeyStoreHelper;

    move-result-object p0

    return-object p0
.end method

.method private initKeyStore()V
    .locals 5

    const-string v0, "KeystoreHelper"

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 666
    :try_start_0
    iget-object v3, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mKeyStore:Ljava/security/KeyStore;

    if-nez v3, :cond_0

    const-string v3, "AndroidKeyStore"

    .line 667
    invoke-static {v3}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;

    move-result-object v3

    iput-object v3, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mKeyStore:Ljava/security/KeyStore;

    .line 668
    invoke-virtual {v3, v1}, Ljava/security/KeyStore;->load(Ljava/security/KeyStore$LoadStoreParameter;)V

    .line 670
    :cond_0
    invoke-direct {p0}, Lcom/synology/sylib/security/KeyStoreHelper;->needCreateKey()Z

    move-result v3

    if-nez v3, :cond_2

    .line 671
    invoke-direct {p0}, Lcom/synology/sylib/security/KeyStoreHelper;->isUsingSimpleEncode()Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v3, "Using Simple encoding"

    .line 672
    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_1
    const-string v3, "Key alias found"

    .line 674
    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :cond_2
    const/4 v0, 0x1

    goto :goto_1

    :catch_0
    move-exception v3

    const-string v4, "Can not access Android key store"

    .line 680
    invoke-static {v0, v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    .line 687
    :goto_1
    invoke-virtual {p0}, Lcom/synology/sylib/security/KeyStoreHelper;->deleteKey()V

    if-eqz v0, :cond_5

    .line 692
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x17

    if-lt v0, v3, :cond_3

    .line 693
    invoke-direct {p0}, Lcom/synology/sylib/security/KeyStoreHelper;->internal_genAESKey23()Z

    move-result v0

    goto :goto_2

    :cond_3
    const/4 v0, 0x0

    :goto_2
    if-nez v0, :cond_4

    .line 697
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v4, v3, :cond_4

    .line 698
    invoke-direct {p0}, Lcom/synology/sylib/security/KeyStoreHelper;->internal_genRSAKey23()Z

    move-result v0

    goto :goto_3

    :cond_4
    if-nez v0, :cond_6

    .line 700
    invoke-direct {p0}, Lcom/synology/sylib/security/KeyStoreHelper;->internal_genRSAKey18()Z

    move-result v0

    goto :goto_3

    :cond_5
    const/4 v0, 0x0

    :cond_6
    :goto_3
    if-nez v0, :cond_7

    .line 706
    sget-object v0, Lcom/synology/sylib/security/KeyStoreHelper$Method;->SIMPLE_ENCODE:Lcom/synology/sylib/security/KeyStoreHelper$Method;

    invoke-direct {p0, v0, v1}, Lcom/synology/sylib/security/KeyStoreHelper;->savePreference(Lcom/synology/sylib/security/KeyStoreHelper$Method;Ljava/lang/String;)V

    .line 708
    :cond_7
    invoke-direct {p0, v2}, Lcom/synology/sylib/security/KeyStoreHelper;->markNeedInit(Z)V

    return-void
.end method

.method private initWithFutureTask()V
    .locals 2

    .line 646
    new-instance v0, Ljava/util/concurrent/FutureTask;

    new-instance v1, Lcom/synology/sylib/security/KeyStoreHelper$1;

    invoke-direct {v1, p0}, Lcom/synology/sylib/security/KeyStoreHelper$1;-><init>(Lcom/synology/sylib/security/KeyStoreHelper;)V

    invoke-direct {v0, v1}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    iput-object v0, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mFutureTaskLock:Ljava/util/concurrent/FutureTask;

    .line 660
    new-instance v0, Ljava/lang/Thread;

    iget-object v1, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mFutureTaskLock:Ljava/util/concurrent/FutureTask;

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private internal_genAESKey23()Z
    .locals 7

    const-string v0, "Ready to generate AES key in KeyStore for 23+"

    const-string v1, "KeystoreHelper"

    .line 713
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    :try_start_0
    const-string v2, "AES"

    const-string v3, "AndroidKeyStore"

    .line 716
    invoke-static {v2, v3}, Ljavax/crypto/KeyGenerator;->getInstance(Ljava/lang/String;Ljava/lang/String;)Ljavax/crypto/KeyGenerator;

    move-result-object v2

    .line 719
    new-instance v3, Landroid/security/keystore/KeyGenParameterSpec$Builder;

    iget-object v4, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mKeyAliasName:Ljava/lang/String;

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Landroid/security/keystore/KeyGenParameterSpec$Builder;-><init>(Ljava/lang/String;I)V

    const/16 v4, 0x100

    .line 721
    invoke-virtual {v3, v4}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setKeySize(I)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v3

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/String;

    sget-object v6, Lcom/synology/sylib/security/KeyStoreHelper;->AES_BLOCK_MODE:Ljava/lang/String;

    aput-object v6, v5, v0

    .line 722
    invoke-virtual {v3, v5}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setBlockModes([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v3

    new-array v5, v4, [Ljava/lang/String;

    sget-object v6, Lcom/synology/sylib/security/KeyStoreHelper;->AES_PADDING_MODE:Ljava/lang/String;

    aput-object v6, v5, v0

    .line 723
    invoke-virtual {v3, v5}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setEncryptionPaddings([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v3

    .line 724
    invoke-virtual {v3}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->build()Landroid/security/keystore/KeyGenParameterSpec;

    move-result-object v3

    .line 726
    invoke-virtual {v2, v3}, Ljavax/crypto/KeyGenerator;->init(Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 727
    invoke-virtual {v2}, Ljavax/crypto/KeyGenerator;->generateKey()Ljavax/crypto/SecretKey;

    const-string v2, "Init Key store AES 23+"

    .line 728
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 729
    sget-object v2, Lcom/synology/sylib/security/KeyStoreHelper$Method;->AES_KEYSTORE:Lcom/synology/sylib/security/KeyStoreHelper$Method;

    const/4 v3, 0x0

    invoke-direct {p0, v2, v3}, Lcom/synology/sylib/security/KeyStoreHelper;->savePreference(Lcom/synology/sylib/security/KeyStoreHelper$Method;Ljava/lang/String;)V

    .line 730
    invoke-direct {p0}, Lcom/synology/sylib/security/KeyStoreHelper;->internal_testCrypt()Z

    move-result v2

    if-eqz v2, :cond_0

    return v4

    .line 731
    :cond_0
    new-instance v2, Ljava/lang/RuntimeException;

    const-string v3, "Test crypt fail"

    invoke-direct {v2, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v2

    .line 735
    invoke-virtual {p0}, Lcom/synology/sylib/security/KeyStoreHelper;->deleteKey()V

    .line 736
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Can not create AES key for 23+ : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method private internal_genRSAKey18()Z
    .locals 10

    const-string v0, "Init Key store RSA 18+ "

    const-string v1, " - with "

    const-string v2, "CN="

    const-string v3, "Ready to generate RSA key in KeyStore for 18+"

    const-string v4, "KeystoreHelper"

    .line 773
    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 776
    :try_start_0
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v3

    .line 777
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v5

    const/16 v6, 0x64

    const/4 v7, 0x1

    .line 778
    invoke-virtual {v5, v7, v6}, Ljava/util/Calendar;->add(II)V

    .line 779
    new-instance v6, Landroid/security/KeyPairGeneratorSpec$Builder;

    iget-object v8, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mContext:Landroid/content/Context;

    invoke-direct {v6, v8}, Landroid/security/KeyPairGeneratorSpec$Builder;-><init>(Landroid/content/Context;)V

    iget-object v8, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mKeyAliasName:Ljava/lang/String;

    .line 780
    invoke-virtual {v6, v8}, Landroid/security/KeyPairGeneratorSpec$Builder;->setAlias(Ljava/lang/String;)Landroid/security/KeyPairGeneratorSpec$Builder;

    move-result-object v6

    new-instance v8, Ljavax/security/auth/x500/X500Principal;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mKeyAliasName:Ljava/lang/String;

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v8, v2}, Ljavax/security/auth/x500/X500Principal;-><init>(Ljava/lang/String;)V

    .line 781
    invoke-virtual {v6, v8}, Landroid/security/KeyPairGeneratorSpec$Builder;->setSubject(Ljavax/security/auth/x500/X500Principal;)Landroid/security/KeyPairGeneratorSpec$Builder;

    move-result-object v2

    sget-object v6, Ljava/math/BigInteger;->TEN:Ljava/math/BigInteger;

    .line 782
    invoke-virtual {v2, v6}, Landroid/security/KeyPairGeneratorSpec$Builder;->setSerialNumber(Ljava/math/BigInteger;)Landroid/security/KeyPairGeneratorSpec$Builder;

    move-result-object v2

    .line 783
    invoke-virtual {v3}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/security/KeyPairGeneratorSpec$Builder;->setStartDate(Ljava/util/Date;)Landroid/security/KeyPairGeneratorSpec$Builder;

    move-result-object v2

    .line 784
    invoke-virtual {v5}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/security/KeyPairGeneratorSpec$Builder;->setEndDate(Ljava/util/Date;)Landroid/security/KeyPairGeneratorSpec$Builder;

    move-result-object v2

    .line 787
    iget v3, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mRSABitLength:I

    invoke-virtual {v2, v3}, Landroid/security/KeyPairGeneratorSpec$Builder;->setKeySize(I)Landroid/security/KeyPairGeneratorSpec$Builder;

    .line 788
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mRSABitLength:I

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "-bits"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "RSA"

    const-string v5, "AndroidKeyStore"

    .line 792
    invoke-static {v3, v5}, Ljava/security/KeyPairGenerator;->getInstance(Ljava/lang/String;Ljava/lang/String;)Ljava/security/KeyPairGenerator;

    move-result-object v3

    .line 793
    invoke-virtual {v2}, Landroid/security/KeyPairGeneratorSpec$Builder;->build()Landroid/security/KeyPairGeneratorSpec;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/security/KeyPairGenerator;->initialize(Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 794
    invoke-virtual {v3}, Ljava/security/KeyPairGenerator;->generateKeyPair()Ljava/security/KeyPair;

    .line 795
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 796
    invoke-direct {p0}, Lcom/synology/sylib/security/KeyStoreHelper;->internal_generateAesKey()V

    .line 797
    invoke-direct {p0}, Lcom/synology/sylib/security/KeyStoreHelper;->internal_testCrypt()Z

    move-result v0

    if-eqz v0, :cond_0

    return v7

    .line 798
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Test crypt fail"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    .line 802
    invoke-virtual {p0}, Lcom/synology/sylib/security/KeyStoreHelper;->deleteKey()V

    .line 803
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Can not create RSA key for 18+ : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    return v0
.end method

.method private internal_genRSAKey23()Z
    .locals 6

    const-string v0, "Init Key store RSA 23+ - with "

    const-string v1, "Ready to generate RSA key in KeyStore for 23+"

    const-string v2, "KeystoreHelper"

    .line 743
    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_0
    const-string v1, "RSA"

    const-string v3, "AndroidKeyStore"

    .line 746
    invoke-static {v1, v3}, Ljava/security/KeyPairGenerator;->getInstance(Ljava/lang/String;Ljava/lang/String;)Ljava/security/KeyPairGenerator;

    move-result-object v1

    .line 748
    new-instance v3, Landroid/security/keystore/KeyGenParameterSpec$Builder;

    iget-object v4, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mKeyAliasName:Ljava/lang/String;

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Landroid/security/keystore/KeyGenParameterSpec$Builder;-><init>(Ljava/lang/String;I)V

    const-string v4, "ECB"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    .line 750
    invoke-virtual {v3, v4}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setBlockModes([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v3

    const-string v4, "SHA-256"

    const-string v5, "SHA-512"

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v4

    .line 751
    invoke-virtual {v3, v4}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setDigests([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v3

    const-string v4, "PKCS1Padding"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    .line 752
    invoke-virtual {v3, v4}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setEncryptionPaddings([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v3

    iget v4, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mRSABitLength:I

    .line 753
    invoke-virtual {v3, v4}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setKeySize(I)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v3

    .line 754
    invoke-virtual {v3}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->build()Landroid/security/keystore/KeyGenParameterSpec;

    move-result-object v3

    .line 756
    invoke-virtual {v1, v3}, Ljava/security/KeyPairGenerator;->initialize(Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 757
    invoke-virtual {v1}, Ljava/security/KeyPairGenerator;->generateKeyPair()Ljava/security/KeyPair;

    .line 758
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mRSABitLength:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "-bits"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 759
    invoke-direct {p0}, Lcom/synology/sylib/security/KeyStoreHelper;->internal_generateAesKey()V

    .line 760
    invoke-direct {p0}, Lcom/synology/sylib/security/KeyStoreHelper;->internal_testCrypt()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    .line 761
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Test crypt fail"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    .line 765
    invoke-virtual {p0}, Lcom/synology/sylib/security/KeyStoreHelper;->deleteKey()V

    .line 766
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Can not create RSA key for 23+ : "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    return v0
.end method

.method private internal_generateAesKey()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, " ==> Generating AES key..."

    const-string v1, "KeystoreHelper"

    .line 809
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v0, 0x100

    .line 810
    invoke-static {v0}, Lcom/synology/sylib/security/KeyStoreHelper;->createAESKey(I)Ljavax/crypto/SecretKey;

    move-result-object v0

    .line 811
    sget-object v2, Lcom/synology/sylib/security/KeyStoreHelper$Method;->RSA_HYBRID:Lcom/synology/sylib/security/KeyStoreHelper$Method;

    const/4 v3, 0x1

    .line 812
    invoke-interface {v0}, Ljavax/crypto/SecretKey;->getEncoded()[B

    move-result-object v0

    invoke-direct {p0, v3, v0}, Lcom/synology/sylib/security/KeyStoreHelper;->cryptRSA(I[B)[B

    move-result-object v0

    const/4 v3, 0x2

    .line 813
    invoke-static {v0, v3}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v0

    .line 814
    invoke-direct {p0, v2, v0}, Lcom/synology/sylib/security/KeyStoreHelper;->savePreference(Lcom/synology/sylib/security/KeyStoreHelper$Method;Ljava/lang/String;)V

    const-string v0, " ==> Generate AES key -- DONE"

    .line 815
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private internal_testCrypt()Z
    .locals 4

    .line 820
    invoke-direct {p0}, Lcom/synology/sylib/security/KeyStoreHelper;->getAesKey()Ljava/security/Key;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const-string v2, "KeystoreHelper"

    .line 825
    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    invoke-direct {p0, v0, v3}, Lcom/synology/sylib/security/KeyStoreHelper;->encryptDataWithAES(Ljava/security/Key;[B)Lcom/synology/sylib/security/data/CipherData;

    move-result-object v3

    if-nez v3, :cond_1

    return v1

    .line 830
    :cond_1
    invoke-direct {p0, v0, v3}, Lcom/synology/sylib/security/KeyStoreHelper;->decryptDataWithAES(Ljava/security/Key;Lcom/synology/sylib/security/data/CipherData;)[B

    move-result-object v0

    if-nez v0, :cond_2

    return v1

    .line 834
    :cond_2
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private isAlgorithmMatch()Z
    .locals 4

    .line 617
    invoke-direct {p0}, Lcom/synology/sylib/security/KeyStoreHelper;->getKeyStoreAlgorithm()Ljava/lang/String;

    move-result-object v0

    .line 618
    invoke-direct {p0}, Lcom/synology/sylib/security/KeyStoreHelper;->getMethod()Lcom/synology/sylib/security/KeyStoreHelper$Method;

    move-result-object v1

    .line 619
    sget-object v2, Lcom/synology/sylib/security/KeyStoreHelper$2;->$SwitchMap$com$synology$sylib$security$KeyStoreHelper$Method:[I

    invoke-virtual {v1}, Lcom/synology/sylib/security/KeyStoreHelper$Method;->ordinal()I

    move-result v1

    aget v1, v2, v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_2

    const/4 v3, 0x2

    if-eq v1, v3, :cond_1

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    return v2

    :cond_1
    const-string v1, "AES"

    .line 623
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0

    :cond_2
    const-string v1, "RSA"

    .line 621
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private isUsingSimpleEncode()Z
    .locals 2

    .line 598
    invoke-direct {p0}, Lcom/synology/sylib/security/KeyStoreHelper;->getMethod()Lcom/synology/sylib/security/KeyStoreHelper$Method;

    move-result-object v0

    invoke-static {v0}, Lcom/synology/sylib/security/KeyStoreHelper$Method;->access$000(Lcom/synology/sylib/security/KeyStoreHelper$Method;)I

    move-result v0

    sget-object v1, Lcom/synology/sylib/security/KeyStoreHelper$Method;->SIMPLE_ENCODE:Lcom/synology/sylib/security/KeyStoreHelper$Method;

    invoke-static {v1}, Lcom/synology/sylib/security/KeyStoreHelper$Method;->access$000(Lcom/synology/sylib/security/KeyStoreHelper$Method;)I

    move-result v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private markNeedInit(Z)V
    .locals 0

    .line 874
    iput-boolean p1, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mNeedInit:Z

    return-void
.end method

.method private needCreateKey()Z
    .locals 3

    .line 857
    iget-object v0, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mKeyStore:Ljava/security/KeyStore;

    if-nez v0, :cond_0

    :try_start_0
    const-string v0, "AndroidKeyStore"

    .line 859
    invoke-static {v0}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mKeyStore:Ljava/security/KeyStore;

    const/4 v1, 0x0

    .line 860
    invoke-virtual {v0, v1}, Ljava/security/KeyStore;->load(Ljava/security/KeyStore$LoadStoreParameter;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    const/4 v0, 0x1

    .line 866
    :try_start_1
    invoke-direct {p0}, Lcom/synology/sylib/security/KeyStoreHelper;->isUsingSimpleEncode()Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mKeyStore:Ljava/security/KeyStore;

    iget-object v2, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mKeyAliasName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z

    move-result v1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 869
    :catch_1
    :goto_0
    invoke-direct {p0, v0}, Lcom/synology/sylib/security/KeyStoreHelper;->markNeedInit(Z)V

    return v0
.end method

.method private savePreference(Lcom/synology/sylib/security/KeyStoreHelper$Method;Ljava/lang/String;)V
    .locals 2

    .line 878
    iget-object v0, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mPrefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "method"

    .line 879
    invoke-static {p1}, Lcom/synology/sylib/security/KeyStoreHelper$Method;->access$000(Lcom/synology/sylib/security/KeyStoreHelper$Method;)I

    move-result p1

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string p1, "data"

    if-nez p2, :cond_0

    .line 881
    invoke-interface {v0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 883
    :cond_0
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 885
    :goto_0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private waitInitDone()V
    .locals 3

    .line 838
    iget-object v0, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mFutureTaskLock:Ljava/util/concurrent/FutureTask;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/concurrent/FutureTask;->isDone()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 842
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mFutureTaskLock:Ljava/util/concurrent/FutureTask;

    invoke-virtual {v0}, Ljava/util/concurrent/FutureTask;->get()Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 844
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Fail when waiting finish : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "KeystoreHelper"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method


# virtual methods
.method public decrypt(Lcom/synology/sylib/security/data/CipherData;)[B
    .locals 2

    .line 398
    invoke-direct {p0}, Lcom/synology/sylib/security/KeyStoreHelper;->waitInitDone()V

    .line 399
    monitor-enter p0

    .line 400
    :try_start_0
    invoke-direct {p0}, Lcom/synology/sylib/security/KeyStoreHelper;->checkNeedInit()V

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 401
    invoke-virtual {p1}, Lcom/synology/sylib/security/data/CipherData;->isDataEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 402
    :cond_0
    invoke-direct {p0}, Lcom/synology/sylib/security/KeyStoreHelper;->getAesKey()Ljava/security/Key;

    move-result-object v1

    invoke-direct {p0, v1, p1}, Lcom/synology/sylib/security/KeyStoreHelper;->decryptDataWithAES(Ljava/security/Key;Lcom/synology/sylib/security/data/CipherData;)[B

    move-result-object p1

    if-nez p1, :cond_1

    .line 404
    monitor-exit p0

    return-object v0

    .line 406
    :cond_1
    monitor-exit p0

    return-object p1

    .line 401
    :cond_2
    :goto_0
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception p1

    .line 407
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public decryptAsString(Lcom/synology/sylib/security/data/CipherData;)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 371
    invoke-virtual {p0, p1, v0}, Lcom/synology/sylib/security/KeyStoreHelper;->decryptAsString(Lcom/synology/sylib/security/data/CipherData;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public decryptAsString(Lcom/synology/sylib/security/data/CipherData;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 383
    invoke-virtual {p0, p1}, Lcom/synology/sylib/security/KeyStoreHelper;->decrypt(Lcom/synology/sylib/security/data/CipherData;)[B

    move-result-object p1

    if-nez p1, :cond_0

    return-object p2

    .line 387
    :cond_0
    new-instance p2, Ljava/lang/String;

    invoke-direct {p2, p1}, Ljava/lang/String;-><init>([B)V

    return-object p2
.end method

.method public decryptAsString(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 348
    invoke-static {p1}, Lcom/synology/sylib/security/data/CipherData;->fromEncoded(Ljava/lang/String;)Lcom/synology/sylib/security/data/CipherData;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/synology/sylib/security/KeyStoreHelper;->decryptAsString(Lcom/synology/sylib/security/data/CipherData;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public decryptAsString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 360
    invoke-static {p1}, Lcom/synology/sylib/security/data/CipherData;->fromEncoded(Ljava/lang/String;)Lcom/synology/sylib/security/data/CipherData;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcom/synology/sylib/security/KeyStoreHelper;->decryptAsString(Lcom/synology/sylib/security/data/CipherData;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public declared-synchronized deleteKey()V
    .locals 3

    monitor-enter p0

    .line 439
    :try_start_0
    iget-object v0, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mPrefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 441
    :try_start_1
    iget-object v0, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mKeyStore:Ljava/security/KeyStore;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mKeyAliasName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 442
    iget-object v0, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mKeyStore:Ljava/security/KeyStore;

    iget-object v1, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mKeyAliasName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/security/KeyStore;->deleteEntry(Ljava/lang/String;)V

    const-string v0, "KeystoreHelper"

    const-string v1, "Key entry removed"

    .line 443
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/security/KeyStoreException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v0

    :try_start_2
    const-string v1, "KeystoreHelper"

    const-string v2, "Other exception"

    .line 448
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    :catch_1
    move-exception v0

    const-string v1, "KeystoreHelper"

    const-string v2, "Can not remove key entry"

    .line 446
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    :goto_0
    const/4 v0, 0x0

    .line 450
    iput-object v0, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mCachedPrefAesKey:Ljava/lang/String;

    .line 451
    iput-object v0, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mCachedMethod:Lcom/synology/sylib/security/KeyStoreHelper$Method;

    const/4 v0, 0x1

    .line 452
    invoke-direct {p0, v0}, Lcom/synology/sylib/security/KeyStoreHelper;->markNeedInit(Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 453
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public dumpLogcat(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 894
    invoke-virtual {p0, p1, v0}, Lcom/synology/sylib/security/KeyStoreHelper;->dumpLogcat(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public dumpLogcat(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public encrypt(Ljava/lang/String;)Lcom/synology/sylib/security/data/CipherData;
    .locals 1

    .line 308
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 309
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/synology/sylib/security/KeyStoreHelper;->encrypt([B)Lcom/synology/sylib/security/data/CipherData;

    move-result-object p1

    return-object p1
.end method

.method public encrypt([B)Lcom/synology/sylib/security/data/CipherData;
    .locals 1

    .line 320
    invoke-direct {p0}, Lcom/synology/sylib/security/KeyStoreHelper;->waitInitDone()V

    .line 321
    monitor-enter p0

    .line 322
    :try_start_0
    invoke-direct {p0}, Lcom/synology/sylib/security/KeyStoreHelper;->checkNeedInit()V

    .line 323
    invoke-direct {p0}, Lcom/synology/sylib/security/KeyStoreHelper;->getAesKey()Ljava/security/Key;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/synology/sylib/security/KeyStoreHelper;->encryptDataWithAES(Ljava/security/Key;[B)Lcom/synology/sylib/security/data/CipherData;

    move-result-object p1

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    .line 324
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public encryptAndEncode(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 335
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 336
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/synology/sylib/security/KeyStoreHelper;->encrypt([B)Lcom/synology/sylib/security/data/CipherData;

    move-result-object p1

    if-nez p1, :cond_1

    goto :goto_0

    .line 337
    :cond_1
    invoke-virtual {p1}, Lcom/synology/sylib/security/data/CipherData;->getEncoded()Ljava/lang/String;

    move-result-object v1

    :goto_0
    return-object v1
.end method

.method public getAliasName()Ljava/lang/String;
    .locals 1

    .line 457
    iget-object v0, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mKeyAliasName:Ljava/lang/String;

    return-object v0
.end method

.method public reInit()V
    .locals 1

    .line 295
    iget-boolean v0, p0, Lcom/synology/sylib/security/KeyStoreHelper;->mNeedInit:Z

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/synology/sylib/security/KeyStoreHelper;->needCreateKey()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 296
    :cond_0
    invoke-direct {p0}, Lcom/synology/sylib/security/KeyStoreHelper;->initWithFutureTask()V

    :cond_1
    return-void
.end method

.method public validateKey()Z
    .locals 1

    .line 416
    const-class v0, Lcom/synology/sylib/security/KeyStoreHelper;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/synology/sylib/security/KeyStoreHelper;->validateKey(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public validateKey(Ljava/lang/String;)Z
    .locals 1

    .line 426
    invoke-direct {p0}, Lcom/synology/sylib/security/KeyStoreHelper;->isAlgorithmMatch()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 430
    :cond_0
    invoke-virtual {p0, p1}, Lcom/synology/sylib/security/KeyStoreHelper;->encrypt(Ljava/lang/String;)Lcom/synology/sylib/security/data/CipherData;

    move-result-object v0

    .line 431
    invoke-virtual {p0, v0}, Lcom/synology/sylib/security/KeyStoreHelper;->decryptAsString(Lcom/synology/sylib/security/data/CipherData;)Ljava/lang/String;

    move-result-object v0

    .line 432
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method
