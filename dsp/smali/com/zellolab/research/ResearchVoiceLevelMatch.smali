.class final Lcom/zellolab/research/ResearchVoiceLevelMatch;
.super Ljava/lang/Object;
.source "ResearchVoiceLevelMatch.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static apply([S[SI)D
    .locals 12

    .line 6
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    if-eqz p0, :cond_6

    if-eqz p1, :cond_6

    const/4 v2, 0x1

    if-lt p2, v2, :cond_6

    array-length v2, p0

    if-gt p2, v2, :cond_6

    array-length v2, p1

    if-le p2, v2, :cond_0

    goto/16 :goto_4

    .line 7
    :cond_0
    nop

    .line 8
    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    move-wide v5, v2

    move v7, v4

    :goto_0
    if-ge v7, p2, :cond_1

    aget-short v8, p0, v7

    int-to-double v8, v8

    aget-short v10, p0, v7

    int-to-double v10, v10

    mul-double/2addr v8, v10

    add-double/2addr v2, v8

    aget-short v8, p1, v7

    int-to-double v8, v8

    aget-short v10, p1, v7

    int-to-double v10, v10

    mul-double/2addr v8, v10

    add-double/2addr v5, v8

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 9
    :cond_1
    array-length p0, p1

    move v7, v4

    move v8, v7

    :goto_1
    if-ge v7, p0, :cond_2

    aget-short v9, p1, v7

    invoke-static {v9}, Ljava/lang/Math;->abs(I)I

    move-result v9

    invoke-static {v8, v9}, Ljava/lang/Math;->max(II)I

    move-result v8

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 10
    :cond_2
    int-to-double v9, p2

    cmpg-double p0, v2, v9

    if-ltz p0, :cond_5

    cmpg-double p0, v5, v9

    if-ltz p0, :cond_5

    if-nez v8, :cond_3

    goto :goto_3

    .line 11
    :cond_3
    div-double/2addr v2, v5

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    const-wide v2, 0x40de660000000000L    # 31128.0

    int-to-double v5, v8

    div-double/2addr v2, v5

    const-wide/high16 v5, 0x4000000000000000L    # 2.0

    invoke-static {v5, v6, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    .line 12
    nop

    :goto_2
    array-length p0, p1

    if-ge v4, p0, :cond_4

    aget-short p0, p1, v4

    int-to-double v2, p0

    mul-double/2addr v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    const-wide/16 v5, 0x7fff

    invoke-static {v5, v6, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    const-wide/16 v5, -0x8000

    invoke-static {v5, v6, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    long-to-int p0, v2

    int-to-short p0, p0

    aput-short p0, p1, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 13
    :cond_4
    return-wide v0

    .line 10
    :cond_5
    :goto_3
    return-wide v0

    .line 6
    :cond_6
    :goto_4
    return-wide v0
.end method
