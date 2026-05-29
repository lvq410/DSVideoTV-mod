.class public Lcom/synology/sylib/syhttp3/util/CertificateUtil;
.super Ljava/lang/Object;
.source "CertificateUtil.java"


# static fields
.field private static final PREF_REQUEST_FINGERPRINTS:Ljava/lang/String; = "pref_request_fingerprints"

.field private static sFingerprintMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 14
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/synology/sylib/syhttp3/util/CertificateUtil;->sFingerprintMap:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static getContext()Landroid/content/Context;
    .locals 2

    .line 34
    invoke-static {}, Lcom/synology/sylib/syhttp3/SyHttpClient;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 36
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "mContext == null, call SyHttpClient.setContext(Context) first"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static getFingerprint(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 27
    sget-object v0, Lcom/synology/sylib/syhttp3/util/CertificateUtil;->sFingerprintMap:Ljava/util/Map;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 28
    :cond_0
    invoke-static {}, Lcom/synology/sylib/syhttp3/util/CertificateUtil;->restoreFromSharedPreferences()Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/synology/sylib/syhttp3/util/CertificateUtil;->sFingerprintMap:Ljava/util/Map;

    .line 30
    :cond_1
    sget-object v0, Lcom/synology/sylib/syhttp3/util/CertificateUtil;->sFingerprintMap:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public static putFingerprint(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 17
    sget-object v0, Lcom/synology/sylib/syhttp3/util/CertificateUtil;->sFingerprintMap:Ljava/util/Map;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 18
    :cond_0
    invoke-static {}, Lcom/synology/sylib/syhttp3/util/CertificateUtil;->restoreFromSharedPreferences()Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/synology/sylib/syhttp3/util/CertificateUtil;->sFingerprintMap:Ljava/util/Map;

    .line 20
    :cond_1
    sget-object v0, Lcom/synology/sylib/syhttp3/util/CertificateUtil;->sFingerprintMap:Ljava/util/Map;

    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 23
    invoke-static {p0, p1}, Lcom/synology/sylib/syhttp3/util/CertificateUtil;->saveToSharedPreferences(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static restoreFromSharedPreferences()Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 49
    invoke-static {}, Lcom/synology/sylib/syhttp3/util/CertificateUtil;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "pref_request_fingerprints"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 51
    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v0

    .line 52
    sget-object v1, Lcom/synology/sylib/syhttp3/util/CertificateUtil;->sFingerprintMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 53
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 54
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 55
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 56
    sget-object v3, Lcom/synology/sylib/syhttp3/util/CertificateUtil;->sFingerprintMap:Ljava/util/Map;

    invoke-interface {v3, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 58
    :cond_0
    sget-object v0, Lcom/synology/sylib/syhttp3/util/CertificateUtil;->sFingerprintMap:Ljava/util/Map;

    return-object v0
.end method

.method private static saveToSharedPreferences(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 43
    invoke-static {}, Lcom/synology/sylib/syhttp3/util/CertificateUtil;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "pref_request_fingerprints"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 45
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
