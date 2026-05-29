.class public Lcom/synology/dsvideo/CircleAngleAnimation;
.super Landroid/view/animation/Animation;
.source "CircleAngleAnimation.java"


# instance fields
.field private circle:Lcom/synology/dsvideo/ui/widget/Circle;

.field private newAngle:F

.field private oldAngle:F


# direct methods
.method public constructor <init>(Lcom/synology/dsvideo/ui/widget/Circle;I)V
    .locals 1

    .line 15
    invoke-direct {p0}, Landroid/view/animation/Animation;-><init>()V

    const/4 v0, 0x0

    .line 16
    iput v0, p0, Lcom/synology/dsvideo/CircleAngleAnimation;->oldAngle:F

    int-to-float p2, p2

    .line 17
    iput p2, p0, Lcom/synology/dsvideo/CircleAngleAnimation;->newAngle:F

    .line 18
    iput-object p1, p0, Lcom/synology/dsvideo/CircleAngleAnimation;->circle:Lcom/synology/dsvideo/ui/widget/Circle;

    return-void
.end method


# virtual methods
.method protected applyTransformation(FLandroid/view/animation/Transformation;)V
    .locals 1

    .line 23
    iget p2, p0, Lcom/synology/dsvideo/CircleAngleAnimation;->oldAngle:F

    iget v0, p0, Lcom/synology/dsvideo/CircleAngleAnimation;->newAngle:F

    sub-float/2addr v0, p2

    mul-float v0, v0, p1

    add-float/2addr p2, v0

    .line 25
    iget-object p1, p0, Lcom/synology/dsvideo/CircleAngleAnimation;->circle:Lcom/synology/dsvideo/ui/widget/Circle;

    invoke-virtual {p1, p2}, Lcom/synology/dsvideo/ui/widget/Circle;->setAngle(F)V

    .line 26
    iget-object p1, p0, Lcom/synology/dsvideo/CircleAngleAnimation;->circle:Lcom/synology/dsvideo/ui/widget/Circle;

    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/Circle;->requestLayout()V

    return-void
.end method
