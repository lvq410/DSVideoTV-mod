.class public Lcom/synology/sylib/history/ui/ProfileActivity;
.super Landroid/support/v7/app/AppCompatActivity;
.source "ProfileActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;
    }
.end annotation


# static fields
.field public static final KEY_ACCOUNT:Ljava/lang/String; = "account"

.field public static final KEY_ADMIN_HTTPS_PORT:Ljava/lang/String; = "adminHttpsPort"

.field public static final KEY_ADMIN_HTTP_PORT:Ljava/lang/String; = "adminHttpPort"

.field public static final KEY_IP:Ljava/lang/String; = "ip"

.field public static final KEY_IS_HTTPS:Ljava/lang/String; = "isHttps"

.field public static final KEY_PASSWORD:Ljava/lang/String; = "password"


# instance fields
.field private final mDsInLanProfileList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/sylib/history/ui/ProfileModel;",
            ">;"
        }
    .end annotation
.end field

.field private mFindHost:Lcom/synology/sylib/history/task/FindHost;

.field private final mHistoryProfileList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/sylib/history/ui/ProfileModel;",
            ">;"
        }
    .end annotation
.end field

.field private mLock:Lcom/synology/sylib/history/util/BroadcastLocker;

.field private mProfileListAdapter:Lcom/synology/sylib/history/ui/ProfileListAdapter;

.field private final mProfileModelList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/sylib/history/ui/ProfileModel;",
            ">;"
        }
    .end annotation
.end field

.field private mProgressBar:Lme/zhanghai/android/materialprogressbar/MaterialProgressBar;

.field private mShareHistoryManager:Lcom/synology/sylib/history/ShareHistoryManager;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 37
    invoke-direct {p0}, Landroid/support/v7/app/AppCompatActivity;-><init>()V

    const/4 v0, 0x0

    .line 64
    iput-object v0, p0, Lcom/synology/sylib/history/ui/ProfileActivity;->mLock:Lcom/synology/sylib/history/util/BroadcastLocker;

    .line 67
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/synology/sylib/history/ui/ProfileActivity;->mHistoryProfileList:Ljava/util/List;

    .line 68
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/synology/sylib/history/ui/ProfileActivity;->mDsInLanProfileList:Ljava/util/List;

    .line 69
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/synology/sylib/history/ui/ProfileActivity;->mProfileModelList:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000(Lcom/synology/sylib/history/ui/ProfileActivity;)Lcom/synology/sylib/history/ui/ProfileListAdapter;
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/synology/sylib/history/ui/ProfileActivity;->mProfileListAdapter:Lcom/synology/sylib/history/ui/ProfileListAdapter;

    return-object p0
.end method

.method static synthetic access$100(Lcom/synology/sylib/history/ui/ProfileActivity;)Lcom/synology/sylib/history/ShareHistoryManager;
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/synology/sylib/history/ui/ProfileActivity;->mShareHistoryManager:Lcom/synology/sylib/history/ShareHistoryManager;

    return-object p0
.end method

.method static synthetic access$200(Lcom/synology/sylib/history/ui/ProfileActivity;)Ljava/util/List;
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/synology/sylib/history/ui/ProfileActivity;->mHistoryProfileList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$300(Lcom/synology/sylib/history/ui/ProfileActivity;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Lcom/synology/sylib/history/ui/ProfileActivity;->bind()V

    return-void
.end method

.method static synthetic access$400(Lcom/synology/sylib/history/ui/ProfileActivity;)Ljava/util/List;
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/synology/sylib/history/ui/ProfileActivity;->mDsInLanProfileList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$500(Lcom/synology/sylib/history/ui/ProfileActivity;)Lme/zhanghai/android/materialprogressbar/MaterialProgressBar;
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/synology/sylib/history/ui/ProfileActivity;->mProgressBar:Lme/zhanghai/android/materialprogressbar/MaterialProgressBar;

    return-object p0
.end method

.method private bind()V
    .locals 3

    .line 250
    iget-object v0, p0, Lcom/synology/sylib/history/ui/ProfileActivity;->mProfileListAdapter:Lcom/synology/sylib/history/ui/ProfileListAdapter;

    invoke-virtual {v0}, Lcom/synology/sylib/history/ui/ProfileListAdapter;->clear()V

    .line 252
    iget-object v0, p0, Lcom/synology/sylib/history/ui/ProfileActivity;->mProfileListAdapter:Lcom/synology/sylib/history/ui/ProfileListAdapter;

    sget v1, Lcom/synology/sylib/history/R$string;->history:I

    invoke-virtual {p0, v1}, Lcom/synology/sylib/history/ui/ProfileActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/synology/sylib/history/ui/ProfileListAdapter;->addHeader(Ljava/lang/String;)I

    .line 253
    iget-object v0, p0, Lcom/synology/sylib/history/ui/ProfileActivity;->mHistoryProfileList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/synology/sylib/history/ui/ProfileModel;

    .line 254
    iget-object v2, p0, Lcom/synology/sylib/history/ui/ProfileActivity;->mProfileListAdapter:Lcom/synology/sylib/history/ui/ProfileListAdapter;

    invoke-virtual {v2, v1}, Lcom/synology/sylib/history/ui/ProfileListAdapter;->add(Ljava/lang/Object;)V

    goto :goto_0

    .line 257
    :cond_0
    iget-object v0, p0, Lcom/synology/sylib/history/ui/ProfileActivity;->mProfileListAdapter:Lcom/synology/sylib/history/ui/ProfileListAdapter;

    sget v1, Lcom/synology/sylib/history/R$string;->login_ds_in_lan:I

    invoke-virtual {p0, v1}, Lcom/synology/sylib/history/ui/ProfileActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/synology/sylib/history/ui/ProfileListAdapter;->addHeader(Ljava/lang/String;)I

    .line 258
    iget-object v0, p0, Lcom/synology/sylib/history/ui/ProfileActivity;->mDsInLanProfileList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/synology/sylib/history/ui/ProfileModel;

    .line 259
    iget-object v2, p0, Lcom/synology/sylib/history/ui/ProfileActivity;->mProfileListAdapter:Lcom/synology/sylib/history/ui/ProfileListAdapter;

    invoke-virtual {v2, v1}, Lcom/synology/sylib/history/ui/ProfileListAdapter;->add(Ljava/lang/Object;)V

    goto :goto_1

    .line 262
    :cond_1
    iget-object v0, p0, Lcom/synology/sylib/history/ui/ProfileActivity;->mProfileListAdapter:Lcom/synology/sylib/history/ui/ProfileListAdapter;

    invoke-virtual {v0}, Lcom/synology/sylib/history/ui/ProfileListAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method private findHistory()V
    .locals 4

    .line 172
    iget-object v0, p0, Lcom/synology/sylib/history/ui/ProfileActivity;->mHistoryProfileList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 173
    iget-object v0, p0, Lcom/synology/sylib/history/ui/ProfileActivity;->mShareHistoryManager:Lcom/synology/sylib/history/ShareHistoryManager;

    invoke-virtual {v0}, Lcom/synology/sylib/history/ShareHistoryManager;->getAllHistory()Ljava/util/List;

    move-result-object v0

    .line 174
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/synology/sylib/history/HistoryRecord;

    .line 175
    new-instance v2, Lcom/synology/sylib/history/ui/ProfileModel;

    invoke-direct {v2}, Lcom/synology/sylib/history/ui/ProfileModel;-><init>()V

    .line 176
    sget-object v3, Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;->PROFILE_HISTORY:Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;

    invoke-virtual {v2, v3}, Lcom/synology/sylib/history/ui/ProfileModel;->setType(Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;)V

    .line 177
    invoke-virtual {v1}, Lcom/synology/sylib/history/HistoryRecord;->getDisplayAddress()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/synology/sylib/history/ui/ProfileModel;->setAddress(Ljava/lang/String;)V

    .line 178
    invoke-virtual {v1}, Lcom/synology/sylib/history/HistoryRecord;->getAccount()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/synology/sylib/history/ui/ProfileModel;->setAccount(Ljava/lang/String;)V

    .line 179
    invoke-virtual {v1}, Lcom/synology/sylib/history/HistoryRecord;->getPassword()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/synology/sylib/history/ui/ProfileModel;->setPassword(Ljava/lang/String;)V

    .line 180
    invoke-virtual {v1}, Lcom/synology/sylib/history/HistoryRecord;->isHttps()Z

    move-result v1

    invoke-virtual {v2, v1}, Lcom/synology/sylib/history/ui/ProfileModel;->setHttps(Z)V

    .line 182
    iget-object v1, p0, Lcom/synology/sylib/history/ui/ProfileActivity;->mHistoryProfileList:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 184
    :cond_0
    invoke-direct {p0}, Lcom/synology/sylib/history/ui/ProfileActivity;->bind()V

    return-void
.end method

.method private findHost()V
    .locals 2

    .line 188
    iget-object v0, p0, Lcom/synology/sylib/history/ui/ProfileActivity;->mProgressBar:Lme/zhanghai/android/materialprogressbar/MaterialProgressBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lme/zhanghai/android/materialprogressbar/MaterialProgressBar;->setVisibility(I)V

    .line 189
    invoke-static {p0}, Lcom/synology/sylib/history/util/BroadcastLockerFactory;->getMulticastLock(Landroid/app/Activity;)Lcom/synology/sylib/history/util/BroadcastLocker;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/sylib/history/ui/ProfileActivity;->mLock:Lcom/synology/sylib/history/util/BroadcastLocker;

    .line 190
    invoke-virtual {v0}, Lcom/synology/sylib/history/util/BroadcastLocker;->acquire()V

    .line 192
    new-instance v0, Lcom/synology/sylib/history/ui/ProfileActivity$3;

    invoke-direct {v0, p0}, Lcom/synology/sylib/history/ui/ProfileActivity$3;-><init>(Lcom/synology/sylib/history/ui/ProfileActivity;)V

    iput-object v0, p0, Lcom/synology/sylib/history/ui/ProfileActivity;->mFindHost:Lcom/synology/sylib/history/task/FindHost;

    .line 228
    invoke-virtual {v0}, Lcom/synology/sylib/history/task/FindHost;->startWork()V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 78
    invoke-super {p0, p1}, Landroid/support/v7/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 79
    sget p1, Lcom/synology/sylib/history/R$layout;->activity_history_profile:I

    invoke-virtual {p0, p1}, Lcom/synology/sylib/history/ui/ProfileActivity;->setContentView(I)V

    .line 80
    sget p1, Lcom/synology/sylib/history/R$id;->toolbar_history:I

    invoke-virtual {p0, p1}, Lcom/synology/sylib/history/ui/ProfileActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/support/v7/widget/Toolbar;

    .line 81
    invoke-virtual {p0, p1}, Lcom/synology/sylib/history/ui/ProfileActivity;->setSupportActionBar(Landroid/support/v7/widget/Toolbar;)V

    .line 82
    invoke-virtual {p0}, Lcom/synology/sylib/history/ui/ProfileActivity;->getSupportActionBar()Landroid/support/v7/app/ActionBar;

    move-result-object p1

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    .line 83
    invoke-virtual {p0}, Lcom/synology/sylib/history/ui/ProfileActivity;->getSupportActionBar()Landroid/support/v7/app/ActionBar;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/support/v7/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 85
    :cond_0
    sget p1, Lcom/synology/sylib/history/R$string;->history:I

    invoke-virtual {p0, p1}, Lcom/synology/sylib/history/ui/ProfileActivity;->setTitle(I)V

    .line 88
    invoke-virtual {p0}, Lcom/synology/sylib/history/ui/ProfileActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p0}, Lcom/synology/sylib/history/ui/ProfileActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/synology/sylib/history/SynoApplication;->getHistoryAppName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/synology/sylib/history/ShareHistoryManager;->getInstance(Landroid/content/Context;Ljava/lang/String;)Lcom/synology/sylib/history/ShareHistoryManager;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/sylib/history/ui/ProfileActivity;->mShareHistoryManager:Lcom/synology/sylib/history/ShareHistoryManager;

    .line 90
    new-instance p1, Lcom/synology/sylib/history/ui/ProfileListAdapter;

    iget-object v1, p0, Lcom/synology/sylib/history/ui/ProfileActivity;->mProfileModelList:Ljava/util/List;

    invoke-direct {p1, p0, v1}, Lcom/synology/sylib/history/ui/ProfileListAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    iput-object p1, p0, Lcom/synology/sylib/history/ui/ProfileActivity;->mProfileListAdapter:Lcom/synology/sylib/history/ui/ProfileListAdapter;

    .line 92
    sget p1, Lcom/synology/sylib/history/R$id;->progress:I

    invoke-virtual {p0, p1}, Lcom/synology/sylib/history/ui/ProfileActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lme/zhanghai/android/materialprogressbar/MaterialProgressBar;

    iput-object p1, p0, Lcom/synology/sylib/history/ui/ProfileActivity;->mProgressBar:Lme/zhanghai/android/materialprogressbar/MaterialProgressBar;

    const/16 v1, 0x8

    .line 93
    invoke-virtual {p1, v1}, Lme/zhanghai/android/materialprogressbar/MaterialProgressBar;->setVisibility(I)V

    .line 94
    sget p1, Lcom/synology/sylib/history/R$id;->profile_list:I

    invoke-virtual {p0, p1}, Lcom/synology/sylib/history/ui/ProfileActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    .line 95
    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setTextFilterEnabled(Z)V

    .line 96
    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setClickable(Z)V

    .line 97
    new-instance v0, Lcom/synology/sylib/history/ui/ProfileActivity$1;

    invoke-direct {v0, p0}, Lcom/synology/sylib/history/ui/ProfileActivity$1;-><init>(Lcom/synology/sylib/history/ui/ProfileActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 110
    iget-object v0, p0, Lcom/synology/sylib/history/ui/ProfileActivity;->mProfileListAdapter:Lcom/synology/sylib/history/ui/ProfileListAdapter;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 2

    .line 138
    invoke-virtual {p0}, Lcom/synology/sylib/history/ui/ProfileActivity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    .line 139
    sget v1, Lcom/synology/sylib/history/R$menu;->menu_history_profilelist:I

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    const/4 p1, 0x1

    return p1
.end method

.method public onDeleteSelectedHistory(Lcom/synology/sylib/history/ui/ProfileModel;)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    .line 269
    :cond_0
    iget-object v0, p0, Lcom/synology/sylib/history/ui/ProfileActivity;->mHistoryProfileList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 270
    invoke-virtual {p1}, Lcom/synology/sylib/history/ui/ProfileModel;->getAddress()Ljava/lang/String;

    move-result-object v0

    .line 272
    :try_start_0
    new-instance v1, Lcom/synology/sylib/data/SynoURL;

    invoke-virtual {p1}, Lcom/synology/sylib/history/ui/ProfileModel;->getAddress()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/synology/sylib/data/SynoURL;-><init>(Ljava/lang/String;)V

    .line 273
    invoke-virtual {v1}, Lcom/synology/sylib/data/SynoURL;->getOriginalHost()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 275
    invoke-virtual {v1}, Ljava/net/MalformedURLException;->printStackTrace()V

    .line 277
    :goto_0
    new-instance v1, Lcom/synology/sylib/history/HistoryRecord;

    invoke-virtual {p1}, Lcom/synology/sylib/history/ui/ProfileModel;->getAccount()Ljava/lang/String;

    move-result-object p1

    const-string v2, ""

    invoke-direct {v1, v0, p1, v2}, Lcom/synology/sylib/history/HistoryRecord;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 278
    iget-object p1, p0, Lcom/synology/sylib/history/ui/ProfileActivity;->mShareHistoryManager:Lcom/synology/sylib/history/ShareHistoryManager;

    invoke-virtual {p1, v1}, Lcom/synology/sylib/history/ShareHistoryManager;->deleteHistory(Lcom/synology/sylib/history/HistoryRecord;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 128
    invoke-super {p0}, Landroid/support/v7/app/AppCompatActivity;->onDestroy()V

    .line 130
    iget-object v0, p0, Lcom/synology/sylib/history/ui/ProfileActivity;->mFindHost:Lcom/synology/sylib/history/task/FindHost;

    invoke-virtual {v0}, Lcom/synology/sylib/history/task/FindHost;->endThread()V

    .line 131
    iget-object v0, p0, Lcom/synology/sylib/history/ui/ProfileActivity;->mLock:Lcom/synology/sylib/history/util/BroadcastLocker;

    if-eqz v0, :cond_0

    .line 132
    invoke-virtual {v0}, Lcom/synology/sylib/history/util/BroadcastLocker;->release()V

    :cond_0
    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    .line 145
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result p1

    const v0, 0x102002c

    if-ne p1, v0, :cond_0

    .line 147
    invoke-virtual {p0}, Lcom/synology/sylib/history/ui/ProfileActivity;->onBackPressed()V

    goto :goto_0

    .line 149
    :cond_0
    sget v0, Lcom/synology/sylib/history/R$id;->refresh:I

    if-ne p1, v0, :cond_1

    .line 150
    invoke-direct {p0}, Lcom/synology/sylib/history/ui/ProfileActivity;->findHost()V

    goto :goto_0

    .line 152
    :cond_1
    sget v0, Lcom/synology/sylib/history/R$id;->delete_all:I

    if-ne p1, v0, :cond_2

    .line 153
    new-instance p1, Landroid/support/v7/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/support/v7/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    sget v0, Lcom/synology/sylib/history/R$string;->str_login_address_ever_login:I

    .line 154
    invoke-virtual {p1, v0}, Landroid/support/v7/app/AlertDialog$Builder;->setTitle(I)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object p1

    sget v0, Lcom/synology/sylib/history/R$string;->remove_all:I

    .line 155
    invoke-virtual {p1, v0}, Landroid/support/v7/app/AlertDialog$Builder;->setMessage(I)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object p1

    sget v0, Lcom/synology/sylib/history/R$string;->str_yes:I

    new-instance v1, Lcom/synology/sylib/history/ui/ProfileActivity$2;

    invoke-direct {v1, p0}, Lcom/synology/sylib/history/ui/ProfileActivity$2;-><init>(Lcom/synology/sylib/history/ui/ProfileActivity;)V

    .line 156
    invoke-virtual {p1, v0, v1}, Landroid/support/v7/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object p1

    sget v0, Lcom/synology/sylib/history/R$string;->str_no:I

    const/4 v1, 0x0

    .line 164
    invoke-virtual {p1, v0, v1}, Landroid/support/v7/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object p1

    .line 165
    invoke-virtual {p1}, Landroid/support/v7/app/AlertDialog$Builder;->show()Landroid/support/v7/app/AlertDialog;

    :cond_2
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method protected onPause()V
    .locals 0

    .line 123
    invoke-super {p0}, Landroid/support/v7/app/AppCompatActivity;->onPause()V

    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 115
    invoke-super {p0}, Landroid/support/v7/app/AppCompatActivity;->onResume()V

    .line 117
    invoke-direct {p0}, Lcom/synology/sylib/history/ui/ProfileActivity;->findHistory()V

    .line 118
    invoke-direct {p0}, Lcom/synology/sylib/history/ui/ProfileActivity;->findHost()V

    return-void
.end method

.method public onSelectProfile(Lcom/synology/sylib/history/ui/ProfileModel;)V
    .locals 5

    .line 232
    invoke-virtual {p0}, Lcom/synology/sylib/history/ui/ProfileActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 233
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "ip"

    .line 235
    invoke-virtual {p1}, Lcom/synology/sylib/history/ui/ProfileModel;->getAddress()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "account"

    .line 236
    invoke-virtual {p1}, Lcom/synology/sylib/history/ui/ProfileModel;->getAccount()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "password"

    .line 237
    invoke-virtual {p1}, Lcom/synology/sylib/history/ui/ProfileModel;->getPassword()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "isHttps"

    .line 238
    invoke-virtual {p1}, Lcom/synology/sylib/history/ui/ProfileModel;->isHttps()Z

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const-string v2, "adminHttpPort"

    .line 239
    invoke-virtual {p1}, Lcom/synology/sylib/history/ui/ProfileModel;->getAdminHttpPort()J

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    const-string v2, "adminHttpsPort"

    .line 240
    invoke-virtual {p1}, Lcom/synology/sylib/history/ui/ProfileModel;->getAdminHttpsPort()J

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 242
    invoke-virtual {v0, v1}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 243
    iget-object p1, p0, Lcom/synology/sylib/history/ui/ProfileActivity;->mFindHost:Lcom/synology/sylib/history/task/FindHost;

    invoke-virtual {p1}, Lcom/synology/sylib/history/task/FindHost;->endThread()V

    const/4 p1, -0x1

    .line 244
    invoke-virtual {p0, p1, v0}, Lcom/synology/sylib/history/ui/ProfileActivity;->setResult(ILandroid/content/Intent;)V

    .line 246
    invoke-virtual {p0}, Lcom/synology/sylib/history/ui/ProfileActivity;->finish()V

    return-void
.end method
