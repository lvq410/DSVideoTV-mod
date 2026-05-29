.class public Lcom/synology/sylib/syhttp3/util/QuickConnectUtil;
.super Ljava/lang/Object;
.source "QuickConnectUtil.java"


# static fields
.field private static final KEY_IS_CN_REGION:Ljava/lang/String; = "cn_region"

.field private static final PREFS_NAME:Ljava/lang/String; = "lib_qct_info"

.field private static final TAG:Ljava/lang/String; = "QuickConnectUtil"

.field private static sEnableLog:Z = false


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isDeviceInChina(Landroid/content/Context;)Z
    .locals 3

    .line 62
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    const-string p0, "Context"

    .line 64
    invoke-static {p0, v0}, Lcom/synology/sylib/syhttp3/util/QuickConnectUtil;->logIsDeviceInChina(Ljava/lang/String;Z)V

    return v0

    :cond_0
    const-string v1, "phone"

    .line 68
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/TelephonyManager;

    if-nez v1, :cond_1

    const-string p0, "Manager"

    .line 70
    invoke-static {p0, v0}, Lcom/synology/sylib/syhttp3/util/QuickConnectUtil;->logIsDeviceInChina(Ljava/lang/String;Z)V

    return v0

    .line 78
    :cond_1
    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getNetworkCountryIso()Ljava/lang/String;

    move-result-object v1

    .line 79
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string p0, "cn"

    .line 80
    invoke-virtual {p0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    const-string v0, "MCC"

    .line 81
    invoke-static {v0, p0}, Lcom/synology/sylib/syhttp3/util/QuickConnectUtil;->logIsDeviceInChina(Ljava/lang/String;Z)V

    return p0

    .line 87
    :cond_2
    :try_start_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x18

    if-lt v1, v2, :cond_3

    .line 88
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object p0

    goto :goto_0

    .line 90
    :cond_3
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget-object p0, p0, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    :goto_0
    const-string v1, "CHN"

    .line 93
    invoke-virtual {p0}, Ljava/util/Locale;->getISO3Country()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    const-string v1, "Locale"

    .line 94
    invoke-static {v1, p0}, Lcom/synology/sylib/syhttp3/util/QuickConnectUtil;->logIsDeviceInChina(Ljava/lang/String;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    const-string p0, "Other"

    .line 99
    invoke-static {p0, v0}, Lcom/synology/sylib/syhttp3/util/QuickConnectUtil;->logIsDeviceInChina(Ljava/lang/String;Z)V

    return v0
.end method

.method public static isUseChinaSite(Landroid/content/Context;)Z
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const-string v0, "lib_qct_info"

    const/4 v1, 0x0

    .line 51
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "cn_region"

    .line 52
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static log(Ljava/lang/String;)V
    .locals 1

    .line 110
    sget-boolean v0, Lcom/synology/sylib/syhttp3/util/QuickConnectUtil;->sEnableLog:Z

    if-eqz v0, :cond_0

    const-string v0, "QuickConnectUtil"

    .line 111
    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method private static logIsDeviceInChina(Ljava/lang/String;Z)V
    .locals 2

    .line 116
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Device"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_0

    const-string p1, ""

    goto :goto_0

    :cond_0
    const-string p1, " NOT"

    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " in CN - "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/synology/sylib/syhttp3/util/QuickConnectUtil;->log(Ljava/lang/String;)V

    return-void
.end method

.method public static setEnableLog(Z)V
    .locals 0

    .line 106
    sput-boolean p0, Lcom/synology/sylib/syhttp3/util/QuickConnectUtil;->sEnableLog:Z

    return-void
.end method

.method public static setUseChinaSite(Landroid/content/Context;Z)V
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const-string v0, "lib_qct_info"

    const/4 v1, 0x0

    .line 36
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 37
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "cn_region"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
