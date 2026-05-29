.class public Lcom/synology/sylib/history/ui/ProfileItem;
.super Ljava/lang/Object;
.source "ProfileItem.java"


# instance fields
.field private name:Ljava/lang/String;

.field private value:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lcom/synology/sylib/history/ui/ProfileItem;->name:Ljava/lang/String;

    .line 17
    iput-object p2, p0, Lcom/synology/sylib/history/ui/ProfileItem;->value:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 1

    .line 7
    iget-object v0, p0, Lcom/synology/sylib/history/ui/ProfileItem;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getValue()Ljava/lang/String;
    .locals 1

    .line 12
    iget-object v0, p0, Lcom/synology/sylib/history/ui/ProfileItem;->value:Ljava/lang/String;

    return-object v0
.end method
