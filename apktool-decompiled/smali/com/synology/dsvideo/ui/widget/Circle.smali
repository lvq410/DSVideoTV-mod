.class public Lcom/synology/dsvideo/ui/widget/Circle;
.super Landroid/view/View;
.source "Circle.java"


# static fields
.field private static final START_ANGLE_POINT:I = 0x10e


# instance fields
.field private angle:F

.field private final circleCenter:I

.field private final circleRadius:I

.field private final paint:Landroid/graphics/Paint;

.field private final rect:Landroid/graphics/RectF;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 24
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 26
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f070062

    .line 27
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    const v0, 0x7f070063

    .line 28
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    .line 29
    div-int/lit8 v0, p1, 0x2

    iput v0, p0, Lcom/synology/dsvideo/ui/widget/Circle;->circleCenter:I

    sub-int v0, p1, p2

    .line 30
    div-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/synology/dsvideo/ui/widget/Circle;->circleRadius:I

    .line 32
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/widget/Circle;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    .line 33
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 34
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    int-to-float v1, p2

    .line 35
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 37
    div-int/lit8 p2, p2, 0x2

    int-to-float p2, p2

    .line 38
    new-instance v0, Landroid/graphics/RectF;

    int-to-float p1, p1

    sub-float/2addr p1, p2

    invoke-direct {v0, p2, p2, p1, p1}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/widget/Circle;->rect:Landroid/graphics/RectF;

    const/4 p1, 0x0

    .line 41
    iput p1, p0, Lcom/synology/dsvideo/ui/widget/Circle;->angle:F

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 46
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 48
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/Circle;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 49
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/Circle;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x66000000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 50
    iget v0, p0, Lcom/synology/dsvideo/ui/widget/Circle;->circleCenter:I

    int-to-float v1, v0

    int-to-float v0, v0

    iget v2, p0, Lcom/synology/dsvideo/ui/widget/Circle;->circleRadius:I

    int-to-float v2, v2

    iget-object v3, p0, Lcom/synology/dsvideo/ui/widget/Circle;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 52
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/Circle;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 53
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/Circle;->paint:Landroid/graphics/Paint;

    const v1, 0x33ffffff

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 54
    iget v0, p0, Lcom/synology/dsvideo/ui/widget/Circle;->circleCenter:I

    int-to-float v1, v0

    int-to-float v0, v0

    iget v2, p0, Lcom/synology/dsvideo/ui/widget/Circle;->circleRadius:I

    int-to-float v2, v2

    iget-object v3, p0, Lcom/synology/dsvideo/ui/widget/Circle;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 56
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/Circle;->paint:Landroid/graphics/Paint;

    const v1, -0x34bfbf

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 57
    iget-object v3, p0, Lcom/synology/dsvideo/ui/widget/Circle;->rect:Landroid/graphics/RectF;

    const/high16 v4, 0x43870000    # 270.0f

    iget v5, p0, Lcom/synology/dsvideo/ui/widget/Circle;->angle:F

    const/4 v6, 0x0

    iget-object v7, p0, Lcom/synology/dsvideo/ui/widget/Circle;->paint:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    return-void
.end method

.method public setAngle(F)V
    .locals 0

    .line 61
    iput p1, p0, Lcom/synology/dsvideo/ui/widget/Circle;->angle:F

    return-void
.end method
