.class public Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;
.super Landroid/support/v17/leanback/app/GuidedStepSupportFragment;
.source "FilterActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/FilterActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FilterTypesFragment"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;
    }
.end annotation


# instance fields
.field private mItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 73
    invoke-direct {p0}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;)V
    .locals 0

    .line 73
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;->updateActions()V

    return-void
.end method

.method private createItems()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;",
            ">;"
        }
    .end annotation

    .line 144
    invoke-static {}, Lcom/synology/dsvideo/data/FilterShareData;->getInstance()Lcom/synology/dsvideo/data/FilterShareData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/data/FilterShareData;->getLibrary()Lcom/synology/dsvideo/model/vo/Library;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/Library;->getVideoType()Ljava/lang/String;

    move-result-object v0

    .line 145
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-string v2, "tv_record"

    .line 146
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 147
    new-instance v0, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;

    const v2, 0x7f100095

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "date"

    invoke-direct {v0, p0, v2, v3}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;-><init>(Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 148
    new-instance v0, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;

    const v2, 0x7f100093

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "channel_name"

    invoke-direct {v0, p0, v2, v3}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;-><init>(Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 149
    new-instance v0, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;

    const v2, 0x7f100099

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "title"

    invoke-direct {v0, p0, v2, v3}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;-><init>(Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 151
    :cond_0
    new-instance v0, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;

    const v2, 0x7f10009d

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "year"

    invoke-direct {v0, p0, v2, v3}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;-><init>(Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 152
    new-instance v0, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;

    const v2, 0x7f100096

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "director"

    invoke-direct {v0, p0, v2, v3}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;-><init>(Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 153
    new-instance v0, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;

    const v2, 0x7f10009c

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "writer"

    invoke-direct {v0, p0, v2, v3}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;-><init>(Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 154
    new-instance v0, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;

    const v2, 0x7f100092

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "actor"

    invoke-direct {v0, p0, v2, v3}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;-><init>(Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 155
    new-instance v0, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;

    const v2, 0x7f100098

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "genre"

    invoke-direct {v0, p0, v2, v3}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;-><init>(Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 156
    invoke-static {}, Lcom/synology/dsvideo/Utils;->supportCertificateFilter()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 157
    new-instance v0, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;

    const v2, 0x7f100094

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "certificate"

    invoke-direct {v0, p0, v2, v3}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;-><init>(Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 159
    :cond_1
    invoke-static {}, Lcom/synology/dsvideo/Utils;->supportEditRating()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 160
    new-instance v0, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;

    const v2, 0x7f10009a

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "rating"

    invoke-direct {v0, p0, v2, v3}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;-><init>(Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 163
    :cond_2
    :goto_0
    new-instance v0, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;

    const v2, 0x7f10008d

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "resolution"

    invoke-direct {v0, p0, v2, v3}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;-><init>(Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 164
    new-instance v0, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;

    const v2, 0x7f10009b

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "watchedstatus"

    invoke-direct {v0, p0, v2, v3}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;-><init>(Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 165
    new-instance v0, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;

    const v2, 0x7f100097

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "filecount"

    invoke-direct {v0, p0, v2, v3}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;-><init>(Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 166
    new-instance v0, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;

    const v2, 0x7f10008a

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "container"

    invoke-direct {v0, p0, v2, v3}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;-><init>(Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 167
    new-instance v0, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;

    const v2, 0x7f10008b

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "duration"

    invoke-direct {v0, p0, v2, v3}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;-><init>(Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v1
.end method

.method private updateActions()V
    .locals 6

    .line 201
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;->getActions()Ljava/util/List;

    move-result-object v0

    .line 202
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/support/v17/leanback/widget/GuidedAction;

    .line 203
    iget-object v3, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;->mItems:Ljava/util/List;

    invoke-virtual {v2}, Landroid/support/v17/leanback/widget/GuidedAction;->getId()J

    move-result-wide v4

    long-to-int v5, v4

    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;

    .line 204
    invoke-static {}, Lcom/synology/dsvideo/data/FilterShareData;->getInstance()Lcom/synology/dsvideo/data/FilterShareData;

    move-result-object v4

    invoke-virtual {v4}, Lcom/synology/dsvideo/data/FilterShareData;->getLibrary()Lcom/synology/dsvideo/model/vo/Library;

    move-result-object v4

    invoke-virtual {v4}, Lcom/synology/dsvideo/model/vo/Library;->getFilterData()Lcom/synology/dsvideo/model/FilterData;

    move-result-object v4

    invoke-virtual {v3}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;->getFilterType()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Lcom/synology/dsvideo/model/FilterData;->getTitleString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 205
    invoke-virtual {v2, v3}, Landroid/support/v17/leanback/widget/GuidedAction;->setDescription(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 207
    :cond_0
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;->setActions(Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method public isFocusOutStartAllowed()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public onCreateActions(Ljava/util/List;Landroid/os/Bundle;)V
    .locals 5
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

    .line 174
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;->createItems()Ljava/util/List;

    move-result-object p2

    iput-object p2, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;->mItems:Ljava/util/List;

    const/4 p2, 0x0

    .line 175
    :goto_0
    iget-object v0, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;->mItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p2, v0, :cond_0

    .line 176
    iget-object v0, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;->mItems:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;

    .line 177
    invoke-static {}, Lcom/synology/dsvideo/data/FilterShareData;->getInstance()Lcom/synology/dsvideo/data/FilterShareData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/synology/dsvideo/data/FilterShareData;->getLibrary()Lcom/synology/dsvideo/model/vo/Library;

    move-result-object v1

    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/Library;->getFilterData()Lcom/synology/dsvideo/model/FilterData;

    move-result-object v1

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;->getFilterType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/synology/dsvideo/model/FilterData;->getValueString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 178
    new-instance v2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V

    int-to-long v3, p2

    .line 179
    invoke-virtual {v2, v3, v4}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v2

    check-cast v2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 180
    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(Ljava/lang/CharSequence;)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 181
    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->description(Ljava/lang/CharSequence;)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    const/4 v1, 0x1

    .line 182
    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->multilineDescription(Z)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 183
    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;

    move-result-object v0

    .line 178
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public onCreateActionsStylist()Landroid/support/v17/leanback/widget/GuidedActionsStylist;
    .locals 1

    .line 99
    new-instance v0, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$1;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$1;-><init>(Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;)V

    return-object v0
.end method

.method public onCreateGuidance(Landroid/os/Bundle;)Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;
    .locals 3

    const p1, 0x7f100091

    .line 136
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 139
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const v1, 0x7f08008c

    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentActivity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 140
    new-instance v1, Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;

    const-string v2, ""

    invoke-direct {v1, p1, v2, v2, v0}, Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V

    return-object v1
.end method

.method public onGuidedActionClicked(Landroid/support/v17/leanback/widget/GuidedAction;)V
    .locals 4

    .line 189
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;->getFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    .line 190
    iget-object v1, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;->mItems:Ljava/util/List;

    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/GuidedAction;->getId()J

    move-result-wide v2

    long-to-int p1, v2

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;

    .line 191
    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;->getFilterType()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->newInstance(Ljava/lang/String;Ljava/lang/String;)Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;->add(Landroid/support/v4/app/FragmentManager;Landroid/support/v17/leanback/app/GuidedStepSupportFragment;)I

    return-void
.end method

.method public onProvideTheme()I
    .locals 1

    const v0, 0x7f11015a

    return v0
.end method

.method public onResume()V
    .locals 1

    .line 195
    invoke-super {p0}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;->onResume()V

    .line 196
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;->getGuidedActionsStylist()Landroid/support/v17/leanback/widget/GuidedActionsStylist;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/GuidedActionsStylist;->getActionsGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/VerticalGridView;->requestFocus()Z

    .line 197
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;->updateActions()V

    return-void
.end method
