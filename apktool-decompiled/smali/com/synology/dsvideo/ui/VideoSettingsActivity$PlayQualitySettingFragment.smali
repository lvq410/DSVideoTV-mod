.class public Lcom/synology/dsvideo/ui/VideoSettingsActivity$PlayQualitySettingFragment;
.super Landroid/support/v17/leanback/app/GuidedStepSupportFragment;
.source "VideoSettingsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/VideoSettingsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PlayQualitySettingFragment"
.end annotation


# static fields
.field private static final HIGH:I = 0x0

.field private static final LOW:I = 0x2

.field private static final MEDIUM:I = 0x1


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 248
    invoke-direct {p0}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreateActions(Ljava/util/List;Landroid/os/Bundle;)V
    .locals 3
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

    .line 265
    new-instance p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$PlayQualitySettingFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V

    const-wide/16 v0, 0x0

    .line 266
    invoke-virtual {p2, v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object p2

    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    const v0, 0x7f1000a7

    .line 267
    invoke-virtual {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(I)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object p2

    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    const/4 v0, 0x1

    .line 268
    invoke-virtual {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->checkSetId(I)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object p2

    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 269
    invoke-virtual {p2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;

    move-result-object p2

    .line 265
    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 270
    new-instance p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$PlayQualitySettingFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-direct {p2, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V

    const-wide/16 v1, 0x1

    .line 271
    invoke-virtual {p2, v1, v2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object p2

    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    const v1, 0x7f1000f2

    .line 272
    invoke-virtual {p2, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(I)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object p2

    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 273
    invoke-virtual {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->checkSetId(I)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object p2

    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 274
    invoke-virtual {p2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;

    move-result-object p2

    .line 270
    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 275
    new-instance p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$PlayQualitySettingFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-direct {p2, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V

    const-wide/16 v1, 0x2

    .line 276
    invoke-virtual {p2, v1, v2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object p2

    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    const v1, 0x7f1000ef

    .line 277
    invoke-virtual {p2, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(I)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object p2

    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 278
    invoke-virtual {p2, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->checkSetId(I)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object p2

    check-cast p2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 279
    invoke-virtual {p2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;

    move-result-object p2

    .line 275
    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public onCreateGuidance(Landroid/os/Bundle;)Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;
    .locals 3

    const p1, 0x7f10012f

    .line 258
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$PlayQualitySettingFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 259
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$PlayQualitySettingFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const v1, 0x7f080092

    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentActivity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 260
    new-instance v1, Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;

    const-string v2, ""

    invoke-direct {v1, p1, v2, v2, v0}, Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V

    return-object v1
.end method

.method public onGuidedActionClicked(Landroid/support/v17/leanback/widget/GuidedAction;)V
    .locals 3

    .line 284
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$PlayQualitySettingFragment;->getFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    .line 285
    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/GuidedAction;->getId()J

    move-result-wide v1

    long-to-int p1, v1

    if-eqz p1, :cond_2

    const/4 v1, 0x1

    if-eq p1, v1, :cond_1

    const/4 v1, 0x2

    if-eq p1, v1, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "low"

    .line 293
    invoke-static {p1}, Lcom/synology/dsvideo/GeneralConfig;->setPlayQuality(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    const-string p1, "medium"

    .line 290
    invoke-static {p1}, Lcom/synology/dsvideo/GeneralConfig;->setPlayQuality(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    const-string p1, "high"

    .line 287
    invoke-static {p1}, Lcom/synology/dsvideo/GeneralConfig;->setPlayQuality(Ljava/lang/String;)V

    .line 296
    :goto_0
    invoke-virtual {v0}, Landroid/support/v4/app/FragmentManager;->popBackStack()V

    return-void
.end method

.method public onResume()V
    .locals 10

    .line 300
    invoke-super {p0}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;->onResume()V

    .line 302
    invoke-static {}, Lcom/synology/dsvideo/GeneralConfig;->getPlayQuality()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, -0x1

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v1, "high"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v5, 0x2

    goto :goto_0

    :sswitch_1
    const-string v1, "low"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v5, 0x1

    goto :goto_0

    :sswitch_2
    const-string v1, "medium"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v5, 0x0

    :goto_0
    packed-switch v5, :pswitch_data_0

    :pswitch_0
    const/4 v2, 0x0

    goto :goto_1

    :pswitch_1
    const/4 v2, 0x1

    .line 314
    :goto_1
    :pswitch_2
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$PlayQualitySettingFragment;->getActions()Ljava/util/List;

    move-result-object v0

    .line 315
    :goto_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v4, v1, :cond_4

    .line 316
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/support/v17/leanback/widget/GuidedAction;

    .line 317
    invoke-virtual {v1}, Landroid/support/v17/leanback/widget/GuidedAction;->getId()J

    move-result-wide v5

    int-to-long v7, v2

    cmp-long v9, v5, v7

    if-nez v9, :cond_3

    .line 318
    invoke-virtual {v1, v3}, Landroid/support/v17/leanback/widget/GuidedAction;->setChecked(Z)V

    .line 319
    invoke-virtual {p0, v4}, Lcom/synology/dsvideo/ui/VideoSettingsActivity$PlayQualitySettingFragment;->setSelectedActionPosition(I)V

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_4
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x4041708b -> :sswitch_2
        0x1a354 -> :sswitch_1
        0x30dda2 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_2
        :pswitch_0
    .end packed-switch
.end method
