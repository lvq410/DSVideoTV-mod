.class Lcom/synology/sylib/history/ui/ProfileActivity$3$1;
.super Ljava/lang/Object;
.source "ProfileActivity.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/sylib/history/ui/ProfileActivity$3;->onComplete()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/synology/sylib/history/ui/ProfileModel;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lcom/synology/sylib/history/ui/ProfileActivity$3;


# direct methods
.method constructor <init>(Lcom/synology/sylib/history/ui/ProfileActivity$3;)V
    .locals 0

    .line 217
    iput-object p1, p0, Lcom/synology/sylib/history/ui/ProfileActivity$3$1;->this$1:Lcom/synology/sylib/history/ui/ProfileActivity$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/synology/sylib/history/ui/ProfileModel;Lcom/synology/sylib/history/ui/ProfileModel;)I
    .locals 0

    .line 220
    invoke-virtual {p1}, Lcom/synology/sylib/history/ui/ProfileModel;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Lcom/synology/sylib/history/ui/ProfileModel;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 217
    check-cast p1, Lcom/synology/sylib/history/ui/ProfileModel;

    check-cast p2, Lcom/synology/sylib/history/ui/ProfileModel;

    invoke-virtual {p0, p1, p2}, Lcom/synology/sylib/history/ui/ProfileActivity$3$1;->compare(Lcom/synology/sylib/history/ui/ProfileModel;Lcom/synology/sylib/history/ui/ProfileModel;)I

    move-result p1

    return p1
.end method
