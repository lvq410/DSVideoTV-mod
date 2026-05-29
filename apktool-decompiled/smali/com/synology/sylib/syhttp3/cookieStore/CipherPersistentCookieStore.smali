.class public Lcom/synology/sylib/syhttp3/cookieStore/CipherPersistentCookieStore;
.super Lcom/synology/sylib/syhttp3/cookieStore/PersistentCookieStore;
.source "CipherPersistentCookieStore.java"


# static fields
.field public static final DEFAULT_PREFS_NAME:Ljava/lang/String; = "synoCookieStore"

.field private static final TAG:Ljava/lang/String; = "CipherPersistentCookieStore"


# instance fields
.field private mKeyStoreHelper:Lcom/synology/sylib/security/KeyStoreHelper;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 25
    invoke-direct {p0, p1}, Lcom/synology/sylib/syhttp3/cookieStore/PersistentCookieStore;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1, p2}, Lcom/synology/sylib/syhttp3/cookieStore/PersistentCookieStore;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method convertCookieToString(Ljava/net/HttpCookie;)Ljava/lang/String;
    .locals 1

    .line 52
    new-instance v0, Lcom/synology/sylib/syhttp3/cookieStore/SerializableHttpCookie;

    invoke-direct {v0}, Lcom/synology/sylib/syhttp3/cookieStore/SerializableHttpCookie;-><init>()V

    invoke-virtual {v0, p1}, Lcom/synology/sylib/syhttp3/cookieStore/SerializableHttpCookie;->encode(Ljava/net/HttpCookie;)Ljava/lang/String;

    move-result-object p1

    .line 53
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/cookieStore/CipherPersistentCookieStore;->mKeyStoreHelper:Lcom/synology/sylib/security/KeyStoreHelper;

    invoke-virtual {v0, p1}, Lcom/synology/sylib/security/KeyStoreHelper;->encrypt(Ljava/lang/String;)Lcom/synology/sylib/security/data/CipherData;

    move-result-object p1

    if-nez p1, :cond_0

    .line 55
    invoke-virtual {p0}, Lcom/synology/sylib/syhttp3/cookieStore/CipherPersistentCookieStore;->getTag()Ljava/lang/String;

    move-result-object p1

    const-string v0, "save cookie fail"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    return-object p1

    .line 58
    :cond_0
    invoke-virtual {p1}, Lcom/synology/sylib/security/data/CipherData;->getEncoded()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method convertStringToCookie(Ljava/lang/String;)Ljava/net/HttpCookie;
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/cookieStore/CipherPersistentCookieStore;->mKeyStoreHelper:Lcom/synology/sylib/security/KeyStoreHelper;

    invoke-static {p1}, Lcom/synology/sylib/security/data/CipherData;->fromEncoded(Ljava/lang/String;)Lcom/synology/sylib/security/data/CipherData;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/synology/sylib/security/KeyStoreHelper;->decryptAsString(Lcom/synology/sylib/security/data/CipherData;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    .line 66
    invoke-virtual {p0}, Lcom/synology/sylib/syhttp3/cookieStore/CipherPersistentCookieStore;->getTag()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Decode cookie fail"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    return-object p1

    .line 69
    :cond_0
    new-instance v0, Lcom/synology/sylib/syhttp3/cookieStore/SerializableHttpCookie;

    invoke-direct {v0}, Lcom/synology/sylib/syhttp3/cookieStore/SerializableHttpCookie;-><init>()V

    invoke-virtual {v0, p1}, Lcom/synology/sylib/syhttp3/cookieStore/SerializableHttpCookie;->decode(Ljava/lang/String;)Ljava/net/HttpCookie;

    move-result-object p1

    return-object p1
.end method

.method protected getPersistentPrefsName()Ljava/lang/String;
    .locals 1

    const-string v0, "synoCookieStore"

    return-object v0
.end method

.method protected getTag()Ljava/lang/String;
    .locals 1

    .line 35
    sget-object v0, Lcom/synology/sylib/syhttp3/cookieStore/CipherPersistentCookieStore;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method onBeforeInit(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 46
    invoke-static {p1}, Lcom/synology/sylib/security/KeyStoreHelper;->get(Landroid/content/Context;)Lcom/synology/sylib/security/KeyStoreHelper;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/sylib/syhttp3/cookieStore/CipherPersistentCookieStore;->mKeyStoreHelper:Lcom/synology/sylib/security/KeyStoreHelper;

    return-void
.end method
