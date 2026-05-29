.class public Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubItem;
.super Ljava/lang/Object;
.source "SubtitlePreferenceFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SubItem"
.end annotation


# static fields
.field static final STATE_DOWNLOADED:I = 0x2

.field static final STATE_DOWNLOADING:I = 0x1

.field static final STATE_NEED_DOWNLOAD:I = 0x0

.field static final TYPE_NO_SEARCH_RESULT:I = 0x4

.field static final TYPE_NO_SUB:I = 0x0

.field static final TYPE_SEARCH:I = 0x2

.field static final TYPE_SEARCH_SUB:I = 0x3

.field static final TYPE_SUB:I = 0x1


# instance fields
.field downloadState:I

.field title:Ljava/lang/String;

.field type:I

.field value:Ljava/lang/String;


# direct methods
.method constructor <init>(ILjava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 53
    iput v0, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubItem;->downloadState:I

    .line 56
    iput p1, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubItem;->type:I

    .line 57
    iput-object p2, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubItem;->title:Ljava/lang/String;

    .line 58
    iput-object p3, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubItem;->value:Ljava/lang/String;

    return-void
.end method
