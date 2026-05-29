.class public Lcom/synology/dsvideo/BrowseErrorActivity;
.super Landroid/support/v4/app/FragmentActivity;
.source "BrowseErrorActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/BrowseErrorActivity$SpinnerFragment;
    }
.end annotation


# static fields
.field private static SPINNER_HEIGHT:I = 0x64

.field private static SPINNER_WIDTH:I = 0x64

.field private static TIMER_DELAY:I = 0xbb8


# instance fields
.field private mErrorFragment:Lcom/synology/dsvideo/ErrorFragment;

.field private mSpinnerFragment:Lcom/synology/dsvideo/BrowseErrorActivity$SpinnerFragment;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Landroid/support/v4/app/FragmentActivity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/synology/dsvideo/BrowseErrorActivity;)Lcom/synology/dsvideo/BrowseErrorActivity$SpinnerFragment;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/synology/dsvideo/BrowseErrorActivity;->mSpinnerFragment:Lcom/synology/dsvideo/BrowseErrorActivity$SpinnerFragment;

    return-object p0
.end method

.method static synthetic access$100(Lcom/synology/dsvideo/BrowseErrorActivity;)Lcom/synology/dsvideo/ErrorFragment;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/synology/dsvideo/BrowseErrorActivity;->mErrorFragment:Lcom/synology/dsvideo/ErrorFragment;

    return-object p0
.end method

.method static synthetic access$200()I
    .locals 1

    .line 30
    sget v0, Lcom/synology/dsvideo/BrowseErrorActivity;->SPINNER_WIDTH:I

    return v0
.end method

.method static synthetic access$300()I
    .locals 1

    .line 30
    sget v0, Lcom/synology/dsvideo/BrowseErrorActivity;->SPINNER_HEIGHT:I

    return v0
.end method

.method private testError()V
    .locals 4

    .line 50
    new-instance v0, Lcom/synology/dsvideo/ErrorFragment;

    invoke-direct {v0}, Lcom/synology/dsvideo/ErrorFragment;-><init>()V

    iput-object v0, p0, Lcom/synology/dsvideo/BrowseErrorActivity;->mErrorFragment:Lcom/synology/dsvideo/ErrorFragment;

    .line 51
    invoke-virtual {p0}, Lcom/synology/dsvideo/BrowseErrorActivity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/BrowseErrorActivity;->mErrorFragment:Lcom/synology/dsvideo/ErrorFragment;

    const v2, 0x7f0a00f3

    invoke-virtual {v0, v2, v1}, Landroid/app/FragmentTransaction;->add(ILandroid/app/Fragment;)Landroid/app/FragmentTransaction;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/FragmentTransaction;->commit()I

    .line 53
    new-instance v0, Lcom/synology/dsvideo/BrowseErrorActivity$SpinnerFragment;

    invoke-direct {v0}, Lcom/synology/dsvideo/BrowseErrorActivity$SpinnerFragment;-><init>()V

    iput-object v0, p0, Lcom/synology/dsvideo/BrowseErrorActivity;->mSpinnerFragment:Lcom/synology/dsvideo/BrowseErrorActivity$SpinnerFragment;

    .line 54
    invoke-virtual {p0}, Lcom/synology/dsvideo/BrowseErrorActivity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/BrowseErrorActivity;->mSpinnerFragment:Lcom/synology/dsvideo/BrowseErrorActivity$SpinnerFragment;

    invoke-virtual {v0, v2, v1}, Landroid/app/FragmentTransaction;->add(ILandroid/app/Fragment;)Landroid/app/FragmentTransaction;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/FragmentTransaction;->commit()I

    .line 56
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    .line 57
    new-instance v1, Lcom/synology/dsvideo/BrowseErrorActivity$1;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/BrowseErrorActivity$1;-><init>(Lcom/synology/dsvideo/BrowseErrorActivity;)V

    sget v2, Lcom/synology/dsvideo/BrowseErrorActivity;->TIMER_DELAY:I

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 43
    invoke-super {p0, p1}, Landroid/support/v4/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c001f

    .line 44
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/BrowseErrorActivity;->setContentView(I)V

    .line 46
    invoke-direct {p0}, Lcom/synology/dsvideo/BrowseErrorActivity;->testError()V

    return-void
.end method
