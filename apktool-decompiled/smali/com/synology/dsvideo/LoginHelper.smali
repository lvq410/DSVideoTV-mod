.class public Lcom/synology/dsvideo/LoginHelper;
.super Ljava/lang/Object;
.source "LoginHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/LoginHelper$LoginListener;
    }
.end annotation


# instance fields
.field private mContext:Landroid/content/Context;

.field private mEnableDeviceToken:Z

.field private mHandler:Landroid/os/Handler;

.field private mLoginData:Lcom/synology/dsvideo/model/LoginData;

.field private mLoginListener:Lcom/synology/dsvideo/LoginHelper$LoginListener;

.field private mLoginTask:Lcom/synology/sylib/net/NetworkTask;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/synology/sylib/net/NetworkTask<",
            "Ljava/lang/Void;",
            "Ljava/lang/Void;",
            "Lcom/synology/dsvideo/model/vo/LoginVo;",
            ">;"
        }
    .end annotation
.end field

.field private mOtpCode:Ljava/lang/String;

.field private mProgressDialog:Landroid/app/ProgressDialog;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iput-object p1, p0, Lcom/synology/dsvideo/LoginHelper;->mContext:Landroid/content/Context;

    .line 53
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/synology/dsvideo/LoginHelper;->mHandler:Landroid/os/Handler;

    .line 54
    new-instance v0, Landroid/app/ProgressDialog;

    invoke-direct {v0, p1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/synology/dsvideo/LoginHelper;->mProgressDialog:Landroid/app/ProgressDialog;

    const v1, 0x7f1000ec

    .line 55
    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 56
    iget-object p1, p0, Lcom/synology/dsvideo/LoginHelper;->mProgressDialog:Landroid/app/ProgressDialog;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/app/ProgressDialog;->setCanceledOnTouchOutside(Z)V

    .line 57
    iget-object p1, p0, Lcom/synology/dsvideo/LoginHelper;->mProgressDialog:Landroid/app/ProgressDialog;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 58
    iget-object p1, p0, Lcom/synology/dsvideo/LoginHelper;->mProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {p1, v0}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 59
    iget-object p1, p0, Lcom/synology/dsvideo/LoginHelper;->mProgressDialog:Landroid/app/ProgressDialog;

    new-instance v0, Lcom/synology/dsvideo/LoginHelper$1;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/LoginHelper$1;-><init>(Lcom/synology/dsvideo/LoginHelper;)V

    invoke-virtual {p1, v0}, Landroid/app/ProgressDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    return-void
.end method

.method static synthetic access$000(Lcom/synology/dsvideo/LoginHelper;)Lcom/synology/sylib/net/NetworkTask;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/synology/dsvideo/LoginHelper;->mLoginTask:Lcom/synology/sylib/net/NetworkTask;

    return-object p0
.end method

.method static synthetic access$100(Lcom/synology/dsvideo/LoginHelper;)Lcom/synology/dsvideo/model/LoginData;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/synology/dsvideo/LoginHelper;->mLoginData:Lcom/synology/dsvideo/model/LoginData;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/synology/dsvideo/LoginHelper;)Landroid/os/Handler;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/synology/dsvideo/LoginHelper;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$200(Lcom/synology/dsvideo/LoginHelper;)Ljava/lang/String;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/synology/dsvideo/LoginHelper;->mOtpCode:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$202(Lcom/synology/dsvideo/LoginHelper;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 36
    iput-object p1, p0, Lcom/synology/dsvideo/LoginHelper;->mOtpCode:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$300(Lcom/synology/dsvideo/LoginHelper;)Z
    .locals 0

    .line 36
    iget-boolean p0, p0, Lcom/synology/dsvideo/LoginHelper;->mEnableDeviceToken:Z

    return p0
.end method

.method static synthetic access$302(Lcom/synology/dsvideo/LoginHelper;Z)Z
    .locals 0

    .line 36
    iput-boolean p1, p0, Lcom/synology/dsvideo/LoginHelper;->mEnableDeviceToken:Z

    return p1
.end method

.method static synthetic access$400(Lcom/synology/dsvideo/LoginHelper;)Landroid/content/Context;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/synology/dsvideo/LoginHelper;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$500(Lcom/synology/dsvideo/LoginHelper;)Lcom/synology/dsvideo/LoginHelper$LoginListener;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/synology/dsvideo/LoginHelper;->mLoginListener:Lcom/synology/dsvideo/LoginHelper$LoginListener;

    return-object p0
.end method

.method static synthetic access$600(Lcom/synology/dsvideo/LoginHelper;Lcom/synology/sylib/syhttp3/exceptions/CertificateFingerprintException;)V
    .locals 0

    .line 36
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/LoginHelper;->handleCertFingerprintError(Lcom/synology/sylib/syhttp3/exceptions/CertificateFingerprintException;)V

    return-void
.end method

.method static synthetic access$700(Lcom/synology/dsvideo/LoginHelper;I)V
    .locals 0

    .line 36
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/LoginHelper;->handleLoginError(I)V

    return-void
.end method

.method static synthetic access$800(Lcom/synology/dsvideo/LoginHelper;I)V
    .locals 0

    .line 36
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/LoginHelper;->popUpError(I)V

    return-void
.end method

.method static synthetic access$900(Lcom/synology/dsvideo/LoginHelper;Z)V
    .locals 0

    .line 36
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/LoginHelper;->loginInternal(Z)V

    return-void
.end method

.method private handleCertFingerprintError(Lcom/synology/sylib/syhttp3/exceptions/CertificateFingerprintException;)V
    .locals 5

    .line 172
    invoke-virtual {p1}, Lcom/synology/sylib/syhttp3/exceptions/CertificateFingerprintException;->getHostname()Ljava/lang/String;

    move-result-object v0

    .line 173
    invoke-virtual {p1}, Lcom/synology/sylib/syhttp3/exceptions/CertificateFingerprintException;->getReceivedFingerprint()Ljava/lang/String;

    move-result-object p1

    .line 175
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/synology/dsvideo/LoginHelper;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v2, 0x7f100057

    .line 176
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    iget-object v2, p0, Lcom/synology/dsvideo/LoginHelper;->mContext:Landroid/content/Context;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    const v4, 0x7f10011e

    .line 177
    invoke-virtual {v2, v4, v3}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/synology/dsvideo/LoginHelper$6;

    invoke-direct {v2, p0, v0, p1}, Lcom/synology/dsvideo/LoginHelper$6;-><init>(Lcom/synology/dsvideo/LoginHelper;Ljava/lang/String;Ljava/lang/String;)V

    const p1, 0x7f10015b

    .line 178
    invoke-virtual {v1, p1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const v0, 0x7f100140

    const/4 v1, 0x0

    .line 190
    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 191
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private handleLoginError(I)V
    .locals 6

    const/16 v0, 0x193

    if-eq p1, v0, :cond_1

    const/16 v1, 0x194

    if-ne p1, v1, :cond_0

    goto :goto_0

    .line 235
    :cond_0
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/LoginHelper;->popUpError(I)V

    goto :goto_3

    :cond_1
    :goto_0
    if-ne p1, v0, :cond_2

    const p1, 0x7f10003d

    goto :goto_1

    :cond_2
    const p1, 0x7f10006f

    .line 200
    :goto_1
    iget-object v0, p0, Lcom/synology/dsvideo/LoginHelper;->mContext:Landroid/content/Context;

    const v1, 0x7f0c002b

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0a0117

    .line 202
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    const v3, 0x7f0a0187

    .line 203
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    .line 204
    invoke-static {}, Lcom/synology/dsvideo/Utils;->supportTrustDevice()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_3

    .line 205
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_2

    :cond_3
    const/16 v4, 0x8

    .line 207
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 208
    iput-boolean v5, p0, Lcom/synology/dsvideo/LoginHelper;->mEnableDeviceToken:Z

    :goto_2
    const v3, 0x7f0a0186

    .line 210
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/CheckBox;

    .line 212
    new-instance v4, Landroid/app/AlertDialog$Builder;

    iget-object v5, p0, Lcom/synology/dsvideo/LoginHelper;->mContext:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 213
    invoke-virtual {v4, p1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 214
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/synology/dsvideo/LoginHelper$7;

    invoke-direct {v0, p0, v1, v3}, Lcom/synology/dsvideo/LoginHelper$7;-><init>(Lcom/synology/dsvideo/LoginHelper;Landroid/widget/EditText;Landroid/widget/CheckBox;)V

    const v1, 0x7f10015b

    .line 215
    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const v0, 0x7f100140

    .line 232
    invoke-virtual {p1, v0, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 233
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :goto_3
    return-void
.end method

.method private loginInternal(Z)V
    .locals 2

    .line 119
    iget-object v0, p0, Lcom/synology/dsvideo/LoginHelper;->mLoginTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v0, :cond_0

    .line 120
    invoke-virtual {v0}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    .line 122
    :cond_0
    invoke-virtual {p0}, Lcom/synology/dsvideo/LoginHelper;->showProgressDialog()V

    .line 123
    invoke-static {}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->createNewInstance()Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object v0

    .line 124
    new-instance v1, Lcom/synology/dsvideo/LoginHelper$3;

    invoke-direct {v1, p0, v0, p1}, Lcom/synology/dsvideo/LoginHelper$3;-><init>(Lcom/synology/dsvideo/LoginHelper;Lcom/synology/dsvideo/net/WebApiConnectionManager;Z)V

    iput-object v1, p0, Lcom/synology/dsvideo/LoginHelper;->mLoginTask:Lcom/synology/sylib/net/NetworkTask;

    .line 131
    new-instance p1, Lcom/synology/dsvideo/LoginHelper$4;

    invoke-direct {p1, p0, v0}, Lcom/synology/dsvideo/LoginHelper$4;-><init>(Lcom/synology/dsvideo/LoginHelper;Lcom/synology/dsvideo/net/WebApiConnectionManager;)V

    invoke-virtual {v1, p1}, Lcom/synology/sylib/net/NetworkTask;->setOnCompleteListener(Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;)V

    .line 152
    iget-object p1, p0, Lcom/synology/dsvideo/LoginHelper;->mLoginTask:Lcom/synology/sylib/net/NetworkTask;

    new-instance v0, Lcom/synology/dsvideo/LoginHelper$5;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/LoginHelper$5;-><init>(Lcom/synology/dsvideo/LoginHelper;)V

    invoke-virtual {p1, v0}, Lcom/synology/sylib/net/NetworkTask;->setOnGenericExceptionListener(Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;)V

    .line 168
    iget-object p1, p0, Lcom/synology/dsvideo/LoginHelper;->mLoginTask:Lcom/synology/sylib/net/NetworkTask;

    sget-object v0, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {p1, v0, v1}, Lcom/synology/sylib/net/NetworkTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method private popUpError(I)V
    .locals 2

    .line 240
    invoke-static {p1}, Lcom/synology/dsvideo/net/ErrorCode;->getErrStrWithCode(I)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x69

    if-ne p1, v1, :cond_0

    .line 242
    iget-object p1, p0, Lcom/synology/dsvideo/LoginHelper;->mContext:Landroid/content/Context;

    const v0, 0x7f10006a

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 244
    :cond_0
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/LoginHelper;->showErrorDialog(Ljava/lang/String;)V

    return-void
.end method

.method private showErrorDialog(Ljava/lang/String;)V
    .locals 2

    .line 248
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/synology/dsvideo/LoginHelper;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 249
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const v0, 0x7f100102

    const/4 v1, 0x0

    .line 250
    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 251
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public autoLoginIfNeed()V
    .locals 2

    .line 78
    iget-object v0, p0, Lcom/synology/dsvideo/LoginHelper;->mContext:Landroid/content/Context;

    const-string v1, "com.synology.dsvideo"

    invoke-static {v0, v1}, Lcom/synology/sylib/history/ShareHistoryManager;->getInstance(Landroid/content/Context;Ljava/lang/String;)Lcom/synology/sylib/history/ShareHistoryManager;

    move-result-object v0

    .line 79
    new-instance v1, Lcom/synology/dsvideo/LoginHelper$2;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/LoginHelper$2;-><init>(Lcom/synology/dsvideo/LoginHelper;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/history/ShareHistoryManager;->getLoginInfo(Lcom/synology/sylib/history/ShareHistoryManager$QueryLoginInfoListener;)V

    return-void
.end method

.method public disableAutoLogin()V
    .locals 2

    .line 73
    iget-object v0, p0, Lcom/synology/dsvideo/LoginHelper;->mContext:Landroid/content/Context;

    const-string v1, "com.synology.dsvideo"

    invoke-static {v0, v1}, Lcom/synology/sylib/history/ShareHistoryManager;->getInstance(Landroid/content/Context;Ljava/lang/String;)Lcom/synology/sylib/history/ShareHistoryManager;

    move-result-object v0

    .line 74
    invoke-virtual {v0}, Lcom/synology/sylib/history/ShareHistoryManager;->disableAutoLogin()V

    return-void
.end method

.method public dismissProgressDialog()V
    .locals 1

    .line 259
    iget-object v0, p0, Lcom/synology/dsvideo/LoginHelper;->mProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    return-void
.end method

.method public login(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 3

    .line 99
    iget-object v0, p0, Lcom/synology/dsvideo/LoginHelper;->mContext:Landroid/content/Context;

    const-string v1, "login_setting_pref"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "https_setting"

    .line 100
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const/16 v1, 0x1388

    const/16 v2, 0x1389

    .line 101
    invoke-static {p1, v0, v1, v2}, Lcom/synology/dsvideo/SynoURL;->composeValidURL(Ljava/lang/String;ZII)Lcom/synology/dsvideo/SynoURL;

    move-result-object v0

    if-nez v0, :cond_0

    .line 103
    iget-object p1, p0, Lcom/synology/dsvideo/LoginHelper;->mContext:Landroid/content/Context;

    const p2, 0x7f100158

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/synology/dsvideo/LoginHelper;->showErrorDialog(Ljava/lang/String;)V

    return-void

    .line 106
    :cond_0
    invoke-static {}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->clearAllRelayRecords()V

    .line 107
    invoke-static {}, Lcom/synology/dsvideo/PinCodeManager;->clearPinCode()V

    .line 109
    new-instance v1, Lcom/synology/dsvideo/model/LoginData;

    invoke-direct {v1}, Lcom/synology/dsvideo/model/LoginData;-><init>()V

    iput-object v1, p0, Lcom/synology/dsvideo/LoginHelper;->mLoginData:Lcom/synology/dsvideo/model/LoginData;

    .line 110
    invoke-virtual {v1, p1}, Lcom/synology/dsvideo/model/LoginData;->setUserInputAddress(Ljava/lang/String;)V

    .line 111
    iget-object p1, p0, Lcom/synology/dsvideo/LoginHelper;->mLoginData:Lcom/synology/dsvideo/model/LoginData;

    invoke-virtual {p1, p2}, Lcom/synology/dsvideo/model/LoginData;->setAccount(Ljava/lang/String;)V

    .line 112
    iget-object p1, p0, Lcom/synology/dsvideo/LoginHelper;->mLoginData:Lcom/synology/dsvideo/model/LoginData;

    invoke-virtual {p1, p3}, Lcom/synology/dsvideo/model/LoginData;->setPassword(Ljava/lang/String;)V

    .line 113
    iget-object p1, p0, Lcom/synology/dsvideo/LoginHelper;->mLoginData:Lcom/synology/dsvideo/model/LoginData;

    invoke-virtual {v0}, Lcom/synology/dsvideo/SynoURL;->getURL()Ljava/net/URL;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/synology/dsvideo/model/LoginData;->setURL(Ljava/net/URL;)V

    .line 115
    invoke-direct {p0, p4}, Lcom/synology/dsvideo/LoginHelper;->loginInternal(Z)V

    return-void
.end method

.method public setLoginListener(Lcom/synology/dsvideo/LoginHelper$LoginListener;)V
    .locals 0

    .line 69
    iput-object p1, p0, Lcom/synology/dsvideo/LoginHelper;->mLoginListener:Lcom/synology/dsvideo/LoginHelper$LoginListener;

    return-void
.end method

.method public showProgressDialog()V
    .locals 1

    .line 255
    iget-object v0, p0, Lcom/synology/dsvideo/LoginHelper;->mProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    return-void
.end method
