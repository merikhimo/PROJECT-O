.bytecode 49.0
.class public Main
.super java/lang/Object


.method public <init>()V
    .limit stack 64
    .limit locals 5
    aload_0
    invokespecial java/lang/Object/<init>()V
    new Shape
    dup
    invokespecial Shape/<init>()V
    astore 1
    new Rectangle
    dup
    ldc 4
    ldc 5
    invokespecial Rectangle/<init>(II)V
    astore 2
    new Square
    dup
    ldc 3
    invokespecial Square/<init>(I)V
    astore 3
    ldc 0
    istore 4
    aload 2
    astore 1
    iload 4
    aload 1
    invokevirtual Shape/area()I
    iadd
    istore 4
    aload 3
    astore 1
    iload 4
    aload 1
    invokevirtual Shape/area()I
    iadd
    istore 4
    getstatic java/lang/System/out Ljava/io/PrintStream;
    iload 4
    invokevirtual java/io/PrintStream/println(I)V
    return
.end method

.method public static main([Ljava/lang/String;)V
    .limit stack 64
    .limit locals 2
    new Main
    dup
    invokespecial Main/<init>()V
    pop
    return
.end method

