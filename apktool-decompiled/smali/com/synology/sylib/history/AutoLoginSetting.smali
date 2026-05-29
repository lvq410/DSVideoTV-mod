.class public Lcom/synology/sylib/history/AutoLoginSetting;
.super Ljava/lang/Object;
.source "AutoLoginSetting.java"


# static fields
.field private static final KEY_ACOUNT:Ljava/lang/String; = "auto_login_account"

.field private static final KEY_ADDRESS:Ljava/lang/String; = "auto_login_address"

.field private static final KEY_IS_AUTO_LOGIN:Ljava/lang/String; = "auto_login"

.field private static final KEY_PATH:Ljava/lang/String; = "auto_login_path"

.field private static final PREF_NAME:Ljava/lang/String; = "auto_login.pref"


# instance fields
.field private mPref:Landroid/content/SharedPreferences;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "auto_login.pref"

    const/4 v1, 0x0

    .line 16
    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/sylib/history/AutoLoginSetting;->mPref:Landroid/content/SharedPreferences;

    return-void
.end method


# virtual methods
.method public disableAutoLogin()V
    .locals 3

    .line 53
    iget-object v0, p0, Lcom/synology/sylib/history/AutoLoginSetting;->mPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "auto_login"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "auto_login_address"

    const-string v2, ""

    .line 54
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "auto_login_account"

    .line 55
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "auto_login_path"

    .line 56
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 57
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public disableAutoLoginIfNeed(Lcom/synology/sylib/history/HistoryRecord;)V
    .locals 5

    .line 43
    iget-object v0, p0, Lcom/synology/sylib/history/AutoLoginSetting;->mPref:Landroid/content/SharedPreferences;

    const-string v1, "auto_login_address"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 44
    iget-object v1, p0, Lcom/synology/sylib/history/AutoLoginSetting;->mPref:Landroid/content/SharedPreferences;

    const-string v3, "auto_login_account"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 45
    iget-object v3, p0, Lcom/synology/sylib/history/AutoLoginSetting;->mPref:Landroid/content/SharedPreferences;

    const-string v4, "auto_login_path"

    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 46
    new-instance v3, Lcom/synology/sylib/history/HistoryRecord;

    invoke-direct {v3, v0, v1, v2}, Lcom/synology/sylib/history/HistoryRecord;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 47
    invoke-virtual {v3, p1}, Lcom/synology/sylib/history/HistoryRecord;->isSameRecord(Lcom/synology/sylib/history/HistoryRecord;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 48
    invoke-virtual {p0}, Lcom/synology/sylib/history/AutoLoginSetting;->disableAutoLogin()V

    :cond_0
    return-void
.end method

.method public getDummyAutoLoginRecord()Lcom/synology/sylib/history/HistoryRecord;
    .locals 5

    .line 24
    iget-object v0, p0, Lcom/synology/sylib/history/AutoLoginSetting;->mPref:Landroid/content/SharedPreferences;

    const-string v1, "auto_login_address"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 25
    iget-object v1, p0, Lcom/synology/sylib/history/AutoLoginSetting;->mPref:Landroid/content/SharedPreferences;

    const-string v3, "auto_login_account"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 26
    iget-object v3, p0, Lcom/synology/sylib/history/AutoLoginSetting;->mPref:Landroid/content/SharedPreferences;

    const-string v4, "auto_login_path"

    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 27
    new-instance v3, Lcom/synology/sylib/history/HistoryRecord;

    invoke-direct {v3, v0, v1, v2}, Lcom/synology/sylib/history/HistoryRecord;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v3
.end method

.method public isAutoLogin()Z
    .locals 3

    .line 20
    iget-object v0, p0, Lcom/synology/sylib/history/AutoLoginSetting;->mPref:Landroid/content/SharedPreferences;

    const-string v1, "auto_login"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public saveAutoLoginInfo(Lcom/synology/sylib/history/HistoryRecord;Z)V
    .locals 2

    .line 31
    iget-object v0, p0, Lcom/synology/sylib/history/AutoLoginSetting;->mPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "auto_login"

    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    if-eqz p2, :cond_0

    .line 34
    iget-object p2, p0, Lcom/synology/sylib/history/AutoLoginSetting;->mPref:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v0, "auto_login_address"

    invoke-virtual {p1}, Lcom/synology/sylib/history/HistoryRecord;->getAddress()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v0, "auto_login_account"

    .line 35
    invoke-virtual {p1}, Lcom/synology/sylib/history/HistoryRecord;->getAccount()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v0, "auto_login_path"

    .line 36
    invoke-virtual {p1}, Lcom/synology/sylib/history/HistoryRecord;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 37
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_0
    return-void
.end method
