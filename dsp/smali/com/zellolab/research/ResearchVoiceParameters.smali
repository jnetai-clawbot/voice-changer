.class public final Lcom/zellolab/research/ResearchVoiceParameters;
.super Ljava/lang/Object;
.source "ResearchVoiceParameters.java"


# static fields
.field public static final AIR:I = 0x3

.field public static final ATTACK:I = 0x6

.field public static final BAND:I = 0x13

.field public static final BITS:I = 0x11

.field public static final COUNT:I = 0x14

.field public static final DEESS:I = 0x9

.field public static final DENSITY:I = 0x10

.field public static final DEPTH:I = 0xd

.field public static final DRIVE:I = 0xa

.field private static final FACTORY:[Lcom/zellolab/research/ResearchVoiceParameters;

.field public static final GRAIN:I = 0xe

.field static final KEYS:[Ljava/lang/String;

.field static final LABELS:[Ljava/lang/String;

.field public static final MAKEUP:I = 0x8

.field static final MAX:[I

.field static final MIN:[I

.field public static final MIX:I = 0xb

.field public static final PITCH:I = 0x0

.field public static final PRESENCE:I = 0x2

.field public static final RATIO:I = 0x5

.field public static final RELEASE:I = 0x7

.field public static final REPEATS:I = 0xf

.field public static final SPEAKER:I = 0x12

.field public static final SPEED:I = 0xc

.field static final STEP:[I

.field public static final THRESHOLD:I = 0x4

.field public static final WARMTH:I = 0x1


# instance fields
.field final neutral:Z

.field final pitchRatio:I

.field private final values:[I


# direct methods
.method static constructor <clinit>()V
    .locals 21

    .line 10
    const-string v19, "speaker_hz"

    const-string v20, "band_hz"

    const-string v1, "pitch_cents"

    const-string v2, "warmth_db"

    const-string v3, "presence_db"

    const-string v4, "air_db"

    const-string v5, "threshold_db"

    const-string v6, "ratio_x10"

    const-string v7, "attack_ms"

    const-string v8, "release_ms"

    const-string v9, "makeup_db"

    const-string v10, "deess"

    const-string v11, "drive"

    const-string v12, "character_mix"

    const-string v13, "chorus_rate"

    const-string v14, "chorus_depth"

    const-string v15, "grain_ms"

    const-string v16, "repeats"

    const-string v17, "density"

    const-string v18, "bit_depth"

    filled-new-array/range {v1 .. v20}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/zellolab/research/ResearchVoiceParameters;->KEYS:[Ljava/lang/String;

    .line 13
    const-string v19, "Speaker resonance"

    const-string v20, "Upper band edge"

    const-string v1, "Pitch offset"

    const-string v2, "Warmth"

    const-string v3, "Presence"

    const-string v4, "Air"

    const-string v5, "Compressor threshold"

    const-string v6, "Ratio"

    const-string v7, "Attack"

    const-string v8, "Release"

    const-string v9, "Makeup gain"

    const-string v10, "De-essing"

    const-string v11, "Drive"

    const-string v12, "Character mix"

    const-string v13, "Chorus rate"

    const-string v14, "Chorus depth"

    const-string v15, "Grain length"

    const-string v16, "Grain repeats"

    const-string v17, "Stutter density"

    const-string v18, "Bit depth"

    filled-new-array/range {v1 .. v20}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/zellolab/research/ResearchVoiceParameters;->LABELS:[Ljava/lang/String;

    .line 16
    const/16 v0, 0x14

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lcom/zellolab/research/ResearchVoiceParameters;->MIN:[I

    .line 17
    new-array v1, v0, [I

    fill-array-data v1, :array_1

    sput-object v1, Lcom/zellolab/research/ResearchVoiceParameters;->MAX:[I

    .line 18
    new-array v1, v0, [I

    fill-array-data v1, :array_2

    sput-object v1, Lcom/zellolab/research/ResearchVoiceParameters;->STEP:[I

    .line 19
    const/16 v1, 0x2a

    new-array v1, v1, [Lcom/zellolab/research/ResearchVoiceParameters;

    sput-object v1, Lcom/zellolab/research/ResearchVoiceParameters;->FACTORY:[Lcom/zellolab/research/ResearchVoiceParameters;

    .line 21
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    sget-object v3, Lcom/zellolab/research/ResearchVoiceParameters;->FACTORY:[Lcom/zellolab/research/ResearchVoiceParameters;

    array-length v3, v3

    if-ge v2, v3, :cond_5

    .line 22
    new-array v3, v0, [I

    aput v1, v3, v1

    const/4 v4, 0x1

    aput v1, v3, v4

    const/4 v5, 0x2

    aput v1, v3, v5

    const/4 v6, 0x3

    aput v1, v3, v6

    const/4 v7, 0x4

    aput v1, v3, v7

    const/4 v8, 0x5

    const/16 v9, 0xa

    aput v9, v3, v8

    const/4 v10, 0x6

    aput v9, v3, v10

    const/4 v11, 0x7

    const/16 v12, 0x78

    aput v12, v3, v11

    const/16 v11, 0x8

    aput v1, v3, v11

    const/16 v13, 0x9

    aput v1, v3, v13

    aput v1, v3, v9

    const/16 v14, 0x41

    const/16 v15, 0xb

    aput v14, v3, v15

    const/16 v14, 0xc

    const/16 v16, 0x50

    aput v16, v3, v14

    const/16 v16, 0xd

    aput v8, v3, v16

    const/16 v16, 0xe

    const/16 v17, 0x2d

    aput v17, v3, v16

    const/16 v16, 0xf

    aput v6, v3, v16

    const/16 v16, 0x10

    const/16 v17, 0x32

    aput v17, v3, v16

    const/16 v16, 0x11

    aput v14, v3, v16

    const/16 v16, 0x514

    const/16 v17, 0x12

    aput v16, v3, v17

    const/16 v16, 0xc80

    const/16 v18, 0x13

    aput v16, v3, v18

    .line 23
    move/from16 v16, v0

    const/16 v0, 0x17

    if-ne v2, v0, :cond_0

    aput v4, v3, v5

    aput v4, v3, v6

    const/16 v0, -0x12

    aput v0, v3, v7

    const/16 v0, 0x1e

    aput v0, v3, v8

    aput v8, v3, v10

    aput v5, v3, v11

    const/16 v0, 0x28

    aput v0, v3, v13

    .line 24
    :cond_0
    const/16 v0, 0x18

    if-ne v2, v0, :cond_1

    aput v6, v3, v4

    aput v4, v3, v5

    const/16 v0, -0x14

    aput v0, v3, v7

    const/16 v0, 0x19

    aput v0, v3, v8

    aput v11, v3, v10

    const/4 v0, 0x7

    const/16 v4, 0xa0

    aput v4, v3, v0

    aput v5, v3, v11

    aput v16, v3, v13

    const/16 v0, 0xf

    aput v0, v3, v9

    .line 25
    :cond_1
    const/16 v0, 0x1f

    if-ne v2, v0, :cond_2

    const/16 v0, 0x41

    aput v0, v3, v15

    aput v12, v3, v14

    const/16 v0, 0xd

    aput v10, v3, v0

    .line 26
    :cond_2
    const/16 v0, 0x22

    const/16 v4, 0x64

    if-ne v2, v0, :cond_3

    aput v14, v3, v9

    aput v4, v3, v15

    const/16 v0, 0x578

    aput v0, v3, v17

    const/16 v0, 0xd48

    aput v0, v3, v18

    .line 27
    :cond_3
    const/16 v0, 0x23

    if-ne v2, v0, :cond_4

    const/16 v0, 0x37

    aput v0, v3, v9

    aput v4, v3, v15

    const/16 v0, 0x44c

    aput v0, v3, v17

    const/16 v0, 0xa28

    aput v0, v3, v18

    .line 28
    :cond_4
    sget-object v0, Lcom/zellolab/research/ResearchVoiceParameters;->FACTORY:[Lcom/zellolab/research/ResearchVoiceParameters;

    new-instance v4, Lcom/zellolab/research/ResearchVoiceParameters;

    invoke-direct {v4, v3}, Lcom/zellolab/research/ResearchVoiceParameters;-><init>([I)V

    aput-object v4, v0, v2

    .line 21
    add-int/lit8 v2, v2, 0x1

    move/from16 v0, v16

    goto/16 :goto_0

    .line 30
    :cond_5
    return-void

    :array_0
    .array-data 4
        -0x258
        -0x9
        -0x9
        -0x9
        -0x24
        0xa
        0x1
        0x28
        0x0
        0x0
        0x0
        0x0
        0xa
        0x1
        0x14
        0x1
        0x0
        0x6
        0x258
        0x578
    .end array-data

    :array_1
    .array-data 4
        0x258
        0x9
        0x9
        0x9
        0x0
        0x50
        0x50
        0x1f4
        0x9
        0x64
        0x64
        0x64
        0x1f4
        0xc
        0x78
        0x6
        0x64
        0x10
        0x898
        0xfa0
    .end array-data

    :array_2
    .array-data 4
        0x19
        0x1
        0x1
        0x1
        0x1
        0x5
        0x1
        0xa
        0x1
        0x5
        0x5
        0x5
        0xa
        0x1
        0x5
        0x1
        0x5
        0x1
        0x32
        0x64
    .end array-data
.end method

.method public constructor <init>([I)V
    .locals 6

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    if-eqz p1, :cond_2

    array-length v0, p1

    const/16 v1, 0x14

    if-ne v0, v1, :cond_2

    .line 36
    invoke-virtual {p1}, [I->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    iput-object p1, p0, Lcom/zellolab/research/ResearchVoiceParameters;->values:[I

    .line 37
    const/4 p1, 0x0

    move v0, p1

    :goto_0
    if-ge v0, v1, :cond_0

    iget-object v2, p0, Lcom/zellolab/research/ResearchVoiceParameters;->values:[I

    sget-object v3, Lcom/zellolab/research/ResearchVoiceParameters;->MIN:[I

    aget v3, v3, v0

    sget-object v4, Lcom/zellolab/research/ResearchVoiceParameters;->MAX:[I

    aget v4, v4, v0

    iget-object v5, p0, Lcom/zellolab/research/ResearchVoiceParameters;->values:[I

    aget v5, v5, v0

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    aput v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 38
    :cond_0
    iget-object v0, p0, Lcom/zellolab/research/ResearchVoiceParameters;->values:[I

    aget v0, v0, p1

    int-to-double v0, v0

    const-wide v2, 0x4092c00000000000L    # 1200.0

    div-double/2addr v0, v2

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    const-wide/high16 v2, 0x40f0000000000000L    # 65536.0

    mul-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v0, v0

    iput v0, p0, Lcom/zellolab/research/ResearchVoiceParameters;->pitchRatio:I

    .line 39
    iget-object v0, p0, Lcom/zellolab/research/ResearchVoiceParameters;->values:[I

    aget v0, v0, p1

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/zellolab/research/ResearchVoiceParameters;->values:[I

    const/4 v1, 0x1

    aget v0, v0, v1

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/zellolab/research/ResearchVoiceParameters;->values:[I

    const/4 v2, 0x2

    aget v0, v0, v2

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/zellolab/research/ResearchVoiceParameters;->values:[I

    const/4 v2, 0x3

    aget v0, v0, v2

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/zellolab/research/ResearchVoiceParameters;->values:[I

    const/4 v2, 0x5

    aget v0, v0, v2

    const/16 v2, 0xa

    if-ne v0, v2, :cond_1

    iget-object v0, p0, Lcom/zellolab/research/ResearchVoiceParameters;->values:[I

    const/16 v3, 0x8

    aget v0, v0, v3

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/zellolab/research/ResearchVoiceParameters;->values:[I

    const/16 v3, 0x9

    aget v0, v0, v3

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/zellolab/research/ResearchVoiceParameters;->values:[I

    aget v0, v0, v2

    if-nez v0, :cond_1

    move p1, v1

    :cond_1
    iput-boolean p1, p0, Lcom/zellolab/research/ResearchVoiceParameters;->neutral:Z

    .line 41
    return-void

    .line 35
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Audio parameter count"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static factory(I)Lcom/zellolab/research/ResearchVoiceParameters;
    .locals 2

    .line 45
    sget-object v0, Lcom/zellolab/research/ResearchVoiceParameters;->FACTORY:[Lcom/zellolab/research/ResearchVoiceParameters;

    if-ltz p0, :cond_0

    sget-object v1, Lcom/zellolab/research/ResearchVoiceParameters;->FACTORY:[Lcom/zellolab/research/ResearchVoiceParameters;

    array-length v1, v1

    if-ge p0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    aget-object p0, v0, p0

    return-object p0
.end method

.method static format(II)Ljava/lang/String;
    .locals 4

    .line 48
    const-wide/high16 v0, 0x4059000000000000L    # 100.0

    if-nez p0, :cond_0

    sget-object p0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    int-to-double v2, p1

    div-double/2addr v2, v0

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "%+.2f st"

    invoke-static {p0, v0, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 49
    :cond_0
    const/4 v2, 0x1

    if-eq p0, v2, :cond_a

    const/4 v2, 0x2

    if-eq p0, v2, :cond_a

    const/4 v2, 0x3

    if-eq p0, v2, :cond_a

    const/4 v2, 0x4

    if-eq p0, v2, :cond_a

    const/16 v2, 0x8

    if-ne p0, v2, :cond_1

    goto/16 :goto_2

    .line 50
    :cond_1
    const/4 v2, 0x5

    if-ne p0, v2, :cond_2

    sget-object p0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    int-to-double v0, p1

    const-wide/high16 v2, 0x4024000000000000L    # 10.0

    div-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "%.1f:1"

    invoke-static {p0, v0, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 51
    :cond_2
    const/16 v2, 0xc

    if-ne p0, v2, :cond_3

    sget-object p0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    int-to-double v2, p1

    div-double/2addr v2, v0

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "%.2f Hz"

    invoke-static {p0, v0, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 52
    :cond_3
    const/4 v0, 0x6

    if-eq p0, v0, :cond_9

    const/4 v0, 0x7

    if-eq p0, v0, :cond_9

    const/16 v0, 0xd

    if-eq p0, v0, :cond_9

    const/16 v0, 0xe

    if-ne p0, v0, :cond_4

    goto :goto_1

    .line 53
    :cond_4
    const/16 v0, 0x12

    if-eq p0, v0, :cond_8

    const/16 v0, 0x13

    if-ne p0, v0, :cond_5

    goto :goto_0

    .line 54
    :cond_5
    const/16 v0, 0x11

    if-ne p0, v0, :cond_6

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " bits"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 55
    :cond_6
    const/16 v0, 0xf

    if-ne p0, v0, :cond_7

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " repeats"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 56
    :cond_7
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "%"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 53
    :cond_8
    :goto_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " Hz"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 52
    :cond_9
    :goto_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " ms"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 49
    :cond_a
    :goto_2
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " dB"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public copy()[I
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/zellolab/research/ResearchVoiceParameters;->values:[I

    invoke-virtual {v0}, [I->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    return-object v0
.end method

.method public get(I)I
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/zellolab/research/ResearchVoiceParameters;->values:[I

    aget p1, v0, p1

    return p1
.end method

.method public same(Lcom/zellolab/research/ResearchVoiceParameters;)Z
    .locals 1

    .line 46
    if-eq p0, p1, :cond_1

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/zellolab/research/ResearchVoiceParameters;->values:[I

    iget-object p1, p1, Lcom/zellolab/research/ResearchVoiceParameters;->values:[I

    invoke-static {v0, p1}, Ljava/util/Arrays;->equals([I[I)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method public with(II)Lcom/zellolab/research/ResearchVoiceParameters;
    .locals 1

    .line 44
    invoke-virtual {p0}, Lcom/zellolab/research/ResearchVoiceParameters;->copy()[I

    move-result-object v0

    aput p2, v0, p1

    new-instance p1, Lcom/zellolab/research/ResearchVoiceParameters;

    invoke-direct {p1, v0}, Lcom/zellolab/research/ResearchVoiceParameters;-><init>([I)V

    return-object p1
.end method
