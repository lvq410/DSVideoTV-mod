.class public Lcom/synology/dsvideo/ui/LoginInfoActivity$LoginInfoFragment;
.super Landroid/support/v17/leanback/app/GuidedStepSupportFragment;
.source "LoginInfoActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/LoginInfoActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LoginInfoFragment"
.end annotation


# static fields
.field private static final LOGOUT:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 50
    invoke-direct {p0}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;-><init>()V

    return-void
.end method

.method private getAppVersion()Ljava/lang/String;
    .locals 5

    const-string v0, ""

    const/4 v1, 0x0

    .line 106
    :try_start_0
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/LoginInfoActivity$LoginInfoFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    invoke-virtual {v2}, Landroid/support/v4/app/FragmentActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/LoginInfoActivity$LoginInfoFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v3

    invoke-virtual {v3}, Landroid/support/v4/app/FragmentActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2

    iget-object v0, v2, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    .line 107
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/LoginInfoActivity$LoginInfoFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    invoke-virtual {v2}, Landroid/support/v4/app/FragmentActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/LoginInfoActivity$LoginInfoFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v3

    invoke-virtual {v3}, Landroid/support/v4/app/FragmentActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2

    iget v2, v2, Landroid/content/pm/PackageInfo;->versionCode:I
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 109
    invoke-virtual {v2}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    const/4 v2, 0x0

    .line 111
    :goto_0
    sget-object v3, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v0, v4, v1

    const/4 v0, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v4, v0

    const-string v0, "%s-%03d"

    invoke-static {v3, v0, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public onCreateActions(Ljava/util/List;Landroid/os/Bundle;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/support/v17/leanback/widget/GuidedAction;",
            ">;",
            "Landroid/os/Bundle;",
            ")V"
        }
    .end annotation

    .line 65
    invoke-static {}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getInstance()Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object p2

    .line 66
    new-instance v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/LoginInfoActivity$LoginInfoFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f10019d

    .line 67
    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(I)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 68
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/LoginInfoActivity$LoginInfoFragment;->getAppVersion()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->description(Ljava/lang/CharSequence;)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    const/4 v1, 0x1

    .line 69
    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->multilineDescription(Z)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 70
    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->infoOnly(Z)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    const/4 v2, 0x0

    .line 71
    invoke-virtual {v0, v2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->enabled(Z)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 72
    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;

    move-result-object v0

    .line 66
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 73
    new-instance v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/LoginInfoActivity$LoginInfoFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v3

    invoke-direct {v0, v3}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V

    const v3, 0x7f100034

    .line 74
    invoke-virtual {v0, v3}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(I)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 75
    invoke-virtual {p2}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getLoginData()Lcom/synology/dsvideo/model/LoginData;

    move-result-object v3

    invoke-virtual {v3}, Lcom/synology/dsvideo/model/LoginData;->getUserInputAddress()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->description(Ljava/lang/CharSequence;)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 76
    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->multilineDescription(Z)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 77
    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->infoOnly(Z)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 78
    invoke-virtual {v0, v2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->enabled(Z)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 79
    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;

    move-result-object v0

    .line 73
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 80
    new-instance v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/LoginInfoActivity$LoginInfoFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v3

    invoke-direct {v0, v3}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V

    const v3, 0x7f1000e2

    .line 81
    invoke-virtual {v0, v3}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(I)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 82
    invoke-virtual {p2}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getLoginData()Lcom/synology/dsvideo/model/LoginData;

    move-result-object p2

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/LoginData;->getAccount()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->description(Ljava/lang/CharSequence;)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object p2

    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 83
    invoke-virtual {p2, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->multilineDescription(Z)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object p2

    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 84
    invoke-virtual {p2, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->infoOnly(Z)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object p2

    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 85
    invoke-virtual {p2, v2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->enabled(Z)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object p2

    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 86
    invoke-virtual {p2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;

    move-result-object p2

    .line 80
    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 87
    new-instance p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/LoginInfoActivity$LoginInfoFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V

    const-wide/16 v2, 0x0

    .line 88
    invoke-virtual {p2, v2, v3}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object p2

    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    const v0, 0x7f1000ee

    .line 89
    invoke-virtual {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(I)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object p2

    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 90
    invoke-virtual {p2, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->checked(Z)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object p2

    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 91
    invoke-virtual {p2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;

    move-result-object p2

    .line 87
    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public onCreateGuidance(Landroid/os/Bundle;)Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;
    .locals 3

    const p1, 0x7f1000e8

    .line 56
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/LoginInfoActivity$LoginInfoFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 59
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/LoginInfoActivity$LoginInfoFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const v1, 0x7f08008e

    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentActivity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 60
    new-instance v1, Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;

    const-string v2, ""

    invoke-direct {v1, p1, v2, v2, v0}, Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V

    return-object v1
.end method

.method public onGuidedActionClicked(Landroid/support/v17/leanback/widget/GuidedAction;)V
    .locals 4

    .line 96
    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/GuidedAction;->getId()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-nez p1, :cond_0

    .line 97
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/LoginInfoActivity$LoginInfoFragment;->getFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object p1

    .line 98
    new-instance v0, Lcom/synology/dsvideo/ui/LoginInfoActivity$LogoutFragment;

    invoke-direct {v0}, Lcom/synology/dsvideo/ui/LoginInfoActivity$LogoutFragment;-><init>()V

    invoke-static {p1, v0}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;->add(Landroid/support/v4/app/FragmentManager;Landroid/support/v17/leanback/app/GuidedStepSupportFragment;)I

    :cond_0
    return-void
.end method
