.class Lcom/synology/dsvideo/LoginHelper$4;
.super Ljava/lang/Object;
.source "LoginHelper.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/LoginHelper;->loginInternal(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/synology/sylib/net/NetworkTask$OnCompleteListener<",
        "Lcom/synology/dsvideo/model/vo/LoginVo;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/LoginHelper;

.field final synthetic val$cm:Lcom/synology/dsvideo/net/WebApiConnectionManager;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/LoginHelper;Lcom/synology/dsvideo/net/WebApiConnectionManager;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 131
    iput-object p1, p0, Lcom/synology/dsvideo/LoginHelper$4;->this$0:Lcom/synology/dsvideo/LoginHelper;

    iput-object p2, p0, Lcom/synology/dsvideo/LoginHelper$4;->val$cm:Lcom/synology/dsvideo/net/WebApiConnectionManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Lcom/synology/dsvideo/model/vo/LoginVo;)V
    .locals 11

    .line 133
    iget-object v0, p0, Lcom/synology/dsvideo/LoginHelper$4;->this$0:Lcom/synology/dsvideo/LoginHelper;

    invoke-virtual {v0}, Lcom/synology/dsvideo/LoginHelper;->dismissProgressDialog()V

    .line 134
    iget-object v0, p0, Lcom/synology/dsvideo/LoginHelper$4;->this$0:Lcom/synology/dsvideo/LoginHelper;

    invoke-static {v0}, Lcom/synology/dsvideo/LoginHelper;->access$400(Lcom/synology/dsvideo/LoginHelper;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "login_setting_pref"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "save_ip_account"

    const/4 v2, 0x1

    .line 135
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_2

    if-nez p1, :cond_0

    .line 137
    sget-object p1, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;->DSM:Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    :goto_0
    move-object v10, p1

    goto :goto_1

    .line 138
    :cond_0
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/LoginVo;->isPortalPort()Z

    move-result p1

    if-eqz p1, :cond_1

    sget-object p1, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;->VIDEO:Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    goto :goto_0

    :cond_1
    sget-object p1, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;->DSM:Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    goto :goto_0

    .line 139
    :goto_1
    iget-object p1, p0, Lcom/synology/dsvideo/LoginHelper$4;->val$cm:Lcom/synology/dsvideo/net/WebApiConnectionManager;

    invoke-virtual {p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getRealURL()Ljava/net/URL;

    move-result-object p1

    invoke-virtual {p1}, Ljava/net/URL;->getPort()I

    move-result v7

    .line 140
    iget-object p1, p0, Lcom/synology/dsvideo/LoginHelper$4;->this$0:Lcom/synology/dsvideo/LoginHelper;

    invoke-static {p1}, Lcom/synology/dsvideo/LoginHelper;->access$400(Lcom/synology/dsvideo/LoginHelper;)Landroid/content/Context;

    move-result-object p1

    const-string v0, "com.synology.dsvideo"

    invoke-static {p1, v0}, Lcom/synology/sylib/history/ShareHistoryManager;->getInstance(Landroid/content/Context;Ljava/lang/String;)Lcom/synology/sylib/history/ShareHistoryManager;

    move-result-object p1

    .line 141
    new-instance v0, Lcom/synology/sylib/history/HistoryRecord;

    iget-object v1, p0, Lcom/synology/dsvideo/LoginHelper$4;->this$0:Lcom/synology/dsvideo/LoginHelper;

    invoke-static {v1}, Lcom/synology/dsvideo/LoginHelper;->access$100(Lcom/synology/dsvideo/LoginHelper;)Lcom/synology/dsvideo/model/LoginData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/synology/dsvideo/model/LoginData;->getURL()Ljava/net/URL;

    move-result-object v1

    invoke-virtual {v1}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/net/IDN;->toUnicode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v1, p0, Lcom/synology/dsvideo/LoginHelper$4;->this$0:Lcom/synology/dsvideo/LoginHelper;

    .line 142
    invoke-static {v1}, Lcom/synology/dsvideo/LoginHelper;->access$100(Lcom/synology/dsvideo/LoginHelper;)Lcom/synology/dsvideo/model/LoginData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/synology/dsvideo/model/LoginData;->getAccount()Ljava/lang/String;

    move-result-object v5

    const-string v6, ""

    iget-object v1, p0, Lcom/synology/dsvideo/LoginHelper$4;->this$0:Lcom/synology/dsvideo/LoginHelper;

    invoke-static {v1}, Lcom/synology/dsvideo/LoginHelper;->access$100(Lcom/synology/dsvideo/LoginHelper;)Lcom/synology/dsvideo/model/LoginData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/synology/dsvideo/model/LoginData;->getPassword()Ljava/lang/String;

    move-result-object v8

    iget-object v1, p0, Lcom/synology/dsvideo/LoginHelper$4;->this$0:Lcom/synology/dsvideo/LoginHelper;

    invoke-static {v1}, Lcom/synology/dsvideo/LoginHelper;->access$100(Lcom/synology/dsvideo/LoginHelper;)Lcom/synology/dsvideo/model/LoginData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/synology/dsvideo/model/LoginData;->isHttps()Z

    move-result v9

    move-object v3, v0

    invoke-direct/range {v3 .. v10}, Lcom/synology/sylib/history/HistoryRecord;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;ZLcom/synology/sylib/history/ShareHistoryManager$SynoService;)V

    .line 143
    invoke-virtual {p1, v0, v2}, Lcom/synology/sylib/history/ShareHistoryManager;->saveLoginInfo(Lcom/synology/sylib/history/HistoryRecord;Z)V

    .line 146
    :cond_2
    iget-object p1, p0, Lcom/synology/dsvideo/LoginHelper$4;->this$0:Lcom/synology/dsvideo/LoginHelper;

    invoke-static {p1}, Lcom/synology/dsvideo/LoginHelper;->access$500(Lcom/synology/dsvideo/LoginHelper;)Lcom/synology/dsvideo/LoginHelper$LoginListener;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 147
    iget-object p1, p0, Lcom/synology/dsvideo/LoginHelper$4;->this$0:Lcom/synology/dsvideo/LoginHelper;

    invoke-static {p1}, Lcom/synology/dsvideo/LoginHelper;->access$500(Lcom/synology/dsvideo/LoginHelper;)Lcom/synology/dsvideo/LoginHelper$LoginListener;

    move-result-object p1

    invoke-interface {p1}, Lcom/synology/dsvideo/LoginHelper$LoginListener;->onLoginSuccess()V

    :cond_3
    return-void
.end method

.method public bridge synthetic onComplete(Ljava/lang/Object;)V
    .locals 0

    .line 131
    check-cast p1, Lcom/synology/dsvideo/model/vo/LoginVo;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/LoginHelper$4;->onComplete(Lcom/synology/dsvideo/model/vo/LoginVo;)V

    return-void
.end method
