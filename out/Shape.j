.bytecode 49.0
.class public Shape
.super java/lang/Object


.method public <init>()V
    .limit stack 64
    .limit locals 1
    aload_0
    invokespecial java/lang/Object/<init>()V
    return
.end method

.method public area()I
    .limit stack 64
    .limit locals 1
    ldc 0
    ireturn
.end method

.method public static main([Ljava/lang/String;)V
    .limit stack 64
    .limit locals 2
    new Shape
    dup
    invokespecial Shape/<init>()V
    pop
    return
.end method

