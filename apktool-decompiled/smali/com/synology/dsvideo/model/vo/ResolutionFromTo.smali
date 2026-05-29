.class public Lcom/synology/dsvideo/model/vo/ResolutionFromTo;
.super Ljava/lang/Object;
.source "ResolutionFromTo.java"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field x_from:I

.field x_to:I

.field y_from:I

.field y_to:I


# direct methods
.method public constructor <init>(IIII)V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput p1, p0, Lcom/synology/dsvideo/model/vo/ResolutionFromTo;->x_from:I

    .line 14
    iput p2, p0, Lcom/synology/dsvideo/model/vo/ResolutionFromTo;->x_to:I

    .line 15
    iput p3, p0, Lcom/synology/dsvideo/model/vo/ResolutionFromTo;->y_from:I

    .line 16
    iput p4, p0, Lcom/synology/dsvideo/model/vo/ResolutionFromTo;->y_to:I

    return-void
.end method
