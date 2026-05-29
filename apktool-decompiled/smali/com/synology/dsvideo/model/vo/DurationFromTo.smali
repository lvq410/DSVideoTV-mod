.class public Lcom/synology/dsvideo/model/vo/DurationFromTo;
.super Ljava/lang/Object;
.source "DurationFromTo.java"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field from:I

.field to:I


# direct methods
.method public constructor <init>(II)V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput p1, p0, Lcom/synology/dsvideo/model/vo/DurationFromTo;->from:I

    .line 12
    iput p2, p0, Lcom/synology/dsvideo/model/vo/DurationFromTo;->to:I

    return-void
.end method
