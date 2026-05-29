.class public Lcom/synology/sylib/util/TrustDeviceHelper;
.super Ljava/lang/Object;
.source "TrustDeviceHelper.java"


# static fields
.field private static final PREFERENCE_TRUST_DEVICE:Ljava/lang/String; = "trustDevice"

.field private static mInstance:Lcom/synology/sylib/util/TrustDeviceHelper;


# instance fields
.field private deviceMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mContext:Landroid/content/Context;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/synology/sylib/util/TrustDeviceHelper;->deviceMap:Ljava/util/HashMap;

    .line 41
    iput-object p1, p0, Lcom/synology/sylib/util/TrustDeviceHelper;->mContext:Landroid/content/Context;

    .line 42
    invoke-virtual {p0}, Lcom/synology/sylib/util/TrustDeviceHelper;->getSharedPreferences()Landroid/content/SharedPreferences;

    move-result-object p1

    .line 44
    invoke-interface {p1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object p1

    .line 46
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 47
    iget-object v1, p0, Lcom/synology/sylib/util/TrustDeviceHelper;->deviceMap:Ljava/util/HashMap;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/synology/sylib/util/TrustDeviceHelper;
    .locals 2

    .line 19
    sget-object v0, Lcom/synology/sylib/util/TrustDeviceHelper;->mInstance:Lcom/synology/sylib/util/TrustDeviceHelper;

    if-nez v0, :cond_1

    .line 20
    const-class v0, Lcom/synology/sylib/util/TrustDeviceHelper;

    monitor-enter v0

    .line 21
    :try_start_0
    sget-object v1, Lcom/synology/sylib/util/TrustDeviceHelper;->mInstance:Lcom/synology/sylib/util/TrustDeviceHelper;

    if-nez v1, :cond_0

    .line 22
    new-instance v1, Lcom/synology/sylib/util/TrustDeviceHelper;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/synology/sylib/util/TrustDeviceHelper;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/synology/sylib/util/TrustDeviceHelper;->mInstance:Lcom/synology/sylib/util/TrustDeviceHelper;

    .line 24
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 27
    :cond_1
    :goto_0
    sget-object p0, Lcom/synology/sylib/util/TrustDeviceHelper;->mInstance:Lcom/synology/sylib/util/TrustDeviceHelper;

    return-object p0
.end method

.method private getkeyHash(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 70
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "&"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public addDeviceId(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 52
    invoke-direct {p0, p1, p2}, Lcom/synology/sylib/util/TrustDeviceHelper;->getkeyHash(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 54
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_0

    return-void

    .line 58
    :cond_0
    iget-object p2, p0, Lcom/synology/sylib/util/TrustDeviceHelper;->deviceMap:Ljava/util/HashMap;

    invoke-virtual {p2, p1, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 59
    invoke-virtual {p0}, Lcom/synology/sylib/util/TrustDeviceHelper;->getSharedPreferences()Landroid/content/SharedPreferences;

    move-result-object p2

    .line 60
    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public clearAll()V
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/synology/sylib/util/TrustDeviceHelper;->deviceMap:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 76
    invoke-virtual {p0}, Lcom/synology/sylib/util/TrustDeviceHelper;->getSharedPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 77
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public getDeviceId(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 64
    invoke-direct {p0, p1, p2}, Lcom/synology/sylib/util/TrustDeviceHelper;->getkeyHash(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 66
    iget-object p2, p0, Lcom/synology/sylib/util/TrustDeviceHelper;->deviceMap:Ljava/util/HashMap;

    invoke-virtual {p2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public getSharedPreferences()Landroid/content/SharedPreferences;
    .locals 3

    .line 33
    iget-object v0, p0, Lcom/synology/sylib/util/TrustDeviceHelper;->mContext:Landroid/content/Context;

    const-string v1, "trustDevice"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method
