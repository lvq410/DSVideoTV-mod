.class public Lcom/synology/sylib/history/ui/ProfileListAdapter;
.super Landroid/widget/ArrayAdapter;
.source "ProfileListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/sylib/history/ui/ProfileListAdapter$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Lcom/synology/sylib/history/ui/ProfileModel;",
        ">;"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "ProfileListAdapter"

.field private static final TYPE_DS_IN_LAN:I = 0x2

.field private static final TYPE_HEADER:I = 0x0

.field private static final TYPE_HISTORY:I = 0x1

.field private static final TYPE_MAX_COUNT:I = 0x3


# instance fields
.field private final context:Landroid/content/Context;

.field private profiles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/sylib/history/ui/ProfileModel;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/synology/sylib/history/ui/ProfileModel;",
            ">;)V"
        }
    .end annotation

    .line 37
    sget v0, Lcom/synology/sylib/history/R$layout;->item_history_profile:I

    invoke-direct {p0, p1, v0, p2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 38
    iput-object p1, p0, Lcom/synology/sylib/history/ui/ProfileListAdapter;->context:Landroid/content/Context;

    .line 39
    iput-object p2, p0, Lcom/synology/sylib/history/ui/ProfileListAdapter;->profiles:Ljava/util/List;

    return-void
.end method

.method static synthetic access$100(Lcom/synology/sylib/history/ui/ProfileListAdapter;)Landroid/content/Context;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/synology/sylib/history/ui/ProfileListAdapter;->context:Landroid/content/Context;

    return-object p0
.end method


# virtual methods
.method public addHeader(Ljava/lang/String;)I
    .locals 2

    .line 43
    new-instance v0, Lcom/synology/sylib/history/ui/ProfileModel;

    invoke-direct {v0}, Lcom/synology/sylib/history/ui/ProfileModel;-><init>()V

    .line 44
    sget-object v1, Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;->PROFILE_HEADER:Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;

    invoke-virtual {v0, v1}, Lcom/synology/sylib/history/ui/ProfileModel;->setType(Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;)V

    .line 45
    invoke-virtual {v0, p1}, Lcom/synology/sylib/history/ui/ProfileModel;->setName(Ljava/lang/String;)V

    .line 46
    iget-object p1, p0, Lcom/synology/sylib/history/ui/ProfileListAdapter;->profiles:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 48
    iget-object p1, p0, Lcom/synology/sylib/history/ui/ProfileListAdapter;->profiles:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    return p1
.end method

.method public addProfile(Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;Lcom/synology/sylib/history/ui/ProfileModel;)V
    .locals 0

    .line 52
    iget-object p1, p0, Lcom/synology/sylib/history/ui/ProfileListAdapter;->profiles:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addProfiles(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/synology/sylib/history/ui/ProfileModel;",
            ">;)V"
        }
    .end annotation

    .line 56
    iput-object p1, p0, Lcom/synology/sylib/history/ui/ProfileListAdapter;->profiles:Ljava/util/List;

    return-void
.end method

.method public getCount()I
    .locals 1

    .line 78
    iget-object v0, p0, Lcom/synology/sylib/history/ui/ProfileListAdapter;->profiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Lcom/synology/sylib/history/ui/ProfileModel;
    .locals 1

    .line 83
    iget-object v0, p0, Lcom/synology/sylib/history/ui/ProfileListAdapter;->profiles:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/synology/sylib/history/ui/ProfileModel;

    return-object p1
.end method

.method public bridge synthetic getItem(I)Ljava/lang/Object;
    .locals 0

    .line 23
    invoke-virtual {p0, p1}, Lcom/synology/sylib/history/ui/ProfileListAdapter;->getItem(I)Lcom/synology/sylib/history/ui/ProfileModel;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getItemViewType(I)I
    .locals 1

    .line 67
    iget-object v0, p0, Lcom/synology/sylib/history/ui/ProfileListAdapter;->profiles:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/synology/sylib/history/ui/ProfileModel;

    .line 68
    invoke-virtual {p1}, Lcom/synology/sylib/history/ui/ProfileModel;->getType()Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;

    move-result-object p1

    invoke-virtual {p1}, Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;->getValue()I

    move-result p1

    return p1
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 9

    .line 94
    iget-object v0, p0, Lcom/synology/sylib/history/ui/ProfileListAdapter;->context:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    .line 95
    invoke-virtual {p0, p1}, Lcom/synology/sylib/history/ui/ProfileListAdapter;->getItemViewType(I)I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x2

    if-nez p2, :cond_2

    .line 97
    new-instance v5, Lcom/synology/sylib/history/ui/ProfileListAdapter$ViewHolder;

    const/4 v6, 0x0

    invoke-direct {v5, p0, v6}, Lcom/synology/sylib/history/ui/ProfileListAdapter$ViewHolder;-><init>(Lcom/synology/sylib/history/ui/ProfileListAdapter;Lcom/synology/sylib/history/ui/ProfileListAdapter$1;)V

    if-eqz v1, :cond_1

    if-eq v1, v2, :cond_0

    if-eq v1, v4, :cond_0

    goto :goto_0

    .line 106
    :cond_0
    sget p2, Lcom/synology/sylib/history/R$layout;->item_history_profile:I

    invoke-virtual {v0, p2, p3, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 107
    sget p3, Lcom/synology/sylib/history/R$id;->name:I

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iput-object p3, v5, Lcom/synology/sylib/history/ui/ProfileListAdapter$ViewHolder;->title:Landroid/widget/TextView;

    .line 108
    sget p3, Lcom/synology/sylib/history/R$id;->value:I

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iput-object p3, v5, Lcom/synology/sylib/history/ui/ProfileListAdapter$ViewHolder;->value:Landroid/widget/TextView;

    .line 109
    sget p3, Lcom/synology/sylib/history/R$id;->shortcut:I

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/ImageView;

    iput-object p3, v5, Lcom/synology/sylib/history/ui/ProfileListAdapter$ViewHolder;->shortCut:Landroid/widget/ImageView;

    .line 110
    invoke-virtual {p2, v5}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 100
    :cond_1
    sget p2, Lcom/synology/sylib/history/R$layout;->item_history_profile_header:I

    invoke-virtual {v0, p2, p3, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 101
    sget p3, Lcom/synology/sylib/history/R$id;->profile_header:I

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iput-object p3, v5, Lcom/synology/sylib/history/ui/ProfileListAdapter$ViewHolder;->title:Landroid/widget/TextView;

    .line 102
    invoke-virtual {p2, v5}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 114
    :cond_2
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    move-object v5, p3

    check-cast v5, Lcom/synology/sylib/history/ui/ProfileListAdapter$ViewHolder;

    .line 116
    :goto_0
    iget-object p3, p0, Lcom/synology/sylib/history/ui/ProfileListAdapter;->profiles:Ljava/util/List;

    invoke-interface {p3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/synology/sylib/history/ui/ProfileModel;

    if-eqz v1, :cond_8

    if-eq v1, v2, :cond_5

    if-eq v1, v4, :cond_3

    goto/16 :goto_2

    .line 165
    :cond_3
    iget-object p3, v5, Lcom/synology/sylib/history/ui/ProfileListAdapter$ViewHolder;->title:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/synology/sylib/history/ui/ProfileModel;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 166
    iget-object p3, v5, Lcom/synology/sylib/history/ui/ProfileListAdapter$ViewHolder;->shortCut:Landroid/widget/ImageView;

    const/16 v0, 0x8

    invoke-virtual {p3, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 167
    invoke-virtual {p1}, Lcom/synology/sylib/history/ui/ProfileModel;->getAdminHttpPort()J

    move-result-wide v0

    .line 168
    invoke-virtual {p1}, Lcom/synology/sylib/history/ui/ProfileModel;->getAddress()Ljava/lang/String;

    move-result-object p3

    const-wide/16 v6, 0x1388

    cmp-long v8, v0, v6

    if-eqz v8, :cond_4

    if-eqz p3, :cond_4

    const-string v6, ":"

    .line 170
    invoke-virtual {p3, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    array-length v6, v6

    if-ge v6, v4, :cond_4

    .line 171
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p3

    new-array v4, v4, [Ljava/lang/Object;

    invoke-virtual {p1}, Lcom/synology/sylib/history/ui/ProfileModel;->getAddress()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v3

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    aput-object v0, v4, v2

    const-string v0, "%s:%d"

    invoke-static {p3, v0, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    .line 174
    :cond_4
    invoke-virtual {p1, p3}, Lcom/synology/sylib/history/ui/ProfileModel;->setAddress(Ljava/lang/String;)V

    .line 175
    iget-object p1, v5, Lcom/synology/sylib/history/ui/ProfileListAdapter$ViewHolder;->value:Landroid/widget/TextView;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 124
    :cond_5
    iget-object p3, v5, Lcom/synology/sylib/history/ui/ProfileListAdapter$ViewHolder;->title:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/synology/sylib/history/ui/ProfileModel;->getAddress()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 125
    iget-object p3, v5, Lcom/synology/sylib/history/ui/ProfileListAdapter$ViewHolder;->shortCut:Landroid/widget/ImageView;

    invoke-virtual {p3, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 126
    iget-object p3, v5, Lcom/synology/sylib/history/ui/ProfileListAdapter$ViewHolder;->shortCut:Landroid/widget/ImageView;

    new-instance v0, Lcom/synology/sylib/history/ui/ProfileListAdapter$1;

    invoke-direct {v0, p0, p1}, Lcom/synology/sylib/history/ui/ProfileListAdapter$1;-><init>(Lcom/synology/sylib/history/ui/ProfileListAdapter;Lcom/synology/sylib/history/ui/ProfileModel;)V

    invoke-virtual {p3, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 155
    invoke-virtual {p1}, Lcom/synology/sylib/history/ui/ProfileModel;->getAccount()Ljava/lang/String;

    move-result-object p3

    const-string v0, ""

    invoke-virtual {p3, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_7

    .line 156
    invoke-virtual {p1}, Lcom/synology/sylib/history/ui/ProfileModel;->getAccount()Ljava/lang/String;

    move-result-object p3

    .line 157
    invoke-virtual {p1}, Lcom/synology/sylib/history/ui/ProfileModel;->getPassword()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_6

    .line 158
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " / ********"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_6
    move-object v0, p3

    .line 161
    :cond_7
    :goto_1
    iget-object p1, v5, Lcom/synology/sylib/history/ui/ProfileListAdapter$ViewHolder;->value:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 119
    :cond_8
    iget-object p3, v5, Lcom/synology/sylib/history/ui/ProfileListAdapter$ViewHolder;->title:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/synology/sylib/history/ui/ProfileModel;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_2
    return-object p2
.end method

.method public getViewTypeCount()I
    .locals 1

    const/4 v0, 0x3

    return v0
.end method

.method public isHeader(I)Z
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/synology/sylib/history/ui/ProfileListAdapter;->profiles:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/synology/sylib/history/ui/ProfileModel;

    if-eqz p1, :cond_0

    .line 61
    invoke-virtual {p1}, Lcom/synology/sylib/history/ui/ProfileModel;->getType()Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;

    move-result-object p1

    sget-object v0, Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;->PROFILE_HEADER:Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
