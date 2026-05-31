.class public Lcom/synology/dsvideo/App;
.super Lcom/synology/sylib/application/FgBgApplication;
.source "App.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "App"

.field private static instance:Lcom/synology/dsvideo/App;


# instance fields
.field private isInBackground:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 14
    invoke-direct {p0}, Lcom/synology/sylib/application/FgBgApplication;-><init>()V

    const/4 v0, 0x1

    .line 18
    iput-boolean v0, p0, Lcom/synology/dsvideo/App;->isInBackground:Z

    return-void
.end method

.method static synthetic access$002(Lcom/synology/dsvideo/App;Z)Z
    .locals 0

    .line 14
    iput-boolean p1, p0, Lcom/synology/dsvideo/App;->isInBackground:Z

    return p1
.end method

.method public static getContext()Landroid/content/Context;
    .locals 1

    .line 21
    sget-object v0, Lcom/synology/dsvideo/App;->instance:Lcom/synology/dsvideo/App;

    invoke-virtual {v0}, Lcom/synology/dsvideo/App;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method public static getInstance()Lcom/synology/dsvideo/App;
    .locals 1

    .line 28
    sget-object v0, Lcom/synology/dsvideo/App;->instance:Lcom/synology/dsvideo/App;

    return-object v0
.end method

.method public static isInBackground()Z
    .locals 1

    .line 81
    sget-object v0, Lcom/synology/dsvideo/App;->instance:Lcom/synology/dsvideo/App;

    iget-boolean v0, v0, Lcom/synology/dsvideo/App;->isInBackground:Z

    return v0
.end method


# virtual methods
.method public onCreate()V
    .locals 5

    .line 37
    invoke-super {p0}, Lcom/synology/sylib/application/FgBgApplication;->onCreate()V

    .line 38
    sput-object p0, Lcom/synology/dsvideo/App;->instance:Lcom/synology/dsvideo/App;

    # [MOD] 初始化异常日志持久化
    new-instance v0, Lcom/synology/dsvideo/CrashLogger;
    invoke-direct {v0, p0}, Lcom/synology/dsvideo/CrashLogger;-><init>(Landroid/content/Context;)V

    .line 40
    invoke-static {p0}, Lcom/synology/sylib/security/KeyStoreHelper;->initDefaultSingleton(Landroid/content/Context;)Lcom/synology/sylib/security/KeyStoreHelper;

    .line 43
    invoke-virtual {p0}, Lcom/synology/dsvideo/App;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/synology/sylib/syhttp3/SyHttpClient;->setContext(Landroid/content/Context;)V

    .line 45
    invoke-static {p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->cookieMigrate(Landroid/content/Context;)V

    .line 48
    invoke-static {}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->clearAllRelayRecords()V

    const/4 v0, 0x1

    .line 51
    invoke-static {v0}, Lcom/synology/sylib/syhttp3/SyHttpClient;->setUseHolePunch(Z)V

    .line 54
    invoke-virtual {p0}, Lcom/synology/dsvideo/App;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "dsm"

    .line 55
    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "/webman/pingpong.cgi"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v3

    const-string v4, "http"

    invoke-static {v0, v4, v1, v3}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->addRelayInfo(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const-string v1, "dsm_https"

    .line 57
    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "https"

    invoke-static {v0, v3, v1, v2}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->addRelayInfo(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 61
    new-instance v0, Lcom/synology/dsvideo/App$1;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/App$1;-><init>(Lcom/synology/dsvideo/App;)V

    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/App;->registerForegroundBackgroundListener(Lcom/synology/sylib/application/FgBgApplication$ForegroundBackgroundListener;)V

    return-void
.end method
