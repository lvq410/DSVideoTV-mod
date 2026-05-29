.class public Lcom/synology/dsvideo/SubtitleStyleSetter;
.super Ljava/lang/Object;
.source "SubtitleStyleSetter.java"


# static fields
.field private static final SUB_STYLE_COLOR_BLACK:Ljava/lang/String; = "black"

.field private static final SUB_STYLE_COLOR_BLUE:Ljava/lang/String; = "blue"

.field private static final SUB_STYLE_COLOR_CYAN:Ljava/lang/String; = "cyan"

.field private static final SUB_STYLE_COLOR_GREEN:Ljava/lang/String; = "green"

.field private static final SUB_STYLE_COLOR_MAGENTA:Ljava/lang/String; = "magenta"

.field private static final SUB_STYLE_COLOR_RED:Ljava/lang/String; = "red"

.field private static final SUB_STYLE_COLOR_WHITE:Ljava/lang/String; = "white"

.field private static final SUB_STYLE_COLOR_YELLOW:Ljava/lang/String; = "yellow"

.field private static final SUB_STYLE_FONT_SIZE_L:Ljava/lang/String; = "l"

.field private static final SUB_STYLE_FONT_SIZE_M:Ljava/lang/String; = "m"

.field private static final SUB_STYLE_FONT_SIZE_S:Ljava/lang/String; = "s"

.field private static final SUB_STYLE_FONT_SIZE_XL:Ljava/lang/String; = "xl"

.field private static final SUB_STYLE_FONT_SIZE_XS:Ljava/lang/String; = "xs"

.field private static final SUB_STYLE_SHADOW_DEPRESS:Ljava/lang/String; = "depress"

.field private static final SUB_STYLE_SHADOW_DROP_SHADOW:Ljava/lang/String; = "dropshadow"

.field private static final SUB_STYLE_SHADOW_NONE:Ljava/lang/String; = "none"

.field private static final SUB_STYLE_SHADOW_RAISED:Ljava/lang/String; = "raised"

.field private static final SUB_STYLE_SHADOW_UNIFORM:Ljava/lang/String; = "uniform"


# instance fields
.field private mPref:Landroid/content/SharedPreferences;

.field private mRes:Landroid/content/res/Resources;

.field private mTextView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/widget/TextView;)V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput-object p1, p0, Lcom/synology/dsvideo/SubtitleStyleSetter;->mTextView:Landroid/widget/TextView;

    .line 45
    invoke-static {}, Lcom/synology/dsvideo/App;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/SubtitleStyleSetter;->mPref:Landroid/content/SharedPreferences;

    .line 46
    invoke-static {}, Lcom/synology/dsvideo/App;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/SubtitleStyleSetter;->mRes:Landroid/content/res/Resources;

    return-void
.end method

.method private getAlpha(Ljava/lang/String;)I
    .locals 1

    .line 146
    invoke-static {p1}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p1, v0

    const/high16 v0, 0x437f0000    # 255.0f

    mul-float p1, p1, v0

    float-to-int p1, p1

    return p1
.end method

.method private getColorRes(Ljava/lang/String;)I
    .locals 2

    .line 113
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v0, "magenta"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x7

    goto :goto_0

    :sswitch_1
    const-string v0, "white"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x6

    goto :goto_0

    :sswitch_2
    const-string v0, "green"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x5

    goto :goto_0

    :sswitch_3
    const-string v0, "black"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v1, 0x4

    goto :goto_0

    :sswitch_4
    const-string v0, "cyan"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_0

    :cond_4
    const/4 v1, 0x3

    goto :goto_0

    :sswitch_5
    const-string v0, "blue"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_0

    :cond_5
    const/4 v1, 0x2

    goto :goto_0

    :sswitch_6
    const-string v0, "red"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    goto :goto_0

    :cond_6
    const/4 v1, 0x1

    goto :goto_0

    :sswitch_7
    const-string v0, "yellow"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    goto :goto_0

    :cond_7
    const/4 v1, 0x0

    :goto_0
    const p1, 0x7f0600ab

    packed-switch v1, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    const p1, 0x7f0600af

    goto :goto_1

    :pswitch_1
    const p1, 0x7f0600b1

    goto :goto_1

    :pswitch_2
    const p1, 0x7f0600ae

    goto :goto_1

    :pswitch_3
    const p1, 0x7f0600ad

    goto :goto_1

    :pswitch_4
    const p1, 0x7f0600ac

    goto :goto_1

    :pswitch_5
    const p1, 0x7f0600b0

    goto :goto_1

    :pswitch_6
    const p1, 0x7f0600b2

    :goto_1
    :pswitch_7
    return p1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x2bc39b8c -> :sswitch_7
        0x1b891 -> :sswitch_6
        0x2e305a -> :sswitch_5
        0x2ed323 -> :sswitch_4
        0x5978fff -> :sswitch_3
        0x5e0cf03 -> :sswitch_2
        0x6bdcc29 -> :sswitch_1
        0x316858a9 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_7
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private setBackgroundColor()V
    .locals 4

    .line 100
    iget-object v0, p0, Lcom/synology/dsvideo/SubtitleStyleSetter;->mPref:Landroid/content/SharedPreferences;

    const-string v1, "pref_subtitle_background_color_key"

    const-string v2, "black"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 101
    invoke-static {}, Lcom/synology/dsvideo/App;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {p0, v0}, Lcom/synology/dsvideo/SubtitleStyleSetter;->getColorRes(Ljava/lang/String;)I

    move-result v0

    invoke-static {v1, v0}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    .line 103
    iget-object v1, p0, Lcom/synology/dsvideo/SubtitleStyleSetter;->mPref:Landroid/content/SharedPreferences;

    const-string v2, "pref_subtitle_background_transparency_key"

    const-string v3, "0"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 104
    invoke-direct {p0, v1}, Lcom/synology/dsvideo/SubtitleStyleSetter;->getAlpha(Ljava/lang/String;)I

    move-result v1

    .line 105
    invoke-static {v0}, Landroid/graphics/Color;->red(I)I

    move-result v2

    invoke-static {v0}, Landroid/graphics/Color;->green(I)I

    move-result v3

    invoke-static {v0}, Landroid/graphics/Color;->blue(I)I

    move-result v0

    invoke-static {v1, v2, v3, v0}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    .line 106
    iget-object v1, p0, Lcom/synology/dsvideo/SubtitleStyleSetter;->mTextView:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/GradientDrawable;

    .line 107
    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 108
    iget-object v0, p0, Lcom/synology/dsvideo/SubtitleStyleSetter;->mTextView:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private setFont()V
    .locals 3

    .line 58
    iget-object v0, p0, Lcom/synology/dsvideo/SubtitleStyleSetter;->mPref:Landroid/content/SharedPreferences;

    const-string v1, "pref_subtitle_fonts_key"

    const-string v2, "sans-serif"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 59
    iget-object v1, p0, Lcom/synology/dsvideo/SubtitleStyleSetter;->mTextView:Landroid/widget/TextView;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    return-void
.end method

.method private setFontSize()V
    .locals 5

    .line 63
    iget-object v0, p0, Lcom/synology/dsvideo/SubtitleStyleSetter;->mPref:Landroid/content/SharedPreferences;

    const-string v1, "pref_subtitle_font_size_key"

    const-string v2, "m"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 65
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v3, 0x0

    const/4 v4, -0x1

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v1, "xs"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v4, 0x4

    goto :goto_0

    :sswitch_1
    const-string v1, "xl"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v4, 0x3

    goto :goto_0

    :sswitch_2
    const-string v1, "s"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v4, 0x2

    goto :goto_0

    :sswitch_3
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v4, 0x1

    goto :goto_0

    :sswitch_4
    const-string v1, "l"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_0

    :cond_4
    const/4 v4, 0x0

    :goto_0
    const v0, 0x7f07019e

    packed-switch v4, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    const v0, 0x7f0701a1

    goto :goto_1

    :pswitch_1
    const v0, 0x7f0701a0

    goto :goto_1

    :pswitch_2
    const v0, 0x7f07019f

    goto :goto_1

    :pswitch_3
    const v0, 0x7f07019d

    .line 85
    :goto_1
    :pswitch_4
    iget-object v1, p0, Lcom/synology/dsvideo/SubtitleStyleSetter;->mRes:Landroid/content/res/Resources;

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    int-to-float v0, v0

    .line 86
    iget-object v1, p0, Lcom/synology/dsvideo/SubtitleStyleSetter;->mTextView:Landroid/widget/TextView;

    invoke-virtual {v1, v3, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    return-void

    :sswitch_data_0
    .sparse-switch
        0x6c -> :sswitch_4
        0x6d -> :sswitch_3
        0x73 -> :sswitch_2
        0xef4 -> :sswitch_1
        0xefb -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_4
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private setShadow()V
    .locals 5

    .line 151
    iget-object v0, p0, Lcom/synology/dsvideo/SubtitleStyleSetter;->mPref:Landroid/content/SharedPreferences;

    const-string v1, "pref_subtitle_border_style_key"

    const-string v2, "none"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 154
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v3, -0x1

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v1, "dropshadow"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v3, 0x4

    goto :goto_0

    :sswitch_1
    const-string v1, "depress"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v3, 0x3

    goto :goto_0

    :sswitch_2
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v3, 0x2

    goto :goto_0

    :sswitch_3
    const-string v1, "uniform"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v3, 0x1

    goto :goto_0

    :sswitch_4
    const-string v1, "raised"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_0

    :cond_4
    const/4 v3, 0x0

    :goto_0
    const/high16 v0, -0x40000000    # -2.0f

    const/high16 v1, 0x40000000    # 2.0f

    const/high16 v2, 0x40400000    # 3.0f

    const/4 v4, 0x0

    packed-switch v3, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    const/4 v0, 0x0

    :pswitch_1
    const/high16 v4, 0x40000000    # 2.0f

    goto :goto_2

    :pswitch_2
    const/high16 v0, 0x40000000    # 2.0f

    const/high16 v4, -0x40000000    # -2.0f

    goto :goto_2

    :goto_1
    :pswitch_3
    const/4 v0, 0x0

    const/4 v2, 0x0

    goto :goto_2

    :pswitch_4
    const/4 v0, 0x0

    .line 185
    :goto_2
    iget-object v1, p0, Lcom/synology/dsvideo/SubtitleStyleSetter;->mTextView:Landroid/widget/TextView;

    const/high16 v3, -0x1000000

    invoke-virtual {v1, v2, v0, v4, v3}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    return-void

    :sswitch_data_0
    .sparse-switch
        -0x37ef2a08 -> :sswitch_4
        -0x111a264c -> :sswitch_3
        0x33af38 -> :sswitch_2
        0x5ca84062 -> :sswitch_1
        0x6caa78cf -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_0
    .end packed-switch
.end method

.method private setTextColor()V
    .locals 4

    .line 90
    iget-object v0, p0, Lcom/synology/dsvideo/SubtitleStyleSetter;->mPref:Landroid/content/SharedPreferences;

    const-string v1, "pref_subtitle_font_color_key"

    const-string v2, "white"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 91
    invoke-static {}, Lcom/synology/dsvideo/App;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {p0, v0}, Lcom/synology/dsvideo/SubtitleStyleSetter;->getColorRes(Ljava/lang/String;)I

    move-result v0

    invoke-static {v1, v0}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    .line 93
    iget-object v1, p0, Lcom/synology/dsvideo/SubtitleStyleSetter;->mPref:Landroid/content/SharedPreferences;

    const-string v2, "pref_subtitle_transparency_key"

    const-string v3, "100"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 94
    invoke-direct {p0, v1}, Lcom/synology/dsvideo/SubtitleStyleSetter;->getAlpha(Ljava/lang/String;)I

    move-result v1

    .line 95
    invoke-static {v0}, Landroid/graphics/Color;->red(I)I

    move-result v2

    invoke-static {v0}, Landroid/graphics/Color;->green(I)I

    move-result v3

    invoke-static {v0}, Landroid/graphics/Color;->blue(I)I

    move-result v0

    invoke-static {v1, v2, v3, v0}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    .line 96
    iget-object v1, p0, Lcom/synology/dsvideo/SubtitleStyleSetter;->mTextView:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method


# virtual methods
.method public updateStyle()V
    .locals 0

    .line 50
    invoke-direct {p0}, Lcom/synology/dsvideo/SubtitleStyleSetter;->setFont()V

    .line 51
    invoke-direct {p0}, Lcom/synology/dsvideo/SubtitleStyleSetter;->setFontSize()V

    .line 52
    invoke-direct {p0}, Lcom/synology/dsvideo/SubtitleStyleSetter;->setTextColor()V

    .line 53
    invoke-direct {p0}, Lcom/synology/dsvideo/SubtitleStyleSetter;->setBackgroundColor()V

    .line 54
    invoke-direct {p0}, Lcom/synology/dsvideo/SubtitleStyleSetter;->setShadow()V

    return-void
.end method
