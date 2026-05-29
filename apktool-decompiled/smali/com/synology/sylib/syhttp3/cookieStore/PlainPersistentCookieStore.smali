.class public Lcom/synology/sylib/syhttp3/cookieStore/PlainPersistentCookieStore;
.super Lcom/synology/sylib/syhttp3/cookieStore/PersistentCookieStore;
.source "PlainPersistentCookieStore.java"


# static fields
.field public static final DEFAULT_PREFS_NAME:Ljava/lang/String; = "cookieStore"

.field private static final TAG:Ljava/lang/String; = "PlainPersistentCookieStore"


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 19
    invoke-direct {p0, p1}, Lcom/synology/sylib/syhttp3/cookieStore/PersistentCookieStore;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 23
    invoke-direct {p0, p1, p2}, Lcom/synology/sylib/syhttp3/cookieStore/PersistentCookieStore;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method convertCookieToString(Ljava/net/HttpCookie;)Ljava/lang/String;
    .locals 1

    .line 45
    new-instance v0, Lcom/synology/sylib/syhttp3/cookieStore/SerializableHttpCookie;

    invoke-direct {v0}, Lcom/synology/sylib/syhttp3/cookieStore/SerializableHttpCookie;-><init>()V

    invoke-virtual {v0, p1}, Lcom/synology/sylib/syhttp3/cookieStore/SerializableHttpCookie;->encode(Ljava/net/HttpCookie;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method convertStringToCookie(Ljava/lang/String;)Ljava/net/HttpCookie;
    .locals 1

    .line 51
    new-instance v0, Lcom/synology/sylib/syhttp3/cookieStore/SerializableHttpCookie;

    invoke-direct {v0}, Lcom/synology/sylib/syhttp3/cookieStore/SerializableHttpCookie;-><init>()V

    invoke-virtual {v0, p1}, Lcom/synology/sylib/syhttp3/cookieStore/SerializableHttpCookie;->decode(Ljava/lang/String;)Ljava/net/HttpCookie;

    move-result-object p1

    return-object p1
.end method

.method protected getPersistentPrefsName()Ljava/lang/String;
    .locals 1

    const-string v0, "cookieStore"

    return-object v0
.end method

.method protected getTag()Ljava/lang/String;
    .locals 1

    .line 29
    sget-object v0, Lcom/synology/sylib/syhttp3/cookieStore/PlainPersistentCookieStore;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method onBeforeInit(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    return-void
.end method
