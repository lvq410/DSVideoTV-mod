.class public Lcom/synology/dsvideo/model/FilterData$Condition;
.super Ljava/lang/Object;
.source "FilterData.java"

# interfaces
.implements Ljava/lang/Comparable;
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/model/FilterData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Condition"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcom/synology/dsvideo/model/FilterData$Condition;",
        ">;",
        "Ljava/io/Serializable;"
    }
.end annotation


# instance fields
.field title:Ljava/lang/String;

.field value:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    iput-object p1, p0, Lcom/synology/dsvideo/model/FilterData$Condition;->title:Ljava/lang/String;

    .line 55
    iput-object p2, p0, Lcom/synology/dsvideo/model/FilterData$Condition;->value:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public compareTo(Lcom/synology/dsvideo/model/FilterData$Condition;)I
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/synology/dsvideo/model/FilterData$Condition;->title:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/FilterData$Condition;->getTitle()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 49
    check-cast p1, Lcom/synology/dsvideo/model/FilterData$Condition;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/model/FilterData$Condition;->compareTo(Lcom/synology/dsvideo/model/FilterData$Condition;)I

    move-result p1

    return p1
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 59
    iget-object v0, p0, Lcom/synology/dsvideo/model/FilterData$Condition;->title:Ljava/lang/String;

    return-object v0
.end method

.method public getValue()Ljava/lang/Object;
    .locals 1

    .line 63
    iget-object v0, p0, Lcom/synology/dsvideo/model/FilterData$Condition;->value:Ljava/lang/Object;

    return-object v0
.end method

.method public isSameCondition(Lcom/synology/dsvideo/model/FilterData$Condition;)Z
    .locals 0

    .line 72
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/FilterData$Condition;->getTitle()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/model/FilterData$Condition;->isSameCondition(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public isSameCondition(Ljava/lang/String;)Z
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/synology/dsvideo/model/FilterData$Condition;->title:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method
