.class public Lcom/synology/dsvideo/ui/LoginInfoActivity$LogoutFragment;
.super Landroid/support/v17/leanback/app/GuidedStepSupportFragment;
.source "LoginInfoActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/LoginInfoActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LogoutFragment"
.end annotation


# static fields
.field private static final DISABLE:I = 0x1

.field private static final ENABLE:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 115
    invoke-direct {p0}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;-><init>()V

    return-void
.end method

.method private logout()V
    .locals 3

    .line 158
    new-instance v0, Lcom/synology/dsvideo/ui/LoginInfoActivity$LogoutFragment$1;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/ui/LoginInfoActivity$LogoutFragment$1;-><init>(Lcom/synology/dsvideo/ui/LoginInfoActivity$LogoutFragment;)V

    .line 164
    new-instance v1, Lcom/synology/dsvideo/ui/LoginInfoActivity$LogoutFragment$2;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/LoginInfoActivity$LogoutFragment$2;-><init>(Lcom/synology/dsvideo/ui/LoginInfoActivity$LogoutFragment;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnCompleteListener(Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;)V

    .line 168
    new-instance v1, Lcom/synology/dsvideo/ui/LoginInfoActivity$LogoutFragment$3;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/LoginInfoActivity$LogoutFragment$3;-><init>(Lcom/synology/dsvideo/ui/LoginInfoActivity$LogoutFragment;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnGenericExceptionListener(Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;)V

    .line 172
    sget-object v1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Void;

    invoke-virtual {v0, v1, v2}, Lcom/synology/sylib/net/NetworkTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method


# virtual methods
.method public onCreateActions(Ljava/util/List;Landroid/os/Bundle;)V
    .locals 2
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

    .line 130
    new-instance p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/LoginInfoActivity$LogoutFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V

    const-wide/16 v0, 0x0

    .line 131
    invoke-virtual {p2, v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object p2

    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    const v0, 0x7f10016c

    .line 132
    invoke-virtual {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(I)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object p2

    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 133
    invoke-virtual {p2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;

    move-result-object p2

    .line 130
    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 134
    new-instance p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/LoginInfoActivity$LogoutFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V

    const-wide/16 v0, 0x1

    .line 135
    invoke-virtual {p2, v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object p2

    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    const v0, 0x7f10015a

    .line 136
    invoke-virtual {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(I)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object p2

    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 137
    invoke-virtual {p2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;

    move-result-object p2

    .line 134
    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public onCreateGuidance(Landroid/os/Bundle;)Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;
    .locals 3

    const p1, 0x7f1000ee

    .line 123
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/LoginInfoActivity$LogoutFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 124
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/LoginInfoActivity$LogoutFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const v1, 0x7f08008e

    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentActivity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 125
    new-instance v1, Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;

    const-string v2, ""

    invoke-direct {v1, p1, v2, v2, v0}, Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V

    return-object v1
.end method

.method public onGuidedActionClicked(Landroid/support/v17/leanback/widget/GuidedAction;)V
    .locals 3

    .line 142
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/LoginInfoActivity$LogoutFragment;->getFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    .line 143
    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/GuidedAction;->getId()J

    move-result-wide v1

    long-to-int p1, v1

    const/4 v1, 0x1

    if-eqz p1, :cond_1

    if-eq p1, v1, :cond_0

    goto :goto_0

    .line 152
    :cond_0
    invoke-virtual {v0}, Landroid/support/v4/app/FragmentManager;->popBackStack()V

    goto :goto_0

    .line 145
    :cond_1
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/LoginInfoActivity$LogoutFragment;->logout()V

    .line 146
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/LoginInfoActivity$LogoutFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v4/app/FragmentActivity;->finishAffinity()V

    .line 147
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/LoginInfoActivity$LogoutFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const-class v2, Lcom/synology/dsvideo/ui/WelcomeActivity;

    invoke-direct {p1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "logout"

    .line 148
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 149
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/LoginInfoActivity$LogoutFragment;->startActivity(Landroid/content/Intent;)V

    :goto_0
    return-void
.end method
