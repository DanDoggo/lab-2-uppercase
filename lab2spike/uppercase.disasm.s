
uppercase.bin:     file format elf32-littleriscv


Disassembly of section .text:

00010000 <_start>:
   10000:	ffff2517          	auipc	a0,0xffff2
   10004:	00050513          	mv	a0,a0

00010008 <loop>:
   10008:	00050283          	lb	t0,0(a0) # 2000 <__DATA_BEGIN__>
   1000c:	02028263          	beqz	t0,10030 <end_program>
   10010:	06100313          	li	t1,97
   10014:	0062ca63          	blt	t0,t1,10028 <next_char>
   10018:	07a00313          	li	t1,122
   1001c:	00534663          	blt	t1,t0,10028 <next_char>
   10020:	fe028293          	addi	t0,t0,-32
   10024:	00550023          	sb	t0,0(a0)

00010028 <next_char>:
   10028:	00150513          	addi	a0,a0,1
   1002c:	fddff06f          	j	10008 <loop>

00010030 <end_program>:
   10030:	0000006f          	j	10030 <end_program>
