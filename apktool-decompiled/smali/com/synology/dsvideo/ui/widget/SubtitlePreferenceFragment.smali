.class public Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;
.super Landroid/support/v17/preference/LeanbackListPreferenceDialogFragment;
.source "SubtitlePreferenceFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubItem;,
        Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter;,
        Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$ViewHolder;
    }
.end annotation


# static fields
.field private static final VALUE_NO_SEARCH_RESULT:Ljava/lang/String; = "__no_search_result__"

.field private static final VALUE_NO_SUBTITLE:Ljava/lang/String; = "__no_subtitle__"

.field private static final VALUE_SEARCH_SUBTITLE:Ljava/lang/String; = "__search_subtitle__"


# instance fields
.field private mAdapter:Landroid/support/v7/widget/RecyclerView$Adapter;

.field private mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

.field private mSearching:Z

.field private mSubItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubItem;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 36
    invoke-direct {p0}, Landroid/support/v17/preference/LeanbackListPreferenceDialogFragment;-><init>()V

    .line 67
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->mSubItems:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000(Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;)Z
    .locals 0

    .line 36
    iget-boolean p0, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->mSearching:Z

    return p0
.end method

.method static synthetic access$002(Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;Z)Z
    .locals 0

    .line 36
    iput-boolean p1, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->mSearching:Z

    return p1
.end method

.method static synthetic access$100(Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->setupSubItems()V

    return-void
.end method

.method static synthetic access$200(Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;)Landroid/support/v7/widget/RecyclerView$Adapter;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->mAdapter:Landroid/support/v7/widget/RecyclerView$Adapter;

    return-object p0
.end method

.method static synthetic access$300(Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;)Ljava/lang/String;
    .locals 0

    .line 36
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->getSelectedSubtitleValue()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;)Lcom/synology/dsvideo/PlayControlHelper;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    return-object p0
.end method

.method static synthetic access$500(Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->searchSubtitle()V

    return-void
.end method

.method private getSelectedSubtitleValue()Ljava/lang/String;
    .locals 1

    .line 115
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {v0}, Lcom/synology/dsvideo/PlayControlHelper;->getSelectedSubtitle()Lcom/synology/dsvideo/model/SubtitleItem;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, "__no_subtitle__"

    return-object v0

    .line 118
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {v0}, Lcom/synology/dsvideo/PlayControlHelper;->getSelectedSubtitle()Lcom/synology/dsvideo/model/SubtitleItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/SubtitleItem;->getId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static newInstanceSingle(Ljava/lang/String;)Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;
    .locals 2

    .line 72
    new-instance v0, Landroid/os/Bundle;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Landroid/os/Bundle;-><init>(I)V

    const-string v1, "key"

    .line 73
    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 75
    new-instance p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;

    invoke-direct {p0}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;-><init>()V

    .line 76
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->setArguments(Landroid/os/Bundle;)V

    return-object p0
.end method

.method private searchSubtitle()V
    .locals 2

    const/4 v0, 0x1

    .line 95
    iput-boolean v0, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->mSearching:Z

    .line 96
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    new-instance v1, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$1;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$1;-><init>(Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;)V

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/PlayControlHelper;->searchSubtitle(Lcom/synology/dsvideo/PlayControlHelper$SearchSubtitleListener;)V

    return-void
.end method

.method private setupSubItems()V
    .locals 9

    .line 130
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 131
    new-instance v1, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubItem;

    const v2, 0x7f1000fd

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "__no_subtitle__"

    const/4 v4, 0x0

    invoke-direct {v1, v4, v2, v3}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubItem;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 132
    iget-object v1, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {v1}, Lcom/synology/dsvideo/PlayControlHelper;->hasSubtitle()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 133
    iget-object v1, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {v1}, Lcom/synology/dsvideo/PlayControlHelper;->getSubtitleItems()Ljava/util/List;

    move-result-object v1

    .line 134
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/synology/dsvideo/model/SubtitleItem;

    .line 135
    new-instance v3, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubItem;

    invoke-virtual {v2}, Lcom/synology/dsvideo/model/SubtitleItem;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2}, Lcom/synology/dsvideo/model/SubtitleItem;->getId()Ljava/lang/String;

    move-result-object v2

    const/4 v6, 0x1

    invoke-direct {v3, v6, v5, v2}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubItem;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 137
    :cond_0
    iget-object v1, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {v1}, Lcom/synology/dsvideo/PlayControlHelper;->getSearchSubs()Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x2

    if-nez v1, :cond_1

    .line 138
    iget-object v1, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {v1}, Lcom/synology/dsvideo/PlayControlHelper;->getVideoType()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/synology/dsvideo/Utils;->needSearchSubtitle(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 139
    new-instance v1, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubItem;

    const v3, 0x7f100126

    invoke-virtual {p0, v3}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "__search_subtitle__"

    invoke-direct {v1, v2, v3, v4}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubItem;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 141
    :cond_1
    iget-object v1, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {v1}, Lcom/synology/dsvideo/PlayControlHelper;->getSearchSubs()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_2

    .line 142
    new-instance v1, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubItem;

    const v2, 0x7f1000fc

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "__no_search_result__"

    const/4 v4, 0x4

    invoke-direct {v1, v4, v2, v3}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubItem;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 144
    :cond_2
    iget-object v1, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {v1}, Lcom/synology/dsvideo/PlayControlHelper;->getSearchSubs()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/synology/dsvideo/model/SubtitleSearchItem;

    .line 145
    new-instance v5, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubItem;

    invoke-virtual {v3}, Lcom/synology/dsvideo/model/SubtitleSearchItem;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3}, Lcom/synology/dsvideo/model/SubtitleSearchItem;->getId()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x3

    invoke-direct {v5, v8, v6, v7}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubItem;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 146
    invoke-virtual {v3}, Lcom/synology/dsvideo/model/SubtitleSearchItem;->isDownloaded()Z

    move-result v3

    if-eqz v3, :cond_3

    const/4 v3, 0x2

    goto :goto_2

    :cond_3
    const/4 v3, 0x0

    :goto_2
    iput v3, v5, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubItem;->downloadState:I

    .line 147
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 151
    :cond_4
    :goto_3
    iget-object v1, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->mSubItems:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 152
    iget-object v1, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->mSubItems:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 153
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->mAdapter:Landroid/support/v7/widget/RecyclerView$Adapter;

    invoke-virtual {v0}, Landroid/support/v7/widget/RecyclerView$Adapter;->notifyDataSetChanged()V

    return-void
.end method

.method private setupSubtitleListPref(Landroid/support/v7/preference/ListPreference;)V
    .locals 1

    const v0, 0x7f10018b

    .line 122
    invoke-virtual {p1, v0}, Landroid/support/v7/preference/ListPreference;->setDialogTitle(I)V

    .line 123
    invoke-virtual {p1, v0}, Landroid/support/v7/preference/ListPreference;->setTitle(I)V

    .line 124
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {v0}, Lcom/synology/dsvideo/PlayControlHelper;->getSelectedSubtitleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/support/v7/preference/ListPreference;->setSummary(Ljava/lang/CharSequence;)V

    const-string v0, "pref_subtitle_choose_key"

    .line 125
    invoke-virtual {p1, v0}, Landroid/support/v7/preference/ListPreference;->setKey(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 126
    invoke-virtual {p1, v0}, Landroid/support/v7/preference/ListPreference;->setPersistent(Z)V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 82
    invoke-super {p0, p1}, Landroid/support/v17/preference/LeanbackListPreferenceDialogFragment;->onCreate(Landroid/os/Bundle;)V

    .line 83
    invoke-static {}, Lcom/synology/dsvideo/PlayControlHelper;->getInstance()Lcom/synology/dsvideo/PlayControlHelper;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    .line 84
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->getPreference()Landroid/support/v7/preference/DialogPreference;

    move-result-object p1

    check-cast p1, Landroid/support/v7/preference/ListPreference;

    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->setupSubtitleListPref(Landroid/support/v7/preference/ListPreference;)V

    .line 85
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->mSubItems:Ljava/util/List;

    return-void
.end method

.method public onCreateAdapter()Landroid/support/v7/widget/RecyclerView$Adapter;
    .locals 2

    .line 89
    new-instance v0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter;

    iget-object v1, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->mSubItems:Ljava/util/List;

    invoke-direct {v0, p0, v1}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter;-><init>(Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;Ljava/util/List;)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->mAdapter:Landroid/support/v7/widget/RecyclerView$Adapter;

    .line 90
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->setupSubItems()V

    .line 91
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->mAdapter:Landroid/support/v7/widget/RecyclerView$Adapter;

    return-object v0
.end method

.method public onDestroy()V
    .locals 1

    .line 157
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {v0}, Lcom/synology/dsvideo/PlayControlHelper;->cancelSearchSubtitle()V

    .line 158
    invoke-super {p0}, Landroid/support/v17/preference/LeanbackListPreferenceDialogFragment;->onDestroy()V

    return-void
.end method
