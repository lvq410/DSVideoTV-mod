.class public Lcom/synology/dsvideo/ui/widget/SubtitleOffsetPreference;
.super Landroid/support/v7/preference/Preference;
.source "SubtitleOffsetPreference.java"


# instance fields
.field private mDecreaseImage:Landroid/view/View;

.field private mIncreaseImage:Landroid/view/View;

.field private mOffsetText:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 22
    invoke-direct {p0, p1}, Landroid/support/v7/preference/Preference;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1, p2}, Landroid/support/v7/preference/Preference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 30
    invoke-direct {p0, p1, p2, p3}, Landroid/support/v7/preference/Preference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 34
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/support/v7/preference/Preference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method


# virtual methods
.method public onBindViewHolder(Landroid/support/v7/preference/PreferenceViewHolder;)V
    .locals 2

    .line 39
    invoke-super {p0, p1}, Landroid/support/v7/preference/Preference;->onBindViewHolder(Landroid/support/v7/preference/PreferenceViewHolder;)V

    const v0, 0x7f0a006a

    .line 40
    invoke-virtual {p1, v0}, Landroid/support/v7/preference/PreferenceViewHolder;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/synology/dsvideo/ui/widget/SubtitleOffsetPreference;->mOffsetText:Landroid/widget/TextView;

    const v0, 0x7f0a00bd

    .line 41
    invoke-virtual {p1, v0}, Landroid/support/v7/preference/PreferenceViewHolder;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/ui/widget/SubtitleOffsetPreference;->mIncreaseImage:Landroid/view/View;

    const v0, 0x7f0a0068

    .line 42
    invoke-virtual {p1, v0}, Landroid/support/v7/preference/PreferenceViewHolder;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/ui/widget/SubtitleOffsetPreference;->mDecreaseImage:Landroid/view/View;

    .line 43
    invoke-static {}, Lcom/synology/dsvideo/SubtitleOffsetManager;->getOffset()J

    move-result-wide v0

    long-to-float p1, v0

    const/high16 v0, 0x447a0000    # 1000.0f

    div-float/2addr p1, v0

    .line 45
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/widget/SubtitleOffsetPreference;->setOffset(F)V

    return-void
.end method

.method public onDecreasePressDown()V
    .locals 2

    .line 68
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/SubtitleOffsetPreference;->mDecreaseImage:Landroid/view/View;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 69
    invoke-virtual {v0, v1}, Landroid/view/View;->setPressed(Z)V

    :cond_0
    return-void
.end method

.method public onDecreasePressUp()V
    .locals 2

    .line 74
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/SubtitleOffsetPreference;->mDecreaseImage:Landroid/view/View;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 75
    invoke-virtual {v0, v1}, Landroid/view/View;->setPressed(Z)V

    :cond_0
    return-void
.end method

.method public onIncreasePressDown()V
    .locals 2

    .line 56
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/SubtitleOffsetPreference;->mIncreaseImage:Landroid/view/View;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 57
    invoke-virtual {v0, v1}, Landroid/view/View;->setPressed(Z)V

    :cond_0
    return-void
.end method

.method public onIncreasePressUp()V
    .locals 2

    .line 62
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/SubtitleOffsetPreference;->mIncreaseImage:Landroid/view/View;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 63
    invoke-virtual {v0, v1}, Landroid/view/View;->setPressed(Z)V

    :cond_0
    return-void
.end method

.method public setOffset(F)V
    .locals 3

    .line 49
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/SubtitleOffsetPreference;->mOffsetText:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 50
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    aput-object p1, v1, v2

    const-string p1, "%.2f"

    invoke-static {v0, p1, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 51
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/SubtitleOffsetPreference;->mOffsetText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method
