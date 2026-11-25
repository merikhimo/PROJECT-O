.bytecode 49.0
.class public Rectangle
.super Shape

.field public width I
.field public height I

.method public <init>()V
    .limit stack 64
    .limit locals 1
    aload_0
    invokespecial Shape/<init>()V
    aload_0
    ldc 0
    putfield Rectangle/width I
    aload_0
    ldc 0
    putfield Rectangle/height I
    return
.end method

.method public <init>(II)V
    .limit stack 64
    .limit locals 3
    aload_0
    invokespecial Shape/<init>()V
    aload_0
    ldc 0
    putfield Rectangle/width I
    aload_0
    ldc 0
    putfield Rectangle/height I
    aload_0
    iload 1
    putfield Rectangle/width I
    aload_0
    iload 2
    putfield Rectangle/height I
    return
.end method

.method public area()I
    .limit stack 64
    .limit locals 1
    aload_0
    getfield Rectangle/width I
    aload_0
    getfield Rectangle/height I
    imul
    ireturn
.end method

.method public static main([Ljava/lang/String;)V
    .limit stack 64
    .limit locals 2
    new Rectangle
    dup
    invokespecial Rectangle/<init>()V
    pop
    return
.end method

