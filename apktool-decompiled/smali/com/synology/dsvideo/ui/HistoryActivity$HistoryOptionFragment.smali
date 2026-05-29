.class public Lcom/synology/dsvideo/ui/HistoryActivity$HistoryOptionFragment;
.super Landroid/support/v17/leanback/app/GuidedStepSupportFragment;
.source "HistoryActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/HistoryActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "HistoryOptionFragment"
.end annotation


# static fields
.field private static final DELETE:I = 0x2

.field private static final INDEX:Ljava/lang/String; = "index"

.field private static final NO:I = 0x1

.field private static final YES:I


# instance fields
.field private mRecord:Lcom/synology/sylib/history/HistoryRecord;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 93
    invoke-direct {p0}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;-><init>()V

    return-void
.end method

.method private login()V
    .locals 5

    .line 162
    new-instance v0, Lcom/synology/dsvideo/LoginHelper;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryOptionFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/synology/dsvideo/LoginHelper;-><init>(Landroid/content/Context;)V

    .line 163
    new-instance v1, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryOptionFragment$1;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryOptionFragment$1;-><init>(Lcom/synology/dsvideo/ui/HistoryActivity$HistoryOptionFragment;)V

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/LoginHelper;->setLoginListener(Lcom/synology/dsvideo/LoginHelper$LoginListener;)V

    .line 174
    iget-object v1, p0, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryOptionFragment;->mRecord:Lcom/synology/sylib/history/HistoryRecord;

    invoke-virtual {v1}, Lcom/synology/sylib/history/HistoryRecord;->getDisplayAddress()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryOptionFragment;->mRecord:Lcom/synology/sylib/history/HistoryRecord;

    invoke-virtual {v2}, Lcom/synology/sylib/history/HistoryRecord;->getAccount()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryOptionFragment;->mRecord:Lcom/synology/sylib/history/HistoryRecord;

    invoke-virtual {v3}, Lcom/synology/sylib/history/HistoryRecord;->getPassword()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/synology/dsvideo/LoginHelper;->login(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method public static newInstance(I)Lcom/synology/dsvideo/ui/HistoryActivity$HistoryOptionFragment;
    .locals 2

    .line 103
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "index"

    .line 104
    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 105
    new-instance p0, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryOptionFragment;

    invoke-direct {p0}, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryOptionFragment;-><init>()V

    .line 106
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryOptionFragment;->setArguments(Landroid/os/Bundle;)V

    return-object p0
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 111
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryOptionFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "index"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    .line 112
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryOptionFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    const-string v2, "com.synology.dsvideo"

    invoke-static {v1, v2}, Lcom/synology/sylib/history/ShareHistoryManager;->getInstance(Landroid/content/Context;Ljava/lang/String;)Lcom/synology/sylib/history/ShareHistoryManager;

    move-result-object v1

    const/4 v2, 0x1

    .line 113
    invoke-virtual {v1, v2}, Lcom/synology/sylib/history/ShareHistoryManager;->getAllHistory(Z)Ljava/util/List;

    move-result-object v1

    .line 114
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/sylib/history/HistoryRecord;

    iput-object v0, p0, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryOptionFragment;->mRecord:Lcom/synology/sylib/history/HistoryRecord;

    .line 115
    invoke-super {p0, p1}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method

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

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryOptionFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V

    const-wide/16 v0, 0x0

    .line 131
    invoke-virtual {p2, v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object p2

    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    const v0, 0x7f1000e1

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

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryOptionFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V

    const-wide/16 v0, 0x1

    .line 135
    invoke-virtual {p2, v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object p2

    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    const v0, 0x1040009

    .line 136
    invoke-virtual {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(I)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object p2

    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 137
    invoke-virtual {p2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;

    move-result-object p2

    .line 134
    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 138
    new-instance p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryOptionFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V

    const-wide/16 v0, 0x2

    .line 139
    invoke-virtual {p2, v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object p2

    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    const v0, 0x7f100030

    .line 140
    invoke-virtual {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(I)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object p2

    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 141
    invoke-virtual {p2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;

    move-result-object p2

    .line 138
    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public onCreateGuidance(Landroid/os/Bundle;)Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;
    .locals 4

    .line 121
    iget-object p1, p0, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryOptionFragment;->mRecord:Lcom/synology/sylib/history/HistoryRecord;

    invoke-virtual {p1}, Lcom/synology/sylib/history/HistoryRecord;->getDisplayAddress()Ljava/lang/String;

    move-result-object p1

    const v0, 0x7f1000e1

    .line 122
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryOptionFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 123
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryOptionFragment;->mRecord:Lcom/synology/sylib/history/HistoryRecord;

    invoke-virtual {v2}, Lcom/synology/sylib/history/HistoryRecord;->getAccount()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "********"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 124
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryOptionFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    const v3, 0x7f08008d

    invoke-virtual {v2, v3}, Landroid/support/v4/app/FragmentActivity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 125
    new-instance v3, Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;

    invoke-direct {v3, p1, v1, v0, v2}, Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V

    return-object v3
.end method

.method public onGuidedActionClicked(Landroid/support/v17/leanback/widget/GuidedAction;)V
    .locals 3

    .line 146
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryOptionFragment;->getFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    .line 147
    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/GuidedAction;->getId()J

    move-result-wide v1

    long-to-int p1, v1

    if-eqz p1, :cond_2

    const/4 v1, 0x1

    if-eq p1, v1, :cond_1

    const/4 v1, 0x2

    if-eq p1, v1, :cond_0

    goto :goto_0

    .line 155
    :cond_0
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryOptionFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v1, "index"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    invoke-static {p1}, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryDeleteFragment;->newInstance(I)Lcom/synology/dsvideo/ui/HistoryActivity$HistoryDeleteFragment;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;->add(Landroid/support/v4/app/FragmentManager;Landroid/support/v17/leanback/app/GuidedStepSupportFragment;)I

    goto :goto_0

    .line 152
    :cond_1
    invoke-virtual {v0}, Landroid/support/v4/app/FragmentManager;->popBackStack()V

    goto :goto_0

    .line 149
    :cond_2
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryOptionFragment;->login()V

    :goto_0
    return-void
.end method
