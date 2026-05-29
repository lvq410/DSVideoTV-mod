.class public Lcom/synology/dsvideo/model/vo/RatingFromTo;
.super Ljava/lang/Object;
.source "RatingFromTo.java"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field from:I

.field to:I


# direct methods
.method public constructor <init>(II)V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    iput p1, p0, Lcom/synology/dsvideo/model/vo/RatingFromTo;->from:I

    .line 11
    iput p2, p0, Lcom/synology/dsvideo/model/vo/RatingFromTo;->to:I

    return-void
.end method
