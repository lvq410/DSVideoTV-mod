.class public Lcom/synology/dsvideo/ui/HistoryActivity$HistoryDeleteFragment;
.super Landroid/support/v17/leanback/app/GuidedStepSupportFragment;
.source "HistoryActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/HistoryActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "HistoryDeleteFragment"
.end annotation


# static fields
.field private static final INDEX:Ljava/lang/String; = "index"

.field private static final NO:I = 0x1

.field private static final YES:I


# instance fields
.field private mRecord:Lcom/synology/sylib/history/HistoryRecord;

.field private mShm:Lcom/synology/sylib/history/ShareHistoryManager;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 179
    invoke-direct {p0}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;-><init>()V

    return-void
.end method

.method public static newInstance(I)Lcom/synology/dsvideo/ui/HistoryActivity$HistoryDeleteFragment;
    .locals 2

    .line 189
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "index"

    .line 190
    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 191
    new-instance p0, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryDeleteFragment;

    invoke-direct {p0}, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryDeleteFragment;-><init>()V

    .line 192
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryDeleteFragment;->setArguments(Landroid/os/Bundle;)V

    return-object p0
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 197
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryDeleteFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "index"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    .line 198
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryDeleteFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    const-string v2, "com.synology.dsvideo"

    invoke-static {v1, v2}, Lcom/synology/sylib/history/ShareHistoryManager;->getInstance(Landroid/content/Context;Ljava/lang/String;)Lcom/synology/sylib/history/ShareHistoryManager;

    move-result-object v1

    iput-object v1, p0, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryDeleteFragment;->mShm:Lcom/synology/sylib/history/ShareHistoryManager;

    .line 199
    invoke-virtual {v1}, Lcom/synology/sylib/history/ShareHistoryManager;->getAllHistory()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/sylib/history/HistoryRecord;

    iput-object v0, p0, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryDeleteFragment;->mRecord:Lcom/synology/sylib/history/HistoryRecord;

    .line 200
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

    .line 215
    new-instance p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryDeleteFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V

    const-wide/16 v0, 0x0

    .line 216
    invoke-virtual {p2, v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object p2

    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    const v0, 0x1040013

    .line 217
    invoke-virtual {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(I)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object p2

    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 218
    invoke-virtual {p2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;

    move-result-object p2

    .line 215
    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 219
    new-instance p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryDeleteFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V

    const-wide/16 v0, 0x1

    .line 220
    invoke-virtual {p2, v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object p2

    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    const v0, 0x1040009

    .line 221
    invoke-virtual {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(I)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object p2

    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 222
    invoke-virtual {p2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;

    move-result-object p2

    .line 219
    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public onCreateGuidance(Landroid/os/Bundle;)Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;
    .locals 4

    const p1, 0x7f100030

    .line 206
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryDeleteFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 207
    iget-object v0, p0, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryDeleteFragment;->mRecord:Lcom/synology/sylib/history/HistoryRecord;

    invoke-virtual {v0}, Lcom/synology/sylib/history/HistoryRecord;->getDisplayAddress()Ljava/lang/String;

    move-result-object v0

    .line 208
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryDeleteFragment;->mRecord:Lcom/synology/sylib/history/HistoryRecord;

    invoke-virtual {v2}, Lcom/synology/sylib/history/HistoryRecord;->getAccount()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "********"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 209
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryDeleteFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    const v3, 0x7f08008d

    invoke-virtual {v2, v3}, Landroid/support/v4/app/FragmentActivity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 210
    new-instance v3, Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;

    invoke-direct {v3, v0, v1, p1, v2}, Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V

    return-object v3
.end method

.method public onGuidedActionClicked(Landroid/support/v17/leanback/widget/GuidedAction;)V
    .locals 4

    .line 227
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryDeleteFragment;->getFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    .line 228
    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/GuidedAction;->getId()J

    move-result-wide v1

    long-to-int p1, v1

    if-eqz p1, :cond_1

    const/4 v1, 0x1

    if-eq p1, v1, :cond_0

    goto :goto_0

    .line 242
    :cond_0
    invoke-virtual {v0}, Landroid/support/v4/app/FragmentManager;->popBackStack()V

    goto :goto_0

    .line 230
    :cond_1
    iget-object p1, p0, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryDeleteFragment;->mShm:Lcom/synology/sylib/history/ShareHistoryManager;

    iget-object v1, p0, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryDeleteFragment;->mRecord:Lcom/synology/sylib/history/HistoryRecord;

    invoke-virtual {p1, v1}, Lcom/synology/sylib/history/ShareHistoryManager;->deleteHistory(Lcom/synology/sylib/history/HistoryRecord;)V

    .line 233
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    .line 234
    new-instance v1, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryDeleteFragment$1;

    invoke-direct {v1, p0, v0}, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryDeleteFragment$1;-><init>(Lcom/synology/dsvideo/ui/HistoryActivity$HistoryDeleteFragment;Landroid/support/v4/app/FragmentManager;)V

    const-wide/16 v2, 0xc8

    invoke-virtual {p1, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_0
    return-void
.end method
