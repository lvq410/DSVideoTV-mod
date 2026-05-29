.class public Lcom/synology/dsvideo/model/LoginData;
.super Ljava/lang/Object;
.source "LoginData.java"


# static fields
.field private static final ACCOUNT:Ljava/lang/String; = "account"

.field private static final HTTPS:Ljava/lang/String; = "https"

.field private static final PASSWORD:Ljava/lang/String; = "password"

.field private static final PREF_NAME:Ljava/lang/String; = "login_data"

.field private static final URL:Ljava/lang/String; = "url"

.field private static final USER_INPUT:Ljava/lang/String; = "user_input"


# instance fields
.field private mAccount:Ljava/lang/String;

.field private mHttps:Z

.field private mPassword:Ljava/lang/String;

.field private mURL:Ljava/net/URL;

.field private mUserInputAddress:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public clearData()V
    .locals 3

    const-string v0, ""

    .line 57
    iput-object v0, p0, Lcom/synology/dsvideo/model/LoginData;->mUserInputAddress:Ljava/lang/String;

    const/4 v1, 0x0

    .line 58
    iput-object v1, p0, Lcom/synology/dsvideo/model/LoginData;->mURL:Ljava/net/URL;

    const/4 v1, 0x0

    .line 59
    iput-boolean v1, p0, Lcom/synology/dsvideo/model/LoginData;->mHttps:Z

    .line 60
    iput-object v0, p0, Lcom/synology/dsvideo/model/LoginData;->mAccount:Ljava/lang/String;

    .line 61
    iput-object v0, p0, Lcom/synology/dsvideo/model/LoginData;->mPassword:Ljava/lang/String;

    .line 62
    invoke-static {}, Lcom/synology/dsvideo/App;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "login_data"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 63
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public getAccount()Ljava/lang/String;
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/synology/dsvideo/model/LoginData;->mAccount:Ljava/lang/String;

    return-object v0
.end method

.method public getHost()Ljava/lang/String;
    .locals 1

    .line 111
    iget-object v0, p0, Lcom/synology/dsvideo/model/LoginData;->mURL:Ljava/net/URL;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 114
    :cond_0
    invoke-virtual {v0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPassword()Ljava/lang/String;
    .locals 1

    .line 99
    iget-object v0, p0, Lcom/synology/dsvideo/model/LoginData;->mPassword:Ljava/lang/String;

    return-object v0
.end method

.method public getURL()Ljava/net/URL;
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/synology/dsvideo/model/LoginData;->mURL:Ljava/net/URL;

    return-object v0
.end method

.method public getUserInputAddress()Ljava/lang/String;
    .locals 1

    .line 67
    iget-object v0, p0, Lcom/synology/dsvideo/model/LoginData;->mUserInputAddress:Ljava/lang/String;

    return-object v0
.end method

.method public isHttps()Z
    .locals 1

    .line 83
    iget-boolean v0, p0, Lcom/synology/dsvideo/model/LoginData;->mHttps:Z

    return v0
.end method

.method public restoreData()V
    .locals 5

    .line 36
    invoke-static {}, Lcom/synology/dsvideo/App;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "login_data"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "user_input"

    const-string v3, ""

    .line 37
    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/synology/dsvideo/model/LoginData;->mUserInputAddress:Ljava/lang/String;

    .line 39
    :try_start_0
    new-instance v1, Ljava/net/URL;

    const-string v4, "url"

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v4}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lcom/synology/dsvideo/model/LoginData;->mURL:Ljava/net/URL;
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 41
    invoke-virtual {v1}, Ljava/net/MalformedURLException;->printStackTrace()V

    :goto_0
    const-string v1, "https"

    .line 43
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/synology/dsvideo/model/LoginData;->mHttps:Z

    const-string v1, "account"

    .line 44
    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/synology/dsvideo/model/LoginData;->mAccount:Ljava/lang/String;

    const-string v1, "password"

    .line 45
    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 46
    invoke-static {}, Lcom/synology/sylib/security/KeyStoreHelper;->get()Lcom/synology/sylib/security/KeyStoreHelper;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/synology/sylib/security/KeyStoreHelper;->decryptAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 49
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 50
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-static {}, Lcom/synology/sylib/security/KeyStoreHelper;->get()Lcom/synology/sylib/security/KeyStoreHelper;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/synology/sylib/security/KeyStoreHelper;->encryptAndEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 53
    :cond_0
    iput-object v2, p0, Lcom/synology/dsvideo/model/LoginData;->mPassword:Ljava/lang/String;

    return-void
.end method

.method public setAccount(Ljava/lang/String;)V
    .locals 0

    .line 95
    iput-object p1, p0, Lcom/synology/dsvideo/model/LoginData;->mAccount:Ljava/lang/String;

    return-void
.end method

.method public setHttps(Z)V
    .locals 0

    .line 87
    iput-boolean p1, p0, Lcom/synology/dsvideo/model/LoginData;->mHttps:Z

    return-void
.end method

.method public setPassword(Ljava/lang/String;)V
    .locals 0

    .line 103
    iput-object p1, p0, Lcom/synology/dsvideo/model/LoginData;->mPassword:Ljava/lang/String;

    return-void
.end method

.method public setURL(Ljava/net/URL;)V
    .locals 0

    .line 79
    iput-object p1, p0, Lcom/synology/dsvideo/model/LoginData;->mURL:Ljava/net/URL;

    return-void
.end method

.method public setUserInputAddress(Ljava/lang/String;)V
    .locals 0

    .line 71
    iput-object p1, p0, Lcom/synology/dsvideo/model/LoginData;->mUserInputAddress:Ljava/lang/String;

    return-void
.end method

.method public storeData()V
    .locals 3

    .line 26
    invoke-static {}, Lcom/synology/dsvideo/App;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "login_data"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 27
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "user_input"

    iget-object v2, p0, Lcom/synology/dsvideo/model/LoginData;->mUserInputAddress:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 28
    iget-object v1, p0, Lcom/synology/dsvideo/model/LoginData;->mURL:Ljava/net/URL;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/net/URL;->toExternalForm()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const-string v1, ""

    :goto_0
    const-string v2, "url"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "https"

    iget-boolean v2, p0, Lcom/synology/dsvideo/model/LoginData;->mHttps:Z

    .line 29
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "account"

    iget-object v2, p0, Lcom/synology/dsvideo/model/LoginData;->mAccount:Ljava/lang/String;

    .line 30
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 31
    invoke-static {}, Lcom/synology/sylib/security/KeyStoreHelper;->get()Lcom/synology/sylib/security/KeyStoreHelper;

    move-result-object v1

    iget-object v2, p0, Lcom/synology/dsvideo/model/LoginData;->mPassword:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/synology/sylib/security/KeyStoreHelper;->encryptAndEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "password"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 32
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 107
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "webapi/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/synology/dsvideo/model/LoginData;->mUserInputAddress:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/synology/dsvideo/model/LoginData;->mURL:Ljava/net/URL;

    invoke-virtual {v2}, Ljava/net/URL;->toExternalForm()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/synology/dsvideo/model/LoginData;->mAccount:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/synology/dsvideo/model/LoginData;->mPassword:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
