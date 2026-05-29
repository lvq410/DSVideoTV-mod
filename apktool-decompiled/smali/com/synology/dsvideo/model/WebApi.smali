.class public Lcom/synology/dsvideo/model/WebApi;
.super Ljava/lang/Object;
.source "WebApi.java"


# static fields
.field private static final BASE_URL:Ljava/lang/String; = "webapi"

.field private static final LOGIN_URL:Ljava/lang/String; = "login_url"

.field private static final PREF_LOGIN_URL:Ljava/lang/String; = "pref_login_url"

.field private static final PREF_NAME:Ljava/lang/String; = "webapi_pref"

.field private static final URL_DATA:Ljava/lang/String; = "url_data"

.field private static final WEBAPI_DATA:Ljava/lang/String; = "webapi_data"


# instance fields
.field private mContext:Landroid/content/Context;

.field private mKnownAPIs:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/synology/dsvideo/model/API;",
            ">;"
        }
    .end annotation
.end field

.field private mURL:Ljava/net/URL;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    invoke-static {}, Lcom/synology/dsvideo/App;->getContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/model/WebApi;->mContext:Landroid/content/Context;

    .line 36
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/synology/dsvideo/model/WebApi;->mKnownAPIs:Ljava/util/Map;

    return-void
.end method

.method private getApiPath(Ljava/lang/String;I)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 118
    invoke-virtual {p0, p1, p2}, Lcom/synology/dsvideo/model/WebApi;->getApi(Ljava/lang/String;I)Lcom/synology/dsvideo/model/API;

    move-result-object p1

    .line 119
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/API;->getPath()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public addAll(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/synology/dsvideo/model/API;",
            ">;)V"
        }
    .end annotation

    .line 102
    iget-object v0, p0, Lcom/synology/dsvideo/model/WebApi;->mKnownAPIs:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    return-void
.end method

.method public addApi(Ljava/lang/String;IILjava/lang/String;)V
    .locals 2

    .line 98
    iget-object v0, p0, Lcom/synology/dsvideo/model/WebApi;->mKnownAPIs:Ljava/util/Map;

    new-instance v1, Lcom/synology/dsvideo/model/API;

    invoke-direct {v1, p2, p3, p4}, Lcom/synology/dsvideo/model/API;-><init>(IILjava/lang/String;)V

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public clear()V
    .locals 3

    .line 65
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/synology/dsvideo/model/WebApi;->mKnownAPIs:Ljava/util/Map;

    const/4 v0, 0x0

    .line 66
    iput-object v0, p0, Lcom/synology/dsvideo/model/WebApi;->mURL:Ljava/net/URL;

    .line 67
    iget-object v0, p0, Lcom/synology/dsvideo/model/WebApi;->mContext:Landroid/content/Context;

    const-string v1, "webapi_pref"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 68
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public getApi(Ljava/lang/String;)Lcom/synology/dsvideo/model/API;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/synology/dsvideo/exception/ApiNotFoundException;
        }
    .end annotation

    .line 136
    iget-object v0, p0, Lcom/synology/dsvideo/model/WebApi;->mKnownAPIs:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/model/API;

    if-eqz v0, :cond_0

    return-object v0

    .line 138
    :cond_0
    new-instance v0, Lcom/synology/dsvideo/exception/ApiNotFoundException;

    invoke-direct {v0, p1}, Lcom/synology/dsvideo/exception/ApiNotFoundException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getApi(Ljava/lang/String;I)Lcom/synology/dsvideo/model/API;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/synology/dsvideo/exception/ApiNotFoundException;,
            Lcom/synology/dsvideo/exception/ApiVersionNotSupportException;
        }
    .end annotation

    .line 128
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/model/WebApi;->getApi(Ljava/lang/String;)Lcom/synology/dsvideo/model/API;

    move-result-object v0

    .line 129
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/API;->getMaxVersion()I

    move-result v1

    if-gt p2, v1, :cond_0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/API;->getMinVersion()I

    move-result v1

    if-lt p2, v1, :cond_0

    return-object v0

    .line 130
    :cond_0
    new-instance v0, Lcom/synology/dsvideo/exception/ApiVersionNotSupportException;

    invoke-direct {v0, p1, p2}, Lcom/synology/dsvideo/exception/ApiVersionNotSupportException;-><init>(Ljava/lang/String;I)V

    throw v0
.end method

.method public getConnectURL(Ljava/lang/String;I)Ljava/net/URL;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 106
    iget-object v0, p0, Lcom/synology/dsvideo/model/WebApi;->mURL:Ljava/net/URL;

    if-eqz v0, :cond_0

    .line 111
    invoke-virtual {v0}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v1

    .line 112
    invoke-virtual {v0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v2

    .line 113
    invoke-virtual {v0}, Ljava/net/URL;->getPort()I

    move-result v0

    .line 114
    new-instance v3, Ljava/net/URL;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "webapi/"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lcom/synology/dsvideo/model/WebApi;->getApiPath(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v3, v1, v2, v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    return-object v3

    .line 108
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "loginUrl == null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getMaxVersion(Ljava/lang/String;)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/synology/dsvideo/exception/ApiNotFoundException;
        }
    .end annotation

    .line 123
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/model/WebApi;->getApi(Ljava/lang/String;)Lcom/synology/dsvideo/model/API;

    move-result-object p1

    .line 124
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/API;->getMaxVersion()I

    move-result p1

    return p1
.end method

.method public getRealURL()Ljava/net/URL;
    .locals 1

    .line 90
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/WebApi;->getURL()Ljava/net/URL;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 94
    :cond_0
    invoke-static {v0}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->getRealURL(Ljava/net/URL;)Ljava/net/URL;

    move-result-object v0

    return-object v0
.end method

.method public getURL()Ljava/net/URL;
    .locals 3

    .line 78
    iget-object v0, p0, Lcom/synology/dsvideo/model/WebApi;->mURL:Ljava/net/URL;

    if-nez v0, :cond_0

    .line 79
    iget-object v0, p0, Lcom/synology/dsvideo/model/WebApi;->mContext:Landroid/content/Context;

    const-string v1, "pref_login_url"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "login_url"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 81
    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lcom/synology/dsvideo/model/WebApi;->mURL:Ljava/net/URL;
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 83
    invoke-virtual {v0}, Ljava/net/MalformedURLException;->printStackTrace()V

    .line 86
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/synology/dsvideo/model/WebApi;->mURL:Ljava/net/URL;

    return-object v0
.end method

.method public readFromFile()V
    .locals 5

    .line 47
    iget-object v0, p0, Lcom/synology/dsvideo/model/WebApi;->mContext:Landroid/content/Context;

    const-string v1, "webapi_pref"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "webapi_data"

    const/4 v2, 0x0

    .line 48
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 49
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 50
    new-instance v3, Lcom/synology/dsvideo/model/WebApi$1;

    invoke-direct {v3, p0}, Lcom/synology/dsvideo/model/WebApi$1;-><init>(Lcom/synology/dsvideo/model/WebApi;)V

    .line 51
    invoke-virtual {v3}, Lcom/synology/dsvideo/model/WebApi$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v3

    .line 52
    new-instance v4, Lcom/google/gson/Gson;

    invoke-direct {v4}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v4, v1, v3}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    iput-object v1, p0, Lcom/synology/dsvideo/model/WebApi;->mKnownAPIs:Ljava/util/Map;

    :cond_0
    const-string v1, "url_data"

    .line 54
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 55
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 57
    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lcom/synology/dsvideo/model/WebApi;->mURL:Ljava/net/URL;
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 59
    invoke-virtual {v0}, Ljava/net/MalformedURLException;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method

.method public saveToFile()V
    .locals 3

    .line 40
    iget-object v0, p0, Lcom/synology/dsvideo/model/WebApi;->mContext:Landroid/content/Context;

    const-string v1, "webapi_pref"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 41
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Lcom/google/gson/Gson;

    invoke-direct {v1}, Lcom/google/gson/Gson;-><init>()V

    iget-object v2, p0, Lcom/synology/dsvideo/model/WebApi;->mKnownAPIs:Ljava/util/Map;

    invoke-virtual {v1, v2}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "webapi_data"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/model/WebApi;->mURL:Ljava/net/URL;

    .line 42
    invoke-virtual {v1}, Ljava/net/URL;->toExternalForm()Ljava/lang/String;

    move-result-object v1

    const-string v2, "url_data"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 43
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public setURL(Ljava/net/URL;)V
    .locals 3

    .line 72
    iput-object p1, p0, Lcom/synology/dsvideo/model/WebApi;->mURL:Ljava/net/URL;

    .line 73
    iget-object v0, p0, Lcom/synology/dsvideo/model/WebApi;->mContext:Landroid/content/Context;

    const-string v1, "pref_login_url"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "login_url"

    .line 74
    invoke-virtual {p1}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
