
obj/user/fork_test/fork_test:     file format elf32-i386


Disassembly of section .text:

40000000 <main>:
#include <x86.h>

uint32_t global_test = 0x12345678;

int main(int argc, char **argv)
{
40000000:	53                   	push   %ebx
static gcc_inline pid_t sys_fork(void)
{
    int errno;
    pid_t pid;

    asm volatile ("int %2"
40000001:	b8 0c 00 00 00       	mov    $0xc,%eax
40000006:	83 ec 0c             	sub    $0xc,%esp
40000009:	cd 30                	int    $0x30
                  : "=a" (errno), "=b" (pid)
                  : "i" (T_SYSCALL),
                    "a" (SYS_fork)
                  : "cc", "memory");

    return errno ? -1 : pid;
4000000b:	85 c0                	test   %eax,%eax
4000000d:	75 31                	jne    40000040 <main+0x40>
    pid_t pid;

    pid = sys_fork();

    if (pid == 0) {
4000000f:	85 db                	test   %ebx,%ebx
40000011:	75 32                	jne    40000045 <main+0x45>
    asm volatile ("int %2"
40000013:	b8 0c 00 00 00       	mov    $0xc,%eax
40000018:	cd 30                	int    $0x30
    return errno ? -1 : pid;
4000001a:	85 c0                	test   %eax,%eax
        pid = sys_fork();

        if (pid == 0) {
            printf("This is grandchild, global = %p\n", global_test);
4000001c:	8b 15 00 20 00 40    	mov    0x40002000,%edx
    asm volatile ("int %2"
40000022:	89 d9                	mov    %ebx,%ecx
    return errno ? -1 : pid;
40000024:	75 6f                	jne    40000095 <main+0x95>
        if (pid == 0) {
40000026:	85 db                	test   %ebx,%ebx
40000028:	74 59                	je     40000083 <main+0x83>
        } else {
            printf("Child forks %d, global = %p\n", pid, global_test);
4000002a:	89 54 24 08          	mov    %edx,0x8(%esp)
4000002e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
40000032:	c7 04 24 e4 12 00 40 	movl   $0x400012e4,(%esp)
40000039:	e8 f2 02 00 00       	call   40000330 <printf>
4000003e:	eb 3c                	jmp    4000007c <main+0x7c>
40000040:	bb ff ff ff ff       	mov    $0xffffffff,%ebx
        }
    } else {
        printf("parent forks %d, global = %p\n", pid, global_test);
40000045:	89 5c 24 04          	mov    %ebx,0x4(%esp)
40000049:	a1 00 20 00 40       	mov    0x40002000,%eax
4000004e:	c7 04 24 01 13 00 40 	movl   $0x40001301,(%esp)
40000055:	89 44 24 08          	mov    %eax,0x8(%esp)
40000059:	e8 d2 02 00 00       	call   40000330 <printf>
        global_test = 0x5678;
        printf("parent global_test1 = %p\n", global_test);
4000005e:	c7 44 24 04 78 56 00 	movl   $0x5678,0x4(%esp)
40000065:	00 
40000066:	c7 04 24 1f 13 00 40 	movl   $0x4000131f,(%esp)
        global_test = 0x5678;
4000006d:	c7 05 00 20 00 40 78 	movl   $0x5678,0x40002000
40000074:	56 00 00 
        printf("parent global_test1 = %p\n", global_test);
40000077:	e8 b4 02 00 00       	call   40000330 <printf>
    }

    return 0;
}
4000007c:	83 c4 0c             	add    $0xc,%esp
4000007f:	31 c0                	xor    %eax,%eax
40000081:	5b                   	pop    %ebx
40000082:	c3                   	ret
            printf("This is grandchild, global = %p\n", global_test);
40000083:	89 54 24 04          	mov    %edx,0x4(%esp)
40000087:	c7 04 24 94 14 00 40 	movl   $0x40001494,(%esp)
4000008e:	e8 9d 02 00 00       	call   40000330 <printf>
40000093:	eb e7                	jmp    4000007c <main+0x7c>
40000095:	b9 ff ff ff ff       	mov    $0xffffffff,%ecx
4000009a:	eb 8e                	jmp    4000002a <main+0x2a>

4000009c <_start>:
_start:
	/*
	 * If there are arguments on the stack, then the current stack will not
	 * be aligned to a nice big power-of-two boundary.
	 */
	testl	$0x0fffffff, %esp
4000009c:	f7 c4 ff ff ff 0f    	test   $0xfffffff,%esp
	jnz	args_exist
400000a2:	75 04                	jne    400000a8 <args_exist>

400000a4 <noargs>:

noargs:
	/* If no arguments are on the stack, push two dummy zero. */
	pushl	$0
400000a4:	6a 00                	push   $0x0
	pushl	$0
400000a6:	6a 00                	push   $0x0

400000a8 <args_exist>:

args_exist:
	/* Jump to the C part. */
	call	main
400000a8:	e8 53 ff ff ff       	call   40000000 <main>

	/* When returning, push the return value on the stack. */
	pushl	%eax
400000ad:	50                   	push   %eax
	/* Give the CPU to another process once main returns. */
	call	yield
400000ae:	e8 1d 0a 00 00       	call   40000ad0 <yield>

400000b3 <spin>:
spin:
	jmp	spin
400000b3:	eb fe                	jmp    400000b3 <spin>
400000b5:	66 90                	xchg   %ax,%ax
400000b7:	66 90                	xchg   %ax,%ax
400000b9:	66 90                	xchg   %ax,%ax
400000bb:	66 90                	xchg   %ax,%ax
400000bd:	66 90                	xchg   %ax,%ax
400000bf:	90                   	nop

400000c0 <debug>:
#include <proc.h>
#include <stdarg.h>
#include <stdio.h>

void debug(const char *file, int line, const char *fmt, ...)
{
400000c0:	83 ec 0c             	sub    $0xc,%esp
    va_list ap;
    va_start(ap, fmt);
    printf("[D] %s:%d: ", file, line);
400000c3:	c7 04 24 a8 12 00 40 	movl   $0x400012a8,(%esp)
400000ca:	8b 44 24 14          	mov    0x14(%esp),%eax
400000ce:	89 44 24 08          	mov    %eax,0x8(%esp)
400000d2:	8b 44 24 10          	mov    0x10(%esp),%eax
400000d6:	89 44 24 04          	mov    %eax,0x4(%esp)
400000da:	e8 51 02 00 00       	call   40000330 <printf>
    vcprintf(fmt, ap);
400000df:	8d 44 24 1c          	lea    0x1c(%esp),%eax
400000e3:	89 44 24 04          	mov    %eax,0x4(%esp)
400000e7:	8b 44 24 18          	mov    0x18(%esp),%eax
400000eb:	89 04 24             	mov    %eax,(%esp)
400000ee:	e8 cd 01 00 00       	call   400002c0 <vcprintf>
    va_end(ap);
}
400000f3:	83 c4 0c             	add    $0xc,%esp
400000f6:	c3                   	ret
400000f7:	90                   	nop
400000f8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
400000ff:	00 

40000100 <warn>:

void warn(const char *file, int line, const char *fmt, ...)
{
40000100:	83 ec 0c             	sub    $0xc,%esp
    va_list ap;
    va_start(ap, fmt);
    printf("[W] %s:%d: ", file, line);
40000103:	c7 04 24 b4 12 00 40 	movl   $0x400012b4,(%esp)
4000010a:	8b 44 24 14          	mov    0x14(%esp),%eax
4000010e:	89 44 24 08          	mov    %eax,0x8(%esp)
40000112:	8b 44 24 10          	mov    0x10(%esp),%eax
40000116:	89 44 24 04          	mov    %eax,0x4(%esp)
4000011a:	e8 11 02 00 00       	call   40000330 <printf>
    vcprintf(fmt, ap);
4000011f:	8d 44 24 1c          	lea    0x1c(%esp),%eax
40000123:	89 44 24 04          	mov    %eax,0x4(%esp)
40000127:	8b 44 24 18          	mov    0x18(%esp),%eax
4000012b:	89 04 24             	mov    %eax,(%esp)
4000012e:	e8 8d 01 00 00       	call   400002c0 <vcprintf>
    va_end(ap);
}
40000133:	83 c4 0c             	add    $0xc,%esp
40000136:	c3                   	ret
40000137:	90                   	nop
40000138:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
4000013f:	00 

40000140 <panic>:

void panic(const char *file, int line, const char *fmt, ...)
{
40000140:	83 ec 0c             	sub    $0xc,%esp
    va_list ap;
    va_start(ap, fmt);
    printf("[P] %s:%d: ", file, line);
40000143:	c7 04 24 c0 12 00 40 	movl   $0x400012c0,(%esp)
4000014a:	8b 44 24 14          	mov    0x14(%esp),%eax
4000014e:	89 44 24 08          	mov    %eax,0x8(%esp)
40000152:	8b 44 24 10          	mov    0x10(%esp),%eax
40000156:	89 44 24 04          	mov    %eax,0x4(%esp)
4000015a:	e8 d1 01 00 00       	call   40000330 <printf>
    vcprintf(fmt, ap);
4000015f:	8d 44 24 1c          	lea    0x1c(%esp),%eax
40000163:	89 44 24 04          	mov    %eax,0x4(%esp)
40000167:	8b 44 24 18          	mov    0x18(%esp),%eax
4000016b:	89 04 24             	mov    %eax,(%esp)
4000016e:	e8 4d 01 00 00       	call   400002c0 <vcprintf>
40000173:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
40000178:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
4000017f:	00 
    va_end(ap);

    while (1)
        yield();
40000180:	e8 4b 09 00 00       	call   40000ad0 <yield>
    while (1)
40000185:	eb f9                	jmp    40000180 <panic+0x40>
40000187:	66 90                	xchg   %ax,%ax
40000189:	66 90                	xchg   %ax,%ax
4000018b:	66 90                	xchg   %ax,%ax
4000018d:	66 90                	xchg   %ax,%ax
4000018f:	66 90                	xchg   %ax,%ax
40000191:	66 90                	xchg   %ax,%ax
40000193:	66 90                	xchg   %ax,%ax
40000195:	66 90                	xchg   %ax,%ax
40000197:	66 90                	xchg   %ax,%ax
40000199:	66 90                	xchg   %ax,%ax
4000019b:	66 90                	xchg   %ax,%ax
4000019d:	66 90                	xchg   %ax,%ax
4000019f:	90                   	nop

400001a0 <atoi>:
#include <stdlib.h>

int atoi(const char *buf, int *i)
{
400001a0:	83 ec 10             	sub    $0x10,%esp
400001a3:	89 1c 24             	mov    %ebx,(%esp)
400001a6:	8b 4c 24 14          	mov    0x14(%esp),%ecx
400001aa:	89 74 24 04          	mov    %esi,0x4(%esp)
400001ae:	89 7c 24 08          	mov    %edi,0x8(%esp)
    int loc = 0;
    int numstart = 0;
    int acc = 0;
    int negative = 0;
    if (buf[loc] == '+')
400001b2:	0f b6 01             	movzbl (%ecx),%eax
400001b5:	3c 2b                	cmp    $0x2b,%al
400001b7:	0f 84 a3 00 00 00    	je     40000260 <atoi+0xc0>
        loc++;
    else if (buf[loc] == '-') {
400001bd:	3c 2d                	cmp    $0x2d,%al
400001bf:	74 67                	je     40000228 <atoi+0x88>
        negative = 1;
        loc++;
    }
    numstart = loc;
    // no grab the numbers
    while ('0' <= buf[loc] && buf[loc] <= '9') {
400001c1:	88 c2                	mov    %al,%dl
    int negative = 0;
400001c3:	31 f6                	xor    %esi,%esi
    while ('0' <= buf[loc] && buf[loc] <= '9') {
400001c5:	80 ea 30             	sub    $0x30,%dl
    int loc = 0;
400001c8:	31 db                	xor    %ebx,%ebx
    while ('0' <= buf[loc] && buf[loc] <= '9') {
400001ca:	80 fa 09             	cmp    $0x9,%dl
400001cd:	0f 87 81 00 00 00    	ja     40000254 <atoi+0xb4>
400001d3:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
    int loc = 0;
400001d7:	89 df                	mov    %ebx,%edi
    int acc = 0;
400001d9:	31 ed                	xor    %ebp,%ebp
400001db:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
        acc = acc * 10 + (buf[loc] - '0');
400001e0:	2c 30                	sub    $0x30,%al
        loc++;
400001e2:	47                   	inc    %edi
        acc = acc * 10 + (buf[loc] - '0');
400001e3:	8d 54 ad 00          	lea    0x0(%ebp,%ebp,4),%edx
400001e7:	0f be c0             	movsbl %al,%eax
400001ea:	8d 2c 50             	lea    (%eax,%edx,2),%ebp
    while ('0' <= buf[loc] && buf[loc] <= '9') {
400001ed:	0f b6 04 39          	movzbl (%ecx,%edi,1),%eax
400001f1:	88 c2                	mov    %al,%dl
400001f3:	80 ea 30             	sub    $0x30,%dl
400001f6:	80 fa 09             	cmp    $0x9,%dl
400001f9:	76 e5                	jbe    400001e0 <atoi+0x40>
    }
    if (numstart == loc) {
400001fb:	39 df                	cmp    %ebx,%edi
400001fd:	74 51                	je     40000250 <atoi+0xb0>
        // no numbers have actually been scanned
        return 0;
    }
    if (negative)
        acc = -acc;
400001ff:	89 e8                	mov    %ebp,%eax
40000201:	f7 d8                	neg    %eax
40000203:	85 f6                	test   %esi,%esi
40000205:	0f 45 e8             	cmovne %eax,%ebp
    *i = acc;
40000208:	8b 44 24 18          	mov    0x18(%esp),%eax
4000020c:	89 28                	mov    %ebp,(%eax)
4000020e:	8b 6c 24 0c          	mov    0xc(%esp),%ebp
    return loc;
}
40000212:	89 f8                	mov    %edi,%eax
40000214:	8b 1c 24             	mov    (%esp),%ebx
40000217:	8b 74 24 04          	mov    0x4(%esp),%esi
4000021b:	8b 7c 24 08          	mov    0x8(%esp),%edi
4000021f:	83 c4 10             	add    $0x10,%esp
40000222:	c3                   	ret
40000223:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    while ('0' <= buf[loc] && buf[loc] <= '9') {
40000228:	0f b6 41 01          	movzbl 0x1(%ecx),%eax
4000022c:	88 c2                	mov    %al,%dl
4000022e:	80 ea 30             	sub    $0x30,%dl
40000231:	80 fa 09             	cmp    $0x9,%dl
40000234:	77 1e                	ja     40000254 <atoi+0xb4>
40000236:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
        negative = 1;
4000023a:	be 01 00 00 00       	mov    $0x1,%esi
        loc++;
4000023f:	bb 01 00 00 00       	mov    $0x1,%ebx
40000244:	eb 91                	jmp    400001d7 <atoi+0x37>
40000246:	66 90                	xchg   %ax,%ax
40000248:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
4000024f:	00 
40000250:	8b 6c 24 0c          	mov    0xc(%esp),%ebp
        return 0;
40000254:	31 ff                	xor    %edi,%edi
40000256:	eb ba                	jmp    40000212 <atoi+0x72>
40000258:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
4000025f:	00 
    while ('0' <= buf[loc] && buf[loc] <= '9') {
40000260:	0f b6 41 01          	movzbl 0x1(%ecx),%eax
    int negative = 0;
40000264:	31 f6                	xor    %esi,%esi
        loc++;
40000266:	bb 01 00 00 00       	mov    $0x1,%ebx
    while ('0' <= buf[loc] && buf[loc] <= '9') {
4000026b:	88 c2                	mov    %al,%dl
4000026d:	80 ea 30             	sub    $0x30,%dl
40000270:	80 fa 09             	cmp    $0x9,%dl
40000273:	0f 86 5a ff ff ff    	jbe    400001d3 <atoi+0x33>
        return 0;
40000279:	31 ff                	xor    %edi,%edi
4000027b:	eb 95                	jmp    40000212 <atoi+0x72>
4000027d:	66 90                	xchg   %ax,%ax
4000027f:	90                   	nop

40000280 <putch>:
    int cnt;            // total bytes printed so far
    char buf[MAX_BUF];
};

static void putch(int ch, struct printbuf *b)
{
40000280:	53                   	push   %ebx
40000281:	8b 54 24 0c          	mov    0xc(%esp),%edx
    b->buf[b->idx++] = ch;
40000285:	0f b6 5c 24 08       	movzbl 0x8(%esp),%ebx
4000028a:	8b 02                	mov    (%edx),%eax
4000028c:	8d 48 01             	lea    0x1(%eax),%ecx
4000028f:	89 0a                	mov    %ecx,(%edx)
    if (b->idx == MAX_BUF - 1) {
40000291:	81 f9 ff 01 00 00    	cmp    $0x1ff,%ecx
    b->buf[b->idx++] = ch;
40000297:	88 5c 02 08          	mov    %bl,0x8(%edx,%eax,1)
    if (b->idx == MAX_BUF - 1) {
4000029b:	75 14                	jne    400002b1 <putch+0x31>
        b->buf[b->idx] = 0;
4000029d:	c6 82 07 02 00 00 00 	movb   $0x0,0x207(%edx)
        puts(b->buf, b->idx);
400002a4:	8d 5a 08             	lea    0x8(%edx),%ebx
    asm volatile ("int %0"
400002a7:	31 c0                	xor    %eax,%eax
400002a9:	cd 30                	int    $0x30
        b->idx = 0;
400002ab:	c7 02 00 00 00 00    	movl   $0x0,(%edx)
    }
    b->cnt++;
400002b1:	ff 42 04             	incl   0x4(%edx)
}
400002b4:	5b                   	pop    %ebx
400002b5:	c3                   	ret
400002b6:	66 90                	xchg   %ax,%ax
400002b8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
400002bf:	00 

400002c0 <vcprintf>:

int vcprintf(const char *fmt, va_list ap)
{
400002c0:	81 ec 1c 02 00 00    	sub    $0x21c,%esp
    struct printbuf b;

    b.idx = 0;
400002c6:	31 c0                	xor    %eax,%eax
400002c8:	89 44 24 10          	mov    %eax,0x10(%esp)
    b.cnt = 0;
    vprintfmt((void *) putch, &b, fmt, ap);
400002cc:	8b 84 24 24 02 00 00 	mov    0x224(%esp),%eax
    b.cnt = 0;
400002d3:	31 d2                	xor    %edx,%edx
    vprintfmt((void *) putch, &b, fmt, ap);
400002d5:	c7 04 24 80 02 00 40 	movl   $0x40000280,(%esp)
{
400002dc:	89 9c 24 18 02 00 00 	mov    %ebx,0x218(%esp)
400002e3:	8d 5c 24 18          	lea    0x18(%esp),%ebx
    b.cnt = 0;
400002e7:	89 54 24 14          	mov    %edx,0x14(%esp)
    vprintfmt((void *) putch, &b, fmt, ap);
400002eb:	89 44 24 0c          	mov    %eax,0xc(%esp)
400002ef:	8b 84 24 20 02 00 00 	mov    0x220(%esp),%eax
400002f6:	89 44 24 08          	mov    %eax,0x8(%esp)
400002fa:	8d 44 24 10          	lea    0x10(%esp),%eax
400002fe:	89 44 24 04          	mov    %eax,0x4(%esp)
40000302:	e8 89 01 00 00       	call   40000490 <vprintfmt>

    b.buf[b.idx] = 0;
40000307:	8b 4c 24 10          	mov    0x10(%esp),%ecx
4000030b:	31 c0                	xor    %eax,%eax
4000030d:	c6 44 0c 18 00       	movb   $0x0,0x18(%esp,%ecx,1)
40000312:	cd 30                	int    $0x30
    puts(b.buf, b.idx);

    return b.cnt;
}
40000314:	8b 44 24 14          	mov    0x14(%esp),%eax
40000318:	8b 9c 24 18 02 00 00 	mov    0x218(%esp),%ebx
4000031f:	81 c4 1c 02 00 00    	add    $0x21c,%esp
40000325:	c3                   	ret
40000326:	66 90                	xchg   %ax,%ax
40000328:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
4000032f:	00 

40000330 <printf>:

int printf(const char *fmt, ...)
{
40000330:	83 ec 08             	sub    $0x8,%esp
    va_list ap;
    int cnt;

    va_start(ap, fmt);
    cnt = vcprintf(fmt, ap);
40000333:	8d 44 24 10          	lea    0x10(%esp),%eax
40000337:	89 44 24 04          	mov    %eax,0x4(%esp)
4000033b:	8b 44 24 0c          	mov    0xc(%esp),%eax
4000033f:	89 04 24             	mov    %eax,(%esp)
40000342:	e8 79 ff ff ff       	call   400002c0 <vcprintf>
    va_end(ap);

    return cnt;
}
40000347:	83 c4 08             	add    $0x8,%esp
4000034a:	c3                   	ret
4000034b:	66 90                	xchg   %ax,%ax
4000034d:	66 90                	xchg   %ax,%ax
4000034f:	66 90                	xchg   %ax,%ax
40000351:	66 90                	xchg   %ax,%ax
40000353:	66 90                	xchg   %ax,%ax
40000355:	66 90                	xchg   %ax,%ax
40000357:	66 90                	xchg   %ax,%ax
40000359:	66 90                	xchg   %ax,%ax
4000035b:	66 90                	xchg   %ax,%ax
4000035d:	66 90                	xchg   %ax,%ax
4000035f:	90                   	nop

40000360 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void *), void *putdat,
         unsigned long long num, unsigned base, int width, int padc)
{
40000360:	55                   	push   %ebp
40000361:	57                   	push   %edi
40000362:	89 d7                	mov    %edx,%edi
40000364:	56                   	push   %esi
40000365:	89 c6                	mov    %eax,%esi
40000367:	53                   	push   %ebx
40000368:	83 ec 2c             	sub    $0x2c,%esp
4000036b:	8b 6c 24 50          	mov    0x50(%esp),%ebp
4000036f:	8b 44 24 40          	mov    0x40(%esp),%eax
40000373:	8b 5c 24 48          	mov    0x48(%esp),%ebx
40000377:	8b 4c 24 44          	mov    0x44(%esp),%ecx
4000037b:	89 6c 24 20          	mov    %ebp,0x20(%esp)
    // first recursively print all preceding (more significant) digits
    if (num >= base) {
4000037f:	31 ed                	xor    %ebp,%ebp
{
40000381:	8b 54 24 4c          	mov    0x4c(%esp),%edx
    if (num >= base) {
40000385:	89 6c 24 18          	mov    %ebp,0x18(%esp)
{
40000389:	89 44 24 1c          	mov    %eax,0x1c(%esp)
    if (num >= base) {
4000038d:	39 d8                	cmp    %ebx,%eax
4000038f:	89 5c 24 14          	mov    %ebx,0x14(%esp)
40000393:	89 c8                	mov    %ecx,%eax
40000395:	1b 44 24 18          	sbb    0x18(%esp),%eax
        printnum(putch, putdat, num / base, base, width - 1, padc);
    } else {
        // print any needed pad characters before first digit
        while (--width > 0)
40000399:	8d 6a ff             	lea    -0x1(%edx),%ebp
    if (num >= base) {
4000039c:	73 62                	jae    40000400 <printnum+0xa0>
        while (--width > 0)
4000039e:	4a                   	dec    %edx
4000039f:	7e 1f                	jle    400003c0 <printnum+0x60>
400003a1:	89 eb                	mov    %ebp,%ebx
400003a3:	8b 6c 24 20          	mov    0x20(%esp),%ebp
400003a7:	89 4c 24 20          	mov    %ecx,0x20(%esp)
400003ab:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
            putch(padc, putdat);
400003b0:	89 7c 24 04          	mov    %edi,0x4(%esp)
400003b4:	89 2c 24             	mov    %ebp,(%esp)
400003b7:	ff d6                	call   *%esi
        while (--width > 0)
400003b9:	4b                   	dec    %ebx
400003ba:	75 f4                	jne    400003b0 <printnum+0x50>
400003bc:	8b 4c 24 20          	mov    0x20(%esp),%ecx
    }

    // then print this (the least significant) digit
    putch("0123456789abcdef"[num % base], putdat);
400003c0:	89 4c 24 04          	mov    %ecx,0x4(%esp)
400003c4:	8b 44 24 14          	mov    0x14(%esp),%eax
400003c8:	89 7c 24 44          	mov    %edi,0x44(%esp)
400003cc:	8b 54 24 18          	mov    0x18(%esp),%edx
400003d0:	89 44 24 08          	mov    %eax,0x8(%esp)
400003d4:	8b 44 24 1c          	mov    0x1c(%esp),%eax
400003d8:	89 54 24 0c          	mov    %edx,0xc(%esp)
400003dc:	89 04 24             	mov    %eax,(%esp)
400003df:	e8 7c 0d 00 00       	call   40001160 <__umoddi3>
400003e4:	0f be 80 cc 12 00 40 	movsbl 0x400012cc(%eax),%eax
400003eb:	89 44 24 40          	mov    %eax,0x40(%esp)
}
400003ef:	83 c4 2c             	add    $0x2c,%esp
    putch("0123456789abcdef"[num % base], putdat);
400003f2:	89 f0                	mov    %esi,%eax
}
400003f4:	5b                   	pop    %ebx
400003f5:	5e                   	pop    %esi
400003f6:	5f                   	pop    %edi
400003f7:	5d                   	pop    %ebp
    putch("0123456789abcdef"[num % base], putdat);
400003f8:	ff e0                	jmp    *%eax
400003fa:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
        printnum(putch, putdat, num / base, base, width - 1, padc);
40000400:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
40000404:	8b 44 24 20          	mov    0x20(%esp),%eax
40000408:	89 5c 24 08          	mov    %ebx,0x8(%esp)
4000040c:	8b 54 24 0c          	mov    0xc(%esp),%edx
40000410:	89 4c 24 04          	mov    %ecx,0x4(%esp)
40000414:	89 4c 24 28          	mov    %ecx,0x28(%esp)
40000418:	89 44 24 10          	mov    %eax,0x10(%esp)
4000041c:	8b 44 24 08          	mov    0x8(%esp),%eax
40000420:	89 54 24 24          	mov    %edx,0x24(%esp)
40000424:	8b 54 24 18          	mov    0x18(%esp),%edx
40000428:	89 44 24 20          	mov    %eax,0x20(%esp)
4000042c:	8b 44 24 14          	mov    0x14(%esp),%eax
40000430:	89 54 24 0c          	mov    %edx,0xc(%esp)
40000434:	8b 54 24 1c          	mov    0x1c(%esp),%edx
40000438:	89 44 24 08          	mov    %eax,0x8(%esp)
4000043c:	89 14 24             	mov    %edx,(%esp)
4000043f:	e8 fc 0b 00 00       	call   40001040 <__udivdi3>
40000444:	8b 4c 24 20          	mov    0x20(%esp),%ecx
40000448:	8b 5c 24 24          	mov    0x24(%esp),%ebx
4000044c:	89 4c 24 08          	mov    %ecx,0x8(%esp)
40000450:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
40000454:	89 04 24             	mov    %eax,(%esp)
40000457:	89 f0                	mov    %esi,%eax
40000459:	89 54 24 04          	mov    %edx,0x4(%esp)
4000045d:	89 fa                	mov    %edi,%edx
4000045f:	e8 fc fe ff ff       	call   40000360 <printnum>
40000464:	8b 4c 24 28          	mov    0x28(%esp),%ecx
40000468:	e9 53 ff ff ff       	jmp    400003c0 <printnum+0x60>
4000046d:	8d 76 00             	lea    0x0(%esi),%esi

40000470 <sprintputch>:
    char *ebuf;
    int cnt;
};

static void sprintputch(int ch, struct sprintbuf *b)
{
40000470:	8b 44 24 08          	mov    0x8(%esp),%eax
    b->cnt++;
    if (b->buf < b->ebuf)
40000474:	8b 10                	mov    (%eax),%edx
    b->cnt++;
40000476:	ff 40 08             	incl   0x8(%eax)
    if (b->buf < b->ebuf)
40000479:	3b 50 04             	cmp    0x4(%eax),%edx
4000047c:	73 0c                	jae    4000048a <sprintputch+0x1a>
        *b->buf++ = ch;
4000047e:	8d 4a 01             	lea    0x1(%edx),%ecx
40000481:	89 08                	mov    %ecx,(%eax)
40000483:	0f b6 44 24 04       	movzbl 0x4(%esp),%eax
40000488:	88 02                	mov    %al,(%edx)
}
4000048a:	c3                   	ret
4000048b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

40000490 <vprintfmt>:
{
40000490:	55                   	push   %ebp
40000491:	57                   	push   %edi
40000492:	56                   	push   %esi
40000493:	53                   	push   %ebx
40000494:	83 ec 30             	sub    $0x30,%esp
40000497:	8b 74 24 44          	mov    0x44(%esp),%esi
4000049b:	8b 7c 24 48          	mov    0x48(%esp),%edi
4000049f:	8b 6c 24 4c          	mov    0x4c(%esp),%ebp
        while ((ch = *(unsigned char *) fmt++) != '%') {
400004a3:	0f b6 45 00          	movzbl 0x0(%ebp),%eax
400004a7:	8d 5d 01             	lea    0x1(%ebp),%ebx
400004aa:	83 f8 25             	cmp    $0x25,%eax
400004ad:	75 1c                	jne    400004cb <vprintfmt+0x3b>
400004af:	eb 2f                	jmp    400004e0 <vprintfmt+0x50>
400004b1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
            putch(ch, putdat);
400004b8:	89 04 24             	mov    %eax,(%esp)
        while ((ch = *(unsigned char *) fmt++) != '%') {
400004bb:	43                   	inc    %ebx
            putch(ch, putdat);
400004bc:	89 7c 24 04          	mov    %edi,0x4(%esp)
400004c0:	ff d6                	call   *%esi
        while ((ch = *(unsigned char *) fmt++) != '%') {
400004c2:	0f b6 43 ff          	movzbl -0x1(%ebx),%eax
400004c6:	83 f8 25             	cmp    $0x25,%eax
400004c9:	74 15                	je     400004e0 <vprintfmt+0x50>
            if (ch == '\0')
400004cb:	85 c0                	test   %eax,%eax
400004cd:	75 e9                	jne    400004b8 <vprintfmt+0x28>
}
400004cf:	83 c4 30             	add    $0x30,%esp
400004d2:	5b                   	pop    %ebx
400004d3:	5e                   	pop    %esi
400004d4:	5f                   	pop    %edi
400004d5:	5d                   	pop    %ebp
400004d6:	c3                   	ret
400004d7:	90                   	nop
400004d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
400004df:	00 
        padc = ' ';
400004e0:	c6 44 24 24 20       	movb   $0x20,0x24(%esp)
        altflag = 0;
400004e5:	31 c0                	xor    %eax,%eax
        precision = -1;
400004e7:	b9 ff ff ff ff       	mov    $0xffffffff,%ecx
        altflag = 0;
400004ec:	89 44 24 18          	mov    %eax,0x18(%esp)
        width = -1;
400004f0:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
400004f5:	89 44 24 14          	mov    %eax,0x14(%esp)
        lflag = 0;
400004f9:	31 c0                	xor    %eax,%eax
400004fb:	89 44 24 20          	mov    %eax,0x20(%esp)
        switch (ch = *(unsigned char *) fmt++) {
400004ff:	0f b6 13             	movzbl (%ebx),%edx
40000502:	8d 6b 01             	lea    0x1(%ebx),%ebp
40000505:	88 d0                	mov    %dl,%al
40000507:	2c 23                	sub    $0x23,%al
40000509:	3c 55                	cmp    $0x55,%al
4000050b:	77 23                	ja     40000530 <vprintfmt+0xa0>
4000050d:	0f b6 c0             	movzbl %al,%eax
40000510:	ff 24 85 3c 13 00 40 	jmp    *0x4000133c(,%eax,4)
            lflag++;
40000517:	ff 44 24 20          	incl   0x20(%esp)
        switch (ch = *(unsigned char *) fmt++) {
4000051b:	89 eb                	mov    %ebp,%ebx
4000051d:	0f b6 13             	movzbl (%ebx),%edx
40000520:	8d 6b 01             	lea    0x1(%ebx),%ebp
40000523:	88 d0                	mov    %dl,%al
40000525:	2c 23                	sub    $0x23,%al
40000527:	3c 55                	cmp    $0x55,%al
40000529:	76 e2                	jbe    4000050d <vprintfmt+0x7d>
4000052b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
            putch('%', putdat);
40000530:	89 7c 24 04          	mov    %edi,0x4(%esp)
            for (fmt--; fmt[-1] != '%'; fmt--)
40000534:	89 dd                	mov    %ebx,%ebp
            putch('%', putdat);
40000536:	c7 04 24 25 00 00 00 	movl   $0x25,(%esp)
4000053d:	ff d6                	call   *%esi
            for (fmt--; fmt[-1] != '%'; fmt--)
4000053f:	80 7b ff 25          	cmpb   $0x25,-0x1(%ebx)
40000543:	0f 84 5a ff ff ff    	je     400004a3 <vprintfmt+0x13>
40000549:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
40000550:	4d                   	dec    %ebp
40000551:	80 7d ff 25          	cmpb   $0x25,-0x1(%ebp)
40000555:	75 f9                	jne    40000550 <vprintfmt+0xc0>
40000557:	e9 47 ff ff ff       	jmp    400004a3 <vprintfmt+0x13>
4000055c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
                if (ch < '0' || ch > '9')
40000560:	0f be 43 01          	movsbl 0x1(%ebx),%eax
                precision = precision * 10 + ch - '0';
40000564:	8d 4a d0             	lea    -0x30(%edx),%ecx
        switch (ch = *(unsigned char *) fmt++) {
40000567:	89 eb                	mov    %ebp,%ebx
                if (ch < '0' || ch > '9')
40000569:	8d 50 d0             	lea    -0x30(%eax),%edx
4000056c:	83 fa 09             	cmp    $0x9,%edx
4000056f:	77 22                	ja     40000593 <vprintfmt+0x103>
40000571:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
40000578:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
4000057f:	00 
                precision = precision * 10 + ch - '0';
40000580:	8d 14 89             	lea    (%ecx,%ecx,4),%edx
            for (precision = 0;; ++fmt) {
40000583:	43                   	inc    %ebx
                precision = precision * 10 + ch - '0';
40000584:	8d 4c 50 d0          	lea    -0x30(%eax,%edx,2),%ecx
                ch = *fmt;
40000588:	0f be 03             	movsbl (%ebx),%eax
                if (ch < '0' || ch > '9')
4000058b:	8d 50 d0             	lea    -0x30(%eax),%edx
4000058e:	83 fa 09             	cmp    $0x9,%edx
40000591:	76 ed                	jbe    40000580 <vprintfmt+0xf0>
            if (width < 0)
40000593:	8b 44 24 14          	mov    0x14(%esp),%eax
40000597:	85 c0                	test   %eax,%eax
                width = precision, precision = -1;
40000599:	0f 48 c1             	cmovs  %ecx,%eax
4000059c:	89 44 24 14          	mov    %eax,0x14(%esp)
400005a0:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
400005a5:	0f 48 c8             	cmovs  %eax,%ecx
400005a8:	e9 52 ff ff ff       	jmp    400004ff <vprintfmt+0x6f>
    if (lflag >= 2)
400005ad:	83 7c 24 20 01       	cmpl   $0x1,0x20(%esp)
        return va_arg(*ap, long long);
400005b2:	8b 44 24 50          	mov    0x50(%esp),%eax
    if (lflag >= 2)
400005b6:	0f 8f 85 02 00 00    	jg     40000841 <vprintfmt+0x3b1>
        return va_arg(*ap, long);
400005bc:	8b 4c 24 50          	mov    0x50(%esp),%ecx
400005c0:	8b 00                	mov    (%eax),%eax
400005c2:	83 c1 04             	add    $0x4,%ecx
400005c5:	89 4c 24 50          	mov    %ecx,0x50(%esp)
400005c9:	99                   	cltd
            num = getint(&ap, lflag);
400005ca:	89 d1                	mov    %edx,%ecx
            if ((long long) num < 0) {
400005cc:	bb 0a 00 00 00       	mov    $0xa,%ebx
400005d1:	85 c9                	test   %ecx,%ecx
            num = getint(&ap, lflag);
400005d3:	89 c2                	mov    %eax,%edx
            if ((long long) num < 0) {
400005d5:	79 29                	jns    40000600 <vprintfmt+0x170>
                putch('-', putdat);
400005d7:	89 7c 24 04          	mov    %edi,0x4(%esp)
400005db:	c7 04 24 2d 00 00 00 	movl   $0x2d,(%esp)
400005e2:	89 4c 24 1c          	mov    %ecx,0x1c(%esp)
400005e6:	89 44 24 18          	mov    %eax,0x18(%esp)
400005ea:	ff d6                	call   *%esi
                num = -(long long) num;
400005ec:	8b 54 24 18          	mov    0x18(%esp),%edx
400005f0:	31 c9                	xor    %ecx,%ecx
400005f2:	f7 da                	neg    %edx
400005f4:	1b 4c 24 1c          	sbb    0x1c(%esp),%ecx
400005f8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
400005ff:	00 
            printnum(putch, putdat, num, base, width, padc);
40000600:	89 14 24             	mov    %edx,(%esp)
40000603:	0f be 44 24 24       	movsbl 0x24(%esp),%eax
40000608:	89 fa                	mov    %edi,%edx
4000060a:	89 5c 24 08          	mov    %ebx,0x8(%esp)
4000060e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
40000612:	89 44 24 10          	mov    %eax,0x10(%esp)
40000616:	8b 44 24 14          	mov    0x14(%esp),%eax
4000061a:	89 44 24 0c          	mov    %eax,0xc(%esp)
4000061e:	89 f0                	mov    %esi,%eax
40000620:	e8 3b fd ff ff       	call   40000360 <printnum>
            break;
40000625:	e9 79 fe ff ff       	jmp    400004a3 <vprintfmt+0x13>
            altflag = 1;
4000062a:	b8 01 00 00 00       	mov    $0x1,%eax
        switch (ch = *(unsigned char *) fmt++) {
4000062f:	89 eb                	mov    %ebp,%ebx
            altflag = 1;
40000631:	89 44 24 18          	mov    %eax,0x18(%esp)
            goto reswitch;
40000635:	e9 c5 fe ff ff       	jmp    400004ff <vprintfmt+0x6f>
            putch(ch, putdat);
4000063a:	89 7c 24 04          	mov    %edi,0x4(%esp)
4000063e:	c7 04 24 25 00 00 00 	movl   $0x25,(%esp)
40000645:	ff d6                	call   *%esi
            break;
40000647:	e9 57 fe ff ff       	jmp    400004a3 <vprintfmt+0x13>
            precision = va_arg(ap, int);
4000064c:	8b 44 24 50          	mov    0x50(%esp),%eax
        switch (ch = *(unsigned char *) fmt++) {
40000650:	89 eb                	mov    %ebp,%ebx
            precision = va_arg(ap, int);
40000652:	8b 08                	mov    (%eax),%ecx
40000654:	83 c0 04             	add    $0x4,%eax
40000657:	89 44 24 50          	mov    %eax,0x50(%esp)
            goto process_precision;
4000065b:	e9 33 ff ff ff       	jmp    40000593 <vprintfmt+0x103>
            if (width < 0)
40000660:	8b 54 24 14          	mov    0x14(%esp),%edx
40000664:	31 c0                	xor    %eax,%eax
        switch (ch = *(unsigned char *) fmt++) {
40000666:	89 eb                	mov    %ebp,%ebx
            if (width < 0)
40000668:	85 d2                	test   %edx,%edx
4000066a:	0f 49 c2             	cmovns %edx,%eax
4000066d:	89 44 24 14          	mov    %eax,0x14(%esp)
            goto reswitch;
40000671:	e9 89 fe ff ff       	jmp    400004ff <vprintfmt+0x6f>
            if ((p = va_arg(ap, char *)) == NULL)
40000676:	8b 44 24 50          	mov    0x50(%esp),%eax
4000067a:	83 c0 04             	add    $0x4,%eax
4000067d:	89 44 24 28          	mov    %eax,0x28(%esp)
40000681:	8b 44 24 50          	mov    0x50(%esp),%eax
40000685:	8b 18                	mov    (%eax),%ebx
            if (width > 0 && padc != '-')
40000687:	8b 44 24 14          	mov    0x14(%esp),%eax
            if ((p = va_arg(ap, char *)) == NULL)
4000068b:	89 5c 24 20          	mov    %ebx,0x20(%esp)
            if (width > 0 && padc != '-')
4000068f:	85 c0                	test   %eax,%eax
40000691:	0f 9f c2             	setg   %dl
40000694:	80 7c 24 24 2d       	cmpb   $0x2d,0x24(%esp)
40000699:	0f 95 c0             	setne  %al
4000069c:	20 c2                	and    %al,%dl
            if ((p = va_arg(ap, char *)) == NULL)
4000069e:	85 db                	test   %ebx,%ebx
400006a0:	0f 84 dc 01 00 00    	je     40000882 <vprintfmt+0x3f2>
            if (width > 0 && padc != '-')
400006a6:	84 d2                	test   %dl,%dl
400006a8:	0f 85 ef 01 00 00    	jne    4000089d <vprintfmt+0x40d>
                 (ch = *p++) != '\0' && (precision < 0
400006ae:	8b 44 24 20          	mov    0x20(%esp),%eax
400006b2:	0f be 10             	movsbl (%eax),%edx
400006b5:	85 d2                	test   %edx,%edx
400006b7:	89 d0                	mov    %edx,%eax
400006b9:	0f 84 3b 01 00 00    	je     400007fa <vprintfmt+0x36a>
400006bf:	89 6c 24 4c          	mov    %ebp,0x4c(%esp)
400006c3:	8b 5c 24 20          	mov    0x20(%esp),%ebx
400006c7:	89 cd                	mov    %ecx,%ebp
400006c9:	43                   	inc    %ebx
400006ca:	eb 20                	jmp    400006ec <vprintfmt+0x25c>
400006cc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
                    putch(ch, putdat);
400006d0:	89 14 24             	mov    %edx,(%esp)
                 (ch = *p++) != '\0' && (precision < 0
400006d3:	43                   	inc    %ebx
                    putch(ch, putdat);
400006d4:	89 7c 24 04          	mov    %edi,0x4(%esp)
400006d8:	ff d6                	call   *%esi
                 (ch = *p++) != '\0' && (precision < 0
400006da:	0f be 53 ff          	movsbl -0x1(%ebx),%edx
                                         || --precision >= 0); width--)
400006de:	ff 4c 24 14          	decl   0x14(%esp)
                 (ch = *p++) != '\0' && (precision < 0
400006e2:	85 d2                	test   %edx,%edx
400006e4:	89 d0                	mov    %edx,%eax
400006e6:	0f 84 0a 01 00 00    	je     400007f6 <vprintfmt+0x366>
400006ec:	85 ed                	test   %ebp,%ebp
400006ee:	78 09                	js     400006f9 <vprintfmt+0x269>
                                         || --precision >= 0); width--)
400006f0:	83 ed 01             	sub    $0x1,%ebp
400006f3:	0f 82 fd 00 00 00    	jb     400007f6 <vprintfmt+0x366>
                if (altflag && (ch < ' ' || ch > '~'))
400006f9:	8b 4c 24 18          	mov    0x18(%esp),%ecx
400006fd:	85 c9                	test   %ecx,%ecx
400006ff:	74 cf                	je     400006d0 <vprintfmt+0x240>
40000701:	0f be c8             	movsbl %al,%ecx
40000704:	83 e9 20             	sub    $0x20,%ecx
40000707:	83 f9 5e             	cmp    $0x5e,%ecx
4000070a:	76 c4                	jbe    400006d0 <vprintfmt+0x240>
                    putch('?', putdat);
4000070c:	89 7c 24 04          	mov    %edi,0x4(%esp)
                 (ch = *p++) != '\0' && (precision < 0
40000710:	43                   	inc    %ebx
                    putch('?', putdat);
40000711:	c7 04 24 3f 00 00 00 	movl   $0x3f,(%esp)
40000718:	ff d6                	call   *%esi
                 (ch = *p++) != '\0' && (precision < 0
4000071a:	0f be 4b ff          	movsbl -0x1(%ebx),%ecx
                                         || --precision >= 0); width--)
4000071e:	ff 4c 24 14          	decl   0x14(%esp)
                 (ch = *p++) != '\0' && (precision < 0
40000722:	85 c9                	test   %ecx,%ecx
40000724:	89 c8                	mov    %ecx,%eax
40000726:	89 ca                	mov    %ecx,%edx
40000728:	0f 84 c8 00 00 00    	je     400007f6 <vprintfmt+0x366>
4000072e:	85 ed                	test   %ebp,%ebp
40000730:	79 be                	jns    400006f0 <vprintfmt+0x260>
40000732:	eb d0                	jmp    40000704 <vprintfmt+0x274>
        return va_arg(*ap, unsigned long long);
40000734:	8b 44 24 50          	mov    0x50(%esp),%eax
    if (lflag >= 2)
40000738:	83 7c 24 20 01       	cmpl   $0x1,0x20(%esp)
        return va_arg(*ap, unsigned long long);
4000073d:	8b 10                	mov    (%eax),%edx
    if (lflag >= 2)
4000073f:	0f 8f 11 01 00 00    	jg     40000856 <vprintfmt+0x3c6>
        return va_arg(*ap, unsigned long);
40000745:	83 c0 04             	add    $0x4,%eax
40000748:	31 c9                	xor    %ecx,%ecx
4000074a:	89 44 24 50          	mov    %eax,0x50(%esp)
4000074e:	bb 0a 00 00 00       	mov    $0xa,%ebx
40000753:	e9 a8 fe ff ff       	jmp    40000600 <vprintfmt+0x170>
            putch(va_arg(ap, int), putdat);
40000758:	89 7c 24 04          	mov    %edi,0x4(%esp)
4000075c:	8b 44 24 50          	mov    0x50(%esp),%eax
40000760:	8b 00                	mov    (%eax),%eax
40000762:	89 04 24             	mov    %eax,(%esp)
40000765:	ff d6                	call   *%esi
40000767:	8b 44 24 50          	mov    0x50(%esp),%eax
4000076b:	83 c0 04             	add    $0x4,%eax
4000076e:	89 44 24 50          	mov    %eax,0x50(%esp)
            break;
40000772:	e9 2c fd ff ff       	jmp    400004a3 <vprintfmt+0x13>
            putch('X', putdat);
40000777:	89 7c 24 04          	mov    %edi,0x4(%esp)
4000077b:	c7 04 24 58 00 00 00 	movl   $0x58,(%esp)
40000782:	ff d6                	call   *%esi
            putch('X', putdat);
40000784:	89 7c 24 04          	mov    %edi,0x4(%esp)
40000788:	c7 04 24 58 00 00 00 	movl   $0x58,(%esp)
4000078f:	ff d6                	call   *%esi
            putch('X', putdat);
40000791:	89 7c 24 04          	mov    %edi,0x4(%esp)
40000795:	c7 04 24 58 00 00 00 	movl   $0x58,(%esp)
4000079c:	ff d6                	call   *%esi
            break;
4000079e:	e9 00 fd ff ff       	jmp    400004a3 <vprintfmt+0x13>
            putch('0', putdat);
400007a3:	89 7c 24 04          	mov    %edi,0x4(%esp)
            goto number;
400007a7:	bb 10 00 00 00       	mov    $0x10,%ebx
            putch('0', putdat);
400007ac:	c7 04 24 30 00 00 00 	movl   $0x30,(%esp)
400007b3:	ff d6                	call   *%esi
            putch('x', putdat);
400007b5:	89 7c 24 04          	mov    %edi,0x4(%esp)
400007b9:	c7 04 24 78 00 00 00 	movl   $0x78,(%esp)
400007c0:	ff d6                	call   *%esi
            num = (unsigned long long)
400007c2:	8b 44 24 50          	mov    0x50(%esp),%eax
400007c6:	31 c9                	xor    %ecx,%ecx
400007c8:	8b 10                	mov    (%eax),%edx
                (uintptr_t) va_arg(ap, void *);
400007ca:	83 c0 04             	add    $0x4,%eax
400007cd:	89 44 24 50          	mov    %eax,0x50(%esp)
            goto number;
400007d1:	e9 2a fe ff ff       	jmp    40000600 <vprintfmt+0x170>
        return va_arg(*ap, unsigned long long);
400007d6:	8b 44 24 50          	mov    0x50(%esp),%eax
    if (lflag >= 2)
400007da:	83 7c 24 20 01       	cmpl   $0x1,0x20(%esp)
        return va_arg(*ap, unsigned long long);
400007df:	8b 10                	mov    (%eax),%edx
    if (lflag >= 2)
400007e1:	7f 4a                	jg     4000082d <vprintfmt+0x39d>
        return va_arg(*ap, unsigned long);
400007e3:	83 c0 04             	add    $0x4,%eax
400007e6:	31 c9                	xor    %ecx,%ecx
400007e8:	89 44 24 50          	mov    %eax,0x50(%esp)
400007ec:	bb 10 00 00 00       	mov    $0x10,%ebx
400007f1:	e9 0a fe ff ff       	jmp    40000600 <vprintfmt+0x170>
400007f6:	8b 6c 24 4c          	mov    0x4c(%esp),%ebp
            for (; width > 0; width--)
400007fa:	8b 5c 24 14          	mov    0x14(%esp),%ebx
400007fe:	85 db                	test   %ebx,%ebx
40000800:	7e 1e                	jle    40000820 <vprintfmt+0x390>
40000802:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
40000808:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
4000080f:	00 
                putch(' ', putdat);
40000810:	89 7c 24 04          	mov    %edi,0x4(%esp)
40000814:	c7 04 24 20 00 00 00 	movl   $0x20,(%esp)
4000081b:	ff d6                	call   *%esi
            for (; width > 0; width--)
4000081d:	4b                   	dec    %ebx
4000081e:	75 f0                	jne    40000810 <vprintfmt+0x380>
            if ((p = va_arg(ap, char *)) == NULL)
40000820:	8b 44 24 28          	mov    0x28(%esp),%eax
40000824:	89 44 24 50          	mov    %eax,0x50(%esp)
40000828:	e9 76 fc ff ff       	jmp    400004a3 <vprintfmt+0x13>
        return va_arg(*ap, unsigned long long);
4000082d:	8b 48 04             	mov    0x4(%eax),%ecx
40000830:	83 c0 08             	add    $0x8,%eax
40000833:	bb 10 00 00 00       	mov    $0x10,%ebx
40000838:	89 44 24 50          	mov    %eax,0x50(%esp)
4000083c:	e9 bf fd ff ff       	jmp    40000600 <vprintfmt+0x170>
        return va_arg(*ap, long long);
40000841:	8b 4c 24 50          	mov    0x50(%esp),%ecx
40000845:	8b 50 04             	mov    0x4(%eax),%edx
40000848:	8b 00                	mov    (%eax),%eax
4000084a:	83 c1 08             	add    $0x8,%ecx
4000084d:	89 4c 24 50          	mov    %ecx,0x50(%esp)
40000851:	e9 74 fd ff ff       	jmp    400005ca <vprintfmt+0x13a>
        return va_arg(*ap, unsigned long long);
40000856:	8b 48 04             	mov    0x4(%eax),%ecx
40000859:	83 c0 08             	add    $0x8,%eax
4000085c:	bb 0a 00 00 00       	mov    $0xa,%ebx
40000861:	89 44 24 50          	mov    %eax,0x50(%esp)
40000865:	e9 96 fd ff ff       	jmp    40000600 <vprintfmt+0x170>
        switch (ch = *(unsigned char *) fmt++) {
4000086a:	c6 44 24 24 30       	movb   $0x30,0x24(%esp)
4000086f:	89 eb                	mov    %ebp,%ebx
40000871:	e9 89 fc ff ff       	jmp    400004ff <vprintfmt+0x6f>
            padc = '-';
40000876:	c6 44 24 24 2d       	movb   $0x2d,0x24(%esp)
        switch (ch = *(unsigned char *) fmt++) {
4000087b:	89 eb                	mov    %ebp,%ebx
4000087d:	e9 7d fc ff ff       	jmp    400004ff <vprintfmt+0x6f>
            if (width > 0 && padc != '-')
40000882:	84 d2                	test   %dl,%dl
40000884:	75 76                	jne    400008fc <vprintfmt+0x46c>
40000886:	89 6c 24 4c          	mov    %ebp,0x4c(%esp)
                 (ch = *p++) != '\0' && (precision < 0
4000088a:	bb de 12 00 40       	mov    $0x400012de,%ebx
4000088f:	b0 28                	mov    $0x28,%al
40000891:	ba 28 00 00 00       	mov    $0x28,%edx
40000896:	89 cd                	mov    %ecx,%ebp
40000898:	e9 4f fe ff ff       	jmp    400006ec <vprintfmt+0x25c>
                for (width -= strnlen(p, precision); width > 0; width--)
4000089d:	89 4c 24 04          	mov    %ecx,0x4(%esp)
400008a1:	89 1c 24             	mov    %ebx,(%esp)
400008a4:	89 4c 24 2c          	mov    %ecx,0x2c(%esp)
400008a8:	e8 e3 02 00 00       	call   40000b90 <strnlen>
400008ad:	8b 4c 24 2c          	mov    0x2c(%esp),%ecx
400008b1:	29 44 24 14          	sub    %eax,0x14(%esp)
400008b5:	8b 5c 24 14          	mov    0x14(%esp),%ebx
400008b9:	85 db                	test   %ebx,%ebx
400008bb:	7e 29                	jle    400008e6 <vprintfmt+0x456>
                    putch(padc, putdat);
400008bd:	89 6c 24 4c          	mov    %ebp,0x4c(%esp)
400008c1:	8b 6c 24 14          	mov    0x14(%esp),%ebp
400008c5:	0f be 5c 24 24       	movsbl 0x24(%esp),%ebx
400008ca:	89 4c 24 24          	mov    %ecx,0x24(%esp)
400008ce:	89 7c 24 04          	mov    %edi,0x4(%esp)
400008d2:	89 1c 24             	mov    %ebx,(%esp)
400008d5:	ff d6                	call   *%esi
                for (width -= strnlen(p, precision); width > 0; width--)
400008d7:	4d                   	dec    %ebp
400008d8:	75 f4                	jne    400008ce <vprintfmt+0x43e>
400008da:	89 6c 24 14          	mov    %ebp,0x14(%esp)
400008de:	8b 4c 24 24          	mov    0x24(%esp),%ecx
400008e2:	8b 6c 24 4c          	mov    0x4c(%esp),%ebp
                 (ch = *p++) != '\0' && (precision < 0
400008e6:	8b 44 24 20          	mov    0x20(%esp),%eax
400008ea:	0f be 10             	movsbl (%eax),%edx
400008ed:	85 d2                	test   %edx,%edx
400008ef:	89 d0                	mov    %edx,%eax
400008f1:	0f 85 c8 fd ff ff    	jne    400006bf <vprintfmt+0x22f>
400008f7:	e9 24 ff ff ff       	jmp    40000820 <vprintfmt+0x390>
                for (width -= strnlen(p, precision); width > 0; width--)
400008fc:	89 4c 24 04          	mov    %ecx,0x4(%esp)
40000900:	c7 04 24 dd 12 00 40 	movl   $0x400012dd,(%esp)
40000907:	89 4c 24 2c          	mov    %ecx,0x2c(%esp)
4000090b:	e8 80 02 00 00       	call   40000b90 <strnlen>
                p = "(null)";
40000910:	ba dd 12 00 40       	mov    $0x400012dd,%edx
                for (width -= strnlen(p, precision); width > 0; width--)
40000915:	8b 4c 24 2c          	mov    0x2c(%esp),%ecx
                p = "(null)";
40000919:	89 54 24 20          	mov    %edx,0x20(%esp)
                for (width -= strnlen(p, precision); width > 0; width--)
4000091d:	29 44 24 14          	sub    %eax,0x14(%esp)
40000921:	8b 44 24 14          	mov    0x14(%esp),%eax
40000925:	85 c0                	test   %eax,%eax
40000927:	7f 94                	jg     400008bd <vprintfmt+0x42d>
                 (ch = *p++) != '\0' && (precision < 0
40000929:	ba 28 00 00 00       	mov    $0x28,%edx
4000092e:	b0 28                	mov    $0x28,%al
40000930:	e9 8a fd ff ff       	jmp    400006bf <vprintfmt+0x22f>
40000935:	8d 76 00             	lea    0x0(%esi),%esi
40000938:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
4000093f:	00 

40000940 <printfmt>:
{
40000940:	83 ec 10             	sub    $0x10,%esp
    vprintfmt(putch, putdat, fmt, ap);
40000943:	8d 44 24 20          	lea    0x20(%esp),%eax
40000947:	89 44 24 0c          	mov    %eax,0xc(%esp)
4000094b:	8b 44 24 1c          	mov    0x1c(%esp),%eax
4000094f:	89 44 24 08          	mov    %eax,0x8(%esp)
40000953:	8b 44 24 18          	mov    0x18(%esp),%eax
40000957:	89 44 24 04          	mov    %eax,0x4(%esp)
4000095b:	8b 44 24 14          	mov    0x14(%esp),%eax
4000095f:	89 04 24             	mov    %eax,(%esp)
40000962:	e8 29 fb ff ff       	call   40000490 <vprintfmt>
}
40000967:	83 c4 10             	add    $0x10,%esp
4000096a:	c3                   	ret
4000096b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

40000970 <vsprintf>:

int vsprintf(char *buf, const char *fmt, va_list ap)
{
40000970:	83 ec 1c             	sub    $0x1c,%esp
    struct sprintbuf b = { buf, (char *) (intptr_t) ~ 0, 0 };
40000973:	31 d2                	xor    %edx,%edx

    // print the string to the buffer
    vprintfmt((void *) sprintputch, &b, fmt, ap);
40000975:	c7 04 24 70 04 00 40 	movl   $0x40000470,(%esp)
    struct sprintbuf b = { buf, (char *) (intptr_t) ~ 0, 0 };
4000097c:	8b 44 24 20          	mov    0x20(%esp),%eax
40000980:	89 54 24 18          	mov    %edx,0x18(%esp)
40000984:	89 44 24 10          	mov    %eax,0x10(%esp)
40000988:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
4000098d:	89 44 24 14          	mov    %eax,0x14(%esp)
    vprintfmt((void *) sprintputch, &b, fmt, ap);
40000991:	8b 44 24 28          	mov    0x28(%esp),%eax
40000995:	89 44 24 0c          	mov    %eax,0xc(%esp)
40000999:	8b 44 24 24          	mov    0x24(%esp),%eax
4000099d:	89 44 24 08          	mov    %eax,0x8(%esp)
400009a1:	8d 44 24 10          	lea    0x10(%esp),%eax
400009a5:	89 44 24 04          	mov    %eax,0x4(%esp)
400009a9:	e8 e2 fa ff ff       	call   40000490 <vprintfmt>

    // null terminate the buffer
    *b.buf = '\0';
400009ae:	8b 44 24 10          	mov    0x10(%esp),%eax
400009b2:	c6 00 00             	movb   $0x0,(%eax)

    return b.cnt;
}
400009b5:	8b 44 24 18          	mov    0x18(%esp),%eax
400009b9:	83 c4 1c             	add    $0x1c,%esp
400009bc:	c3                   	ret
400009bd:	8d 76 00             	lea    0x0(%esi),%esi

400009c0 <sprintf>:

int sprintf(char *buf, const char *fmt, ...)
{
400009c0:	83 ec 1c             	sub    $0x1c,%esp
    struct sprintbuf b = { buf, (char *) (intptr_t) ~ 0, 0 };
400009c3:	31 d2                	xor    %edx,%edx
    vprintfmt((void *) sprintputch, &b, fmt, ap);
400009c5:	c7 04 24 70 04 00 40 	movl   $0x40000470,(%esp)
    struct sprintbuf b = { buf, (char *) (intptr_t) ~ 0, 0 };
400009cc:	8b 44 24 20          	mov    0x20(%esp),%eax
400009d0:	89 54 24 18          	mov    %edx,0x18(%esp)
400009d4:	89 44 24 10          	mov    %eax,0x10(%esp)
400009d8:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
400009dd:	89 44 24 14          	mov    %eax,0x14(%esp)
    vprintfmt((void *) sprintputch, &b, fmt, ap);
400009e1:	8d 44 24 28          	lea    0x28(%esp),%eax
400009e5:	89 44 24 0c          	mov    %eax,0xc(%esp)
400009e9:	8b 44 24 24          	mov    0x24(%esp),%eax
400009ed:	89 44 24 08          	mov    %eax,0x8(%esp)
400009f1:	8d 44 24 10          	lea    0x10(%esp),%eax
400009f5:	89 44 24 04          	mov    %eax,0x4(%esp)
400009f9:	e8 92 fa ff ff       	call   40000490 <vprintfmt>
    *b.buf = '\0';
400009fe:	8b 44 24 10          	mov    0x10(%esp),%eax
40000a02:	c6 00 00             	movb   $0x0,(%eax)
    va_start(ap, fmt);
    rc = vsprintf(buf, fmt, ap);
    va_end(ap);

    return rc;
}
40000a05:	8b 44 24 18          	mov    0x18(%esp),%eax
40000a09:	83 c4 1c             	add    $0x1c,%esp
40000a0c:	c3                   	ret
40000a0d:	8d 76 00             	lea    0x0(%esi),%esi

40000a10 <vsnprintf>:

int vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
40000a10:	83 ec 1c             	sub    $0x1c,%esp
    struct sprintbuf b = { buf, buf + n - 1, 0 };

    // print the string to the buffer
    vprintfmt((void *) sprintputch, &b, fmt, ap);
40000a13:	c7 04 24 70 04 00 40 	movl   $0x40000470,(%esp)
{
40000a1a:	8b 44 24 20          	mov    0x20(%esp),%eax
    struct sprintbuf b = { buf, buf + n - 1, 0 };
40000a1e:	8b 54 24 24          	mov    0x24(%esp),%edx
40000a22:	89 44 24 10          	mov    %eax,0x10(%esp)
40000a26:	8d 44 10 ff          	lea    -0x1(%eax,%edx,1),%eax
40000a2a:	89 44 24 14          	mov    %eax,0x14(%esp)
40000a2e:	31 c0                	xor    %eax,%eax
40000a30:	89 44 24 18          	mov    %eax,0x18(%esp)
    vprintfmt((void *) sprintputch, &b, fmt, ap);
40000a34:	8b 44 24 2c          	mov    0x2c(%esp),%eax
40000a38:	89 44 24 0c          	mov    %eax,0xc(%esp)
40000a3c:	8b 44 24 28          	mov    0x28(%esp),%eax
40000a40:	89 44 24 08          	mov    %eax,0x8(%esp)
40000a44:	8d 44 24 10          	lea    0x10(%esp),%eax
40000a48:	89 44 24 04          	mov    %eax,0x4(%esp)
40000a4c:	e8 3f fa ff ff       	call   40000490 <vprintfmt>

    // null terminate the buffer
    *b.buf = '\0';
40000a51:	8b 44 24 10          	mov    0x10(%esp),%eax
40000a55:	c6 00 00             	movb   $0x0,(%eax)

    return b.cnt;
}
40000a58:	8b 44 24 18          	mov    0x18(%esp),%eax
40000a5c:	83 c4 1c             	add    $0x1c,%esp
40000a5f:	c3                   	ret

40000a60 <snprintf>:

int snprintf(char *buf, int n, const char *fmt, ...)
{
40000a60:	83 ec 1c             	sub    $0x1c,%esp
    vprintfmt((void *) sprintputch, &b, fmt, ap);
40000a63:	c7 04 24 70 04 00 40 	movl   $0x40000470,(%esp)
{
40000a6a:	8b 44 24 20          	mov    0x20(%esp),%eax
    struct sprintbuf b = { buf, buf + n - 1, 0 };
40000a6e:	8b 54 24 24          	mov    0x24(%esp),%edx
40000a72:	89 44 24 10          	mov    %eax,0x10(%esp)
40000a76:	8d 44 10 ff          	lea    -0x1(%eax,%edx,1),%eax
40000a7a:	89 44 24 14          	mov    %eax,0x14(%esp)
40000a7e:	31 c0                	xor    %eax,%eax
40000a80:	89 44 24 18          	mov    %eax,0x18(%esp)
    vprintfmt((void *) sprintputch, &b, fmt, ap);
40000a84:	8d 44 24 2c          	lea    0x2c(%esp),%eax
40000a88:	89 44 24 0c          	mov    %eax,0xc(%esp)
40000a8c:	8b 44 24 28          	mov    0x28(%esp),%eax
40000a90:	89 44 24 08          	mov    %eax,0x8(%esp)
40000a94:	8d 44 24 10          	lea    0x10(%esp),%eax
40000a98:	89 44 24 04          	mov    %eax,0x4(%esp)
40000a9c:	e8 ef f9 ff ff       	call   40000490 <vprintfmt>
    *b.buf = '\0';
40000aa1:	8b 44 24 10          	mov    0x10(%esp),%eax
40000aa5:	c6 00 00             	movb   $0x0,(%eax)
    va_start(ap, fmt);
    rc = vsnprintf(buf, n, fmt, ap);
    va_end(ap);

    return rc;
}
40000aa8:	8b 44 24 18          	mov    0x18(%esp),%eax
40000aac:	83 c4 1c             	add    $0x1c,%esp
40000aaf:	c3                   	ret

40000ab0 <spawn>:
#include <proc.h>
#include <syscall.h>
#include <types.h>

pid_t spawn(uintptr_t exec, unsigned int quota)
{
40000ab0:	53                   	push   %ebx
    asm volatile ("int %2"
40000ab1:	b8 01 00 00 00       	mov    $0x1,%eax
40000ab6:	8b 4c 24 0c          	mov    0xc(%esp),%ecx
40000aba:	8b 5c 24 08          	mov    0x8(%esp),%ebx
40000abe:	cd 30                	int    $0x30
    return errno ? -1 : pid;
40000ac0:	85 c0                	test   %eax,%eax
40000ac2:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
40000ac7:	0f 44 c3             	cmove  %ebx,%eax
    return sys_spawn(exec, quota);
}
40000aca:	5b                   	pop    %ebx
40000acb:	c3                   	ret
40000acc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

40000ad0 <yield>:
    asm volatile ("int %0"
40000ad0:	b8 02 00 00 00       	mov    $0x2,%eax
40000ad5:	cd 30                	int    $0x30

void yield(void)
{
    sys_yield();
}
40000ad7:	c3                   	ret
40000ad8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000adf:	00 

40000ae0 <produce>:
}

static gcc_inline void sys_produce(void)
{
    asm volatile ("int %0"
40000ae0:	b8 0d 00 00 00       	mov    $0xd,%eax
40000ae5:	cd 30                	int    $0x30

void produce(void)
{
    sys_produce();
}
40000ae7:	c3                   	ret
40000ae8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000aef:	00 

40000af0 <consume>:
                  : "cc", "memory");
}

static gcc_inline void sys_consume(void)
{
    asm volatile ("int %0"
40000af0:	b8 0e 00 00 00       	mov    $0xe,%eax
40000af5:	cd 30                	int    $0x30

void consume(void)
{
    sys_consume();
}
40000af7:	c3                   	ret
40000af8:	66 90                	xchg   %ax,%ax
40000afa:	66 90                	xchg   %ax,%ax
40000afc:	66 90                	xchg   %ax,%ax
40000afe:	66 90                	xchg   %ax,%ax

40000b00 <spinlock_init>:
    return result;
}

void spinlock_init(spinlock_t *lk)
{
    *lk = 0;
40000b00:	8b 44 24 04          	mov    0x4(%esp),%eax
40000b04:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
}
40000b0a:	c3                   	ret
40000b0b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

40000b10 <spinlock_acquire>:

void spinlock_acquire(spinlock_t *lk)
{
40000b10:	8b 54 24 04          	mov    0x4(%esp),%edx
    asm volatile ("lock; xchgl %0, %1"
40000b14:	b8 01 00 00 00       	mov    $0x1,%eax
40000b19:	f0 87 02             	lock xchg %eax,(%edx)
    while (xchg(lk, 1) != 0)
40000b1c:	85 c0                	test   %eax,%eax
40000b1e:	74 0e                	je     40000b2e <spinlock_acquire+0x1e>
        asm volatile ("pause");
40000b20:	f3 90                	pause
    asm volatile ("lock; xchgl %0, %1"
40000b22:	b8 01 00 00 00       	mov    $0x1,%eax
40000b27:	f0 87 02             	lock xchg %eax,(%edx)
    while (xchg(lk, 1) != 0)
40000b2a:	85 c0                	test   %eax,%eax
40000b2c:	75 f2                	jne    40000b20 <spinlock_acquire+0x10>
}
40000b2e:	c3                   	ret
40000b2f:	90                   	nop

40000b30 <spinlock_release>:

// Release the lock.
void spinlock_release(spinlock_t *lk)
{
40000b30:	8b 54 24 04          	mov    0x4(%esp),%edx
}

// Check whether this cpu is holding the lock.
bool spinlock_holding(spinlock_t *lk)
{
    return *lk;
40000b34:	8b 02                	mov    (%edx),%eax
    if (spinlock_holding(lk) == FALSE)
40000b36:	84 c0                	test   %al,%al
40000b38:	74 05                	je     40000b3f <spinlock_release+0xf>
    asm volatile ("lock; xchgl %0, %1"
40000b3a:	31 c0                	xor    %eax,%eax
40000b3c:	f0 87 02             	lock xchg %eax,(%edx)
}
40000b3f:	c3                   	ret

40000b40 <spinlock_holding>:
    return *lk;
40000b40:	8b 44 24 04          	mov    0x4(%esp),%eax
40000b44:	8b 00                	mov    (%eax),%eax
}
40000b46:	c3                   	ret
40000b47:	66 90                	xchg   %ax,%ax
40000b49:	66 90                	xchg   %ax,%ax
40000b4b:	66 90                	xchg   %ax,%ax
40000b4d:	66 90                	xchg   %ax,%ax
40000b4f:	66 90                	xchg   %ax,%ax
40000b51:	66 90                	xchg   %ax,%ax
40000b53:	66 90                	xchg   %ax,%ax
40000b55:	66 90                	xchg   %ax,%ax
40000b57:	66 90                	xchg   %ax,%ax
40000b59:	66 90                	xchg   %ax,%ax
40000b5b:	66 90                	xchg   %ax,%ax
40000b5d:	66 90                	xchg   %ax,%ax
40000b5f:	90                   	nop

40000b60 <strlen>:
#include <string.h>
#include <types.h>

int strlen(const char *s)
{
40000b60:	8b 54 24 04          	mov    0x4(%esp),%edx
    int n;

    for (n = 0; *s != '\0'; s++)
40000b64:	31 c0                	xor    %eax,%eax
40000b66:	80 3a 00             	cmpb   $0x0,(%edx)
40000b69:	74 15                	je     40000b80 <strlen+0x20>
40000b6b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
        n++;
40000b70:	40                   	inc    %eax
    for (n = 0; *s != '\0'; s++)
40000b71:	80 3c 02 00          	cmpb   $0x0,(%edx,%eax,1)
40000b75:	75 f9                	jne    40000b70 <strlen+0x10>
40000b77:	c3                   	ret
40000b78:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000b7f:	00 
    return n;
}
40000b80:	c3                   	ret
40000b81:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
40000b88:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000b8f:	00 

40000b90 <strnlen>:

int strnlen(const char *s, size_t size)
{
40000b90:	8b 54 24 08          	mov    0x8(%esp),%edx
    int n;

    for (n = 0; size > 0 && *s != '\0'; s++, size--)
40000b94:	31 c0                	xor    %eax,%eax
{
40000b96:	8b 4c 24 04          	mov    0x4(%esp),%ecx
    for (n = 0; size > 0 && *s != '\0'; s++, size--)
40000b9a:	85 d2                	test   %edx,%edx
40000b9c:	75 07                	jne    40000ba5 <strnlen+0x15>
40000b9e:	c3                   	ret
40000b9f:	90                   	nop
        n++;
40000ba0:	40                   	inc    %eax
    for (n = 0; size > 0 && *s != '\0'; s++, size--)
40000ba1:	39 c2                	cmp    %eax,%edx
40000ba3:	74 0b                	je     40000bb0 <strnlen+0x20>
40000ba5:	80 3c 01 00          	cmpb   $0x0,(%ecx,%eax,1)
40000ba9:	75 f5                	jne    40000ba0 <strnlen+0x10>
40000bab:	c3                   	ret
40000bac:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    return n;
}
40000bb0:	c3                   	ret
40000bb1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
40000bb8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000bbf:	00 

40000bc0 <strcpy>:

char *strcpy(char *dst, const char *src)
{
40000bc0:	53                   	push   %ebx
    char *ret;

    ret = dst;
    while ((*dst++ = *src++) != '\0')
40000bc1:	31 c0                	xor    %eax,%eax
{
40000bc3:	8b 4c 24 08          	mov    0x8(%esp),%ecx
40000bc7:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
40000bcb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    while ((*dst++ = *src++) != '\0')
40000bd0:	0f b6 14 03          	movzbl (%ebx,%eax,1),%edx
40000bd4:	88 14 01             	mov    %dl,(%ecx,%eax,1)
40000bd7:	40                   	inc    %eax
40000bd8:	84 d2                	test   %dl,%dl
40000bda:	75 f4                	jne    40000bd0 <strcpy+0x10>
        /* do nothing */ ;
    return ret;
}
40000bdc:	5b                   	pop    %ebx
40000bdd:	89 c8                	mov    %ecx,%eax
40000bdf:	c3                   	ret

40000be0 <strncpy>:

char *strncpy(char *dst, const char *src, size_t size)
{
40000be0:	56                   	push   %esi
40000be1:	53                   	push   %ebx
40000be2:	8b 5c 24 14          	mov    0x14(%esp),%ebx
40000be6:	8b 74 24 0c          	mov    0xc(%esp),%esi
40000bea:	8b 54 24 10          	mov    0x10(%esp),%edx
    size_t i;
    char *ret;

    ret = dst;
    for (i = 0; i < size; i++) {
40000bee:	85 db                	test   %ebx,%ebx
40000bf0:	74 1f                	je     40000c11 <strncpy+0x31>
40000bf2:	01 f3                	add    %esi,%ebx
40000bf4:	89 f0                	mov    %esi,%eax
40000bf6:	66 90                	xchg   %ax,%ax
40000bf8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000bff:	00 
        *dst++ = *src;
40000c00:	0f b6 0a             	movzbl (%edx),%ecx
40000c03:	40                   	inc    %eax
40000c04:	88 48 ff             	mov    %cl,-0x1(%eax)
        // If strlen(src) < size, null-pad 'dst' out to 'size' chars
        if (*src != '\0')
            src++;
40000c07:	80 f9 01             	cmp    $0x1,%cl
40000c0a:	83 da ff             	sbb    $0xffffffff,%edx
    for (i = 0; i < size; i++) {
40000c0d:	39 c3                	cmp    %eax,%ebx
40000c0f:	75 ef                	jne    40000c00 <strncpy+0x20>
    }
    return ret;
}
40000c11:	5b                   	pop    %ebx
40000c12:	89 f0                	mov    %esi,%eax
40000c14:	5e                   	pop    %esi
40000c15:	c3                   	ret
40000c16:	66 90                	xchg   %ax,%ax
40000c18:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000c1f:	00 

40000c20 <strlcpy>:

size_t strlcpy(char *dst, const char *src, size_t size)
{
40000c20:	53                   	push   %ebx
40000c21:	8b 44 24 10          	mov    0x10(%esp),%eax
40000c25:	8b 4c 24 0c          	mov    0xc(%esp),%ecx
    char *dst_in;

    dst_in = dst;
    if (size > 0) {
40000c29:	85 c0                	test   %eax,%eax
40000c2b:	74 2d                	je     40000c5a <strlcpy+0x3a>
        while (--size > 0 && *src != '\0')
40000c2d:	48                   	dec    %eax
40000c2e:	8b 54 24 08          	mov    0x8(%esp),%edx
40000c32:	74 23                	je     40000c57 <strlcpy+0x37>
40000c34:	8d 1c 10             	lea    (%eax,%edx,1),%ebx
40000c37:	eb 0f                	jmp    40000c48 <strlcpy+0x28>
40000c39:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
            *dst++ = *src++;
40000c40:	88 02                	mov    %al,(%edx)
40000c42:	42                   	inc    %edx
40000c43:	41                   	inc    %ecx
        while (--size > 0 && *src != '\0')
40000c44:	39 da                	cmp    %ebx,%edx
40000c46:	74 07                	je     40000c4f <strlcpy+0x2f>
40000c48:	0f b6 01             	movzbl (%ecx),%eax
40000c4b:	84 c0                	test   %al,%al
40000c4d:	75 f1                	jne    40000c40 <strlcpy+0x20>
        *dst = '\0';
    }
    return dst - dst_in;
40000c4f:	8b 4c 24 08          	mov    0x8(%esp),%ecx
40000c53:	89 d0                	mov    %edx,%eax
40000c55:	29 c8                	sub    %ecx,%eax
        *dst = '\0';
40000c57:	c6 02 00             	movb   $0x0,(%edx)
}
40000c5a:	5b                   	pop    %ebx
40000c5b:	c3                   	ret
40000c5c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

40000c60 <strcmp>:

int strcmp(const char *p, const char *q)
{
40000c60:	53                   	push   %ebx
40000c61:	8b 54 24 08          	mov    0x8(%esp),%edx
40000c65:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
    while (*p && *p == *q)
40000c69:	0f b6 02             	movzbl (%edx),%eax
40000c6c:	84 c0                	test   %al,%al
40000c6e:	75 1a                	jne    40000c8a <strcmp+0x2a>
40000c70:	eb 26                	jmp    40000c98 <strcmp+0x38>
40000c72:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
40000c78:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000c7f:	00 
40000c80:	0f b6 42 01          	movzbl 0x1(%edx),%eax
        p++, q++;
40000c84:	42                   	inc    %edx
40000c85:	43                   	inc    %ebx
    while (*p && *p == *q)
40000c86:	84 c0                	test   %al,%al
40000c88:	74 0e                	je     40000c98 <strcmp+0x38>
40000c8a:	0f b6 0b             	movzbl (%ebx),%ecx
40000c8d:	38 c1                	cmp    %al,%cl
40000c8f:	74 ef                	je     40000c80 <strcmp+0x20>
    return (int) ((unsigned char) *p - (unsigned char) *q);
}
40000c91:	5b                   	pop    %ebx
    return (int) ((unsigned char) *p - (unsigned char) *q);
40000c92:	29 c8                	sub    %ecx,%eax
}
40000c94:	c3                   	ret
40000c95:	8d 76 00             	lea    0x0(%esi),%esi
    return (int) ((unsigned char) *p - (unsigned char) *q);
40000c98:	0f b6 0b             	movzbl (%ebx),%ecx
40000c9b:	31 c0                	xor    %eax,%eax
}
40000c9d:	5b                   	pop    %ebx
    return (int) ((unsigned char) *p - (unsigned char) *q);
40000c9e:	29 c8                	sub    %ecx,%eax
}
40000ca0:	c3                   	ret
40000ca1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
40000ca8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000caf:	00 

40000cb0 <strncmp>:

int strncmp(const char *p, const char *q, size_t n)
{
40000cb0:	53                   	push   %ebx
40000cb1:	8b 54 24 10          	mov    0x10(%esp),%edx
40000cb5:	8b 44 24 08          	mov    0x8(%esp),%eax
40000cb9:	8b 4c 24 0c          	mov    0xc(%esp),%ecx
    while (n > 0 && *p && *p == *q)
40000cbd:	85 d2                	test   %edx,%edx
40000cbf:	75 11                	jne    40000cd2 <strncmp+0x22>
40000cc1:	eb 25                	jmp    40000ce8 <strncmp+0x38>
40000cc3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
40000cc8:	3a 19                	cmp    (%ecx),%bl
40000cca:	75 0d                	jne    40000cd9 <strncmp+0x29>
        n--, p++, q++;
40000ccc:	40                   	inc    %eax
40000ccd:	41                   	inc    %ecx
    while (n > 0 && *p && *p == *q)
40000cce:	4a                   	dec    %edx
40000ccf:	90                   	nop
40000cd0:	74 16                	je     40000ce8 <strncmp+0x38>
40000cd2:	0f b6 18             	movzbl (%eax),%ebx
40000cd5:	84 db                	test   %bl,%bl
40000cd7:	75 ef                	jne    40000cc8 <strncmp+0x18>
    if (n == 0)
        return 0;
    else
        return (int) ((unsigned char) *p - (unsigned char) *q);
40000cd9:	0f b6 00             	movzbl (%eax),%eax
40000cdc:	0f b6 11             	movzbl (%ecx),%edx
}
40000cdf:	5b                   	pop    %ebx
        return (int) ((unsigned char) *p - (unsigned char) *q);
40000ce0:	29 d0                	sub    %edx,%eax
}
40000ce2:	c3                   	ret
40000ce3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
40000ce8:	5b                   	pop    %ebx
        return 0;
40000ce9:	31 c0                	xor    %eax,%eax
}
40000ceb:	c3                   	ret
40000cec:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

40000cf0 <strchr>:

char *strchr(const char *s, char c)
{
40000cf0:	8b 44 24 04          	mov    0x4(%esp),%eax
40000cf4:	0f b6 4c 24 08       	movzbl 0x8(%esp),%ecx
    for (; *s; s++)
40000cf9:	0f b6 10             	movzbl (%eax),%edx
40000cfc:	84 d2                	test   %dl,%dl
40000cfe:	75 19                	jne    40000d19 <strchr+0x29>
40000d00:	eb 1e                	jmp    40000d20 <strchr+0x30>
40000d02:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
40000d08:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000d0f:	00 
40000d10:	0f b6 50 01          	movzbl 0x1(%eax),%edx
40000d14:	40                   	inc    %eax
40000d15:	84 d2                	test   %dl,%dl
40000d17:	74 07                	je     40000d20 <strchr+0x30>
        if (*s == c)
40000d19:	38 d1                	cmp    %dl,%cl
40000d1b:	75 f3                	jne    40000d10 <strchr+0x20>
            return (char *) s;
    return 0;
}
40000d1d:	c3                   	ret
40000d1e:	66 90                	xchg   %ax,%ax
    return 0;
40000d20:	31 c0                	xor    %eax,%eax
40000d22:	c3                   	ret
40000d23:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
40000d28:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000d2f:	00 

40000d30 <strfind>:

char *strfind(const char *s, char c)
{
40000d30:	8b 44 24 04          	mov    0x4(%esp),%eax
40000d34:	0f b6 4c 24 08       	movzbl 0x8(%esp),%ecx
    for (; *s; s++)
40000d39:	0f b6 10             	movzbl (%eax),%edx
40000d3c:	84 d2                	test   %dl,%dl
40000d3e:	75 19                	jne    40000d59 <strfind+0x29>
40000d40:	c3                   	ret
40000d41:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
40000d48:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000d4f:	00 
40000d50:	0f b6 50 01          	movzbl 0x1(%eax),%edx
40000d54:	40                   	inc    %eax
40000d55:	84 d2                	test   %dl,%dl
40000d57:	74 04                	je     40000d5d <strfind+0x2d>
        if (*s == c)
40000d59:	38 d1                	cmp    %dl,%cl
40000d5b:	75 f3                	jne    40000d50 <strfind+0x20>
            break;
    return (char *) s;
}
40000d5d:	c3                   	ret
40000d5e:	66 90                	xchg   %ax,%ax

40000d60 <strtol>:

long strtol(const char *s, char **endptr, int base)
{
40000d60:	57                   	push   %edi
40000d61:	56                   	push   %esi
40000d62:	53                   	push   %ebx
40000d63:	8b 4c 24 10          	mov    0x10(%esp),%ecx
40000d67:	8b 74 24 18          	mov    0x18(%esp),%esi
    int neg = 0;
    long val = 0;

    // gobble initial whitespace
    while (*s == ' ' || *s == '\t')
40000d6b:	0f b6 01             	movzbl (%ecx),%eax
40000d6e:	3c 09                	cmp    $0x9,%al
40000d70:	74 0e                	je     40000d80 <strtol+0x20>
40000d72:	3c 20                	cmp    $0x20,%al
40000d74:	75 17                	jne    40000d8d <strtol+0x2d>
40000d76:	66 90                	xchg   %ax,%ax
40000d78:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000d7f:	00 
40000d80:	0f b6 41 01          	movzbl 0x1(%ecx),%eax
        s++;
40000d84:	41                   	inc    %ecx
    while (*s == ' ' || *s == '\t')
40000d85:	3c 20                	cmp    $0x20,%al
40000d87:	74 f7                	je     40000d80 <strtol+0x20>
40000d89:	3c 09                	cmp    $0x9,%al
40000d8b:	74 f3                	je     40000d80 <strtol+0x20>

    // plus/minus sign
    if (*s == '+')
40000d8d:	3c 2b                	cmp    $0x2b,%al
40000d8f:	0f 84 ab 00 00 00    	je     40000e40 <strtol+0xe0>
        s++;
    else if (*s == '-')
        s++, neg = 1;
40000d95:	8d 51 01             	lea    0x1(%ecx),%edx
    int neg = 0;
40000d98:	31 ff                	xor    %edi,%edi
        s++, neg = 1;
40000d9a:	3c 2d                	cmp    $0x2d,%al
40000d9c:	b8 01 00 00 00       	mov    $0x1,%eax
40000da1:	0f 44 ca             	cmove  %edx,%ecx
40000da4:	0f 44 f8             	cmove  %eax,%edi

    // hex or octal base prefix
    if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
40000da7:	f7 c6 ef ff ff ff    	test   $0xffffffef,%esi
40000dad:	75 14                	jne    40000dc3 <strtol+0x63>
40000daf:	80 39 30             	cmpb   $0x30,(%ecx)
40000db2:	0f 84 98 00 00 00    	je     40000e50 <strtol+0xf0>
        s += 2, base = 16;
    else if (base == 0 && s[0] == '0')
40000db8:	83 fe 01             	cmp    $0x1,%esi
40000dbb:	19 f6                	sbb    %esi,%esi
40000dbd:	83 e6 fa             	and    $0xfffffffa,%esi
40000dc0:	83 c6 10             	add    $0x10,%esi
40000dc3:	31 c0                	xor    %eax,%eax
40000dc5:	eb 26                	jmp    40000ded <strtol+0x8d>
40000dc7:	eb 17                	jmp    40000de0 <strtol+0x80>
40000dc9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
40000dd0:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000dd7:	00 
40000dd8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000ddf:	00 
    // digits
    while (1) {
        int dig;

        if (*s >= '0' && *s <= '9')
            dig = *s - '0';
40000de0:	0f be d2             	movsbl %dl,%edx
            dig = *s - 'a' + 10;
        else if (*s >= 'A' && *s <= 'Z')
            dig = *s - 'A' + 10;
        else
            break;
        if (dig >= base)
40000de3:	39 f2                	cmp    %esi,%edx
40000de5:	7d 27                	jge    40000e0e <strtol+0xae>
            break;
        s++, val = (val * base) + dig;
40000de7:	0f af c6             	imul   %esi,%eax
40000dea:	41                   	inc    %ecx
40000deb:	01 d0                	add    %edx,%eax
        if (*s >= '0' && *s <= '9')
40000ded:	0f be 19             	movsbl (%ecx),%ebx
40000df0:	88 da                	mov    %bl,%dl
40000df2:	80 ea 30             	sub    $0x30,%dl
40000df5:	80 fa 09             	cmp    $0x9,%dl
40000df8:	76 e6                	jbe    40000de0 <strtol+0x80>
        else if (*s >= 'a' && *s <= 'z')
40000dfa:	88 da                	mov    %bl,%dl
40000dfc:	80 ea 61             	sub    $0x61,%dl
40000dff:	80 fa 19             	cmp    $0x19,%dl
40000e02:	77 2c                	ja     40000e30 <strtol+0xd0>
            dig = *s - 'a' + 10;
40000e04:	0f be d3             	movsbl %bl,%edx
40000e07:	83 ea 57             	sub    $0x57,%edx
        if (dig >= base)
40000e0a:	39 f2                	cmp    %esi,%edx
40000e0c:	7c d9                	jl     40000de7 <strtol+0x87>
        // we don't properly detect overflow!
    }

    if (endptr)
40000e0e:	8b 54 24 14          	mov    0x14(%esp),%edx
40000e12:	85 d2                	test   %edx,%edx
40000e14:	74 06                	je     40000e1c <strtol+0xbc>
        *endptr = (char *) s;
40000e16:	8b 74 24 14          	mov    0x14(%esp),%esi
40000e1a:	89 0e                	mov    %ecx,(%esi)
    return (neg ? -val : val);
}
40000e1c:	5b                   	pop    %ebx
    return (neg ? -val : val);
40000e1d:	89 c2                	mov    %eax,%edx
40000e1f:	f7 da                	neg    %edx
40000e21:	85 ff                	test   %edi,%edi
40000e23:	0f 45 c2             	cmovne %edx,%eax
}
40000e26:	5e                   	pop    %esi
40000e27:	5f                   	pop    %edi
40000e28:	c3                   	ret
40000e29:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        else if (*s >= 'A' && *s <= 'Z')
40000e30:	88 da                	mov    %bl,%dl
40000e32:	80 ea 41             	sub    $0x41,%dl
40000e35:	80 fa 19             	cmp    $0x19,%dl
40000e38:	77 d4                	ja     40000e0e <strtol+0xae>
            dig = *s - 'A' + 10;
40000e3a:	8d 53 c9             	lea    -0x37(%ebx),%edx
40000e3d:	eb a4                	jmp    40000de3 <strtol+0x83>
40000e3f:	90                   	nop
        s++;
40000e40:	41                   	inc    %ecx
    int neg = 0;
40000e41:	31 ff                	xor    %edi,%edi
40000e43:	e9 5f ff ff ff       	jmp    40000da7 <strtol+0x47>
40000e48:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000e4f:	00 
    if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
40000e50:	80 79 01 78          	cmpb   $0x78,0x1(%ecx)
40000e54:	74 19                	je     40000e6f <strtol+0x10f>
    else if (base == 0 && s[0] == '0')
40000e56:	85 f6                	test   %esi,%esi
40000e58:	74 0a                	je     40000e64 <strtol+0x104>
40000e5a:	be 10 00 00 00       	mov    $0x10,%esi
40000e5f:	e9 5f ff ff ff       	jmp    40000dc3 <strtol+0x63>
        s++, base = 8;
40000e64:	41                   	inc    %ecx
40000e65:	be 08 00 00 00       	mov    $0x8,%esi
40000e6a:	e9 54 ff ff ff       	jmp    40000dc3 <strtol+0x63>
        s += 2, base = 16;
40000e6f:	83 c1 02             	add    $0x2,%ecx
40000e72:	be 10 00 00 00       	mov    $0x10,%esi
40000e77:	e9 47 ff ff ff       	jmp    40000dc3 <strtol+0x63>
40000e7c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

40000e80 <memset>:

void *memset(void *v, int c, size_t n)
{
40000e80:	57                   	push   %edi
40000e81:	8b 4c 24 10          	mov    0x10(%esp),%ecx
40000e85:	8b 54 24 08          	mov    0x8(%esp),%edx
    if (n == 0)
40000e89:	85 c9                	test   %ecx,%ecx
40000e8b:	74 1b                	je     40000ea8 <memset+0x28>
        return v;
    if ((int) v % 4 == 0 && n % 4 == 0) {
40000e8d:	89 d0                	mov    %edx,%eax
40000e8f:	09 c8                	or     %ecx,%eax
40000e91:	a8 03                	test   $0x3,%al
40000e93:	75 1b                	jne    40000eb0 <memset+0x30>
        c &= 0xFF;
40000e95:	0f b6 44 24 0c       	movzbl 0xc(%esp),%eax
        c = (c << 24) | (c << 16) | (c << 8) | c;
        asm volatile ("cld; rep stosl\n"
                      :: "D" (v), "a" (c), "c" (n / 4)
40000e9a:	c1 e9 02             	shr    $0x2,%ecx
        asm volatile ("cld; rep stosl\n"
40000e9d:	89 d7                	mov    %edx,%edi
40000e9f:	69 c0 01 01 01 01    	imul   $0x1010101,%eax,%eax
40000ea5:	fc                   	cld
40000ea6:	f3 ab                	rep stos %eax,%es:(%edi)
    } else
        asm volatile ("cld; rep stosb\n"
                      :: "D" (v), "a" (c), "c" (n)
                      : "cc", "memory");
    return v;
}
40000ea8:	5f                   	pop    %edi
40000ea9:	89 d0                	mov    %edx,%eax
40000eab:	c3                   	ret
40000eac:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        asm volatile ("cld; rep stosb\n"
40000eb0:	8b 44 24 0c          	mov    0xc(%esp),%eax
40000eb4:	89 d7                	mov    %edx,%edi
40000eb6:	fc                   	cld
40000eb7:	f3 aa                	rep stos %al,%es:(%edi)
}
40000eb9:	5f                   	pop    %edi
40000eba:	89 d0                	mov    %edx,%eax
40000ebc:	c3                   	ret
40000ebd:	8d 76 00             	lea    0x0(%esi),%esi

40000ec0 <memmove>:

void *memmove(void *dst, const void *src, size_t n)
{
40000ec0:	83 ec 0c             	sub    $0xc,%esp
40000ec3:	8b 44 24 10          	mov    0x10(%esp),%eax
40000ec7:	89 1c 24             	mov    %ebx,(%esp)
40000eca:	8b 54 24 14          	mov    0x14(%esp),%edx
40000ece:	89 74 24 04          	mov    %esi,0x4(%esp)
40000ed2:	8b 4c 24 18          	mov    0x18(%esp),%ecx
40000ed6:	89 7c 24 08          	mov    %edi,0x8(%esp)
    const char *s;
    char *d;

    s = src;
    d = dst;
    if (s < d && s + n > d) {
40000eda:	39 c2                	cmp    %eax,%edx
40000edc:	73 32                	jae    40000f10 <memmove+0x50>
40000ede:	8d 1c 0a             	lea    (%edx,%ecx,1),%ebx
40000ee1:	39 d8                	cmp    %ebx,%eax
40000ee3:	73 2b                	jae    40000f10 <memmove+0x50>
        s += n;
        d += n;
        if ((int) s % 4 == 0 && (int) d % 4 == 0 && n % 4 == 0)
40000ee5:	8d 34 08             	lea    (%eax,%ecx,1),%esi
40000ee8:	09 ce                	or     %ecx,%esi
40000eea:	09 de                	or     %ebx,%esi
40000eec:	83 e6 03             	and    $0x3,%esi
40000eef:	74 57                	je     40000f48 <memmove+0x88>
            asm volatile ("std; rep movsl\n"
                          :: "D" (d - 4), "S" (s - 4), "c" (n / 4)
                          : "cc", "memory");
        else
            asm volatile ("std; rep movsb\n"
40000ef1:	8d 7c 08 ff          	lea    -0x1(%eax,%ecx,1),%edi
40000ef5:	8d 73 ff             	lea    -0x1(%ebx),%esi
40000ef8:	fd                   	std
40000ef9:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
                          :: "D" (d - 1), "S" (s - 1), "c" (n)
                          : "cc", "memory");
        // Some versions of GCC rely on DF being clear
        asm volatile ("cld" ::: "cc");
40000efb:	fc                   	cld
            asm volatile ("cld; rep movsb\n"
                          :: "D" (d), "S" (s), "c" (n)
                          : "cc", "memory");
    }
    return dst;
}
40000efc:	8b 1c 24             	mov    (%esp),%ebx
40000eff:	8b 74 24 04          	mov    0x4(%esp),%esi
40000f03:	8b 7c 24 08          	mov    0x8(%esp),%edi
40000f07:	83 c4 0c             	add    $0xc,%esp
40000f0a:	c3                   	ret
40000f0b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
        if ((int) s % 4 == 0 && (int) d % 4 == 0 && n % 4 == 0)
40000f10:	89 c3                	mov    %eax,%ebx
40000f12:	09 cb                	or     %ecx,%ebx
40000f14:	09 d3                	or     %edx,%ebx
40000f16:	f6 c3 03             	test   $0x3,%bl
40000f19:	74 1d                	je     40000f38 <memmove+0x78>
            asm volatile ("cld; rep movsb\n"
40000f1b:	89 c7                	mov    %eax,%edi
40000f1d:	89 d6                	mov    %edx,%esi
40000f1f:	fc                   	cld
40000f20:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
}
40000f22:	8b 1c 24             	mov    (%esp),%ebx
40000f25:	8b 74 24 04          	mov    0x4(%esp),%esi
40000f29:	8b 7c 24 08          	mov    0x8(%esp),%edi
40000f2d:	83 c4 0c             	add    $0xc,%esp
40000f30:	c3                   	ret
40000f31:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
                          :: "D" (d), "S" (s), "c" (n / 4)
40000f38:	c1 e9 02             	shr    $0x2,%ecx
            asm volatile ("cld; rep movsl\n"
40000f3b:	89 c7                	mov    %eax,%edi
40000f3d:	89 d6                	mov    %edx,%esi
40000f3f:	fc                   	cld
40000f40:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
40000f42:	eb de                	jmp    40000f22 <memmove+0x62>
40000f44:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
            asm volatile ("std; rep movsl\n"
40000f48:	8d 7c 08 fc          	lea    -0x4(%eax,%ecx,1),%edi
40000f4c:	8d 73 fc             	lea    -0x4(%ebx),%esi
                          :: "D" (d - 4), "S" (s - 4), "c" (n / 4)
40000f4f:	c1 e9 02             	shr    $0x2,%ecx
            asm volatile ("std; rep movsl\n"
40000f52:	fd                   	std
40000f53:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
40000f55:	eb a4                	jmp    40000efb <memmove+0x3b>
40000f57:	90                   	nop
40000f58:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000f5f:	00 

40000f60 <memcpy>:

void *memcpy(void *dst, const void *src, size_t n)
{
    return memmove(dst, src, n);
40000f60:	e9 5b ff ff ff       	jmp    40000ec0 <memmove>
40000f65:	8d 76 00             	lea    0x0(%esi),%esi
40000f68:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000f6f:	00 

40000f70 <memcmp>:
}

int memcmp(const void *v1, const void *v2, size_t n)
{
40000f70:	83 ec 08             	sub    $0x8,%esp
40000f73:	89 74 24 04          	mov    %esi,0x4(%esp)
40000f77:	8b 4c 24 14          	mov    0x14(%esp),%ecx
40000f7b:	8b 44 24 0c          	mov    0xc(%esp),%eax
40000f7f:	8b 54 24 10          	mov    0x10(%esp),%edx
    const uint8_t *s1 = (const uint8_t *) v1;
    const uint8_t *s2 = (const uint8_t *) v2;

    while (n-- > 0) {
40000f83:	85 c9                	test   %ecx,%ecx
40000f85:	8d 34 08             	lea    (%eax,%ecx,1),%esi
40000f88:	74 29                	je     40000fb3 <memcmp+0x43>
40000f8a:	89 1c 24             	mov    %ebx,(%esp)
40000f8d:	eb 07                	jmp    40000f96 <memcmp+0x26>
40000f8f:	90                   	nop
        if (*s1 != *s2)
            return (int) *s1 - (int) *s2;
        s1++, s2++;
40000f90:	40                   	inc    %eax
40000f91:	42                   	inc    %edx
    while (n-- > 0) {
40000f92:	39 f0                	cmp    %esi,%eax
40000f94:	74 1a                	je     40000fb0 <memcmp+0x40>
        if (*s1 != *s2)
40000f96:	0f b6 08             	movzbl (%eax),%ecx
40000f99:	0f b6 1a             	movzbl (%edx),%ebx
40000f9c:	38 d9                	cmp    %bl,%cl
40000f9e:	74 f0                	je     40000f90 <memcmp+0x20>
            return (int) *s1 - (int) *s2;
40000fa0:	0f b6 c1             	movzbl %cl,%eax
    }

    return 0;
}
40000fa3:	8b 74 24 04          	mov    0x4(%esp),%esi
            return (int) *s1 - (int) *s2;
40000fa7:	29 d8                	sub    %ebx,%eax
40000fa9:	8b 1c 24             	mov    (%esp),%ebx
}
40000fac:	83 c4 08             	add    $0x8,%esp
40000faf:	c3                   	ret
40000fb0:	8b 1c 24             	mov    (%esp),%ebx
40000fb3:	8b 74 24 04          	mov    0x4(%esp),%esi
    return 0;
40000fb7:	31 c0                	xor    %eax,%eax
}
40000fb9:	83 c4 08             	add    $0x8,%esp
40000fbc:	c3                   	ret
40000fbd:	8d 76 00             	lea    0x0(%esi),%esi

40000fc0 <memchr>:

void *memchr(const void *s, int c, size_t n)
{
40000fc0:	8b 44 24 04          	mov    0x4(%esp),%eax
    const void *ends = (const char *) s + n;
40000fc4:	8b 54 24 0c          	mov    0xc(%esp),%edx
    for (; s < ends; s++)
        if (*(const unsigned char *) s == (unsigned char) c)
40000fc8:	0f b6 4c 24 08       	movzbl 0x8(%esp),%ecx
    const void *ends = (const char *) s + n;
40000fcd:	01 c2                	add    %eax,%edx
    for (; s < ends; s++)
40000fcf:	39 d0                	cmp    %edx,%eax
40000fd1:	72 12                	jb     40000fe5 <memchr+0x25>
40000fd3:	eb 1b                	jmp    40000ff0 <memchr+0x30>
40000fd5:	8d 76 00             	lea    0x0(%esi),%esi
40000fd8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000fdf:	00 
40000fe0:	40                   	inc    %eax
40000fe1:	39 c2                	cmp    %eax,%edx
40000fe3:	74 0b                	je     40000ff0 <memchr+0x30>
        if (*(const unsigned char *) s == (unsigned char) c)
40000fe5:	38 08                	cmp    %cl,(%eax)
40000fe7:	75 f7                	jne    40000fe0 <memchr+0x20>
            return (void *) s;
    return NULL;
}
40000fe9:	c3                   	ret
40000fea:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    return NULL;
40000ff0:	31 c0                	xor    %eax,%eax
40000ff2:	c3                   	ret
40000ff3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
40000ff8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
40000fff:	00 

40001000 <memzero>:

void *memzero(void *v, size_t n)
{
40001000:	57                   	push   %edi
40001001:	8b 4c 24 0c          	mov    0xc(%esp),%ecx
40001005:	8b 54 24 08          	mov    0x8(%esp),%edx
    if (n == 0)
40001009:	85 c9                	test   %ecx,%ecx
4000100b:	74 11                	je     4000101e <memzero+0x1e>
    if ((int) v % 4 == 0 && n % 4 == 0) {
4000100d:	89 d0                	mov    %edx,%eax
4000100f:	09 c8                	or     %ecx,%eax
40001011:	83 e0 03             	and    $0x3,%eax
40001014:	75 12                	jne    40001028 <memzero+0x28>
                      :: "D" (v), "a" (c), "c" (n / 4)
40001016:	c1 e9 02             	shr    $0x2,%ecx
        asm volatile ("cld; rep stosl\n"
40001019:	89 d7                	mov    %edx,%edi
4000101b:	fc                   	cld
4000101c:	f3 ab                	rep stos %eax,%es:(%edi)
    return memset(v, 0, n);
}
4000101e:	5f                   	pop    %edi
4000101f:	89 d0                	mov    %edx,%eax
40001021:	c3                   	ret
40001022:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
        asm volatile ("cld; rep stosb\n"
40001028:	89 d7                	mov    %edx,%edi
4000102a:	31 c0                	xor    %eax,%eax
4000102c:	fc                   	cld
4000102d:	f3 aa                	rep stos %al,%es:(%edi)
}
4000102f:	5f                   	pop    %edi
40001030:	89 d0                	mov    %edx,%eax
40001032:	c3                   	ret
40001033:	66 90                	xchg   %ax,%ax
40001035:	66 90                	xchg   %ax,%ax
40001037:	66 90                	xchg   %ax,%ax
40001039:	66 90                	xchg   %ax,%ax
4000103b:	66 90                	xchg   %ax,%ax
4000103d:	66 90                	xchg   %ax,%ax
4000103f:	90                   	nop

40001040 <__udivdi3>:
40001040:	f3 0f 1e fb          	endbr32
40001044:	55                   	push   %ebp
40001045:	89 e5                	mov    %esp,%ebp
40001047:	57                   	push   %edi
40001048:	56                   	push   %esi
40001049:	53                   	push   %ebx
4000104a:	83 ec 1c             	sub    $0x1c,%esp
4000104d:	8b 75 08             	mov    0x8(%ebp),%esi
40001050:	8b 45 14             	mov    0x14(%ebp),%eax
40001053:	8b 5d 0c             	mov    0xc(%ebp),%ebx
40001056:	8b 7d 10             	mov    0x10(%ebp),%edi
40001059:	89 75 e4             	mov    %esi,-0x1c(%ebp)
4000105c:	85 c0                	test   %eax,%eax
4000105e:	75 20                	jne    40001080 <__udivdi3+0x40>
40001060:	39 fb                	cmp    %edi,%ebx
40001062:	73 54                	jae    400010b8 <__udivdi3+0x78>
40001064:	89 f0                	mov    %esi,%eax
40001066:	31 f6                	xor    %esi,%esi
40001068:	89 da                	mov    %ebx,%edx
4000106a:	f7 f7                	div    %edi
4000106c:	89 f2                	mov    %esi,%edx
4000106e:	83 c4 1c             	add    $0x1c,%esp
40001071:	5b                   	pop    %ebx
40001072:	5e                   	pop    %esi
40001073:	5f                   	pop    %edi
40001074:	5d                   	pop    %ebp
40001075:	c3                   	ret
40001076:	66 90                	xchg   %ax,%ax
40001078:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
4000107f:	00 
40001080:	39 c3                	cmp    %eax,%ebx
40001082:	73 14                	jae    40001098 <__udivdi3+0x58>
40001084:	31 f6                	xor    %esi,%esi
40001086:	31 c0                	xor    %eax,%eax
40001088:	89 f2                	mov    %esi,%edx
4000108a:	83 c4 1c             	add    $0x1c,%esp
4000108d:	5b                   	pop    %ebx
4000108e:	5e                   	pop    %esi
4000108f:	5f                   	pop    %edi
40001090:	5d                   	pop    %ebp
40001091:	c3                   	ret
40001092:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
40001098:	0f bd f0             	bsr    %eax,%esi
4000109b:	83 f6 1f             	xor    $0x1f,%esi
4000109e:	75 40                	jne    400010e0 <__udivdi3+0xa0>
400010a0:	39 d8                	cmp    %ebx,%eax
400010a2:	72 07                	jb     400010ab <__udivdi3+0x6b>
400010a4:	31 c0                	xor    %eax,%eax
400010a6:	39 7d e4             	cmp    %edi,-0x1c(%ebp)
400010a9:	72 dd                	jb     40001088 <__udivdi3+0x48>
400010ab:	b8 01 00 00 00       	mov    $0x1,%eax
400010b0:	eb d6                	jmp    40001088 <__udivdi3+0x48>
400010b2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
400010b8:	89 f9                	mov    %edi,%ecx
400010ba:	85 ff                	test   %edi,%edi
400010bc:	75 0b                	jne    400010c9 <__udivdi3+0x89>
400010be:	b8 01 00 00 00       	mov    $0x1,%eax
400010c3:	31 d2                	xor    %edx,%edx
400010c5:	f7 f7                	div    %edi
400010c7:	89 c1                	mov    %eax,%ecx
400010c9:	31 d2                	xor    %edx,%edx
400010cb:	89 d8                	mov    %ebx,%eax
400010cd:	f7 f1                	div    %ecx
400010cf:	89 c6                	mov    %eax,%esi
400010d1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
400010d4:	f7 f1                	div    %ecx
400010d6:	89 f2                	mov    %esi,%edx
400010d8:	83 c4 1c             	add    $0x1c,%esp
400010db:	5b                   	pop    %ebx
400010dc:	5e                   	pop    %esi
400010dd:	5f                   	pop    %edi
400010de:	5d                   	pop    %ebp
400010df:	c3                   	ret
400010e0:	89 f1                	mov    %esi,%ecx
400010e2:	ba 20 00 00 00       	mov    $0x20,%edx
400010e7:	29 f2                	sub    %esi,%edx
400010e9:	d3 e0                	shl    %cl,%eax
400010eb:	89 45 e0             	mov    %eax,-0x20(%ebp)
400010ee:	89 d1                	mov    %edx,%ecx
400010f0:	89 f8                	mov    %edi,%eax
400010f2:	d3 e8                	shr    %cl,%eax
400010f4:	8b 4d e0             	mov    -0x20(%ebp),%ecx
400010f7:	09 c1                	or     %eax,%ecx
400010f9:	89 d8                	mov    %ebx,%eax
400010fb:	89 4d e0             	mov    %ecx,-0x20(%ebp)
400010fe:	89 f1                	mov    %esi,%ecx
40001100:	d3 e7                	shl    %cl,%edi
40001102:	89 d1                	mov    %edx,%ecx
40001104:	d3 e8                	shr    %cl,%eax
40001106:	89 f1                	mov    %esi,%ecx
40001108:	89 7d dc             	mov    %edi,-0x24(%ebp)
4000110b:	89 45 d8             	mov    %eax,-0x28(%ebp)
4000110e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
40001111:	d3 e3                	shl    %cl,%ebx
40001113:	89 d1                	mov    %edx,%ecx
40001115:	8b 55 d8             	mov    -0x28(%ebp),%edx
40001118:	d3 e8                	shr    %cl,%eax
4000111a:	09 d8                	or     %ebx,%eax
4000111c:	f7 75 e0             	divl   -0x20(%ebp)
4000111f:	89 d3                	mov    %edx,%ebx
40001121:	89 c7                	mov    %eax,%edi
40001123:	f7 65 dc             	mull   -0x24(%ebp)
40001126:	89 45 e0             	mov    %eax,-0x20(%ebp)
40001129:	39 d3                	cmp    %edx,%ebx
4000112b:	72 23                	jb     40001150 <__udivdi3+0x110>
4000112d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
40001130:	89 f1                	mov    %esi,%ecx
40001132:	d3 e0                	shl    %cl,%eax
40001134:	3b 45 e0             	cmp    -0x20(%ebp),%eax
40001137:	73 04                	jae    4000113d <__udivdi3+0xfd>
40001139:	39 d3                	cmp    %edx,%ebx
4000113b:	74 13                	je     40001150 <__udivdi3+0x110>
4000113d:	89 f8                	mov    %edi,%eax
4000113f:	31 f6                	xor    %esi,%esi
40001141:	e9 42 ff ff ff       	jmp    40001088 <__udivdi3+0x48>
40001146:	66 90                	xchg   %ax,%ax
40001148:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
4000114f:	00 
40001150:	8d 47 ff             	lea    -0x1(%edi),%eax
40001153:	31 f6                	xor    %esi,%esi
40001155:	e9 2e ff ff ff       	jmp    40001088 <__udivdi3+0x48>
4000115a:	66 90                	xchg   %ax,%ax
4000115c:	66 90                	xchg   %ax,%ax
4000115e:	66 90                	xchg   %ax,%ax

40001160 <__umoddi3>:
40001160:	f3 0f 1e fb          	endbr32
40001164:	55                   	push   %ebp
40001165:	89 e5                	mov    %esp,%ebp
40001167:	57                   	push   %edi
40001168:	56                   	push   %esi
40001169:	53                   	push   %ebx
4000116a:	83 ec 2c             	sub    $0x2c,%esp
4000116d:	8b 5d 0c             	mov    0xc(%ebp),%ebx
40001170:	8b 45 14             	mov    0x14(%ebp),%eax
40001173:	8b 75 08             	mov    0x8(%ebp),%esi
40001176:	8b 7d 10             	mov    0x10(%ebp),%edi
40001179:	89 da                	mov    %ebx,%edx
4000117b:	85 c0                	test   %eax,%eax
4000117d:	75 19                	jne    40001198 <__umoddi3+0x38>
4000117f:	39 fb                	cmp    %edi,%ebx
40001181:	73 5d                	jae    400011e0 <__umoddi3+0x80>
40001183:	89 f0                	mov    %esi,%eax
40001185:	f7 f7                	div    %edi
40001187:	89 d0                	mov    %edx,%eax
40001189:	31 d2                	xor    %edx,%edx
4000118b:	83 c4 2c             	add    $0x2c,%esp
4000118e:	5b                   	pop    %ebx
4000118f:	5e                   	pop    %esi
40001190:	5f                   	pop    %edi
40001191:	5d                   	pop    %ebp
40001192:	c3                   	ret
40001193:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
40001198:	89 75 e0             	mov    %esi,-0x20(%ebp)
4000119b:	39 c3                	cmp    %eax,%ebx
4000119d:	73 11                	jae    400011b0 <__umoddi3+0x50>
4000119f:	89 f0                	mov    %esi,%eax
400011a1:	83 c4 2c             	add    $0x2c,%esp
400011a4:	5b                   	pop    %ebx
400011a5:	5e                   	pop    %esi
400011a6:	5f                   	pop    %edi
400011a7:	5d                   	pop    %ebp
400011a8:	c3                   	ret
400011a9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
400011b0:	0f bd c8             	bsr    %eax,%ecx
400011b3:	83 f1 1f             	xor    $0x1f,%ecx
400011b6:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
400011b9:	75 45                	jne    40001200 <__umoddi3+0xa0>
400011bb:	39 d8                	cmp    %ebx,%eax
400011bd:	0f 82 d5 00 00 00    	jb     40001298 <__umoddi3+0x138>
400011c3:	39 fe                	cmp    %edi,%esi
400011c5:	0f 83 cd 00 00 00    	jae    40001298 <__umoddi3+0x138>
400011cb:	8b 45 e0             	mov    -0x20(%ebp),%eax
400011ce:	83 c4 2c             	add    $0x2c,%esp
400011d1:	5b                   	pop    %ebx
400011d2:	5e                   	pop    %esi
400011d3:	5f                   	pop    %edi
400011d4:	5d                   	pop    %ebp
400011d5:	c3                   	ret
400011d6:	66 90                	xchg   %ax,%ax
400011d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
400011df:	00 
400011e0:	89 f9                	mov    %edi,%ecx
400011e2:	85 ff                	test   %edi,%edi
400011e4:	75 0b                	jne    400011f1 <__umoddi3+0x91>
400011e6:	b8 01 00 00 00       	mov    $0x1,%eax
400011eb:	31 d2                	xor    %edx,%edx
400011ed:	f7 f7                	div    %edi
400011ef:	89 c1                	mov    %eax,%ecx
400011f1:	89 d8                	mov    %ebx,%eax
400011f3:	31 d2                	xor    %edx,%edx
400011f5:	f7 f1                	div    %ecx
400011f7:	89 f0                	mov    %esi,%eax
400011f9:	f7 f1                	div    %ecx
400011fb:	eb 8a                	jmp    40001187 <__umoddi3+0x27>
400011fd:	8d 76 00             	lea    0x0(%esi),%esi
40001200:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
40001204:	ba 20 00 00 00       	mov    $0x20,%edx
40001209:	2b 55 e4             	sub    -0x1c(%ebp),%edx
4000120c:	89 55 e0             	mov    %edx,-0x20(%ebp)
4000120f:	d3 e0                	shl    %cl,%eax
40001211:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
40001215:	89 45 dc             	mov    %eax,-0x24(%ebp)
40001218:	89 f8                	mov    %edi,%eax
4000121a:	8b 55 dc             	mov    -0x24(%ebp),%edx
4000121d:	d3 e8                	shr    %cl,%eax
4000121f:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
40001223:	09 c2                	or     %eax,%edx
40001225:	d3 e7                	shl    %cl,%edi
40001227:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
4000122b:	89 55 dc             	mov    %edx,-0x24(%ebp)
4000122e:	89 da                	mov    %ebx,%edx
40001230:	89 7d d8             	mov    %edi,-0x28(%ebp)
40001233:	89 f7                	mov    %esi,%edi
40001235:	d3 ea                	shr    %cl,%edx
40001237:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
4000123b:	d3 e3                	shl    %cl,%ebx
4000123d:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
40001241:	d3 ef                	shr    %cl,%edi
40001243:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
40001247:	89 f8                	mov    %edi,%eax
40001249:	d3 e6                	shl    %cl,%esi
4000124b:	09 d8                	or     %ebx,%eax
4000124d:	f7 75 dc             	divl   -0x24(%ebp)
40001250:	89 d3                	mov    %edx,%ebx
40001252:	89 75 d4             	mov    %esi,-0x2c(%ebp)
40001255:	89 f7                	mov    %esi,%edi
40001257:	f7 65 d8             	mull   -0x28(%ebp)
4000125a:	89 c6                	mov    %eax,%esi
4000125c:	89 d1                	mov    %edx,%ecx
4000125e:	39 d3                	cmp    %edx,%ebx
40001260:	72 06                	jb     40001268 <__umoddi3+0x108>
40001262:	75 0e                	jne    40001272 <__umoddi3+0x112>
40001264:	39 c7                	cmp    %eax,%edi
40001266:	73 0a                	jae    40001272 <__umoddi3+0x112>
40001268:	2b 45 d8             	sub    -0x28(%ebp),%eax
4000126b:	1b 55 dc             	sbb    -0x24(%ebp),%edx
4000126e:	89 d1                	mov    %edx,%ecx
40001270:	89 c6                	mov    %eax,%esi
40001272:	8b 45 d4             	mov    -0x2c(%ebp),%eax
40001275:	29 f0                	sub    %esi,%eax
40001277:	19 cb                	sbb    %ecx,%ebx
40001279:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
4000127d:	89 da                	mov    %ebx,%edx
4000127f:	d3 e2                	shl    %cl,%edx
40001281:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
40001285:	d3 e8                	shr    %cl,%eax
40001287:	d3 eb                	shr    %cl,%ebx
40001289:	09 d0                	or     %edx,%eax
4000128b:	89 da                	mov    %ebx,%edx
4000128d:	83 c4 2c             	add    $0x2c,%esp
40001290:	5b                   	pop    %ebx
40001291:	5e                   	pop    %esi
40001292:	5f                   	pop    %edi
40001293:	5d                   	pop    %ebp
40001294:	c3                   	ret
40001295:	8d 76 00             	lea    0x0(%esi),%esi
40001298:	89 da                	mov    %ebx,%edx
4000129a:	29 fe                	sub    %edi,%esi
4000129c:	19 c2                	sbb    %eax,%edx
4000129e:	89 75 e0             	mov    %esi,-0x20(%ebp)
400012a1:	e9 25 ff ff ff       	jmp    400011cb <__umoddi3+0x6b>
