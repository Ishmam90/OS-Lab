
obj/kern/kernel:     file format elf32-i386


Disassembly of section .text:

00100000 <pmmap_init.cold>:
  100000:	80 7c 24 27 00       	cmpb   $0x0,0x27(%esp)
  100005:	74 09                	je     100010 <pmmap_init.cold+0x10>
  100007:	8b 44 24 18          	mov    0x18(%esp),%eax
            break;
        last_slot = slot;
    }

    if (last_slot == NULL) {
        SLIST_INSERT_HEAD(&pmmap_list, free_slot, next);
  10000b:	a3 78 16 15 00       	mov    %eax,0x151678
  100010:	80 7c 24 10 00       	cmpb   $0x0,0x10(%esp)
  100015:	74 0a                	je     100021 <pmmap_init.cold+0x21>
  100017:	c7 05 7c 16 15 00 80 	movl   $0x80,0x15167c
  10001e:	00 00 00 
        KERN_PANIC("More than 128 E820 entries.\n");
  100021:	c7 44 24 08 c2 c3 10 	movl   $0x10c3c2,0x8(%esp)
  100028:	00 
  100029:	c7 44 24 04 3c 00 00 	movl   $0x3c,0x4(%esp)
  100030:	00 
  100031:	c7 04 24 df c3 10 00 	movl   $0x10c3df,(%esp)
  100038:	e8 f3 47 00 00       	call   104830 <debug_panic>
    free_slot->start = start;
  10003d:	31 c0                	xor    %eax,%eax
  10003f:	a3 00 00 00 00       	mov    %eax,0x0
  100044:	0f 0b                	ud2
  100046:	66 90                	xchg   %ax,%ax
  100048:	66 90                	xchg   %ax,%ax
  10004a:	66 90                	xchg   %ax,%ax
  10004c:	66 90                	xchg   %ax,%ax
  10004e:	66 90                	xchg   %ax,%ax
  100050:	66 90                	xchg   %ax,%ax
  100052:	66 90                	xchg   %ax,%ax
  100054:	66 90                	xchg   %ax,%ax
  100056:	66 90                	xchg   %ax,%ax
  100058:	66 90                	xchg   %ax,%ax
  10005a:	66 90                	xchg   %ax,%ax
  10005c:	66 90                	xchg   %ax,%ax
  10005e:	66 90                	xchg   %ax,%ax

00100060 <video_init>:

static unsigned addr_6845;
static struct video terminal;

void video_init(void)
{
  100060:	56                   	push   %esi
    unsigned pos;

    /* Get a pointer to the memory-mapped text display buffer. */
    cp = (uint16_t *) CGA_BUF;
    was = *cp;
    *cp = (uint16_t) 0xA55A;
  100061:	b8 5a a5 ff ff       	mov    $0xffffa55a,%eax
{
  100066:	53                   	push   %ebx
  100067:	83 ec 08             	sub    $0x8,%esp
    was = *cp;
  10006a:	0f b7 15 00 80 0b 00 	movzwl 0xb8000,%edx
    *cp = (uint16_t) 0xA55A;
  100071:	66 a3 00 80 0b 00    	mov    %ax,0xb8000
    if (*cp != 0xA55A) {
  100077:	0f b7 05 00 80 0b 00 	movzwl 0xb8000,%eax
  10007e:	3d 5a a5 00 00       	cmp    $0xa55a,%eax
  100083:	0f 84 97 00 00 00    	je     100120 <video_init+0xc0>
        cp = (uint16_t *) MONO_BUF;
        addr_6845 = MONO_BASE;
        dprintf("addr_6845:%x\n", addr_6845);
  100089:	c7 04 24 c0 c2 10 00 	movl   $0x10c2c0,(%esp)
        addr_6845 = MONO_BASE;
  100090:	b8 b4 03 00 00       	mov    $0x3b4,%eax
        cp = (uint16_t *) MONO_BUF;
  100095:	be 00 00 0b 00       	mov    $0xb0000,%esi
        addr_6845 = MONO_BASE;
  10009a:	a3 0c 10 15 00       	mov    %eax,0x15100c
        dprintf("addr_6845:%x\n", addr_6845);
  10009f:	b8 b4 03 00 00       	mov    $0x3b4,%eax
  1000a4:	89 44 24 04          	mov    %eax,0x4(%esp)
  1000a8:	e8 03 4a 00 00       	call   104ab0 <dprintf>
        addr_6845 = CGA_BASE;
        dprintf("addr_6845:%x\n", addr_6845);
    }

    /* Extract cursor location */
    outb(addr_6845, 14);
  1000ad:	b8 0e 00 00 00       	mov    $0xe,%eax
  1000b2:	89 44 24 04          	mov    %eax,0x4(%esp)
  1000b6:	a1 0c 10 15 00       	mov    0x15100c,%eax
  1000bb:	89 04 24             	mov    %eax,(%esp)
  1000be:	e8 dd 55 00 00       	call   1056a0 <outb>
    pos = inb(addr_6845 + 1) << 8;
  1000c3:	a1 0c 10 15 00       	mov    0x15100c,%eax
  1000c8:	40                   	inc    %eax
  1000c9:	89 04 24             	mov    %eax,(%esp)
  1000cc:	e8 9f 55 00 00       	call   105670 <inb>
    outb(addr_6845, 15);
  1000d1:	ba 0f 00 00 00       	mov    $0xf,%edx
  1000d6:	89 54 24 04          	mov    %edx,0x4(%esp)
    pos = inb(addr_6845 + 1) << 8;
  1000da:	0f b6 d8             	movzbl %al,%ebx
    outb(addr_6845, 15);
  1000dd:	a1 0c 10 15 00       	mov    0x15100c,%eax
    pos = inb(addr_6845 + 1) << 8;
  1000e2:	c1 e3 08             	shl    $0x8,%ebx
    outb(addr_6845, 15);
  1000e5:	89 04 24             	mov    %eax,(%esp)
  1000e8:	e8 b3 55 00 00       	call   1056a0 <outb>
    pos |= inb(addr_6845 + 1);
  1000ed:	a1 0c 10 15 00       	mov    0x15100c,%eax
  1000f2:	8d 50 01             	lea    0x1(%eax),%edx
  1000f5:	89 14 24             	mov    %edx,(%esp)
  1000f8:	e8 73 55 00 00       	call   105670 <inb>

    terminal.crt_buf = (uint16_t *) cp;
    terminal.crt_pos = pos;
    terminal.active_console = 0;
  1000fd:	31 c9                	xor    %ecx,%ecx
    terminal.crt_buf = (uint16_t *) cp;
  1000ff:	89 35 00 10 15 00    	mov    %esi,0x151000
    terminal.active_console = 0;
  100105:	89 0d 08 10 15 00    	mov    %ecx,0x151008
    pos |= inb(addr_6845 + 1);
  10010b:	0f b6 c0             	movzbl %al,%eax
  10010e:	09 d8                	or     %ebx,%eax
    terminal.crt_pos = pos;
  100110:	66 a3 04 10 15 00    	mov    %ax,0x151004
}
  100116:	83 c4 08             	add    $0x8,%esp
  100119:	5b                   	pop    %ebx
  10011a:	5e                   	pop    %esi
  10011b:	c3                   	ret
  10011c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        *cp = was;
  100120:	66 89 15 00 80 0b 00 	mov    %dx,0xb8000
        dprintf("addr_6845:%x\n", addr_6845);
  100127:	be d4 03 00 00       	mov    $0x3d4,%esi
        addr_6845 = CGA_BASE;
  10012c:	bb d4 03 00 00       	mov    $0x3d4,%ebx
        dprintf("addr_6845:%x\n", addr_6845);
  100131:	89 74 24 04          	mov    %esi,0x4(%esp)
    cp = (uint16_t *) CGA_BUF;
  100135:	be 00 80 0b 00       	mov    $0xb8000,%esi
        dprintf("addr_6845:%x\n", addr_6845);
  10013a:	c7 04 24 c0 c2 10 00 	movl   $0x10c2c0,(%esp)
        addr_6845 = CGA_BASE;
  100141:	89 1d 0c 10 15 00    	mov    %ebx,0x15100c
        dprintf("addr_6845:%x\n", addr_6845);
  100147:	e8 64 49 00 00       	call   104ab0 <dprintf>
  10014c:	e9 5c ff ff ff       	jmp    1000ad <video_init+0x4d>
  100151:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  100158:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10015f:	00 

00100160 <video_putc>:

void video_putc(int c)
{
  100160:	83 ec 10             	sub    $0x10,%esp
  100163:	8b 44 24 14          	mov    0x14(%esp),%eax
    // if no attribute given, then use black on white
    if (!(c & ~0xFF))
        c |= 0x0700;
  100167:	89 c2                	mov    %eax,%edx
  100169:	81 ca 00 07 00 00    	or     $0x700,%edx
  10016f:	3d 00 01 00 00       	cmp    $0x100,%eax
  100174:	0f 42 c2             	cmovb  %edx,%eax

    switch (c & 0xff) {
  100177:	0f b6 d0             	movzbl %al,%edx
  10017a:	83 fa 0a             	cmp    $0xa,%edx
  10017d:	0f 84 b3 01 00 00    	je     100336 <video_putc+0x1d6>
  100183:	0f 8f 57 01 00 00    	jg     1002e0 <video_putc+0x180>
  100189:	83 fa 08             	cmp    $0x8,%edx
  10018c:	0f 84 ba 00 00 00    	je     10024c <video_putc+0xec>
  100192:	83 fa 09             	cmp    $0x9,%edx
  100195:	0f 85 70 01 00 00    	jne    10030b <video_putc+0x1ab>
        /* fallthru */
    case '\r':
        terminal.crt_pos -= (terminal.crt_pos % CRT_COLS);
        break;
    case '\t':
        video_putc(' ');
  10019b:	c7 04 24 20 00 00 00 	movl   $0x20,(%esp)
  1001a2:	e8 b9 ff ff ff       	call   100160 <video_putc>
        video_putc(' ');
  1001a7:	c7 04 24 20 00 00 00 	movl   $0x20,(%esp)
  1001ae:	e8 ad ff ff ff       	call   100160 <video_putc>
        video_putc(' ');
  1001b3:	c7 04 24 20 00 00 00 	movl   $0x20,(%esp)
  1001ba:	e8 a1 ff ff ff       	call   100160 <video_putc>
        video_putc(' ');
  1001bf:	c7 04 24 20 00 00 00 	movl   $0x20,(%esp)
  1001c6:	e8 95 ff ff ff       	call   100160 <video_putc>
        video_putc(' ');
  1001cb:	c7 04 24 20 00 00 00 	movl   $0x20,(%esp)
  1001d2:	e8 89 ff ff ff       	call   100160 <video_putc>
    default:
        terminal.crt_buf[terminal.crt_pos++] = c;  /* write the character */
        break;
    }

    if (terminal.crt_pos >= CRT_SIZE) {
  1001d7:	0f b7 15 04 10 15 00 	movzwl 0x151004,%edx
  1001de:	81 fa cf 07 00 00    	cmp    $0x7cf,%edx
  1001e4:	0f 87 96 00 00 00    	ja     100280 <video_putc+0x120>
            terminal.crt_buf[i] = 0x0700 | ' ';
        terminal.crt_pos -= CRT_COLS;
    }

    /* move that little blinky thing */
    outb(addr_6845, 14);
  1001ea:	b8 0e 00 00 00       	mov    $0xe,%eax
  1001ef:	89 44 24 04          	mov    %eax,0x4(%esp)
  1001f3:	a1 0c 10 15 00       	mov    0x15100c,%eax
  1001f8:	89 04 24             	mov    %eax,(%esp)
  1001fb:	e8 a0 54 00 00       	call   1056a0 <outb>
    outb(addr_6845 + 1, terminal.crt_pos >> 8);
  100200:	0f b6 05 05 10 15 00 	movzbl 0x151005,%eax
  100207:	89 44 24 04          	mov    %eax,0x4(%esp)
  10020b:	a1 0c 10 15 00       	mov    0x15100c,%eax
  100210:	40                   	inc    %eax
  100211:	89 04 24             	mov    %eax,(%esp)
  100214:	e8 87 54 00 00       	call   1056a0 <outb>
    outb(addr_6845, 15);
  100219:	a1 0c 10 15 00       	mov    0x15100c,%eax
  10021e:	ba 0f 00 00 00       	mov    $0xf,%edx
  100223:	89 54 24 04          	mov    %edx,0x4(%esp)
  100227:	89 04 24             	mov    %eax,(%esp)
  10022a:	e8 71 54 00 00       	call   1056a0 <outb>
    outb(addr_6845 + 1, terminal.crt_pos);
  10022f:	0f b6 05 04 10 15 00 	movzbl 0x151004,%eax
  100236:	89 44 24 04          	mov    %eax,0x4(%esp)
  10023a:	a1 0c 10 15 00       	mov    0x15100c,%eax
  10023f:	40                   	inc    %eax
  100240:	89 04 24             	mov    %eax,(%esp)
  100243:	e8 58 54 00 00       	call   1056a0 <outb>
}
  100248:	83 c4 10             	add    $0x10,%esp
  10024b:	c3                   	ret
        if (terminal.crt_pos > 0) {
  10024c:	0f b7 15 04 10 15 00 	movzwl 0x151004,%edx
  100253:	85 d2                	test   %edx,%edx
  100255:	74 93                	je     1001ea <video_putc+0x8a>
            terminal.crt_buf[terminal.crt_pos] = (c & ~0xff) | ' ';
  100257:	8b 0d 00 10 15 00    	mov    0x151000,%ecx
            terminal.crt_pos--;
  10025d:	4a                   	dec    %edx
            terminal.crt_buf[terminal.crt_pos] = (c & ~0xff) | ' ';
  10025e:	25 00 ff ff ff       	and    $0xffffff00,%eax
            terminal.crt_pos--;
  100263:	0f b7 d2             	movzwl %dx,%edx
            terminal.crt_buf[terminal.crt_pos] = (c & ~0xff) | ' ';
  100266:	83 c8 20             	or     $0x20,%eax
            terminal.crt_pos--;
  100269:	66 89 15 04 10 15 00 	mov    %dx,0x151004
    if (terminal.crt_pos >= CRT_SIZE) {
  100270:	81 fa cf 07 00 00    	cmp    $0x7cf,%edx
            terminal.crt_buf[terminal.crt_pos] = (c & ~0xff) | ' ';
  100276:	66 89 04 51          	mov    %ax,(%ecx,%edx,2)
    if (terminal.crt_pos >= CRT_SIZE) {
  10027a:	0f 86 6a ff ff ff    	jbe    1001ea <video_putc+0x8a>
        memmove(terminal.crt_buf, terminal.crt_buf + CRT_COLS,
  100280:	a1 00 10 15 00       	mov    0x151000,%eax
  100285:	b9 00 0f 00 00       	mov    $0xf00,%ecx
  10028a:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  10028e:	89 04 24             	mov    %eax,(%esp)
  100291:	8d 90 a0 00 00 00    	lea    0xa0(%eax),%edx
  100297:	89 54 24 04          	mov    %edx,0x4(%esp)
  10029b:	e8 e0 41 00 00       	call   104480 <memmove>
        for (i = CRT_SIZE - CRT_COLS; i < CRT_SIZE; i++)
  1002a0:	8b 15 00 10 15 00    	mov    0x151000,%edx
  1002a6:	8d 82 00 0f 00 00    	lea    0xf00(%edx),%eax
  1002ac:	81 c2 a0 0f 00 00    	add    $0xfa0,%edx
  1002b2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  1002b8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1002bf:	00 
            terminal.crt_buf[i] = 0x0700 | ' ';
  1002c0:	66 c7 00 20 07       	movw   $0x720,(%eax)
        for (i = CRT_SIZE - CRT_COLS; i < CRT_SIZE; i++)
  1002c5:	83 c0 04             	add    $0x4,%eax
            terminal.crt_buf[i] = 0x0700 | ' ';
  1002c8:	66 c7 40 fe 20 07    	movw   $0x720,-0x2(%eax)
        for (i = CRT_SIZE - CRT_COLS; i < CRT_SIZE; i++)
  1002ce:	39 c2                	cmp    %eax,%edx
  1002d0:	75 ee                	jne    1002c0 <video_putc+0x160>
        terminal.crt_pos -= CRT_COLS;
  1002d2:	66 83 2d 04 10 15 00 	subw   $0x50,0x151004
  1002d9:	50 
  1002da:	e9 0b ff ff ff       	jmp    1001ea <video_putc+0x8a>
  1002df:	90                   	nop
    switch (c & 0xff) {
  1002e0:	83 fa 0d             	cmp    $0xd,%edx
  1002e3:	75 26                	jne    10030b <video_putc+0x1ab>
        if (terminal.crt_pos > 0) {
  1002e5:	0f b7 15 04 10 15 00 	movzwl 0x151004,%edx
        terminal.crt_pos -= (terminal.crt_pos % CRT_COLS);
  1002ec:	b8 cd cc cc cc       	mov    $0xcccccccd,%eax
  1002f1:	f7 e2                	mul    %edx
  1002f3:	c1 ea 06             	shr    $0x6,%edx
  1002f6:	8d 14 92             	lea    (%edx,%edx,4),%edx
  1002f9:	c1 e2 04             	shl    $0x4,%edx
  1002fc:	0f b7 d2             	movzwl %dx,%edx
  1002ff:	66 89 15 04 10 15 00 	mov    %dx,0x151004
        break;
  100306:	e9 d3 fe ff ff       	jmp    1001de <video_putc+0x7e>
  10030b:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
        terminal.crt_buf[terminal.crt_pos++] = c;  /* write the character */
  10030f:	0f b7 0d 04 10 15 00 	movzwl 0x151004,%ecx
  100316:	8b 1d 00 10 15 00    	mov    0x151000,%ebx
  10031c:	8d 51 01             	lea    0x1(%ecx),%edx
  10031f:	66 89 04 4b          	mov    %ax,(%ebx,%ecx,2)
  100323:	0f b7 d2             	movzwl %dx,%edx
  100326:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
  10032a:	66 89 15 04 10 15 00 	mov    %dx,0x151004
        break;
  100331:	e9 a8 fe ff ff       	jmp    1001de <video_putc+0x7e>
        terminal.crt_pos += CRT_COLS;
  100336:	8b 15 04 10 15 00    	mov    0x151004,%edx
  10033c:	83 c2 50             	add    $0x50,%edx
  10033f:	0f b7 d2             	movzwl %dx,%edx
  100342:	eb a8                	jmp    1002ec <video_putc+0x18c>
  100344:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  100348:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10034f:	00 

00100350 <video_set_cursor>:

void video_set_cursor(int x, int y)
{
  100350:	8b 44 24 04          	mov    0x4(%esp),%eax
    terminal.crt_pos = x * CRT_COLS + y;
  100354:	8b 54 24 08          	mov    0x8(%esp),%edx
  100358:	8d 04 80             	lea    (%eax,%eax,4),%eax
  10035b:	c1 e0 04             	shl    $0x4,%eax
  10035e:	01 d0                	add    %edx,%eax
  100360:	66 a3 04 10 15 00    	mov    %ax,0x151004
}
  100366:	c3                   	ret
  100367:	90                   	nop
  100368:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10036f:	00 

00100370 <video_clear_screen>:

void video_clear_screen()
{
    int i;
    for (i = 0; i < CRT_SIZE; i++) {
  100370:	a1 00 10 15 00       	mov    0x151000,%eax
  100375:	8d 90 a0 0f 00 00    	lea    0xfa0(%eax),%edx
  10037b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
        terminal.crt_buf[i] = ' ';
  100380:	66 c7 00 20 00       	movw   $0x20,(%eax)
    for (i = 0; i < CRT_SIZE; i++) {
  100385:	83 c0 04             	add    $0x4,%eax
        terminal.crt_buf[i] = ' ';
  100388:	66 c7 40 fe 20 00    	movw   $0x20,-0x2(%eax)
    for (i = 0; i < CRT_SIZE; i++) {
  10038e:	39 d0                	cmp    %edx,%eax
  100390:	75 ee                	jne    100380 <video_clear_screen+0x10>
    }
}
  100392:	c3                   	ret
  100393:	66 90                	xchg   %ax,%ax
  100395:	66 90                	xchg   %ax,%ax
  100397:	66 90                	xchg   %ax,%ax
  100399:	66 90                	xchg   %ax,%ax
  10039b:	66 90                	xchg   %ax,%ax
  10039d:	66 90                	xchg   %ax,%ax
  10039f:	90                   	nop

001003a0 <cons_init>:
    char buf[CONSOLE_BUFFER_SIZE];
    uint32_t rpos, wpos;
} cons;

void cons_init()
{
  1003a0:	83 ec 0c             	sub    $0xc,%esp
    memset(&cons, 0x0, sizeof(cons));
  1003a3:	31 d2                	xor    %edx,%edx
  1003a5:	89 54 24 04          	mov    %edx,0x4(%esp)
  1003a9:	b8 08 02 00 00       	mov    $0x208,%eax
  1003ae:	89 44 24 08          	mov    %eax,0x8(%esp)
  1003b2:	c7 04 24 20 10 15 00 	movl   $0x151020,(%esp)
  1003b9:	e8 82 40 00 00       	call   104440 <memset>
    serial_init();
  1003be:	e8 8d 03 00 00       	call   100750 <serial_init>
    video_init();
  1003c3:	e8 98 fc ff ff       	call   100060 <video_init>
    spinlock_init(&cons_lk);
  1003c8:	c7 04 24 28 12 15 00 	movl   $0x151228,(%esp)
  1003cf:	e8 3c 5c 00 00       	call   106010 <spinlock_init>
}
  1003d4:	83 c4 0c             	add    $0xc,%esp
  1003d7:	c3                   	ret
  1003d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1003df:	00 

001003e0 <cons_intr>:

void cons_intr(int (*proc)(void))
{
  1003e0:	56                   	push   %esi
    while ((c = (*proc)()) != -1) {
        if (c == 0)
            continue;
        cons.buf[cons.wpos++] = c;
        if (cons.wpos == CONSOLE_BUFFER_SIZE)
            cons.wpos = 0;
  1003e1:	31 f6                	xor    %esi,%esi
{
  1003e3:	53                   	push   %ebx
  1003e4:	83 ec 04             	sub    $0x4,%esp
    spinlock_acquire(&cons_lk);
  1003e7:	c7 04 24 28 12 15 00 	movl   $0x151228,(%esp)
{
  1003ee:	8b 5c 24 10          	mov    0x10(%esp),%ebx
    spinlock_acquire(&cons_lk);
  1003f2:	e8 a9 5c 00 00       	call   1060a0 <spinlock_acquire>
    while ((c = (*proc)()) != -1) {
  1003f7:	ff d3                	call   *%ebx
  1003f9:	83 f8 ff             	cmp    $0xffffffff,%eax
  1003fc:	74 29                	je     100427 <cons_intr+0x47>
        if (c == 0)
  1003fe:	85 c0                	test   %eax,%eax
  100400:	74 f5                	je     1003f7 <cons_intr+0x17>
        cons.buf[cons.wpos++] = c;
  100402:	8b 0d 24 12 15 00    	mov    0x151224,%ecx
  100408:	88 81 20 10 15 00    	mov    %al,0x151020(%ecx)
  10040e:	8d 51 01             	lea    0x1(%ecx),%edx
            cons.wpos = 0;
  100411:	81 f9 ff 01 00 00    	cmp    $0x1ff,%ecx
  100417:	0f 44 d6             	cmove  %esi,%edx
  10041a:	89 15 24 12 15 00    	mov    %edx,0x151224
    while ((c = (*proc)()) != -1) {
  100420:	ff d3                	call   *%ebx
  100422:	83 f8 ff             	cmp    $0xffffffff,%eax
  100425:	75 d7                	jne    1003fe <cons_intr+0x1e>
    }
    spinlock_release(&cons_lk);
  100427:	b8 28 12 15 00       	mov    $0x151228,%eax
  10042c:	89 44 24 10          	mov    %eax,0x10(%esp)
}
  100430:	5a                   	pop    %edx
  100431:	5b                   	pop    %ebx
  100432:	5e                   	pop    %esi
    spinlock_release(&cons_lk);
  100433:	e9 e8 5c 00 00       	jmp    106120 <spinlock_release>
  100438:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10043f:	00 

00100440 <cons_getc>:

char cons_getc(void)
{
  100440:	83 ec 08             	sub    $0x8,%esp
    int c;

    // poll for any pending input characters,
    // so that this function works even when interrupts are disabled
    // (e.g., when called from the kernel monitor).
    serial_intr();
  100443:	e8 08 02 00 00       	call   100650 <serial_intr>
    keyboard_intr();
  100448:	e8 63 05 00 00       	call   1009b0 <keyboard_intr>
    spinlock_acquire(&cons_lk);
  10044d:	c7 04 24 28 12 15 00 	movl   $0x151228,(%esp)
  100454:	e8 47 5c 00 00       	call   1060a0 <spinlock_acquire>

    // grab the next character from the input buffer.
    if (cons.rpos != cons.wpos) {
  100459:	8b 15 20 12 15 00    	mov    0x151220,%edx
  10045f:	3b 15 24 12 15 00    	cmp    0x151224,%edx
  100465:	74 39                	je     1004a0 <cons_getc+0x60>
        c = cons.buf[cons.rpos++];
  100467:	0f b6 82 20 10 15 00 	movzbl 0x151020(%edx),%eax
  10046e:	8d 4a 01             	lea    0x1(%edx),%ecx
        if (cons.rpos == CONSOLE_BUFFER_SIZE)
            cons.rpos = 0;
  100471:	81 fa ff 01 00 00    	cmp    $0x1ff,%edx
        spinlock_release(&cons_lk);
  100477:	c7 04 24 28 12 15 00 	movl   $0x151228,(%esp)
            cons.rpos = 0;
  10047e:	ba 00 00 00 00       	mov    $0x0,%edx
  100483:	0f 44 ca             	cmove  %edx,%ecx
  100486:	89 0d 20 12 15 00    	mov    %ecx,0x151220
        c = cons.buf[cons.rpos++];
  10048c:	88 44 24 07          	mov    %al,0x7(%esp)
        spinlock_release(&cons_lk);
  100490:	e8 8b 5c 00 00       	call   106120 <spinlock_release>
        return c;
  100495:	0f b6 44 24 07       	movzbl 0x7(%esp),%eax
    }
    spinlock_release(&cons_lk);
    return 0;
}
  10049a:	83 c4 08             	add    $0x8,%esp
  10049d:	c3                   	ret
  10049e:	66 90                	xchg   %ax,%ax
    spinlock_release(&cons_lk);
  1004a0:	c7 04 24 28 12 15 00 	movl   $0x151228,(%esp)
  1004a7:	e8 74 5c 00 00       	call   106120 <spinlock_release>
    return 0;
  1004ac:	31 c0                	xor    %eax,%eax
}
  1004ae:	83 c4 08             	add    $0x8,%esp
  1004b1:	c3                   	ret
  1004b2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  1004b8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1004bf:	00 

001004c0 <cons_putc>:

void cons_putc(char c)
{
  1004c0:	83 ec 08             	sub    $0x8,%esp
  1004c3:	89 5c 24 04          	mov    %ebx,0x4(%esp)
    serial_putc(c);
  1004c7:	0f be 5c 24 0c       	movsbl 0xc(%esp),%ebx
  1004cc:	89 1c 24             	mov    %ebx,(%esp)
  1004cf:	e8 ac 01 00 00       	call   100680 <serial_putc>
    video_putc(c);
  1004d4:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
}
  1004d8:	8b 5c 24 04          	mov    0x4(%esp),%ebx
  1004dc:	83 c4 08             	add    $0x8,%esp
    video_putc(c);
  1004df:	e9 7c fc ff ff       	jmp    100160 <video_putc>
  1004e4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  1004e8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1004ef:	00 

001004f0 <getchar>:

char getchar(void)
{
    char c;

    while ((c = cons_getc()) == 0)
  1004f0:	e8 4b ff ff ff       	call   100440 <cons_getc>
  1004f5:	84 c0                	test   %al,%al
  1004f7:	74 f7                	je     1004f0 <getchar>
        /* do nothing */ ;
    return c;
}
  1004f9:	c3                   	ret
  1004fa:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

00100500 <putchar>:

void putchar(char c)
  100500:	83 ec 08             	sub    $0x8,%esp
  100503:	89 5c 24 04          	mov    %ebx,0x4(%esp)
  100507:	0f be 5c 24 0c       	movsbl 0xc(%esp),%ebx
  10050c:	89 1c 24             	mov    %ebx,(%esp)
  10050f:	e8 6c 01 00 00       	call   100680 <serial_putc>
  100514:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
  100518:	8b 5c 24 04          	mov    0x4(%esp),%ebx
  10051c:	83 c4 08             	add    $0x8,%esp
  10051f:	e9 3c fc ff ff       	jmp    100160 <video_putc>
  100524:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  100528:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10052f:	00 

00100530 <readline>:
{
    cons_putc(c);
}

char *readline(const char *prompt)
{
  100530:	56                   	push   %esi
  100531:	53                   	push   %ebx
  100532:	83 ec 0c             	sub    $0xc,%esp
  100535:	8b 44 24 18          	mov    0x18(%esp),%eax
    int i;
    char c;

    if (prompt != NULL)
  100539:	85 c0                	test   %eax,%eax
  10053b:	74 10                	je     10054d <readline+0x1d>
        dprintf("%s", prompt);
  10053d:	89 44 24 04          	mov    %eax,0x4(%esp)
  100541:	c7 04 24 ce c2 10 00 	movl   $0x10c2ce,(%esp)
  100548:	e8 63 45 00 00       	call   104ab0 <dprintf>

    i = 0;
  10054d:	31 db                	xor    %ebx,%ebx
  10054f:	90                   	nop
    while ((c = cons_getc()) == 0)
  100550:	e8 eb fe ff ff       	call   100440 <cons_getc>
  100555:	84 c0                	test   %al,%al
  100557:	74 f7                	je     100550 <readline+0x20>
    while (1) {
        c = getchar();
        if (c < 0) {
  100559:	0f 88 9f 00 00 00    	js     1005fe <readline+0xce>
            dprintf("read error: %e\n", c);
            return NULL;
        } else if ((c == '\b' || c == '\x7f') && i > 0) {
  10055f:	3c 08                	cmp    $0x8,%al
  100561:	0f 94 c2             	sete   %dl
  100564:	3c 7f                	cmp    $0x7f,%al
  100566:	0f 94 c1             	sete   %cl
  100569:	08 ca                	or     %cl,%dl
  10056b:	74 04                	je     100571 <readline+0x41>
  10056d:	85 db                	test   %ebx,%ebx
  10056f:	7f 6f                	jg     1005e0 <readline+0xb0>
            putchar('\b');
            i--;
        } else if (c >= ' ' && i < BUFLEN - 1) {
  100571:	3c 1f                	cmp    $0x1f,%al
  100573:	7e 33                	jle    1005a8 <readline+0x78>
  100575:	81 fb fe 03 00 00    	cmp    $0x3fe,%ebx
  10057b:	7f 2b                	jg     1005a8 <readline+0x78>
    serial_putc(c);
  10057d:	88 44 24 0b          	mov    %al,0xb(%esp)
  100581:	0f be f0             	movsbl %al,%esi
            putchar(c);
            linebuf[i++] = c;
  100584:	43                   	inc    %ebx
    serial_putc(c);
  100585:	89 34 24             	mov    %esi,(%esp)
  100588:	e8 f3 00 00 00       	call   100680 <serial_putc>
    video_putc(c);
  10058d:	89 34 24             	mov    %esi,(%esp)
  100590:	e8 cb fb ff ff       	call   100160 <video_putc>
            linebuf[i++] = c;
  100595:	0f b6 44 24 0b       	movzbl 0xb(%esp),%eax
  10059a:	88 83 3f 12 15 00    	mov    %al,0x15123f(%ebx)
  1005a0:	eb ae                	jmp    100550 <readline+0x20>
  1005a2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
        } else if (c == '\n' || c == '\r') {
  1005a8:	3c 0a                	cmp    $0xa,%al
  1005aa:	74 04                	je     1005b0 <readline+0x80>
  1005ac:	3c 0d                	cmp    $0xd,%al
  1005ae:	75 a0                	jne    100550 <readline+0x20>
    serial_putc(c);
  1005b0:	c7 04 24 0a 00 00 00 	movl   $0xa,(%esp)
  1005b7:	e8 c4 00 00 00       	call   100680 <serial_putc>
    video_putc(c);
  1005bc:	c7 04 24 0a 00 00 00 	movl   $0xa,(%esp)
  1005c3:	e8 98 fb ff ff       	call   100160 <video_putc>
            putchar('\n');
            linebuf[i] = 0;
            return linebuf;
  1005c8:	b8 40 12 15 00       	mov    $0x151240,%eax
            linebuf[i] = 0;
  1005cd:	c6 83 40 12 15 00 00 	movb   $0x0,0x151240(%ebx)
        }
    }
}
  1005d4:	83 c4 0c             	add    $0xc,%esp
  1005d7:	5b                   	pop    %ebx
  1005d8:	5e                   	pop    %esi
  1005d9:	c3                   	ret
  1005da:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    serial_putc(c);
  1005e0:	c7 04 24 08 00 00 00 	movl   $0x8,(%esp)
            i--;
  1005e7:	4b                   	dec    %ebx
    serial_putc(c);
  1005e8:	e8 93 00 00 00       	call   100680 <serial_putc>
    video_putc(c);
  1005ed:	c7 04 24 08 00 00 00 	movl   $0x8,(%esp)
  1005f4:	e8 67 fb ff ff       	call   100160 <video_putc>
            i--;
  1005f9:	e9 52 ff ff ff       	jmp    100550 <readline+0x20>
            dprintf("read error: %e\n", c);
  1005fe:	c7 04 24 d1 c2 10 00 	movl   $0x10c2d1,(%esp)
  100605:	0f be c0             	movsbl %al,%eax
  100608:	89 44 24 04          	mov    %eax,0x4(%esp)
  10060c:	e8 9f 44 00 00       	call   104ab0 <dprintf>
}
  100611:	83 c4 0c             	add    $0xc,%esp
            return NULL;
  100614:	31 c0                	xor    %eax,%eax
}
  100616:	5b                   	pop    %ebx
  100617:	5e                   	pop    %esi
  100618:	c3                   	ret
  100619:	66 90                	xchg   %ax,%ax
  10061b:	66 90                	xchg   %ax,%ax
  10061d:	66 90                	xchg   %ax,%ax
  10061f:	90                   	nop

00100620 <serial_proc_data>:
    inb(0x84);
    inb(0x84);
}

static int serial_proc_data(void)
{
  100620:	83 ec 04             	sub    $0x4,%esp
    if (!(inb(COM1 + COM_LSR) & COM_LSR_DATA))
  100623:	c7 04 24 fd 03 00 00 	movl   $0x3fd,(%esp)
  10062a:	e8 41 50 00 00       	call   105670 <inb>
  10062f:	a8 01                	test   $0x1,%al
  100631:	74 15                	je     100648 <serial_proc_data+0x28>
        return -1;
    return inb(COM1 + COM_RX);
  100633:	c7 04 24 f8 03 00 00 	movl   $0x3f8,(%esp)
  10063a:	e8 31 50 00 00       	call   105670 <inb>
}
  10063f:	5a                   	pop    %edx
    return inb(COM1 + COM_RX);
  100640:	0f b6 c0             	movzbl %al,%eax
}
  100643:	c3                   	ret
  100644:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  100648:	5a                   	pop    %edx
        return -1;
  100649:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
  10064e:	c3                   	ret
  10064f:	90                   	nop

00100650 <serial_intr>:

void serial_intr(void)
{
    if (serial_exists)
  100650:	80 3d 40 16 15 00 00 	cmpb   $0x0,0x151640
  100657:	75 07                	jne    100660 <serial_intr+0x10>
  100659:	c3                   	ret
  10065a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
{
  100660:	83 ec 04             	sub    $0x4,%esp
        cons_intr(serial_proc_data);
  100663:	c7 04 24 20 06 10 00 	movl   $0x100620,(%esp)
  10066a:	e8 71 fd ff ff       	call   1003e0 <cons_intr>
}
  10066f:	58                   	pop    %eax
  100670:	c3                   	ret
  100671:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  100678:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10067f:	00 

00100680 <serial_putc>:
        return 0;
}

void serial_putc(char c)
{
    if (!serial_exists)
  100680:	80 3d 40 16 15 00 00 	cmpb   $0x0,0x151640
  100687:	0f 84 83 00 00 00    	je     100710 <serial_putc+0x90>
{
  10068d:	83 ec 0c             	sub    $0xc,%esp
  100690:	89 5c 24 08          	mov    %ebx,0x8(%esp)
    if (!serial_exists)
  100694:	bb 01 32 00 00       	mov    $0x3201,%ebx
  100699:	eb 38                	jmp    1006d3 <serial_putc+0x53>
  10069b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
        return;

    int i;
    for (i = 0; !(inb(COM1 + COM_LSR) & COM_LSR_TXRDY) && i < 12800; i++)
  1006a0:	4b                   	dec    %ebx
  1006a1:	74 40                	je     1006e3 <serial_putc+0x63>
    inb(0x84);
  1006a3:	c7 04 24 84 00 00 00 	movl   $0x84,(%esp)
  1006aa:	e8 c1 4f 00 00       	call   105670 <inb>
    inb(0x84);
  1006af:	c7 04 24 84 00 00 00 	movl   $0x84,(%esp)
  1006b6:	e8 b5 4f 00 00       	call   105670 <inb>
    inb(0x84);
  1006bb:	c7 04 24 84 00 00 00 	movl   $0x84,(%esp)
  1006c2:	e8 a9 4f 00 00       	call   105670 <inb>
    inb(0x84);
  1006c7:	c7 04 24 84 00 00 00 	movl   $0x84,(%esp)
  1006ce:	e8 9d 4f 00 00       	call   105670 <inb>
    for (i = 0; !(inb(COM1 + COM_LSR) & COM_LSR_TXRDY) && i < 12800; i++)
  1006d3:	c7 04 24 fd 03 00 00 	movl   $0x3fd,(%esp)
  1006da:	e8 91 4f 00 00       	call   105670 <inb>
  1006df:	a8 20                	test   $0x20,%al
  1006e1:	74 bd                	je     1006a0 <serial_putc+0x20>
    if (c == nl) {
  1006e3:	80 7c 24 10 0a       	cmpb   $0xa,0x10(%esp)
  1006e8:	74 2e                	je     100718 <serial_putc+0x98>
        delay();

    if (!serial_reformatnewline(c, COM1 + COM_TX))
        outb(COM1 + COM_TX, c);
  1006ea:	c7 04 24 f8 03 00 00 	movl   $0x3f8,(%esp)
  1006f1:	0f b6 44 24 10       	movzbl 0x10(%esp),%eax
  1006f6:	89 44 24 04          	mov    %eax,0x4(%esp)
  1006fa:	e8 a1 4f 00 00       	call   1056a0 <outb>
}
  1006ff:	8b 5c 24 08          	mov    0x8(%esp),%ebx
  100703:	83 c4 0c             	add    $0xc,%esp
  100706:	c3                   	ret
  100707:	90                   	nop
  100708:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10070f:	00 
  100710:	c3                   	ret
  100711:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        outb(p, cr);
  100718:	c7 04 24 f8 03 00 00 	movl   $0x3f8,(%esp)
  10071f:	b8 0d 00 00 00       	mov    $0xd,%eax
  100724:	89 44 24 04          	mov    %eax,0x4(%esp)
  100728:	e8 73 4f 00 00       	call   1056a0 <outb>
        outb(p, nl);
  10072d:	ba 0a 00 00 00       	mov    $0xa,%edx
  100732:	89 54 24 04          	mov    %edx,0x4(%esp)
  100736:	c7 04 24 f8 03 00 00 	movl   $0x3f8,(%esp)
  10073d:	e8 5e 4f 00 00       	call   1056a0 <outb>
}
  100742:	8b 5c 24 08          	mov    0x8(%esp),%ebx
  100746:	83 c4 0c             	add    $0xc,%esp
  100749:	c3                   	ret
  10074a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

00100750 <serial_init>:

void serial_init(void)
{
  100750:	83 ec 08             	sub    $0x8,%esp
    /* turn off interrupt */
    outb(COM1 + COM_IER, 0);
  100753:	31 c0                	xor    %eax,%eax
  100755:	89 44 24 04          	mov    %eax,0x4(%esp)
  100759:	c7 04 24 f9 03 00 00 	movl   $0x3f9,(%esp)
  100760:	e8 3b 4f 00 00       	call   1056a0 <outb>

    /* set DLAB */
    outb(COM1 + COM_LCR, COM_LCR_DLAB);
  100765:	ba 80 00 00 00       	mov    $0x80,%edx
  10076a:	89 54 24 04          	mov    %edx,0x4(%esp)
  10076e:	c7 04 24 fb 03 00 00 	movl   $0x3fb,(%esp)
  100775:	e8 26 4f 00 00       	call   1056a0 <outb>

    /* set baud rate */
    outb(COM1 + COM_DLL, 0x0001 & 0xff);
  10077a:	b9 01 00 00 00       	mov    $0x1,%ecx
  10077f:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  100783:	c7 04 24 f8 03 00 00 	movl   $0x3f8,(%esp)
  10078a:	e8 11 4f 00 00       	call   1056a0 <outb>
    outb(COM1 + COM_DLM, 0x0001 >> 8);
  10078f:	31 c0                	xor    %eax,%eax
  100791:	89 44 24 04          	mov    %eax,0x4(%esp)
  100795:	c7 04 24 f9 03 00 00 	movl   $0x3f9,(%esp)
  10079c:	e8 ff 4e 00 00       	call   1056a0 <outb>

    /* Set the line status. */
    outb(COM1 + COM_LCR, COM_LCR_WLEN8 & ~COM_LCR_DLAB);
  1007a1:	b8 03 00 00 00       	mov    $0x3,%eax
  1007a6:	89 44 24 04          	mov    %eax,0x4(%esp)
  1007aa:	c7 04 24 fb 03 00 00 	movl   $0x3fb,(%esp)
  1007b1:	e8 ea 4e 00 00       	call   1056a0 <outb>

    /* Enable the FIFO. */
    outb(COM1 + COM_FCR, 0xc7);
  1007b6:	b8 c7 00 00 00       	mov    $0xc7,%eax
  1007bb:	89 44 24 04          	mov    %eax,0x4(%esp)
  1007bf:	c7 04 24 fa 03 00 00 	movl   $0x3fa,(%esp)
  1007c6:	e8 d5 4e 00 00       	call   1056a0 <outb>

    /* Turn on DTR, RTS, and OUT2. */
    outb(COM1 + COM_MCR, 0x0b);
  1007cb:	b8 0b 00 00 00       	mov    $0xb,%eax
  1007d0:	89 44 24 04          	mov    %eax,0x4(%esp)
  1007d4:	c7 04 24 fc 03 00 00 	movl   $0x3fc,(%esp)
  1007db:	e8 c0 4e 00 00       	call   1056a0 <outb>

    // Clear any preexisting overrun indications and interrupts
    // Serial COM1 doesn't exist if COM_LSR returns 0xFF
    serial_exists = (inb(COM1 + COM_LSR) != 0xFF);
  1007e0:	c7 04 24 fd 03 00 00 	movl   $0x3fd,(%esp)
  1007e7:	e8 84 4e 00 00       	call   105670 <inb>
    (void) inb(COM1 + COM_IIR);
  1007ec:	c7 04 24 fa 03 00 00 	movl   $0x3fa,(%esp)
    serial_exists = (inb(COM1 + COM_LSR) != 0xFF);
  1007f3:	fe c0                	inc    %al
  1007f5:	0f 95 05 40 16 15 00 	setne  0x151640
    (void) inb(COM1 + COM_IIR);
  1007fc:	e8 6f 4e 00 00       	call   105670 <inb>
    (void) inb(COM1 + COM_RX);
  100801:	c7 04 24 f8 03 00 00 	movl   $0x3f8,(%esp)
  100808:	e8 63 4e 00 00       	call   105670 <inb>
}
  10080d:	83 c4 08             	add    $0x8,%esp
  100810:	c3                   	ret
  100811:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  100818:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10081f:	00 

00100820 <serial_intenable>:

void serial_intenable(void)
{
    if (serial_exists) {
  100820:	80 3d 40 16 15 00 00 	cmpb   $0x0,0x151640
  100827:	75 07                	jne    100830 <serial_intenable+0x10>
  100829:	c3                   	ret
  10082a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
{
  100830:	83 ec 08             	sub    $0x8,%esp
        outb(COM1 + COM_IER, 1);
  100833:	b8 01 00 00 00       	mov    $0x1,%eax
  100838:	89 44 24 04          	mov    %eax,0x4(%esp)
  10083c:	c7 04 24 f9 03 00 00 	movl   $0x3f9,(%esp)
  100843:	e8 58 4e 00 00       	call   1056a0 <outb>
    if (serial_exists)
  100848:	80 3d 40 16 15 00 00 	cmpb   $0x0,0x151640
  10084f:	75 07                	jne    100858 <serial_intenable+0x38>
        serial_intr();
    }
}
  100851:	83 c4 08             	add    $0x8,%esp
  100854:	c3                   	ret
  100855:	8d 76 00             	lea    0x0(%esi),%esi
        cons_intr(serial_proc_data);
  100858:	c7 04 24 20 06 10 00 	movl   $0x100620,(%esp)
  10085f:	e8 7c fb ff ff       	call   1003e0 <cons_intr>
}
  100864:	83 c4 08             	add    $0x8,%esp
  100867:	c3                   	ret
  100868:	66 90                	xchg   %ax,%ax
  10086a:	66 90                	xchg   %ax,%ax
  10086c:	66 90                	xchg   %ax,%ax
  10086e:	66 90                	xchg   %ax,%ax

00100870 <kbd_proc_data>:
/*
 * Get data from the keyboard. If we finish a character, return it. Else 0.
 * Return -1 if no data.
 */
static int kbd_proc_data(void)
{
  100870:	83 ec 10             	sub    $0x10,%esp
    int c;
    uint8_t data;
    static uint32_t shift;

    if ((inb(KBSTATP) & KBS_DIB) == 0)
  100873:	c7 04 24 64 00 00 00 	movl   $0x64,(%esp)
  10087a:	e8 f1 4d 00 00       	call   105670 <inb>
  10087f:	a8 01                	test   $0x1,%al
  100881:	0f 84 19 01 00 00    	je     1009a0 <kbd_proc_data+0x130>
        return -1;

    data = inb(KBDATAP);
  100887:	c7 04 24 60 00 00 00 	movl   $0x60,(%esp)
  10088e:	e8 dd 4d 00 00       	call   105670 <inb>

    if (data == 0xE0) {
        // E0 escape character
        shift |= E0ESC;
  100893:	8b 0d 44 16 15 00    	mov    0x151644,%ecx
    if (data == 0xE0) {
  100899:	3c e0                	cmp    $0xe0,%al
  10089b:	74 6b                	je     100908 <kbd_proc_data+0x98>
        return 0;
    } else if (data & 0x80) {
  10089d:	84 c0                	test   %al,%al
  10089f:	78 7f                	js     100920 <kbd_proc_data+0xb0>
        // Key released
        data = (shift & E0ESC ? data : data & 0x7F);
        shift &= ~(shiftcode[data] | E0ESC);
        return 0;
    } else if (shift & E0ESC) {
  1008a1:	f6 c1 40             	test   $0x40,%cl
  1008a4:	74 05                	je     1008ab <kbd_proc_data+0x3b>
        // Last character was an E0 escape; or with 0x80
        data |= 0x80;
  1008a6:	0c 80                	or     $0x80,%al
        shift &= ~E0ESC;
  1008a8:	83 e1 bf             	and    $0xffffffbf,%ecx
    }

    shift |= shiftcode[data];
  1008ab:	0f b6 c0             	movzbl %al,%eax
  1008ae:	0f b6 90 00 d1 10 00 	movzbl 0x10d100(%eax),%edx
  1008b5:	09 ca                	or     %ecx,%edx
    shift ^= togglecode[data];
  1008b7:	0f b6 88 00 d0 10 00 	movzbl 0x10d000(%eax),%ecx
  1008be:	31 ca                	xor    %ecx,%edx
  1008c0:	89 15 44 16 15 00    	mov    %edx,0x151644

    c = charcode[shift & (CTL | SHIFT)][data];
  1008c6:	89 d1                	mov    %edx,%ecx
  1008c8:	83 e1 03             	and    $0x3,%ecx
    if (shift & CAPSLOCK) {
  1008cb:	f6 c2 08             	test   $0x8,%dl
    c = charcode[shift & (CTL | SHIFT)][data];
  1008ce:	8b 0c 8d e0 cf 10 00 	mov    0x10cfe0(,%ecx,4),%ecx
  1008d5:	0f b6 0c 01          	movzbl (%ecx,%eax,1),%ecx
    if (shift & CAPSLOCK) {
  1008d9:	75 15                	jne    1008f0 <kbd_proc_data+0x80>
        else if ('A' <= c && c <= 'Z')
            c += 'a' - 'A';
    }
    // Process special keys
    // Ctrl-Alt-Del: reboot
    if (!(~shift & (CTL | ALT)) && c == KEY_DEL) {
  1008db:	f7 d2                	not    %edx
  1008dd:	f6 c2 06             	test   $0x6,%dl
  1008e0:	75 08                	jne    1008ea <kbd_proc_data+0x7a>
  1008e2:	81 f9 e9 00 00 00    	cmp    $0xe9,%ecx
  1008e8:	74 7e                	je     100968 <kbd_proc_data+0xf8>
        dprintf("Rebooting!\n");
        outb(0x92, 0x3);  // courtesy of Chris Frost
    }

    return c;
}
  1008ea:	89 c8                	mov    %ecx,%eax
  1008ec:	83 c4 10             	add    $0x10,%esp
  1008ef:	c3                   	ret
        if ('a' <= c && c <= 'z')
  1008f0:	8d 41 9f             	lea    -0x61(%ecx),%eax
  1008f3:	83 f8 19             	cmp    $0x19,%eax
  1008f6:	77 50                	ja     100948 <kbd_proc_data+0xd8>
            c += 'A' - 'a';
  1008f8:	83 e9 20             	sub    $0x20,%ecx
}
  1008fb:	83 c4 10             	add    $0x10,%esp
  1008fe:	89 c8                	mov    %ecx,%eax
  100900:	c3                   	ret
  100901:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        shift |= E0ESC;
  100908:	83 c9 40             	or     $0x40,%ecx
  10090b:	89 0d 44 16 15 00    	mov    %ecx,0x151644
        return 0;
  100911:	31 c9                	xor    %ecx,%ecx
}
  100913:	89 c8                	mov    %ecx,%eax
  100915:	83 c4 10             	add    $0x10,%esp
  100918:	c3                   	ret
  100919:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        data = (shift & E0ESC ? data : data & 0x7F);
  100920:	f6 c1 40             	test   $0x40,%cl
  100923:	75 02                	jne    100927 <kbd_proc_data+0xb7>
  100925:	24 7f                	and    $0x7f,%al
        shift &= ~(shiftcode[data] | E0ESC);
  100927:	0f b6 c0             	movzbl %al,%eax
  10092a:	0f b6 80 00 d1 10 00 	movzbl 0x10d100(%eax),%eax
  100931:	0c 40                	or     $0x40,%al
  100933:	0f b6 c0             	movzbl %al,%eax
  100936:	f7 d0                	not    %eax
  100938:	21 c8                	and    %ecx,%eax
        return 0;
  10093a:	31 c9                	xor    %ecx,%ecx
        shift &= ~(shiftcode[data] | E0ESC);
  10093c:	a3 44 16 15 00       	mov    %eax,0x151644
        return 0;
  100941:	eb d0                	jmp    100913 <kbd_proc_data+0xa3>
  100943:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  100948:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
        else if ('A' <= c && c <= 'Z')
  10094c:	8d 59 bf             	lea    -0x41(%ecx),%ebx
            c += 'a' - 'A';
  10094f:	8d 41 20             	lea    0x20(%ecx),%eax
  100952:	83 fb 1a             	cmp    $0x1a,%ebx
  100955:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
  100959:	0f 42 c8             	cmovb  %eax,%ecx
  10095c:	e9 7a ff ff ff       	jmp    1008db <kbd_proc_data+0x6b>
  100961:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        dprintf("Rebooting!\n");
  100968:	c7 04 24 e1 c2 10 00 	movl   $0x10c2e1,(%esp)
  10096f:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  100973:	e8 38 41 00 00       	call   104ab0 <dprintf>
        outb(0x92, 0x3);  // courtesy of Chris Frost
  100978:	b8 03 00 00 00       	mov    $0x3,%eax
  10097d:	89 44 24 04          	mov    %eax,0x4(%esp)
  100981:	c7 04 24 92 00 00 00 	movl   $0x92,(%esp)
  100988:	e8 13 4d 00 00       	call   1056a0 <outb>
  10098d:	8b 4c 24 08          	mov    0x8(%esp),%ecx
  100991:	e9 54 ff ff ff       	jmp    1008ea <kbd_proc_data+0x7a>
  100996:	66 90                	xchg   %ax,%ax
  100998:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10099f:	00 
        return -1;
  1009a0:	b9 ff ff ff ff       	mov    $0xffffffff,%ecx
  1009a5:	e9 40 ff ff ff       	jmp    1008ea <kbd_proc_data+0x7a>
  1009aa:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

001009b0 <keyboard_intr>:

void keyboard_intr(void)
{
  1009b0:	83 ec 04             	sub    $0x4,%esp
    cons_intr(kbd_proc_data);
  1009b3:	c7 04 24 70 08 10 00 	movl   $0x100870,(%esp)
  1009ba:	e8 21 fa ff ff       	call   1003e0 <cons_intr>
}
  1009bf:	58                   	pop    %eax
  1009c0:	c3                   	ret
  1009c1:	66 90                	xchg   %ax,%ax
  1009c3:	66 90                	xchg   %ax,%ax
  1009c5:	66 90                	xchg   %ax,%ax
  1009c7:	66 90                	xchg   %ax,%ax
  1009c9:	66 90                	xchg   %ax,%ax
  1009cb:	66 90                	xchg   %ax,%ax
  1009cd:	66 90                	xchg   %ax,%ax
  1009cf:	90                   	nop

001009d0 <devinit>:
void bufcache_init(void);
void inode_init(void);
void file_init(void);

void devinit(uintptr_t mbi_addr)
{
  1009d0:	83 ec 0c             	sub    $0xc,%esp
  1009d3:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  1009d7:	8b 5c 24 10          	mov    0x10(%esp),%ebx
    seg_init(0);
  1009db:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
  1009e2:	e8 e9 46 00 00       	call   1050d0 <seg_init>

    enable_sse();
  1009e7:	e8 c4 4a 00 00       	call   1054b0 <enable_sse>

    cons_init();
  1009ec:	e8 af f9 ff ff       	call   1003a0 <cons_init>

    debug_init();
  1009f1:	e8 4a 3d 00 00       	call   104740 <debug_init>
    KERN_INFO("[BSP KERN] cons initialized.\n");
  1009f6:	c7 04 24 ed c2 10 00 	movl   $0x10c2ed,(%esp)
  1009fd:	e8 9e 3d 00 00       	call   1047a0 <debug_info>
    KERN_INFO("[BSP KERN] devinit mbi_addr: %d\n", mbi_addr);
  100a02:	89 5c 24 04          	mov    %ebx,0x4(%esp)
  100a06:	c7 04 24 00 d2 10 00 	movl   $0x10d200,(%esp)
  100a0d:	e8 8e 3d 00 00       	call   1047a0 <debug_info>

    /* pcpu init codes */
    pcpu_init();
  100a12:	e8 59 5a 00 00       	call   106470 <pcpu_init>
    KERN_INFO("[BSP KERN] PCPU initialized\n");
  100a17:	c7 04 24 0b c3 10 00 	movl   $0x10c30b,(%esp)
  100a1e:	e8 7d 3d 00 00       	call   1047a0 <debug_info>

    tsc_init();
  100a23:	e8 68 11 00 00       	call   101b90 <tsc_init>
    KERN_INFO("[BSP KERN] TSC initialized\n");
  100a28:	c7 04 24 28 c3 10 00 	movl   $0x10c328,(%esp)
  100a2f:	e8 6c 3d 00 00       	call   1047a0 <debug_info>

    intr_init();
  100a34:	e8 37 06 00 00       	call   101070 <intr_init>
    KERN_INFO("[BSP KERN] INTR initialized\n");
  100a39:	c7 04 24 44 c3 10 00 	movl   $0x10c344,(%esp)
  100a40:	e8 5b 3d 00 00       	call   1047a0 <debug_info>

    trap_init(0);
  100a45:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
  100a4c:	e8 4f 91 00 00       	call   109ba0 <trap_init>

    pmmap_init(mbi_addr);
  100a51:	89 1c 24             	mov    %ebx,(%esp)
  100a54:	e8 67 01 00 00       	call   100bc0 <pmmap_init>

    bufcache_init();  // buffer cache
  100a59:	e8 b2 93 00 00       	call   109e10 <bufcache_init>
    file_init();      // file table
  100a5e:	e8 7d a8 00 00       	call   10b2e0 <file_init>
    inode_init();     // inode cache
  100a63:	e8 d8 9d 00 00       	call   10a840 <inode_init>
    ide_init();
  100a68:	e8 83 34 00 00       	call   103ef0 <ide_init>
    KERN_INFO("[BSP KERN] IDE disk driver initialized\n");
}
  100a6d:	8b 5c 24 08          	mov    0x8(%esp),%ebx
    KERN_INFO("[BSP KERN] IDE disk driver initialized\n");
  100a71:	b8 24 d2 10 00       	mov    $0x10d224,%eax
  100a76:	89 44 24 10          	mov    %eax,0x10(%esp)
}
  100a7a:	83 c4 0c             	add    $0xc,%esp
    KERN_INFO("[BSP KERN] IDE disk driver initialized\n");
  100a7d:	e9 1e 3d 00 00       	jmp    1047a0 <debug_info>
  100a82:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  100a88:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  100a8f:	00 

00100a90 <devinit_ap>:

void devinit_ap(void)
{
  100a90:	83 ec 14             	sub    $0x14,%esp
  100a93:	89 5c 24 10          	mov    %ebx,0x10(%esp)
    /* Figure out the current (booting) kernel stack) */
    struct kstack *ks = (struct kstack *) ROUNDDOWN(read_esp(), KSTACK_SIZE);
  100a97:	e8 44 49 00 00       	call   1053e0 <read_esp>
  100a9c:	89 c3                	mov    %eax,%ebx
  100a9e:	81 e3 00 f0 ff ff    	and    $0xfffff000,%ebx

    KERN_ASSERT(ks != NULL);
  100aa4:	3d ff 0f 00 00       	cmp    $0xfff,%eax
  100aa9:	76 6d                	jbe    100b18 <devinit_ap+0x88>
    KERN_ASSERT(1 <= ks->cpu_idx && ks->cpu_idx < 8);
  100aab:	8b 83 1c 01 00 00    	mov    0x11c(%ebx),%eax
  100ab1:	8d 50 ff             	lea    -0x1(%eax),%edx
  100ab4:	83 fa 06             	cmp    $0x6,%edx
  100ab7:	0f 87 94 00 00 00    	ja     100b51 <devinit_ap+0xc1>

    /* kernel stack for this cpu initialized */
    seg_init(ks->cpu_idx);
  100abd:	89 04 24             	mov    %eax,(%esp)
  100ac0:	e8 0b 46 00 00       	call   1050d0 <seg_init>

    pcpu_init();
  100ac5:	e8 a6 59 00 00       	call   106470 <pcpu_init>
    KERN_INFO("[AP%d KERN] PCPU initialized\n", ks->cpu_idx);
  100aca:	8b 83 1c 01 00 00    	mov    0x11c(%ebx),%eax
  100ad0:	c7 04 24 9c c3 10 00 	movl   $0x10c39c,(%esp)
  100ad7:	89 44 24 04          	mov    %eax,0x4(%esp)
  100adb:	e8 c0 3c 00 00       	call   1047a0 <debug_info>

    intr_init();
  100ae0:	e8 8b 05 00 00       	call   101070 <intr_init>
    KERN_INFO("[AP%d KERN] INTR initialized.\n", ks->cpu_idx);
  100ae5:	8b 83 1c 01 00 00    	mov    0x11c(%ebx),%eax
  100aeb:	c7 04 24 70 d2 10 00 	movl   $0x10d270,(%esp)
  100af2:	89 44 24 04          	mov    %eax,0x4(%esp)
  100af6:	e8 a5 3c 00 00       	call   1047a0 <debug_info>

    trap_init(ks->cpu_idx);
  100afb:	8b 83 1c 01 00 00    	mov    0x11c(%ebx),%eax
  100b01:	89 04 24             	mov    %eax,(%esp)
  100b04:	e8 97 90 00 00       	call   109ba0 <trap_init>

    paging_init_ap();
}
  100b09:	8b 5c 24 10          	mov    0x10(%esp),%ebx
  100b0d:	83 c4 14             	add    $0x14,%esp
    paging_init_ap();
  100b10:	e9 3b 74 00 00       	jmp    107f50 <paging_init_ap>
  100b15:	8d 76 00             	lea    0x0(%esi),%esi
    KERN_ASSERT(ks != NULL);
  100b18:	c7 04 24 89 c3 10 00 	movl   $0x10c389,(%esp)
  100b1f:	b8 61 c3 10 00       	mov    $0x10c361,%eax
  100b24:	89 44 24 0c          	mov    %eax,0xc(%esp)
  100b28:	b8 6c c3 10 00       	mov    $0x10c36c,%eax
  100b2d:	89 44 24 08          	mov    %eax,0x8(%esp)
  100b31:	b8 3d 00 00 00       	mov    $0x3d,%eax
  100b36:	89 44 24 04          	mov    %eax,0x4(%esp)
  100b3a:	e8 f1 3c 00 00       	call   104830 <debug_panic>
    KERN_ASSERT(1 <= ks->cpu_idx && ks->cpu_idx < 8);
  100b3f:	8b 83 1c 01 00 00    	mov    0x11c(%ebx),%eax
  100b45:	8d 50 ff             	lea    -0x1(%eax),%edx
  100b48:	83 fa 06             	cmp    $0x6,%edx
  100b4b:	0f 86 6c ff ff ff    	jbe    100abd <devinit_ap+0x2d>
  100b51:	b8 4c d2 10 00       	mov    $0x10d24c,%eax
  100b56:	ba 6c c3 10 00       	mov    $0x10c36c,%edx
  100b5b:	89 44 24 0c          	mov    %eax,0xc(%esp)
  100b5f:	b9 3e 00 00 00       	mov    $0x3e,%ecx
  100b64:	89 54 24 08          	mov    %edx,0x8(%esp)
  100b68:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  100b6c:	c7 04 24 89 c3 10 00 	movl   $0x10c389,(%esp)
  100b73:	e8 b8 3c 00 00       	call   104830 <debug_panic>
    seg_init(ks->cpu_idx);
  100b78:	8b 83 1c 01 00 00    	mov    0x11c(%ebx),%eax
  100b7e:	e9 3a ff ff ff       	jmp    100abd <devinit_ap+0x2d>
  100b83:	66 90                	xchg   %ax,%ax
  100b85:	66 90                	xchg   %ax,%ax
  100b87:	66 90                	xchg   %ax,%ax
  100b89:	66 90                	xchg   %ax,%ax
  100b8b:	66 90                	xchg   %ax,%ax
  100b8d:	66 90                	xchg   %ax,%ax
  100b8f:	90                   	nop

00100b90 <pmmap_alloc_slot>:
    if (unlikely(pmmap_slots_next_free == 128))
  100b90:	a1 7c 16 15 00       	mov    0x15167c,%eax
  100b95:	3d 80 00 00 00       	cmp    $0x80,%eax
  100b9a:	74 14                	je     100bb0 <pmmap_alloc_slot+0x20>
    return &pmmap_slots[pmmap_slots_next_free++];
  100b9c:	8d 50 01             	lea    0x1(%eax),%edx
  100b9f:	89 15 7c 16 15 00    	mov    %edx,0x15167c
  100ba5:	8d 04 80             	lea    (%eax,%eax,4),%eax
  100ba8:	8d 04 85 80 16 15 00 	lea    0x151680(,%eax,4),%eax
  100baf:	c3                   	ret
        return NULL;
  100bb0:	31 c0                	xor    %eax,%eax
}
  100bb2:	c3                   	ret
  100bb3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  100bb8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  100bbf:	00 

00100bc0 <pmmap_init>:
                  (slot->type == MEM_NVS) ? "ACPI NVS" : "unknown");
    }
}

void pmmap_init(uintptr_t mbi_addr)
{
  100bc0:	83 ec 48             	sub    $0x48,%esp
  100bc3:	89 5c 24 38          	mov    %ebx,0x38(%esp)
  100bc7:	8b 5c 24 4c          	mov    0x4c(%esp),%ebx
  100bcb:	89 7c 24 40          	mov    %edi,0x40(%esp)
    KERN_INFO("\n");

    mboot_info_t *mbi = (mboot_info_t *) mbi_addr;
    mboot_mmap_t *p = (mboot_mmap_t *) mbi->mmap_addr;

    SLIST_INIT(&pmmap_list);
  100bcf:	31 ff                	xor    %edi,%edi
    KERN_INFO("\n");
  100bd1:	c7 04 24 f4 c8 10 00 	movl   $0x10c8f4,(%esp)
  100bd8:	e8 c3 3b 00 00       	call   1047a0 <debug_info>
    SLIST_INIT(&pmmap_sublist[PMMAP_USABLE]);
  100bdd:	31 d2                	xor    %edx,%edx
    SLIST_INIT(&pmmap_sublist[PMMAP_RESV]);
  100bdf:	31 c9                	xor    %ecx,%ecx
    SLIST_INIT(&pmmap_list);
  100be1:	89 3d 78 16 15 00    	mov    %edi,0x151678
    SLIST_INIT(&pmmap_sublist[PMMAP_ACPI]);
  100be7:	31 ff                	xor    %edi,%edi
    mboot_mmap_t *p = (mboot_mmap_t *) mbi->mmap_addr;
  100be9:	8b 43 30             	mov    0x30(%ebx),%eax
    SLIST_INIT(&pmmap_sublist[PMMAP_ACPI]);
  100bec:	89 3d 70 16 15 00    	mov    %edi,0x151670
    SLIST_INIT(&pmmap_sublist[PMMAP_NVS]);

    /*
     * Copy memory map information from multiboot information mbi to pmmap.
     */
    while ((uintptr_t) p - (uintptr_t) mbi->mmap_addr < mbi->mmap_length) {
  100bf2:	8b 7b 2c             	mov    0x2c(%ebx),%edi
    SLIST_INIT(&pmmap_sublist[PMMAP_USABLE]);
  100bf5:	89 15 68 16 15 00    	mov    %edx,0x151668
    SLIST_INIT(&pmmap_sublist[PMMAP_NVS]);
  100bfb:	31 d2                	xor    %edx,%edx
    SLIST_INIT(&pmmap_sublist[PMMAP_RESV]);
  100bfd:	89 0d 6c 16 15 00    	mov    %ecx,0x15166c
    SLIST_INIT(&pmmap_sublist[PMMAP_NVS]);
  100c03:	89 15 74 16 15 00    	mov    %edx,0x151674
    while ((uintptr_t) p - (uintptr_t) mbi->mmap_addr < mbi->mmap_length) {
  100c09:	89 7c 24 1c          	mov    %edi,0x1c(%esp)
  100c0d:	85 ff                	test   %edi,%edi
  100c0f:	0f 84 93 02 00 00    	je     100ea8 <pmmap_init+0x2e8>
  100c15:	89 6c 24 44          	mov    %ebp,0x44(%esp)
  100c19:	8b 2d 7c 16 15 00    	mov    0x15167c,%ebp
  100c1f:	ba e8 ff ff ff       	mov    $0xffffffe8,%edx
  100c24:	89 74 24 3c          	mov    %esi,0x3c(%esp)
    mboot_mmap_t *p = (mboot_mmap_t *) mbi->mmap_addr;
  100c28:	31 db                	xor    %ebx,%ebx
    while ((uintptr_t) p - (uintptr_t) mbi->mmap_addr < mbi->mmap_length) {
  100c2a:	29 c2                	sub    %eax,%edx
    mboot_mmap_t *p = (mboot_mmap_t *) mbi->mmap_addr;
  100c2c:	c6 44 24 27 00       	movb   $0x0,0x27(%esp)
  100c31:	8d 78 18             	lea    0x18(%eax),%edi
  100c34:	89 5c 24 18          	mov    %ebx,0x18(%esp)
  100c38:	c6 44 24 10 00       	movb   $0x0,0x10(%esp)
    while ((uintptr_t) p - (uintptr_t) mbi->mmap_addr < mbi->mmap_length) {
  100c3d:	89 54 24 20          	mov    %edx,0x20(%esp)
  100c41:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  100c48:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  100c4f:	00 
        uintptr_t start, end;
        uint32_t type;

        if (p->base_addr_high != 0)  /* ignore address above 4G */
  100c50:	8b 48 08             	mov    0x8(%eax),%ecx
  100c53:	85 c9                	test   %ecx,%ecx
  100c55:	0f 85 9a 00 00 00    	jne    100cf5 <pmmap_init+0x135>
            goto next;
        else
            start = p->base_addr_low;

        if (p->length_high != 0 || p->length_low >= 0xffffffff - start)
  100c5b:	8b 50 10             	mov    0x10(%eax),%edx
            start = p->base_addr_low;
  100c5e:	8b 48 04             	mov    0x4(%eax),%ecx
        if (p->length_high != 0 || p->length_low >= 0xffffffff - start)
  100c61:	85 d2                	test   %edx,%edx
  100c63:	75 0e                	jne    100c73 <pmmap_init+0xb3>
  100c65:	8b 70 0c             	mov    0xc(%eax),%esi
  100c68:	89 cb                	mov    %ecx,%ebx
  100c6a:	f7 d3                	not    %ebx
            end = 0xffffffff;
        else
            end = start + p->length_low;
  100c6c:	8d 14 0e             	lea    (%esi,%ecx,1),%edx
        if (p->length_high != 0 || p->length_low >= 0xffffffff - start)
  100c6f:	39 de                	cmp    %ebx,%esi
  100c71:	72 05                	jb     100c78 <pmmap_init+0xb8>
            end = 0xffffffff;
  100c73:	ba ff ff ff ff       	mov    $0xffffffff,%edx
    if (unlikely(pmmap_slots_next_free == 128))
  100c78:	81 fd 80 00 00 00    	cmp    $0x80,%ebp

        type = p->type;
  100c7e:	8b 58 14             	mov    0x14(%eax),%ebx
    if (unlikely(pmmap_slots_next_free == 128))
  100c81:	0f 84 79 f3 ff ff    	je     100000 <pmmap_init.cold>
    return &pmmap_slots[pmmap_slots_next_free++];
  100c87:	8d 45 01             	lea    0x1(%ebp),%eax
  100c8a:	89 44 24 10          	mov    %eax,0x10(%esp)
  100c8e:	8d 04 ad 00 00 00 00 	lea    0x0(,%ebp,4),%eax
  100c95:	89 44 24 14          	mov    %eax,0x14(%esp)
  100c99:	01 e8                	add    %ebp,%eax
    free_slot->start = start;
  100c9b:	89 0c 85 80 16 15 00 	mov    %ecx,0x151680(,%eax,4)
    return &pmmap_slots[pmmap_slots_next_free++];
  100ca2:	8d 34 85 80 16 15 00 	lea    0x151680(,%eax,4),%esi
    SLIST_FOREACH(slot, &pmmap_list, next) {
  100ca9:	8b 44 24 18          	mov    0x18(%esp),%eax
    free_slot->end = end;
  100cad:	89 56 04             	mov    %edx,0x4(%esi)
    free_slot->type = type;
  100cb0:	89 5e 08             	mov    %ebx,0x8(%esi)
    SLIST_FOREACH(slot, &pmmap_list, next) {
  100cb3:	85 c0                	test   %eax,%eax
  100cb5:	0f 84 15 02 00 00    	je     100ed0 <pmmap_init+0x310>
    last_slot = NULL;
  100cbb:	31 db                	xor    %ebx,%ebx
  100cbd:	eb 0c                	jmp    100ccb <pmmap_init+0x10b>
  100cbf:	90                   	nop
    SLIST_FOREACH(slot, &pmmap_list, next) {
  100cc0:	8b 50 0c             	mov    0xc(%eax),%edx
  100cc3:	89 c3                	mov    %eax,%ebx
  100cc5:	85 d2                	test   %edx,%edx
  100cc7:	74 10                	je     100cd9 <pmmap_init+0x119>
  100cc9:	89 d0                	mov    %edx,%eax
        if (start < slot->start)
  100ccb:	3b 08                	cmp    (%eax),%ecx
  100ccd:	73 f1                	jae    100cc0 <pmmap_init+0x100>
    if (last_slot == NULL) {
  100ccf:	85 db                	test   %ebx,%ebx
  100cd1:	0f 84 f9 01 00 00    	je     100ed0 <pmmap_init+0x310>
  100cd7:	89 d8                	mov    %ebx,%eax
        SLIST_INSERT_AFTER(last_slot, free_slot, next);
  100cd9:	8b 54 24 14          	mov    0x14(%esp),%edx
  100cdd:	8b 48 0c             	mov    0xc(%eax),%ecx
  100ce0:	01 ea                	add    %ebp,%edx
    return &pmmap_slots[pmmap_slots_next_free++];
  100ce2:	8b 6c 24 10          	mov    0x10(%esp),%ebp
        SLIST_INSERT_AFTER(last_slot, free_slot, next);
  100ce6:	89 0c 95 8c 16 15 00 	mov    %ecx,0x15168c(,%edx,4)
  100ced:	c6 44 24 10 01       	movb   $0x1,0x10(%esp)
  100cf2:	89 70 0c             	mov    %esi,0xc(%eax)
    while ((uintptr_t) p - (uintptr_t) mbi->mmap_addr < mbi->mmap_length) {
  100cf5:	8b 74 24 20          	mov    0x20(%esp),%esi

        pmmap_insert(start, end, type);

      next:
        p = (mboot_mmap_t *) (((uint32_t) p) + sizeof(mboot_mmap_t) /* p->size */);
  100cf9:	89 f8                	mov    %edi,%eax
    while ((uintptr_t) p - (uintptr_t) mbi->mmap_addr < mbi->mmap_length) {
  100cfb:	83 c7 18             	add    $0x18,%edi
  100cfe:	8d 14 3e             	lea    (%esi,%edi,1),%edx
  100d01:	3b 54 24 1c          	cmp    0x1c(%esp),%edx
  100d05:	0f 82 45 ff ff ff    	jb     100c50 <pmmap_init+0x90>
  100d0b:	80 7c 24 27 00       	cmpb   $0x0,0x27(%esp)
  100d10:	74 09                	je     100d1b <pmmap_init+0x15b>
  100d12:	8b 44 24 18          	mov    0x18(%esp),%eax
  100d16:	a3 78 16 15 00       	mov    %eax,0x151678
  100d1b:	80 7c 24 10 00       	cmpb   $0x0,0x10(%esp)
  100d20:	74 06                	je     100d28 <pmmap_init+0x168>
  100d22:	89 2d 7c 16 15 00    	mov    %ebp,0x15167c
    SLIST_FOREACH(slot, &pmmap_list, next) {
  100d28:	8b 1d 78 16 15 00    	mov    0x151678,%ebx
    struct pmmap *last_slot[4] = { NULL, NULL, NULL, NULL };
  100d2e:	31 c0                	xor    %eax,%eax
  100d30:	31 ed                	xor    %ebp,%ebp
  100d32:	89 44 24 2c          	mov    %eax,0x2c(%esp)
  100d36:	31 c0                	xor    %eax,%eax
  100d38:	89 6c 24 28          	mov    %ebp,0x28(%esp)
  100d3c:	89 44 24 30          	mov    %eax,0x30(%esp)
    SLIST_FOREACH(slot, &pmmap_list, next) {
  100d40:	85 db                	test   %ebx,%ebx
  100d42:	0f 84 da 01 00 00    	je     100f22 <pmmap_init+0x362>
        if ((next_slot = SLIST_NEXT(slot, next)) == NULL)
  100d48:	8b 43 0c             	mov    0xc(%ebx),%eax
    struct pmmap *last_slot[4] = { NULL, NULL, NULL, NULL };
  100d4b:	31 ff                	xor    %edi,%edi
  100d4d:	89 7c 24 34          	mov    %edi,0x34(%esp)
        if ((next_slot = SLIST_NEXT(slot, next)) == NULL)
  100d51:	85 c0                	test   %eax,%eax
  100d53:	74 2d                	je     100d82 <pmmap_init+0x1c2>
  100d55:	8d 76 00             	lea    0x0(%esi),%esi
  100d58:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  100d5f:	00 
        if (slot->start <= next_slot->start &&
  100d60:	8b 10                	mov    (%eax),%edx
  100d62:	3b 13                	cmp    (%ebx),%edx
  100d64:	72 13                	jb     100d79 <pmmap_init+0x1b9>
            slot->end >= next_slot->start &&
  100d66:	8b 4b 04             	mov    0x4(%ebx),%ecx
        if (slot->start <= next_slot->start &&
  100d69:	39 d1                	cmp    %edx,%ecx
  100d6b:	72 0c                	jb     100d79 <pmmap_init+0x1b9>
            slot->end >= next_slot->start &&
  100d6d:	8b 78 08             	mov    0x8(%eax),%edi
  100d70:	39 7b 08             	cmp    %edi,0x8(%ebx)
  100d73:	0f 84 7f 01 00 00    	je     100ef8 <pmmap_init+0x338>
        SLIST_INSERT_HEAD(&pmmap_list, free_slot, next);
  100d79:	89 c3                	mov    %eax,%ebx
        if ((next_slot = SLIST_NEXT(slot, next)) == NULL)
  100d7b:	8b 43 0c             	mov    0xc(%ebx),%eax
  100d7e:	85 c0                	test   %eax,%eax
  100d80:	75 de                	jne    100d60 <pmmap_init+0x1a0>
    SLIST_FOREACH(slot, &pmmap_list, next) {
  100d82:	8b 1d 78 16 15 00    	mov    0x151678,%ebx
  100d88:	85 db                	test   %ebx,%ebx
  100d8a:	75 28                	jne    100db4 <pmmap_init+0x1f4>
  100d8c:	e9 91 01 00 00       	jmp    100f22 <pmmap_init+0x362>
  100d91:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        if (last_slot[sublist_nr] != NULL)
  100d98:	8b 54 84 28          	mov    0x28(%esp,%eax,4),%edx
  100d9c:	85 d2                	test   %edx,%edx
  100d9e:	74 51                	je     100df1 <pmmap_init+0x231>
        last_slot[sublist_nr] = slot;
  100da0:	89 5c 84 28          	mov    %ebx,0x28(%esp,%eax,4)
            SLIST_INSERT_AFTER(last_slot[sublist_nr], slot, type_next);
  100da4:	8b 4a 10             	mov    0x10(%edx),%ecx
  100da7:	89 4b 10             	mov    %ecx,0x10(%ebx)
  100daa:	89 5a 10             	mov    %ebx,0x10(%edx)
    SLIST_FOREACH(slot, &pmmap_list, next) {
  100dad:	8b 5b 0c             	mov    0xc(%ebx),%ebx
  100db0:	85 db                	test   %ebx,%ebx
  100db2:	74 59                	je     100e0d <pmmap_init+0x24d>
        sublist_nr = PMMAP_SUBLIST_NR(slot->type);
  100db4:	8b 43 08             	mov    0x8(%ebx),%eax
  100db7:	48                   	dec    %eax
  100db8:	83 f8 03             	cmp    $0x3,%eax
  100dbb:	76 db                	jbe    100d98 <pmmap_init+0x1d8>
        KERN_ASSERT(sublist_nr != -1);
  100dbd:	ba f0 c3 10 00       	mov    $0x10c3f0,%edx
  100dc2:	b9 6c c3 10 00       	mov    $0x10c36c,%ecx
  100dc7:	89 54 24 0c          	mov    %edx,0xc(%esp)
  100dcb:	be 6b 00 00 00       	mov    $0x6b,%esi
  100dd0:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  100dd4:	89 74 24 04          	mov    %esi,0x4(%esp)
  100dd8:	c7 04 24 df c3 10 00 	movl   $0x10c3df,(%esp)
  100ddf:	e8 4c 3a 00 00       	call   104830 <debug_panic>
        sublist_nr = PMMAP_SUBLIST_NR(slot->type);
  100de4:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
        if (last_slot[sublist_nr] != NULL)
  100de9:	8b 54 84 28          	mov    0x28(%esp,%eax,4),%edx
  100ded:	85 d2                	test   %edx,%edx
  100def:	75 af                	jne    100da0 <pmmap_init+0x1e0>
        last_slot[sublist_nr] = slot;
  100df1:	89 5c 84 28          	mov    %ebx,0x28(%esp,%eax,4)
            SLIST_INSERT_HEAD(&pmmap_sublist[sublist_nr], slot, type_next);
  100df5:	8b 14 85 68 16 15 00 	mov    0x151668(,%eax,4),%edx
  100dfc:	89 1c 85 68 16 15 00 	mov    %ebx,0x151668(,%eax,4)
  100e03:	89 53 10             	mov    %edx,0x10(%ebx)
    SLIST_FOREACH(slot, &pmmap_list, next) {
  100e06:	8b 5b 0c             	mov    0xc(%ebx),%ebx
  100e09:	85 db                	test   %ebx,%ebx
  100e0b:	75 a7                	jne    100db4 <pmmap_init+0x1f4>
    if (last_slot[PMMAP_USABLE] != NULL)
  100e0d:	8b 44 24 28          	mov    0x28(%esp),%eax
  100e11:	85 c0                	test   %eax,%eax
  100e13:	74 08                	je     100e1d <pmmap_init+0x25d>
        max_usable_memory = last_slot[PMMAP_USABLE]->end;
  100e15:	8b 40 04             	mov    0x4(%eax),%eax
  100e18:	a3 64 16 15 00       	mov    %eax,0x151664
    SLIST_FOREACH(slot, &pmmap_list, next) {
  100e1d:	8b 1d 78 16 15 00    	mov    0x151678,%ebx
  100e23:	85 db                	test   %ebx,%ebx
  100e25:	0f 84 f7 00 00 00    	je     100f22 <pmmap_init+0x362>
  100e2b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
        KERN_INFO("BIOS-e820: 0x%08x - 0x%08x (%s)\n",
  100e30:	8b 43 08             	mov    0x8(%ebx),%eax
  100e33:	be ba c3 10 00       	mov    $0x10c3ba,%esi
  100e38:	48                   	dec    %eax
  100e39:	83 f8 03             	cmp    $0x3,%eax
  100e3c:	77 07                	ja     100e45 <pmmap_init+0x285>
  100e3e:	8b 34 85 e0 e4 10 00 	mov    0x10e4e0(,%eax,4),%esi
  100e45:	8b 13                	mov    (%ebx),%edx
  100e47:	8b 43 04             	mov    0x4(%ebx),%eax
  100e4a:	39 c2                	cmp    %eax,%edx
  100e4c:	74 0a                	je     100e58 <pmmap_init+0x298>
  100e4e:	31 c9                	xor    %ecx,%ecx
  100e50:	83 f8 ff             	cmp    $0xffffffff,%eax
  100e53:	0f 95 c1             	setne  %cl
  100e56:	29 c8                	sub    %ecx,%eax
  100e58:	89 74 24 0c          	mov    %esi,0xc(%esp)
  100e5c:	89 44 24 08          	mov    %eax,0x8(%esp)
  100e60:	89 54 24 04          	mov    %edx,0x4(%esp)
  100e64:	c7 04 24 90 d2 10 00 	movl   $0x10d290,(%esp)
  100e6b:	e8 30 39 00 00       	call   1047a0 <debug_info>
    SLIST_FOREACH(slot, &pmmap_list, next) {
  100e70:	8b 5b 0c             	mov    0xc(%ebx),%ebx
  100e73:	85 db                	test   %ebx,%ebx
  100e75:	75 b9                	jne    100e30 <pmmap_init+0x270>
    pmmap_merge();
    pmmap_dump();

    /* count the number of pmmap entries */
    struct pmmap *slot;
    SLIST_FOREACH(slot, &pmmap_list, next) {
  100e77:	8b 15 78 16 15 00    	mov    0x151678,%edx
  100e7d:	85 d2                	test   %edx,%edx
  100e7f:	0f 84 9d 00 00 00    	je     100f22 <pmmap_init+0x362>
  100e85:	a1 60 16 15 00       	mov    0x151660,%eax
  100e8a:	40                   	inc    %eax
  100e8b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  100e90:	8b 52 0c             	mov    0xc(%edx),%edx
  100e93:	89 c1                	mov    %eax,%ecx
  100e95:	40                   	inc    %eax
  100e96:	85 d2                	test   %edx,%edx
  100e98:	75 f6                	jne    100e90 <pmmap_init+0x2d0>
  100e9a:	89 0d 60 16 15 00    	mov    %ecx,0x151660
  100ea0:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  100ea4:	8b 6c 24 44          	mov    0x44(%esp),%ebp
        pmmap_nentries++;
    }

    /* Calculate the maximum page number */
    mem_npages = rounddown(max_usable_memory, PAGESIZE) / PAGESIZE;
  100ea8:	b8 00 10 00 00       	mov    $0x1000,%eax
  100ead:	89 44 24 04          	mov    %eax,0x4(%esp)
  100eb1:	a1 64 16 15 00       	mov    0x151664,%eax
  100eb6:	89 04 24             	mov    %eax,(%esp)
  100eb9:	e8 e2 44 00 00       	call   1053a0 <rounddown>
}
  100ebe:	8b 5c 24 38          	mov    0x38(%esp),%ebx
  100ec2:	8b 7c 24 40          	mov    0x40(%esp),%edi
  100ec6:	83 c4 48             	add    $0x48,%esp
  100ec9:	c3                   	ret
  100eca:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
        SLIST_INSERT_HEAD(&pmmap_list, free_slot, next);
  100ed0:	c6 44 24 27 01       	movb   $0x1,0x27(%esp)
  100ed5:	8b 44 24 14          	mov    0x14(%esp),%eax
  100ed9:	01 c5                	add    %eax,%ebp
  100edb:	8b 44 24 18          	mov    0x18(%esp),%eax
  100edf:	89 74 24 18          	mov    %esi,0x18(%esp)
  100ee3:	89 04 ad 8c 16 15 00 	mov    %eax,0x15168c(,%ebp,4)
    return &pmmap_slots[pmmap_slots_next_free++];
  100eea:	8b 6c 24 10          	mov    0x10(%esp),%ebp
        SLIST_INSERT_HEAD(&pmmap_list, free_slot, next);
  100eee:	c6 44 24 10 01       	movb   $0x1,0x10(%esp)
  100ef3:	e9 fd fd ff ff       	jmp    100cf5 <pmmap_init+0x135>
            slot->end = max(slot->end, next_slot->end);
  100ef8:	8b 40 04             	mov    0x4(%eax),%eax
  100efb:	89 0c 24             	mov    %ecx,(%esp)
  100efe:	89 44 24 04          	mov    %eax,0x4(%esp)
  100f02:	e8 79 44 00 00       	call   105380 <max>
  100f07:	89 43 04             	mov    %eax,0x4(%ebx)
            SLIST_REMOVE_AFTER(slot, next);
  100f0a:	8b 43 0c             	mov    0xc(%ebx),%eax
  100f0d:	8b 40 0c             	mov    0xc(%eax),%eax
  100f10:	89 43 0c             	mov    %eax,0xc(%ebx)
    SLIST_FOREACH(slot, &pmmap_list, next) {
  100f13:	85 c0                	test   %eax,%eax
  100f15:	0f 84 67 fe ff ff    	je     100d82 <pmmap_init+0x1c2>
        SLIST_INSERT_HEAD(&pmmap_list, free_slot, next);
  100f1b:	89 c3                	mov    %eax,%ebx
  100f1d:	e9 59 fe ff ff       	jmp    100d7b <pmmap_init+0x1bb>
  100f22:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  100f26:	8b 6c 24 44          	mov    0x44(%esp),%ebp
  100f2a:	e9 79 ff ff ff       	jmp    100ea8 <pmmap_init+0x2e8>
  100f2f:	90                   	nop

00100f30 <get_size>:

int get_size(void)
{
    return pmmap_nentries;
}
  100f30:	a1 60 16 15 00       	mov    0x151660,%eax
  100f35:	c3                   	ret
  100f36:	66 90                	xchg   %ax,%ax
  100f38:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  100f3f:	00 

00100f40 <get_mms>:
uint32_t get_mms(int idx)
{
    int i = 0;
    struct pmmap *slot = NULL;

    SLIST_FOREACH(slot, &pmmap_list, next) {
  100f40:	a1 78 16 15 00       	mov    0x151678,%eax
    int i = 0;
  100f45:	31 d2                	xor    %edx,%edx
{
  100f47:	8b 4c 24 04          	mov    0x4(%esp),%ecx
    SLIST_FOREACH(slot, &pmmap_list, next) {
  100f4b:	85 c0                	test   %eax,%eax
  100f4d:	75 19                	jne    100f68 <get_mms+0x28>
  100f4f:	eb 2f                	jmp    100f80 <get_mms+0x40>
  100f51:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  100f58:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  100f5f:	00 
  100f60:	8b 40 0c             	mov    0xc(%eax),%eax
        if (i == idx)
            break;
        i++;
  100f63:	42                   	inc    %edx
    SLIST_FOREACH(slot, &pmmap_list, next) {
  100f64:	85 c0                	test   %eax,%eax
  100f66:	74 18                	je     100f80 <get_mms+0x40>
        if (i == idx)
  100f68:	39 d1                	cmp    %edx,%ecx
  100f6a:	75 f4                	jne    100f60 <get_mms+0x20>
    }

    if (slot == NULL || i == pmmap_nentries)
  100f6c:	39 0d 60 16 15 00    	cmp    %ecx,0x151660
  100f72:	74 0c                	je     100f80 <get_mms+0x40>
        return 0;

    return slot->start;
  100f74:	8b 00                	mov    (%eax),%eax
}
  100f76:	c3                   	ret
  100f77:	90                   	nop
  100f78:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  100f7f:	00 
        return 0;
  100f80:	31 c0                	xor    %eax,%eax
  100f82:	c3                   	ret
  100f83:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  100f88:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  100f8f:	00 

00100f90 <get_mml>:
uint32_t get_mml(int idx)
{
    int i = 0;
    struct pmmap *slot = NULL;

    SLIST_FOREACH(slot, &pmmap_list, next) {
  100f90:	8b 15 78 16 15 00    	mov    0x151678,%edx
    int i = 0;
  100f96:	31 c0                	xor    %eax,%eax
{
  100f98:	8b 4c 24 04          	mov    0x4(%esp),%ecx
    SLIST_FOREACH(slot, &pmmap_list, next) {
  100f9c:	85 d2                	test   %edx,%edx
  100f9e:	75 18                	jne    100fb8 <get_mml+0x28>
  100fa0:	eb 2e                	jmp    100fd0 <get_mml+0x40>
  100fa2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  100fa8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  100faf:	00 
  100fb0:	8b 52 0c             	mov    0xc(%edx),%edx
        if (i == idx)
            break;
        i++;
  100fb3:	40                   	inc    %eax
    SLIST_FOREACH(slot, &pmmap_list, next) {
  100fb4:	85 d2                	test   %edx,%edx
  100fb6:	74 18                	je     100fd0 <get_mml+0x40>
        if (i == idx)
  100fb8:	39 c1                	cmp    %eax,%ecx
  100fba:	75 f4                	jne    100fb0 <get_mml+0x20>
    }

    if (slot == NULL || i == pmmap_nentries)
  100fbc:	39 0d 60 16 15 00    	cmp    %ecx,0x151660
  100fc2:	74 0c                	je     100fd0 <get_mml+0x40>
        return 0;

    return slot->end - slot->start;
  100fc4:	8b 42 04             	mov    0x4(%edx),%eax
  100fc7:	8b 0a                	mov    (%edx),%ecx
  100fc9:	29 c8                	sub    %ecx,%eax
}
  100fcb:	c3                   	ret
  100fcc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        return 0;
  100fd0:	31 c0                	xor    %eax,%eax
  100fd2:	c3                   	ret
  100fd3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  100fd8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  100fdf:	00 

00100fe0 <is_usable>:
int is_usable(int idx)
{
    int i = 0;
    struct pmmap *slot = NULL;

    SLIST_FOREACH(slot, &pmmap_list, next) {
  100fe0:	a1 78 16 15 00       	mov    0x151678,%eax
    int i = 0;
  100fe5:	31 d2                	xor    %edx,%edx
{
  100fe7:	8b 4c 24 04          	mov    0x4(%esp),%ecx
    SLIST_FOREACH(slot, &pmmap_list, next) {
  100feb:	85 c0                	test   %eax,%eax
  100fed:	75 19                	jne    101008 <is_usable+0x28>
  100fef:	eb 2f                	jmp    101020 <is_usable+0x40>
  100ff1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  100ff8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  100fff:	00 
  101000:	8b 40 0c             	mov    0xc(%eax),%eax
        if (i == idx)
            break;
        i++;
  101003:	42                   	inc    %edx
    SLIST_FOREACH(slot, &pmmap_list, next) {
  101004:	85 c0                	test   %eax,%eax
  101006:	74 18                	je     101020 <is_usable+0x40>
        if (i == idx)
  101008:	39 d1                	cmp    %edx,%ecx
  10100a:	75 f4                	jne    101000 <is_usable+0x20>
    }

    if (slot == NULL || i == pmmap_nentries)
  10100c:	39 0d 60 16 15 00    	cmp    %ecx,0x151660
  101012:	74 0c                	je     101020 <is_usable+0x40>
        return 0;

    return slot->type == MEM_RAM;
  101014:	83 78 08 01          	cmpl   $0x1,0x8(%eax)
  101018:	0f 94 c0             	sete   %al
  10101b:	0f b6 c0             	movzbl %al,%eax
}
  10101e:	c3                   	ret
  10101f:	90                   	nop
        return 0;
  101020:	31 c0                	xor    %eax,%eax
  101022:	c3                   	ret
  101023:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  101028:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10102f:	00 

00101030 <set_cr3>:

void set_cr3(unsigned int **pdir)
{
    lcr3((uint32_t) pdir);
  101030:	e9 0b 46 00 00       	jmp    105640 <lcr3>
  101035:	8d 76 00             	lea    0x0(%esi),%esi
  101038:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10103f:	00 

00101040 <enable_paging>:
}

void enable_paging(void)
{
  101040:	83 ec 04             	sub    $0x4,%esp
    /* enable global pages (Sec 4.10.2.4, Intel ASDM Vol3) */
    uint32_t cr4 = rcr4();
  101043:	e8 18 46 00 00       	call   105660 <rcr4>
    cr4 |= CR4_PGE;
  101048:	0d 80 00 00 00       	or     $0x80,%eax
    lcr4(cr4);
  10104d:	89 04 24             	mov    %eax,(%esp)
  101050:	e8 fb 45 00 00       	call   105650 <lcr4>

    /* turn on paging */
    uint32_t cr0 = rcr0();
  101055:	e8 c6 45 00 00       	call   105620 <rcr0>
    cr0 |= CR0_PE | CR0_PG | CR0_AM | CR0_WP | CR0_NE | CR0_MP;
    cr0 &= ~(CR0_EM | CR0_TS);
  10105a:	83 e0 f3             	and    $0xfffffff3,%eax
  10105d:	0d 23 00 05 80       	or     $0x80050023,%eax
    lcr0(cr0);
  101062:	89 04 24             	mov    %eax,(%esp)
  101065:	e8 a6 45 00 00       	call   105610 <lcr0>
}
  10106a:	58                   	pop    %eax
  10106b:	c3                   	ret
  10106c:	66 90                	xchg   %ax,%ax
  10106e:	66 90                	xchg   %ax,%ax

00101070 <intr_init>:
{
    asm volatile ("lidt %0" :: "m" (idt_pd));
}

void intr_init(void)
{
  101070:	83 ec 20             	sub    $0x20,%esp
    uint32_t dummy, edx;

    cpuid(0x00000001, &dummy, &dummy, &dummy, &edx);
  101073:	c7 04 24 01 00 00 00 	movl   $0x1,(%esp)
  10107a:	8d 44 24 1c          	lea    0x1c(%esp),%eax
  10107e:	89 44 24 10          	mov    %eax,0x10(%esp)
  101082:	8d 44 24 18          	lea    0x18(%esp),%eax
  101086:	89 44 24 0c          	mov    %eax,0xc(%esp)
  10108a:	89 44 24 08          	mov    %eax,0x8(%esp)
  10108e:	89 44 24 04          	mov    %eax,0x4(%esp)
  101092:	e8 69 44 00 00       	call   105500 <cpuid>
    using_apic = (edx & CPUID_FEATURE_APIC) ? TRUE : FALSE;
  101097:	8b 44 24 1c          	mov    0x1c(%esp),%eax
  10109b:	c1 e8 09             	shr    $0x9,%eax
  10109e:	24 01                	and    $0x1,%al
  1010a0:	a2 80 28 15 00       	mov    %al,0x152880
    KERN_ASSERT(using_apic == TRUE);
  1010a5:	80 3d 80 28 15 00 01 	cmpb   $0x1,0x152880
  1010ac:	74 27                	je     1010d5 <intr_init+0x65>
  1010ae:	b8 24 c4 10 00       	mov    $0x10c424,%eax
  1010b3:	ba 6c c3 10 00       	mov    $0x10c36c,%edx
  1010b8:	89 44 24 0c          	mov    %eax,0xc(%esp)
  1010bc:	b9 63 00 00 00       	mov    $0x63,%ecx
  1010c1:	89 54 24 08          	mov    %edx,0x8(%esp)
  1010c5:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  1010c9:	c7 04 24 37 c4 10 00 	movl   $0x10c437,(%esp)
  1010d0:	e8 5b 37 00 00       	call   104830 <debug_panic>

    if (pcpu_onboot())
  1010d5:	e8 c6 29 00 00       	call   103aa0 <pcpu_onboot>
  1010da:	84 c0                	test   %al,%al
  1010dc:	75 22                	jne    101100 <intr_init+0x90>
            intr_init_idt();
        }
    }

    /* all processors */
    if (using_apic)
  1010de:	80 3d 80 28 15 00 00 	cmpb   $0x0,0x152880
  1010e5:	0f 85 c5 04 00 00    	jne    1015b0 <intr_init+0x540>
    asm volatile ("lidt %0" :: "m" (idt_pd));
  1010eb:	0f 01 1d 00 43 11 00 	lidtl  0x114300
    {
        lapic_init();
    }
    intr_install_idt();
}
  1010f2:	83 c4 20             	add    $0x20,%esp
  1010f5:	c3                   	ret
  1010f6:	66 90                	xchg   %ax,%ax
  1010f8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1010ff:	00 
        pic_init();
  101100:	e8 9b 06 00 00       	call   1017a0 <pic_init>
        if (using_apic)
  101105:	80 3d 80 28 15 00 00 	cmpb   $0x0,0x152880
  10110c:	74 d0                	je     1010de <intr_init+0x6e>
            ioapic_init();
  10110e:	e8 ed 19 00 00       	call   102b00 <ioapic_init>
        SETGATE(idt[i], 0, CPU_GDT_KCODE, &Xdefault, 0);
  101113:	ba 8e 21 10 00       	mov    $0x10218e,%edx
    for (i = 0; i < sizeof(idt) / sizeof(idt[0]); i++)
  101118:	31 c0                	xor    %eax,%eax
        SETGATE(idt[i], 0, CPU_GDT_KCODE, &Xdefault, 0);
  10111a:	89 d1                	mov    %edx,%ecx
  10111c:	c1 e9 10             	shr    $0x10,%ecx
  10111f:	90                   	nop
  101120:	66 89 14 c5 80 20 15 	mov    %dx,0x152080(,%eax,8)
  101127:	00 
  101128:	c7 04 c5 82 20 15 00 	movl   $0x8e000008,0x152082(,%eax,8)
  10112f:	08 00 00 8e 
  101133:	66 89 0c c5 86 20 15 	mov    %cx,0x152086(,%eax,8)
  10113a:	00 
    for (i = 0; i < sizeof(idt) / sizeof(idt[0]); i++)
  10113b:	40                   	inc    %eax
  10113c:	3d 00 01 00 00       	cmp    $0x100,%eax
  101141:	75 dd                	jne    101120 <intr_init+0xb0>
    SETGATE(idt[T_DIVIDE],                  0, CPU_GDT_KCODE, &Xdivide,         0);
  101143:	c7 05 82 20 15 00 08 	movl   $0x8e000008,0x152082
  10114a:	00 00 8e 
  10114d:	b8 80 20 10 00       	mov    $0x102080,%eax
  101152:	66 a3 80 20 15 00    	mov    %ax,0x152080
  101158:	c1 e8 10             	shr    $0x10,%eax
  10115b:	66 a3 86 20 15 00    	mov    %ax,0x152086
    SETGATE(idt[T_DEBUG],                   0, CPU_GDT_KCODE, &Xdebug,          0);
  101161:	b8 8a 20 10 00       	mov    $0x10208a,%eax
  101166:	66 a3 88 20 15 00    	mov    %ax,0x152088
  10116c:	c1 e8 10             	shr    $0x10,%eax
  10116f:	66 a3 8e 20 15 00    	mov    %ax,0x15208e
    SETGATE(idt[T_NMI],                     0, CPU_GDT_KCODE, &Xnmi,            0);
  101175:	b8 94 20 10 00       	mov    $0x102094,%eax
  10117a:	66 a3 90 20 15 00    	mov    %ax,0x152090
  101180:	c1 e8 10             	shr    $0x10,%eax
  101183:	66 a3 96 20 15 00    	mov    %ax,0x152096
    SETGATE(idt[T_BRKPT],                   0, CPU_GDT_KCODE, &Xbrkpt,          3);
  101189:	b8 9e 20 10 00       	mov    $0x10209e,%eax
  10118e:	66 a3 98 20 15 00    	mov    %ax,0x152098
  101194:	c1 e8 10             	shr    $0x10,%eax
  101197:	66 a3 9e 20 15 00    	mov    %ax,0x15209e
    SETGATE(idt[T_OFLOW],                   0, CPU_GDT_KCODE, &Xoflow,          3);
  10119d:	b8 a8 20 10 00       	mov    $0x1020a8,%eax
  1011a2:	66 a3 a0 20 15 00    	mov    %ax,0x1520a0
  1011a8:	c1 e8 10             	shr    $0x10,%eax
  1011ab:	66 a3 a6 20 15 00    	mov    %ax,0x1520a6
    SETGATE(idt[T_BOUND],                   0, CPU_GDT_KCODE, &Xbound,          0);
  1011b1:	b8 b2 20 10 00       	mov    $0x1020b2,%eax
  1011b6:	66 a3 a8 20 15 00    	mov    %ax,0x1520a8
  1011bc:	c1 e8 10             	shr    $0x10,%eax
  1011bf:	66 a3 ae 20 15 00    	mov    %ax,0x1520ae
    SETGATE(idt[T_ILLOP],                   0, CPU_GDT_KCODE, &Xillop,          0);
  1011c5:	b8 bc 20 10 00       	mov    $0x1020bc,%eax
  1011ca:	66 a3 b0 20 15 00    	mov    %ax,0x1520b0
  1011d0:	c1 e8 10             	shr    $0x10,%eax
  1011d3:	66 a3 b6 20 15 00    	mov    %ax,0x1520b6
    SETGATE(idt[T_DEVICE],                  0, CPU_GDT_KCODE, &Xdevice,         0);
  1011d9:	b8 c6 20 10 00       	mov    $0x1020c6,%eax
  1011de:	66 a3 b8 20 15 00    	mov    %ax,0x1520b8
  1011e4:	c1 e8 10             	shr    $0x10,%eax
  1011e7:	66 a3 be 20 15 00    	mov    %ax,0x1520be
    SETGATE(idt[T_DBLFLT],                  0, CPU_GDT_KCODE, &Xdblflt,         0);
  1011ed:	b8 d0 20 10 00       	mov    $0x1020d0,%eax
  1011f2:	66 a3 c0 20 15 00    	mov    %ax,0x1520c0
  1011f8:	c1 e8 10             	shr    $0x10,%eax
  1011fb:	66 a3 c6 20 15 00    	mov    %ax,0x1520c6
    SETGATE(idt[T_TSS],                     0, CPU_GDT_KCODE, &Xtss,            0);
  101201:	b8 e2 20 10 00       	mov    $0x1020e2,%eax
  101206:	66 a3 d0 20 15 00    	mov    %ax,0x1520d0
  10120c:	c1 e8 10             	shr    $0x10,%eax
  10120f:	66 a3 d6 20 15 00    	mov    %ax,0x1520d6
    SETGATE(idt[T_SEGNP],                   0, CPU_GDT_KCODE, &Xsegnp,          0);
  101215:	b8 ea 20 10 00       	mov    $0x1020ea,%eax
  10121a:	66 a3 d8 20 15 00    	mov    %ax,0x1520d8
  101220:	c1 e8 10             	shr    $0x10,%eax
    SETGATE(idt[T_DEBUG],                   0, CPU_GDT_KCODE, &Xdebug,          0);
  101223:	c7 05 8a 20 15 00 08 	movl   $0x8e000008,0x15208a
  10122a:	00 00 8e 
    SETGATE(idt[T_NMI],                     0, CPU_GDT_KCODE, &Xnmi,            0);
  10122d:	c7 05 92 20 15 00 08 	movl   $0x8e000008,0x152092
  101234:	00 00 8e 
    SETGATE(idt[T_BRKPT],                   0, CPU_GDT_KCODE, &Xbrkpt,          3);
  101237:	c7 05 9a 20 15 00 08 	movl   $0xee000008,0x15209a
  10123e:	00 00 ee 
    SETGATE(idt[T_OFLOW],                   0, CPU_GDT_KCODE, &Xoflow,          3);
  101241:	c7 05 a2 20 15 00 08 	movl   $0xee000008,0x1520a2
  101248:	00 00 ee 
    SETGATE(idt[T_BOUND],                   0, CPU_GDT_KCODE, &Xbound,          0);
  10124b:	c7 05 aa 20 15 00 08 	movl   $0x8e000008,0x1520aa
  101252:	00 00 8e 
    SETGATE(idt[T_ILLOP],                   0, CPU_GDT_KCODE, &Xillop,          0);
  101255:	c7 05 b2 20 15 00 08 	movl   $0x8e000008,0x1520b2
  10125c:	00 00 8e 
    SETGATE(idt[T_DEVICE],                  0, CPU_GDT_KCODE, &Xdevice,         0);
  10125f:	c7 05 ba 20 15 00 08 	movl   $0x8e000008,0x1520ba
  101266:	00 00 8e 
    SETGATE(idt[T_DBLFLT],                  0, CPU_GDT_KCODE, &Xdblflt,         0);
  101269:	c7 05 c2 20 15 00 08 	movl   $0x8e000008,0x1520c2
  101270:	00 00 8e 
    SETGATE(idt[T_TSS],                     0, CPU_GDT_KCODE, &Xtss,            0);
  101273:	c7 05 d2 20 15 00 08 	movl   $0x8e000008,0x1520d2
  10127a:	00 00 8e 
    SETGATE(idt[T_SEGNP],                   0, CPU_GDT_KCODE, &Xsegnp,          0);
  10127d:	c7 05 da 20 15 00 08 	movl   $0x8e000008,0x1520da
  101284:	00 00 8e 
  101287:	66 a3 de 20 15 00    	mov    %ax,0x1520de
    SETGATE(idt[T_STACK],                   0, CPU_GDT_KCODE, &Xstack,          0);
  10128d:	b8 f2 20 10 00       	mov    $0x1020f2,%eax
  101292:	66 a3 e0 20 15 00    	mov    %ax,0x1520e0
  101298:	c1 e8 10             	shr    $0x10,%eax
  10129b:	66 a3 e6 20 15 00    	mov    %ax,0x1520e6
    SETGATE(idt[T_GPFLT],                   0, CPU_GDT_KCODE, &Xgpflt,          0);
  1012a1:	b8 fa 20 10 00       	mov    $0x1020fa,%eax
  1012a6:	66 a3 e8 20 15 00    	mov    %ax,0x1520e8
  1012ac:	c1 e8 10             	shr    $0x10,%eax
  1012af:	66 a3 ee 20 15 00    	mov    %ax,0x1520ee
    SETGATE(idt[T_PGFLT],                   0, CPU_GDT_KCODE, &Xpgflt,          0);
  1012b5:	b8 02 21 10 00       	mov    $0x102102,%eax
  1012ba:	66 a3 f0 20 15 00    	mov    %ax,0x1520f0
  1012c0:	c1 e8 10             	shr    $0x10,%eax
  1012c3:	66 a3 f6 20 15 00    	mov    %ax,0x1520f6
    SETGATE(idt[T_FPERR],                   0, CPU_GDT_KCODE, &Xfperr,          0);
  1012c9:	b8 14 21 10 00       	mov    $0x102114,%eax
  1012ce:	66 a3 00 21 15 00    	mov    %ax,0x152100
  1012d4:	c1 e8 10             	shr    $0x10,%eax
  1012d7:	66 a3 06 21 15 00    	mov    %ax,0x152106
    SETGATE(idt[T_ALIGN],                   0, CPU_GDT_KCODE, &Xalign,          0);
  1012dd:	b8 1e 21 10 00       	mov    $0x10211e,%eax
  1012e2:	66 a3 08 21 15 00    	mov    %ax,0x152108
  1012e8:	c1 e8 10             	shr    $0x10,%eax
  1012eb:	66 a3 0e 21 15 00    	mov    %ax,0x15210e
    SETGATE(idt[T_MCHK],                    0, CPU_GDT_KCODE, &Xmchk,           0);
  1012f1:	b8 22 21 10 00       	mov    $0x102122,%eax
  1012f6:	66 a3 10 21 15 00    	mov    %ax,0x152110
  1012fc:	c1 e8 10             	shr    $0x10,%eax
  1012ff:	66 a3 16 21 15 00    	mov    %ax,0x152116
    SETGATE(idt[T_IRQ0 + IRQ_TIMER],        0, CPU_GDT_KCODE, &Xirq_timer,      0);
  101305:	b8 28 21 10 00       	mov    $0x102128,%eax
  10130a:	66 a3 80 21 15 00    	mov    %ax,0x152180
  101310:	c1 e8 10             	shr    $0x10,%eax
  101313:	66 a3 86 21 15 00    	mov    %ax,0x152186
    SETGATE(idt[T_IRQ0 + IRQ_KBD],          0, CPU_GDT_KCODE, &Xirq_kbd,        0);
  101319:	b8 2e 21 10 00       	mov    $0x10212e,%eax
  10131e:	66 a3 88 21 15 00    	mov    %ax,0x152188
  101324:	c1 e8 10             	shr    $0x10,%eax
  101327:	66 a3 8e 21 15 00    	mov    %ax,0x15218e
    SETGATE(idt[T_IRQ0 + IRQ_SLAVE],        0, CPU_GDT_KCODE, &Xirq_slave,      0);
  10132d:	b8 34 21 10 00       	mov    $0x102134,%eax
  101332:	66 a3 90 21 15 00    	mov    %ax,0x152190
  101338:	c1 e8 10             	shr    $0x10,%eax
  10133b:	66 a3 96 21 15 00    	mov    %ax,0x152196
    SETGATE(idt[T_IRQ0 + IRQ_SERIAL24],     0, CPU_GDT_KCODE, &Xirq_serial2,    0);
  101341:	b8 3a 21 10 00       	mov    $0x10213a,%eax
  101346:	66 a3 98 21 15 00    	mov    %ax,0x152198
  10134c:	c1 e8 10             	shr    $0x10,%eax
  10134f:	66 a3 9e 21 15 00    	mov    %ax,0x15219e
    SETGATE(idt[T_IRQ0 + IRQ_SERIAL13],     0, CPU_GDT_KCODE, &Xirq_serial1,    0);
  101355:	b8 40 21 10 00       	mov    $0x102140,%eax
  10135a:	89 44 24 14          	mov    %eax,0x14(%esp)
    SETGATE(idt[T_STACK],                   0, CPU_GDT_KCODE, &Xstack,          0);
  10135e:	c7 05 e2 20 15 00 08 	movl   $0x8e000008,0x1520e2
  101365:	00 00 8e 
    SETGATE(idt[T_GPFLT],                   0, CPU_GDT_KCODE, &Xgpflt,          0);
  101368:	c7 05 ea 20 15 00 08 	movl   $0x8e000008,0x1520ea
  10136f:	00 00 8e 
    SETGATE(idt[T_PGFLT],                   0, CPU_GDT_KCODE, &Xpgflt,          0);
  101372:	c7 05 f2 20 15 00 08 	movl   $0x8e000008,0x1520f2
  101379:	00 00 8e 
    SETGATE(idt[T_FPERR],                   0, CPU_GDT_KCODE, &Xfperr,          0);
  10137c:	66 c7 05 02 21 15 00 	movw   $0x8,0x152102
  101383:	08 00 
  101385:	66 c7 05 04 21 15 00 	movw   $0x8e00,0x152104
  10138c:	00 8e 
    SETGATE(idt[T_ALIGN],                   0, CPU_GDT_KCODE, &Xalign,          0);
  10138e:	c7 05 0a 21 15 00 08 	movl   $0x8e000008,0x15210a
  101395:	00 00 8e 
    SETGATE(idt[T_MCHK],                    0, CPU_GDT_KCODE, &Xmchk,           0);
  101398:	c7 05 12 21 15 00 08 	movl   $0x8e000008,0x152112
  10139f:	00 00 8e 
    SETGATE(idt[T_IRQ0 + IRQ_TIMER],        0, CPU_GDT_KCODE, &Xirq_timer,      0);
  1013a2:	c7 05 82 21 15 00 08 	movl   $0x8e000008,0x152182
  1013a9:	00 00 8e 
    SETGATE(idt[T_IRQ0 + IRQ_KBD],          0, CPU_GDT_KCODE, &Xirq_kbd,        0);
  1013ac:	c7 05 8a 21 15 00 08 	movl   $0x8e000008,0x15218a
  1013b3:	00 00 8e 
    SETGATE(idt[T_IRQ0 + IRQ_SLAVE],        0, CPU_GDT_KCODE, &Xirq_slave,      0);
  1013b6:	c7 05 92 21 15 00 08 	movl   $0x8e000008,0x152192
  1013bd:	00 00 8e 
    SETGATE(idt[T_IRQ0 + IRQ_SERIAL24],     0, CPU_GDT_KCODE, &Xirq_serial2,    0);
  1013c0:	c7 05 9a 21 15 00 08 	movl   $0x8e000008,0x15219a
  1013c7:	00 00 8e 
    SETGATE(idt[T_IRQ0 + IRQ_SERIAL13],     0, CPU_GDT_KCODE, &Xirq_serial1,    0);
  1013ca:	8b 44 24 14          	mov    0x14(%esp),%eax
    SETGATE(idt[T_IRQ0 + IRQ_LPT2],         0, CPU_GDT_KCODE, &Xirq_lpt,        0);
  1013ce:	c7 05 aa 21 15 00 08 	movl   $0x8e000008,0x1521aa
  1013d5:	00 00 8e 
    SETGATE(idt[T_IRQ0 + IRQ_FLOPPY],       0, CPU_GDT_KCODE, &Xirq_floppy,     0);
  1013d8:	c7 05 b2 21 15 00 08 	movl   $0x8e000008,0x1521b2
  1013df:	00 00 8e 
    SETGATE(idt[T_IRQ0 + IRQ_SPURIOUS],     0, CPU_GDT_KCODE, &Xirq_spurious,   0);
  1013e2:	c7 05 ba 21 15 00 08 	movl   $0x8e000008,0x1521ba
  1013e9:	00 00 8e 
    SETGATE(idt[T_IRQ0 + IRQ_SERIAL13],     0, CPU_GDT_KCODE, &Xirq_serial1,    0);
  1013ec:	66 a3 a0 21 15 00    	mov    %ax,0x1521a0
  1013f2:	a1 a2 21 15 00       	mov    0x1521a2,%eax
    SETGATE(idt[T_IRQ0 + IRQ_RTC],          0, CPU_GDT_KCODE, &Xirq_rtc,        0);
  1013f7:	c7 05 c2 21 15 00 08 	movl   $0x8e000008,0x1521c2
  1013fe:	00 00 8e 
    SETGATE(idt[T_IRQ0 + 9],                0, CPU_GDT_KCODE, &Xirq9,           0);
  101401:	c7 05 ca 21 15 00 08 	movl   $0x8e000008,0x1521ca
  101408:	00 00 8e 
    SETGATE(idt[T_IRQ0 + 10],               0, CPU_GDT_KCODE, &Xirq10,          0);
  10140b:	c7 05 d2 21 15 00 08 	movl   $0x8e000008,0x1521d2
  101412:	00 00 8e 
    SETGATE(idt[T_IRQ0 + IRQ_SERIAL13],     0, CPU_GDT_KCODE, &Xirq_serial1,    0);
  101415:	25 00 00 e0 ff       	and    $0xffe00000,%eax
  10141a:	83 c8 08             	or     $0x8,%eax
  10141d:	a3 a2 21 15 00       	mov    %eax,0x1521a2
  101422:	b8 00 8e ff ff       	mov    $0xffff8e00,%eax
  101427:	66 a3 a4 21 15 00    	mov    %ax,0x1521a4
  10142d:	b8 40 21 10 00       	mov    $0x102140,%eax
  101432:	c1 e8 10             	shr    $0x10,%eax
  101435:	66 a3 a6 21 15 00    	mov    %ax,0x1521a6
    SETGATE(idt[T_IRQ0 + IRQ_LPT2],         0, CPU_GDT_KCODE, &Xirq_lpt,        0);
  10143b:	b8 46 21 10 00       	mov    $0x102146,%eax
  101440:	66 a3 a8 21 15 00    	mov    %ax,0x1521a8
  101446:	c1 e8 10             	shr    $0x10,%eax
  101449:	66 a3 ae 21 15 00    	mov    %ax,0x1521ae
    SETGATE(idt[T_IRQ0 + IRQ_FLOPPY],       0, CPU_GDT_KCODE, &Xirq_floppy,     0);
  10144f:	b8 4c 21 10 00       	mov    $0x10214c,%eax
  101454:	66 a3 b0 21 15 00    	mov    %ax,0x1521b0
  10145a:	c1 e8 10             	shr    $0x10,%eax
  10145d:	66 a3 b6 21 15 00    	mov    %ax,0x1521b6
    SETGATE(idt[T_IRQ0 + IRQ_SPURIOUS],     0, CPU_GDT_KCODE, &Xirq_spurious,   0);
  101463:	b8 52 21 10 00       	mov    $0x102152,%eax
  101468:	66 a3 b8 21 15 00    	mov    %ax,0x1521b8
  10146e:	c1 e8 10             	shr    $0x10,%eax
  101471:	66 a3 be 21 15 00    	mov    %ax,0x1521be
    SETGATE(idt[T_IRQ0 + IRQ_RTC],          0, CPU_GDT_KCODE, &Xirq_rtc,        0);
  101477:	b8 58 21 10 00       	mov    $0x102158,%eax
  10147c:	66 a3 c0 21 15 00    	mov    %ax,0x1521c0
  101482:	c1 e8 10             	shr    $0x10,%eax
  101485:	66 a3 c6 21 15 00    	mov    %ax,0x1521c6
    SETGATE(idt[T_IRQ0 + 9],                0, CPU_GDT_KCODE, &Xirq9,           0);
  10148b:	b8 5e 21 10 00       	mov    $0x10215e,%eax
  101490:	66 a3 c8 21 15 00    	mov    %ax,0x1521c8
  101496:	c1 e8 10             	shr    $0x10,%eax
  101499:	66 a3 ce 21 15 00    	mov    %ax,0x1521ce
    SETGATE(idt[T_IRQ0 + 10],               0, CPU_GDT_KCODE, &Xirq10,          0);
  10149f:	b8 64 21 10 00       	mov    $0x102164,%eax
  1014a4:	66 a3 d0 21 15 00    	mov    %ax,0x1521d0
  1014aa:	c1 e8 10             	shr    $0x10,%eax
  1014ad:	66 a3 d6 21 15 00    	mov    %ax,0x1521d6
    SETGATE(idt[T_IRQ0 + 11],               0, CPU_GDT_KCODE, &Xirq11,          0);
  1014b3:	b8 6a 21 10 00       	mov    $0x10216a,%eax
  1014b8:	89 44 24 14          	mov    %eax,0x14(%esp)
  1014bc:	8b 44 24 14          	mov    0x14(%esp),%eax
  1014c0:	66 a3 d8 21 15 00    	mov    %ax,0x1521d8
  1014c6:	a1 da 21 15 00       	mov    0x1521da,%eax
  1014cb:	25 00 00 00 ff       	and    $0xff000000,%eax
  1014d0:	83 c8 08             	or     $0x8,%eax
  1014d3:	a3 da 21 15 00       	mov    %eax,0x1521da
  1014d8:	b0 8e                	mov    $0x8e,%al
  1014da:	a2 dd 21 15 00       	mov    %al,0x1521dd
  1014df:	b8 6a 21 10 00       	mov    $0x10216a,%eax
  1014e4:	c1 e8 10             	shr    $0x10,%eax
  1014e7:	66 a3 de 21 15 00    	mov    %ax,0x1521de
    SETGATE(idt[T_IRQ0 + IRQ_MOUSE],        0, CPU_GDT_KCODE, &Xirq_mouse,      0);
  1014ed:	b8 70 21 10 00       	mov    $0x102170,%eax
  1014f2:	66 a3 e0 21 15 00    	mov    %ax,0x1521e0
  1014f8:	c1 e8 10             	shr    $0x10,%eax
  1014fb:	c7 05 e2 21 15 00 08 	movl   $0x8e000008,0x1521e2
  101502:	00 00 8e 
  101505:	66 a3 e6 21 15 00    	mov    %ax,0x1521e6
    SETGATE(idt[T_IRQ0 + IRQ_COPROCESSOR],  0, CPU_GDT_KCODE, &Xirq_coproc,     0);
  10150b:	b8 76 21 10 00       	mov    $0x102176,%eax
  101510:	66 a3 e8 21 15 00    	mov    %ax,0x1521e8
  101516:	c1 e8 10             	shr    $0x10,%eax
  101519:	66 a3 ee 21 15 00    	mov    %ax,0x1521ee
    SETGATE(idt[T_IRQ0 + IRQ_IDE1],         0, CPU_GDT_KCODE, &Xirq_ide1,       0);
  10151f:	b8 7c 21 10 00       	mov    $0x10217c,%eax
  101524:	66 a3 f0 21 15 00    	mov    %ax,0x1521f0
  10152a:	c1 e8 10             	shr    $0x10,%eax
  10152d:	66 a3 f6 21 15 00    	mov    %ax,0x1521f6
    SETGATE(idt[T_IRQ0 + IRQ_IDE2],         0, CPU_GDT_KCODE, &Xirq_ide2,       0);
  101533:	b8 82 21 10 00       	mov    $0x102182,%eax
  101538:	66 a3 f8 21 15 00    	mov    %ax,0x1521f8
  10153e:	c1 e8 10             	shr    $0x10,%eax
  101541:	66 a3 fe 21 15 00    	mov    %ax,0x1521fe
    SETGATE(idt[T_SYSCALL], 0, CPU_GDT_KCODE, &Xsyscall, 3);
  101547:	b8 88 21 10 00       	mov    $0x102188,%eax
  10154c:	66 a3 00 22 15 00    	mov    %ax,0x152200
  101552:	c1 e8 10             	shr    $0x10,%eax
    if (using_apic)
  101555:	80 3d 80 28 15 00 00 	cmpb   $0x0,0x152880
    SETGATE(idt[T_SYSCALL], 0, CPU_GDT_KCODE, &Xsyscall, 3);
  10155c:	66 a3 06 22 15 00    	mov    %ax,0x152206
    SETGATE(idt[T_DEFAULT], 0, CPU_GDT_KCODE, &Xdefault, 0);
  101562:	b8 08 00 00 8e       	mov    $0x8e000008,%eax
    SETGATE(idt[T_IRQ0 + IRQ_COPROCESSOR],  0, CPU_GDT_KCODE, &Xirq_coproc,     0);
  101567:	c7 05 ea 21 15 00 08 	movl   $0x8e000008,0x1521ea
  10156e:	00 00 8e 
    SETGATE(idt[T_IRQ0 + IRQ_IDE1],         0, CPU_GDT_KCODE, &Xirq_ide1,       0);
  101571:	c7 05 f2 21 15 00 08 	movl   $0x8e000008,0x1521f2
  101578:	00 00 8e 
    SETGATE(idt[T_IRQ0 + IRQ_IDE2],         0, CPU_GDT_KCODE, &Xirq_ide2,       0);
  10157b:	c7 05 fa 21 15 00 08 	movl   $0x8e000008,0x1521fa
  101582:	00 00 8e 
    SETGATE(idt[T_SYSCALL], 0, CPU_GDT_KCODE, &Xsyscall, 3);
  101585:	c7 05 02 22 15 00 08 	movl   $0xee000008,0x152202
  10158c:	00 00 ee 
    SETGATE(idt[T_DEFAULT], 0, CPU_GDT_KCODE, &Xdefault, 0);
  10158f:	66 89 15 70 28 15 00 	mov    %dx,0x152870
  101596:	a3 72 28 15 00       	mov    %eax,0x152872
  10159b:	66 89 0d 76 28 15 00 	mov    %cx,0x152876
    if (using_apic)
  1015a2:	0f 84 43 fb ff ff    	je     1010eb <intr_init+0x7b>
  1015a8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1015af:	00 
        lapic_init();
  1015b0:	e8 fb 0f 00 00       	call   1025b0 <lapic_init>
  1015b5:	e9 31 fb ff ff       	jmp    1010eb <intr_init+0x7b>
  1015ba:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

001015c0 <intr_enable>:

void intr_enable(uint8_t irq, int cpunum)
{
  1015c0:	83 ec 18             	sub    $0x18,%esp
  1015c3:	89 74 24 14          	mov    %esi,0x14(%esp)
  1015c7:	8b 74 24 20          	mov    0x20(%esp),%esi
  1015cb:	89 5c 24 10          	mov    %ebx,0x10(%esp)
  1015cf:	0f b6 5c 24 1c       	movzbl 0x1c(%esp),%ebx
    KERN_ASSERT(cpunum == 0xff || (0 <= cpunum && cpunum < pcpu_ncpu()));
  1015d4:	81 fe ff 00 00 00    	cmp    $0xff,%esi
  1015da:	74 64                	je     101640 <intr_enable+0x80>
  1015dc:	85 f6                	test   %esi,%esi
  1015de:	78 0d                	js     1015ed <intr_enable+0x2d>
  1015e0:	e8 9b 24 00 00       	call   103a80 <pcpu_ncpu>
  1015e5:	39 c6                	cmp    %eax,%esi
  1015e7:	0f 82 93 00 00 00    	jb     101680 <intr_enable+0xc0>
  1015ed:	c7 04 24 37 c4 10 00 	movl   $0x10c437,(%esp)
  1015f4:	b8 6c c3 10 00       	mov    $0x10c36c,%eax
  1015f9:	b9 b4 d2 10 00       	mov    $0x10d2b4,%ecx
  1015fe:	89 44 24 08          	mov    %eax,0x8(%esp)
  101602:	b8 7a 00 00 00       	mov    $0x7a,%eax
  101607:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  10160b:	89 44 24 04          	mov    %eax,0x4(%esp)
  10160f:	e8 1c 32 00 00       	call   104830 <debug_panic>

    if (irq >= 24)
  101614:	80 fb 17             	cmp    $0x17,%bl
  101617:	77 52                	ja     10166b <intr_enable+0xab>
        return;

    if (using_apic == TRUE) {
  101619:	80 3d 80 28 15 00 01 	cmpb   $0x1,0x152880
  101620:	74 6c                	je     10168e <intr_enable+0xce>
        ioapic_enable(irq, (cpunum == 0xff) ?  0xff : pcpu_cpu_lapicid(cpunum), 0, 0);
    } else {
        KERN_ASSERT(irq < 16);
  101622:	80 fb 0f             	cmp    $0xf,%bl
  101625:	77 79                	ja     1016a0 <intr_enable+0xe0>
        pic_enable(irq);
  101627:	89 5c 24 1c          	mov    %ebx,0x1c(%esp)
    }
}
  10162b:	8b 74 24 14          	mov    0x14(%esp),%esi
  10162f:	8b 5c 24 10          	mov    0x10(%esp),%ebx
  101633:	83 c4 18             	add    $0x18,%esp
        pic_enable(irq);
  101636:	e9 35 03 00 00       	jmp    101970 <pic_enable>
  10163b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    if (irq >= 24)
  101640:	80 fb 17             	cmp    $0x17,%bl
  101643:	77 26                	ja     10166b <intr_enable+0xab>
    if (using_apic == TRUE) {
  101645:	80 3d 80 28 15 00 01 	cmpb   $0x1,0x152880
  10164c:	75 d4                	jne    101622 <intr_enable+0x62>
        ioapic_enable(irq, (cpunum == 0xff) ?  0xff : pcpu_cpu_lapicid(cpunum), 0, 0);
  10164e:	b0 ff                	mov    $0xff,%al
  101650:	31 f6                	xor    %esi,%esi
  101652:	31 d2                	xor    %edx,%edx
  101654:	89 74 24 0c          	mov    %esi,0xc(%esp)
  101658:	0f b6 c0             	movzbl %al,%eax
  10165b:	89 54 24 08          	mov    %edx,0x8(%esp)
  10165f:	89 44 24 04          	mov    %eax,0x4(%esp)
  101663:	89 1c 24             	mov    %ebx,(%esp)
  101666:	e8 b5 15 00 00       	call   102c20 <ioapic_enable>
}
  10166b:	8b 5c 24 10          	mov    0x10(%esp),%ebx
  10166f:	8b 74 24 14          	mov    0x14(%esp),%esi
  101673:	83 c4 18             	add    $0x18,%esp
  101676:	c3                   	ret
  101677:	90                   	nop
  101678:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10167f:	00 
    if (irq >= 24)
  101680:	80 fb 17             	cmp    $0x17,%bl
  101683:	77 e6                	ja     10166b <intr_enable+0xab>
    if (using_apic == TRUE) {
  101685:	80 3d 80 28 15 00 01 	cmpb   $0x1,0x152880
  10168c:	75 94                	jne    101622 <intr_enable+0x62>
        ioapic_enable(irq, (cpunum == 0xff) ?  0xff : pcpu_cpu_lapicid(cpunum), 0, 0);
  10168e:	89 34 24             	mov    %esi,(%esp)
  101691:	e8 3a 24 00 00       	call   103ad0 <pcpu_cpu_lapicid>
  101696:	eb b8                	jmp    101650 <intr_enable+0x90>
  101698:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10169f:	00 
        KERN_ASSERT(irq < 16);
  1016a0:	b8 47 c4 10 00       	mov    $0x10c447,%eax
  1016a5:	ba 6c c3 10 00       	mov    $0x10c36c,%edx
  1016aa:	89 44 24 0c          	mov    %eax,0xc(%esp)
  1016ae:	b9 82 00 00 00       	mov    $0x82,%ecx
  1016b3:	89 54 24 08          	mov    %edx,0x8(%esp)
  1016b7:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  1016bb:	c7 04 24 37 c4 10 00 	movl   $0x10c437,(%esp)
  1016c2:	e8 69 31 00 00       	call   104830 <debug_panic>
  1016c7:	e9 5b ff ff ff       	jmp    101627 <intr_enable+0x67>
  1016cc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

001016d0 <intr_enable_lapicid>:

void intr_enable_lapicid(uint8_t irq, int lapic_id)
{
  1016d0:	83 ec 14             	sub    $0x14,%esp
  1016d3:	0f b6 44 24 18       	movzbl 0x18(%esp),%eax
  1016d8:	8b 54 24 1c          	mov    0x1c(%esp),%edx
    if (irq > 24)
  1016dc:	3c 18                	cmp    $0x18,%al
  1016de:	77 3b                	ja     10171b <intr_enable_lapicid+0x4b>
        return;

    if (using_apic == TRUE) {
  1016e0:	80 3d 80 28 15 00 01 	cmpb   $0x1,0x152880
  1016e7:	74 17                	je     101700 <intr_enable_lapicid+0x30>
        ioapic_enable(irq, (lapic_id == 0xff) ?  0xff : lapic_id, 0, 0);
    } else {
        KERN_ASSERT(irq < 16);
  1016e9:	3c 0f                	cmp    $0xf,%al
  1016eb:	77 33                	ja     101720 <intr_enable_lapicid+0x50>
        pic_enable(irq);
  1016ed:	89 44 24 18          	mov    %eax,0x18(%esp)
    }
}
  1016f1:	83 c4 14             	add    $0x14,%esp
        pic_enable(irq);
  1016f4:	e9 77 02 00 00       	jmp    101970 <pic_enable>
  1016f9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        ioapic_enable(irq, (lapic_id == 0xff) ?  0xff : lapic_id, 0, 0);
  101700:	89 04 24             	mov    %eax,(%esp)
  101703:	31 c9                	xor    %ecx,%ecx
  101705:	0f b6 d2             	movzbl %dl,%edx
  101708:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  10170c:	31 c9                	xor    %ecx,%ecx
  10170e:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  101712:	89 54 24 04          	mov    %edx,0x4(%esp)
  101716:	e8 05 15 00 00       	call   102c20 <ioapic_enable>
}
  10171b:	83 c4 14             	add    $0x14,%esp
  10171e:	c3                   	ret
  10171f:	90                   	nop
  101720:	88 44 24 13          	mov    %al,0x13(%esp)
        KERN_ASSERT(irq < 16);
  101724:	ba 6c c3 10 00       	mov    $0x10c36c,%edx
  101729:	b8 47 c4 10 00       	mov    $0x10c447,%eax
  10172e:	89 44 24 0c          	mov    %eax,0xc(%esp)
  101732:	b9 8f 00 00 00       	mov    $0x8f,%ecx
  101737:	89 54 24 08          	mov    %edx,0x8(%esp)
  10173b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  10173f:	c7 04 24 37 c4 10 00 	movl   $0x10c437,(%esp)
  101746:	e8 e5 30 00 00       	call   104830 <debug_panic>
  10174b:	0f b6 44 24 13       	movzbl 0x13(%esp),%eax
        pic_enable(irq);
  101750:	89 44 24 18          	mov    %eax,0x18(%esp)
}
  101754:	83 c4 14             	add    $0x14,%esp
        pic_enable(irq);
  101757:	e9 14 02 00 00       	jmp    101970 <pic_enable>
  10175c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

00101760 <intr_eoi>:

void intr_eoi(void)
{
    if (using_apic == TRUE)
  101760:	80 3d 80 28 15 00 01 	cmpb   $0x1,0x152880
  101767:	74 07                	je     101770 <intr_eoi+0x10>
        lapic_eoi();
    else
        pic_eoi();
  101769:	e9 62 02 00 00       	jmp    1019d0 <pic_eoi>
  10176e:	66 90                	xchg   %ax,%ax
        lapic_eoi();
  101770:	e9 3b 11 00 00       	jmp    1028b0 <lapic_eoi>
  101775:	8d 76 00             	lea    0x0(%esi),%esi
  101778:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10177f:	00 

00101780 <intr_local_enable>:
}

void intr_local_enable(void)
{
    sti();
  101780:	e9 9b 3c 00 00       	jmp    105420 <sti>
  101785:	8d 76 00             	lea    0x0(%esi),%esi
  101788:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10178f:	00 

00101790 <intr_local_disable>:
}

void intr_local_disable(void)
{
    cli();
  101790:	e9 7b 3c 00 00       	jmp    105410 <cli>
  101795:	66 90                	xchg   %ax,%ax
  101797:	66 90                	xchg   %ax,%ax
  101799:	66 90                	xchg   %ax,%ax
  10179b:	66 90                	xchg   %ax,%ax
  10179d:	66 90                	xchg   %ax,%ax
  10179f:	90                   	nop

001017a0 <pic_init>:
static bool pic_inited = FALSE;

/* Initialize the 8259A interrupt controllers. */
void pic_init(void)
{
    if (pic_inited == TRUE)  // only do once on bootstrap CPU
  1017a0:	80 3d 81 28 15 00 01 	cmpb   $0x1,0x152881
  1017a7:	0f 84 63 01 00 00    	je     101910 <pic_init+0x170>
{
  1017ad:	83 ec 08             	sub    $0x8,%esp
        return;
    pic_inited = TRUE;

    /* mask all interrupts */
    outb(IO_PIC1 + 1, 0xff);
  1017b0:	ba ff 00 00 00       	mov    $0xff,%edx
  1017b5:	89 54 24 04          	mov    %edx,0x4(%esp)
    pic_inited = TRUE;
  1017b9:	b0 01                	mov    $0x1,%al
    outb(IO_PIC1 + 1, 0xff);
  1017bb:	c7 04 24 21 00 00 00 	movl   $0x21,(%esp)
    pic_inited = TRUE;
  1017c2:	a2 81 28 15 00       	mov    %al,0x152881
    outb(IO_PIC1 + 1, 0xff);
  1017c7:	e8 d4 3e 00 00       	call   1056a0 <outb>
    outb(IO_PIC2 + 1, 0xff);
  1017cc:	b9 ff 00 00 00       	mov    $0xff,%ecx
  1017d1:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  1017d5:	c7 04 24 a1 00 00 00 	movl   $0xa1,(%esp)
  1017dc:	e8 bf 3e 00 00       	call   1056a0 <outb>

    // ICW1:  0001g0hi
    //    g:  0 = edge triggering, 1 = level triggering
    //    h:  0 = cascaded PICs, 1 = master only
    //    i:  0 = no ICW4, 1 = ICW4 required
    outb(IO_PIC1, 0x11);
  1017e1:	b8 11 00 00 00       	mov    $0x11,%eax
  1017e6:	89 44 24 04          	mov    %eax,0x4(%esp)
  1017ea:	c7 04 24 20 00 00 00 	movl   $0x20,(%esp)
  1017f1:	e8 aa 3e 00 00       	call   1056a0 <outb>

    // ICW2:  Vector offset
    outb(IO_PIC1 + 1, T_IRQ0);
  1017f6:	b8 20 00 00 00       	mov    $0x20,%eax
  1017fb:	89 44 24 04          	mov    %eax,0x4(%esp)
  1017ff:	c7 04 24 21 00 00 00 	movl   $0x21,(%esp)
  101806:	e8 95 3e 00 00       	call   1056a0 <outb>

    // ICW3:  bit mask of IR lines connected to slave PICs (master PIC),
    //        3-bit No of IR line at which slave connects to master (slave PIC).
    outb(IO_PIC1 + 1, 1 << IRQ_SLAVE);
  10180b:	b8 04 00 00 00       	mov    $0x4,%eax
  101810:	89 44 24 04          	mov    %eax,0x4(%esp)
  101814:	c7 04 24 21 00 00 00 	movl   $0x21,(%esp)
  10181b:	e8 80 3e 00 00       	call   1056a0 <outb>
    //    m:  0 = slave PIC, 1 = master PIC
    //        (ignored when b is 0, as the master/slave role
    //        can be hardwired).
    //    a:  1 = Automatic EOI mode
    //    p:  0 = MCS-80/85 mode, 1 = intel x86 mode
    outb(IO_PIC1 + 1, 0x1);
  101820:	b8 01 00 00 00       	mov    $0x1,%eax
  101825:	89 44 24 04          	mov    %eax,0x4(%esp)
  101829:	c7 04 24 21 00 00 00 	movl   $0x21,(%esp)
  101830:	e8 6b 3e 00 00       	call   1056a0 <outb>

    // Set up slave (8259A-2)
    outb(IO_PIC2, 0x11);            // ICW1
  101835:	b8 11 00 00 00       	mov    $0x11,%eax
  10183a:	89 44 24 04          	mov    %eax,0x4(%esp)
  10183e:	c7 04 24 a0 00 00 00 	movl   $0xa0,(%esp)
  101845:	e8 56 3e 00 00       	call   1056a0 <outb>
    outb(IO_PIC2 + 1, T_IRQ0 + 8);  // ICW2
  10184a:	ba 28 00 00 00       	mov    $0x28,%edx
  10184f:	89 54 24 04          	mov    %edx,0x4(%esp)
  101853:	c7 04 24 a1 00 00 00 	movl   $0xa1,(%esp)
  10185a:	e8 41 3e 00 00       	call   1056a0 <outb>
    outb(IO_PIC2 + 1, IRQ_SLAVE);   // ICW3
  10185f:	b9 02 00 00 00       	mov    $0x2,%ecx
  101864:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  101868:	c7 04 24 a1 00 00 00 	movl   $0xa1,(%esp)
  10186f:	e8 2c 3e 00 00       	call   1056a0 <outb>
    // NB Automatic EOI mode doesn't tend to work on the slave.
    // Linux source code says it's "to be investigated".
    outb(IO_PIC2 + 1, 0x01);        // ICW4
  101874:	b8 01 00 00 00       	mov    $0x1,%eax
  101879:	89 44 24 04          	mov    %eax,0x4(%esp)
  10187d:	c7 04 24 a1 00 00 00 	movl   $0xa1,(%esp)
  101884:	e8 17 3e 00 00       	call   1056a0 <outb>

    // OCW3:  0ef01prs
    //   ef:  0x = NOP, 10 = clear specific mask, 11 = set specific mask
    //    p:  0 = no polling, 1 = polling mode
    //   rs:  0x = NOP, 10 = read IRR, 11 = read ISR
    outb(IO_PIC1, 0x68);  /* clear specific mask */
  101889:	b8 68 00 00 00       	mov    $0x68,%eax
  10188e:	89 44 24 04          	mov    %eax,0x4(%esp)
  101892:	c7 04 24 20 00 00 00 	movl   $0x20,(%esp)
  101899:	e8 02 3e 00 00       	call   1056a0 <outb>
    outb(IO_PIC1, 0x0a);  /* read IRR by default */
  10189e:	b8 0a 00 00 00       	mov    $0xa,%eax
  1018a3:	89 44 24 04          	mov    %eax,0x4(%esp)
  1018a7:	c7 04 24 20 00 00 00 	movl   $0x20,(%esp)
  1018ae:	e8 ed 3d 00 00       	call   1056a0 <outb>

    outb(IO_PIC2, 0x68);  /* OCW3 */
  1018b3:	b8 68 00 00 00       	mov    $0x68,%eax
  1018b8:	89 44 24 04          	mov    %eax,0x4(%esp)
  1018bc:	c7 04 24 a0 00 00 00 	movl   $0xa0,(%esp)
  1018c3:	e8 d8 3d 00 00       	call   1056a0 <outb>
    outb(IO_PIC2, 0x0a);  /* OCW3 */
  1018c8:	b8 0a 00 00 00       	mov    $0xa,%eax
  1018cd:	89 44 24 04          	mov    %eax,0x4(%esp)
  1018d1:	c7 04 24 a0 00 00 00 	movl   $0xa0,(%esp)
  1018d8:	e8 c3 3d 00 00       	call   1056a0 <outb>

    // mask all interrupts
    outb(IO_PIC1 + 1, 0xFF);
  1018dd:	ba ff 00 00 00       	mov    $0xff,%edx
  1018e2:	89 54 24 04          	mov    %edx,0x4(%esp)
  1018e6:	c7 04 24 21 00 00 00 	movl   $0x21,(%esp)
  1018ed:	e8 ae 3d 00 00       	call   1056a0 <outb>
    outb(IO_PIC2 + 1, 0xFF);
  1018f2:	b9 ff 00 00 00       	mov    $0xff,%ecx
  1018f7:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  1018fb:	c7 04 24 a1 00 00 00 	movl   $0xa1,(%esp)
  101902:	e8 99 3d 00 00       	call   1056a0 <outb>
}
  101907:	83 c4 08             	add    $0x8,%esp
  10190a:	c3                   	ret
  10190b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  101910:	c3                   	ret
  101911:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  101918:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10191f:	00 

00101920 <pic_setmask>:

void pic_setmask(uint16_t mask)
{
  101920:	83 ec 0c             	sub    $0xc,%esp
  101923:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  101927:	0f b7 5c 24 10       	movzwl 0x10(%esp),%ebx
    irqmask = mask;
    outb(IO_PIC1 + 1, (char) mask);
  10192c:	c7 04 24 21 00 00 00 	movl   $0x21,(%esp)
    irqmask = mask;
  101933:	66 89 1d 06 43 11 00 	mov    %bx,0x114306
    outb(IO_PIC1 + 1, (char) mask);
  10193a:	0f b6 c3             	movzbl %bl,%eax
    outb(IO_PIC2 + 1, (char) (mask >> 8));
  10193d:	0f b6 df             	movzbl %bh,%ebx
    outb(IO_PIC1 + 1, (char) mask);
  101940:	89 44 24 04          	mov    %eax,0x4(%esp)
    outb(IO_PIC2 + 1, (char) (mask >> 8));
  101944:	0f b6 db             	movzbl %bl,%ebx
    outb(IO_PIC1 + 1, (char) mask);
  101947:	e8 54 3d 00 00       	call   1056a0 <outb>
    outb(IO_PIC2 + 1, (char) (mask >> 8));
  10194c:	89 5c 24 04          	mov    %ebx,0x4(%esp)
  101950:	c7 04 24 a1 00 00 00 	movl   $0xa1,(%esp)
  101957:	e8 44 3d 00 00       	call   1056a0 <outb>
}
  10195c:	8b 5c 24 08          	mov    0x8(%esp),%ebx
  101960:	83 c4 0c             	add    $0xc,%esp
  101963:	c3                   	ret
  101964:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  101968:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10196f:	00 

00101970 <pic_enable>:

void pic_enable(int irq)
{
  101970:	83 ec 0c             	sub    $0xc,%esp
  101973:	89 5c 24 08          	mov    %ebx,0x8(%esp)
    pic_setmask(irqmask & ~(1 << irq));
  101977:	8b 4c 24 10          	mov    0x10(%esp),%ecx
  10197b:	bb fe ff ff ff       	mov    $0xfffffffe,%ebx
    outb(IO_PIC1 + 1, (char) mask);
  101980:	c7 04 24 21 00 00 00 	movl   $0x21,(%esp)
    pic_setmask(irqmask & ~(1 << irq));
  101987:	0f b7 05 06 43 11 00 	movzwl 0x114306,%eax
  10198e:	d3 c3                	rol    %cl,%ebx
  101990:	21 c3                	and    %eax,%ebx
  101992:	0f b7 db             	movzwl %bx,%ebx
    irqmask = mask;
  101995:	66 89 1d 06 43 11 00 	mov    %bx,0x114306
    outb(IO_PIC1 + 1, (char) mask);
  10199c:	0f b6 c3             	movzbl %bl,%eax
    outb(IO_PIC2 + 1, (char) (mask >> 8));
  10199f:	0f b6 df             	movzbl %bh,%ebx
    outb(IO_PIC1 + 1, (char) mask);
  1019a2:	89 44 24 04          	mov    %eax,0x4(%esp)
    outb(IO_PIC2 + 1, (char) (mask >> 8));
  1019a6:	0f b6 db             	movzbl %bl,%ebx
    outb(IO_PIC1 + 1, (char) mask);
  1019a9:	e8 f2 3c 00 00       	call   1056a0 <outb>
    outb(IO_PIC2 + 1, (char) (mask >> 8));
  1019ae:	89 5c 24 04          	mov    %ebx,0x4(%esp)
  1019b2:	c7 04 24 a1 00 00 00 	movl   $0xa1,(%esp)
  1019b9:	e8 e2 3c 00 00       	call   1056a0 <outb>
}
  1019be:	8b 5c 24 08          	mov    0x8(%esp),%ebx
  1019c2:	83 c4 0c             	add    $0xc,%esp
  1019c5:	c3                   	ret
  1019c6:	66 90                	xchg   %ax,%ax
  1019c8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1019cf:	00 

001019d0 <pic_eoi>:

void pic_eoi(void)
{
  1019d0:	83 ec 08             	sub    $0x8,%esp
    // OCW2: rse00xxx
    //   r: rotate
    //   s: specific
    //   e: end-of-interrupt
    // xxx: specific interrupt line
    outb(IO_PIC1, 0x20);
  1019d3:	b8 20 00 00 00       	mov    $0x20,%eax
  1019d8:	89 44 24 04          	mov    %eax,0x4(%esp)
  1019dc:	c7 04 24 20 00 00 00 	movl   $0x20,(%esp)
  1019e3:	e8 b8 3c 00 00       	call   1056a0 <outb>
    outb(IO_PIC2, 0x20);
  1019e8:	ba 20 00 00 00       	mov    $0x20,%edx
  1019ed:	89 54 24 04          	mov    %edx,0x4(%esp)
  1019f1:	c7 04 24 a0 00 00 00 	movl   $0xa0,(%esp)
  1019f8:	e8 a3 3c 00 00       	call   1056a0 <outb>
}
  1019fd:	83 c4 08             	add    $0x8,%esp
  101a00:	c3                   	ret
  101a01:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  101a08:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  101a0f:	00 

00101a10 <pic_reset>:

void pic_reset(void)
{
  101a10:	83 ec 08             	sub    $0x8,%esp
    // mask all interrupts
    outb(IO_PIC1 + 1, 0x00);
  101a13:	31 c0                	xor    %eax,%eax
  101a15:	89 44 24 04          	mov    %eax,0x4(%esp)
  101a19:	c7 04 24 21 00 00 00 	movl   $0x21,(%esp)
  101a20:	e8 7b 3c 00 00       	call   1056a0 <outb>
    outb(IO_PIC2 + 1, 0x00);
  101a25:	31 d2                	xor    %edx,%edx
  101a27:	89 54 24 04          	mov    %edx,0x4(%esp)
  101a2b:	c7 04 24 a1 00 00 00 	movl   $0xa1,(%esp)
  101a32:	e8 69 3c 00 00       	call   1056a0 <outb>

    // ICW1:  0001g0hi
    //    g:  0 = edge triggering, 1 = level triggering
    //    h:  0 = cascaded PICs, 1 = master only
    //    i:  0 = no ICW4, 1 = ICW4 required
    outb(IO_PIC1, 0x11);
  101a37:	b9 11 00 00 00       	mov    $0x11,%ecx
  101a3c:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  101a40:	c7 04 24 20 00 00 00 	movl   $0x20,(%esp)
  101a47:	e8 54 3c 00 00       	call   1056a0 <outb>

    // ICW2:  Vector offset
    outb(IO_PIC1 + 1, T_IRQ0);
  101a4c:	b8 20 00 00 00       	mov    $0x20,%eax
  101a51:	89 44 24 04          	mov    %eax,0x4(%esp)
  101a55:	c7 04 24 21 00 00 00 	movl   $0x21,(%esp)
  101a5c:	e8 3f 3c 00 00       	call   1056a0 <outb>

    // ICW3:  bit mask of IR lines connected to slave PICs (master PIC),
    //        3-bit No of IR line at which slave connects to master(slave PIC).
    outb(IO_PIC1 + 1, 1 << IRQ_SLAVE);
  101a61:	b8 04 00 00 00       	mov    $0x4,%eax
  101a66:	89 44 24 04          	mov    %eax,0x4(%esp)
  101a6a:	c7 04 24 21 00 00 00 	movl   $0x21,(%esp)
  101a71:	e8 2a 3c 00 00       	call   1056a0 <outb>
    //    m:  0 = slave PIC, 1 = master PIC
    //        (ignored when b is 0, as the master/slave role
    //        can be hardwired).
    //    a:  1 = Automatic EOI mode
    //    p:  0 = MCS-80/85 mode, 1 = intel x86 mode
    outb(IO_PIC1 + 1, 0x3);
  101a76:	b8 03 00 00 00       	mov    $0x3,%eax
  101a7b:	89 44 24 04          	mov    %eax,0x4(%esp)
  101a7f:	c7 04 24 21 00 00 00 	movl   $0x21,(%esp)
  101a86:	e8 15 3c 00 00       	call   1056a0 <outb>

    // Set up slave (8259A-2)
    outb(IO_PIC2, 0x11);            // ICW1
  101a8b:	b8 11 00 00 00       	mov    $0x11,%eax
  101a90:	89 44 24 04          	mov    %eax,0x4(%esp)
  101a94:	c7 04 24 a0 00 00 00 	movl   $0xa0,(%esp)
  101a9b:	e8 00 3c 00 00       	call   1056a0 <outb>
    outb(IO_PIC2 + 1, T_IRQ0 + 8);  // ICW2
  101aa0:	b8 28 00 00 00       	mov    $0x28,%eax
  101aa5:	89 44 24 04          	mov    %eax,0x4(%esp)
  101aa9:	c7 04 24 a1 00 00 00 	movl   $0xa1,(%esp)
  101ab0:	e8 eb 3b 00 00       	call   1056a0 <outb>
    outb(IO_PIC2 + 1, IRQ_SLAVE);   // ICW3
  101ab5:	ba 02 00 00 00       	mov    $0x2,%edx
  101aba:	89 54 24 04          	mov    %edx,0x4(%esp)
  101abe:	c7 04 24 a1 00 00 00 	movl   $0xa1,(%esp)
  101ac5:	e8 d6 3b 00 00       	call   1056a0 <outb>
    // NB Automatic EOI mode doesn't tend to work on the slave.
    // Linux source code says it's "to be investigated".
    outb(IO_PIC2 + 1, 0x01);        // ICW4
  101aca:	b9 01 00 00 00       	mov    $0x1,%ecx
  101acf:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  101ad3:	c7 04 24 a1 00 00 00 	movl   $0xa1,(%esp)
  101ada:	e8 c1 3b 00 00       	call   1056a0 <outb>

    // OCW3:  0ef01prs
    //   ef:  0x = NOP, 10 = clear specific mask, 11 = set specific mask
    //    p:  0 = no polling, 1 = polling mode
    //   rs:  0x = NOP, 10 = read IRR, 11 = read ISR
    outb(IO_PIC1, 0x68);  /* clear specific mask */
  101adf:	b8 68 00 00 00       	mov    $0x68,%eax
  101ae4:	89 44 24 04          	mov    %eax,0x4(%esp)
  101ae8:	c7 04 24 20 00 00 00 	movl   $0x20,(%esp)
  101aef:	e8 ac 3b 00 00       	call   1056a0 <outb>
    outb(IO_PIC1, 0x0a);  /* read IRR by default */
  101af4:	b8 0a 00 00 00       	mov    $0xa,%eax
  101af9:	89 44 24 04          	mov    %eax,0x4(%esp)
  101afd:	c7 04 24 20 00 00 00 	movl   $0x20,(%esp)
  101b04:	e8 97 3b 00 00       	call   1056a0 <outb>

    outb(IO_PIC2, 0x68);  /* OCW3 */
  101b09:	b8 68 00 00 00       	mov    $0x68,%eax
  101b0e:	89 44 24 04          	mov    %eax,0x4(%esp)
  101b12:	c7 04 24 a0 00 00 00 	movl   $0xa0,(%esp)
  101b19:	e8 82 3b 00 00       	call   1056a0 <outb>
    outb(IO_PIC2, 0x0a);  /* OCW3 */
  101b1e:	b8 0a 00 00 00       	mov    $0xa,%eax
  101b23:	89 44 24 04          	mov    %eax,0x4(%esp)
  101b27:	c7 04 24 a0 00 00 00 	movl   $0xa0,(%esp)
  101b2e:	e8 6d 3b 00 00       	call   1056a0 <outb>
}
  101b33:	83 c4 08             	add    $0x8,%esp
  101b36:	c3                   	ret
  101b37:	66 90                	xchg   %ax,%ax
  101b39:	66 90                	xchg   %ax,%ax
  101b3b:	66 90                	xchg   %ax,%ax
  101b3d:	66 90                	xchg   %ax,%ax
  101b3f:	90                   	nop

00101b40 <timer_hw_init>:
#define TIMER_16BIT   0x30  /* r/w counter 16 bits, LSB first */

// Initialize the programmable interval timer.

void timer_hw_init(void)
{
  101b40:	83 ec 08             	sub    $0x8,%esp
    outb(PIT_CONTROL, TIMER_SEL0 | TIMER_RATEGEN | TIMER_16BIT);
  101b43:	b8 34 00 00 00       	mov    $0x34,%eax
  101b48:	89 44 24 04          	mov    %eax,0x4(%esp)
  101b4c:	c7 04 24 43 00 00 00 	movl   $0x43,(%esp)
  101b53:	e8 48 3b 00 00       	call   1056a0 <outb>
    outb(PIT_CHANNEL0, LOW8(LATCH));
  101b58:	ba 9c 00 00 00       	mov    $0x9c,%edx
  101b5d:	89 54 24 04          	mov    %edx,0x4(%esp)
  101b61:	c7 04 24 40 00 00 00 	movl   $0x40,(%esp)
  101b68:	e8 33 3b 00 00       	call   1056a0 <outb>
    outb(PIT_CHANNEL0, HIGH8(LATCH));
  101b6d:	b9 2e 00 00 00       	mov    $0x2e,%ecx
  101b72:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  101b76:	c7 04 24 40 00 00 00 	movl   $0x40,(%esp)
  101b7d:	e8 1e 3b 00 00       	call   1056a0 <outb>
}
  101b82:	83 c4 08             	add    $0x8,%esp
  101b85:	c3                   	ret
  101b86:	66 90                	xchg   %ax,%ax
  101b88:	66 90                	xchg   %ax,%ax
  101b8a:	66 90                	xchg   %ax,%ax
  101b8c:	66 90                	xchg   %ax,%ax
  101b8e:	66 90                	xchg   %ax,%ax

00101b90 <tsc_init>:
    delta = t2 - t1;
    return delta / ms;
}

int tsc_init(void)
{
  101b90:	83 ec 58             	sub    $0x58,%esp
  101b93:	89 5c 24 48          	mov    %ebx,0x48(%esp)
  101b97:	89 74 24 4c          	mov    %esi,0x4c(%esp)
  101b9b:	89 7c 24 50          	mov    %edi,0x50(%esp)
    uint64_t ret;
    int i;

    timer_hw_init();
  101b9f:	e8 9c ff ff ff       	call   101b40 <timer_hw_init>

    tsc_per_ms = 0;
  101ba4:	31 c0                	xor    %eax,%eax
  101ba6:	a3 88 28 15 00       	mov    %eax,0x152888
  101bab:	31 c0                	xor    %eax,%eax
  101bad:	a3 8c 28 15 00       	mov    %eax,0x15288c

    if (detect_kvm())
  101bb2:	e8 19 26 00 00       	call   1041d0 <detect_kvm>
  101bb7:	89 44 24 44          	mov    %eax,0x44(%esp)
  101bbb:	85 c0                	test   %eax,%eax
  101bbd:	0f 85 ff 02 00 00    	jne    101ec2 <tsc_init+0x332>
  101bc3:	89 6c 24 54          	mov    %ebp,0x54(%esp)
  101bc7:	31 db                	xor    %ebx,%ebx
  101bc9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    outb(0x61, (inb(0x61) & ~0x02) | 0x01);
  101bd0:	c7 04 24 61 00 00 00 	movl   $0x61,(%esp)
    tscmax = 0;
  101bd7:	31 f6                	xor    %esi,%esi
    tscmin = ~(uint64_t) 0x0;
  101bd9:	bf ff ff ff ff       	mov    $0xffffffff,%edi
    outb(0x61, (inb(0x61) & ~0x02) | 0x01);
  101bde:	e8 8d 3a 00 00       	call   105670 <inb>
    tscmin = ~(uint64_t) 0x0;
  101be3:	89 fd                	mov    %edi,%ebp
    outb(0x61, (inb(0x61) & ~0x02) | 0x01);
  101be5:	c7 04 24 61 00 00 00 	movl   $0x61,(%esp)
  101bec:	24 fc                	and    $0xfc,%al
  101bee:	0c 01                	or     $0x1,%al
  101bf0:	0f b6 c0             	movzbl %al,%eax
  101bf3:	89 44 24 04          	mov    %eax,0x4(%esp)
  101bf7:	e8 a4 3a 00 00       	call   1056a0 <outb>
    outb(0x43, 0xb0);
  101bfc:	b8 b0 00 00 00       	mov    $0xb0,%eax
  101c01:	89 44 24 04          	mov    %eax,0x4(%esp)
  101c05:	c7 04 24 43 00 00 00 	movl   $0x43,(%esp)
  101c0c:	e8 8f 3a 00 00       	call   1056a0 <outb>
    outb(0x42, latch & 0xff);
  101c11:	b8 9b 00 00 00       	mov    $0x9b,%eax
  101c16:	89 44 24 04          	mov    %eax,0x4(%esp)
  101c1a:	c7 04 24 42 00 00 00 	movl   $0x42,(%esp)
  101c21:	e8 7a 3a 00 00       	call   1056a0 <outb>
    outb(0x42, latch >> 8);
  101c26:	b8 2e 00 00 00       	mov    $0x2e,%eax
  101c2b:	89 44 24 04          	mov    %eax,0x4(%esp)
  101c2f:	c7 04 24 42 00 00 00 	movl   $0x42,(%esp)
  101c36:	e8 65 3a 00 00       	call   1056a0 <outb>
    tsc = t1 = t2 = rdtsc();
  101c3b:	e8 60 38 00 00       	call   1054a0 <rdtsc>
    pitcnt = 0;
  101c40:	31 c9                	xor    %ecx,%ecx
    tscmax = 0;
  101c42:	89 74 24 28          	mov    %esi,0x28(%esp)
  101c46:	31 f6                	xor    %esi,%esi
    pitcnt = 0;
  101c48:	89 4c 24 34          	mov    %ecx,0x34(%esp)
  101c4c:	89 5c 24 38          	mov    %ebx,0x38(%esp)
    tsc = t1 = t2 = rdtsc();
  101c50:	89 44 24 3c          	mov    %eax,0x3c(%esp)
  101c54:	89 54 24 40          	mov    %edx,0x40(%esp)
  101c58:	89 44 24 2c          	mov    %eax,0x2c(%esp)
  101c5c:	89 54 24 30          	mov    %edx,0x30(%esp)
    while ((inb(0x61) & 0x20) == 0) {
  101c60:	eb 53                	jmp    101cb5 <tsc_init+0x125>
  101c62:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
        t2 = rdtsc();
  101c68:	e8 33 38 00 00       	call   1054a0 <rdtsc>
        delta = t2 - tsc;
  101c6d:	89 44 24 20          	mov    %eax,0x20(%esp)
  101c71:	89 c1                	mov    %eax,%ecx
  101c73:	89 d3                	mov    %edx,%ebx
  101c75:	2b 4c 24 2c          	sub    0x2c(%esp),%ecx
  101c79:	89 54 24 24          	mov    %edx,0x24(%esp)
        if (delta > tscmax)
  101c7d:	89 f2                	mov    %esi,%edx
        delta = t2 - tsc;
  101c7f:	1b 5c 24 30          	sbb    0x30(%esp),%ebx
        if (delta < tscmin)
  101c83:	39 f9                	cmp    %edi,%ecx
  101c85:	89 d8                	mov    %ebx,%eax
  101c87:	19 e8                	sbb    %ebp,%eax
        if (delta > tscmax)
  101c89:	8b 44 24 28          	mov    0x28(%esp),%eax
        if (delta < tscmin)
  101c8d:	0f 42 f9             	cmovb  %ecx,%edi
  101c90:	0f 42 eb             	cmovb  %ebx,%ebp
        if (delta > tscmax)
  101c93:	39 c8                	cmp    %ecx,%eax
  101c95:	19 da                	sbb    %ebx,%edx
        tsc = t2;
  101c97:	8b 54 24 24          	mov    0x24(%esp),%edx
        if (delta > tscmax)
  101c9b:	0f 42 c1             	cmovb  %ecx,%eax
  101c9e:	0f 42 f3             	cmovb  %ebx,%esi
  101ca1:	89 44 24 28          	mov    %eax,0x28(%esp)
        tsc = t2;
  101ca5:	8b 44 24 20          	mov    0x20(%esp),%eax
        pitcnt++;
  101ca9:	ff 44 24 34          	incl   0x34(%esp)
        tsc = t2;
  101cad:	89 54 24 30          	mov    %edx,0x30(%esp)
  101cb1:	89 44 24 2c          	mov    %eax,0x2c(%esp)
    while ((inb(0x61) & 0x20) == 0) {
  101cb5:	c7 04 24 61 00 00 00 	movl   $0x61,(%esp)
  101cbc:	e8 af 39 00 00       	call   105670 <inb>
  101cc1:	a8 20                	test   $0x20,%al
  101cc3:	74 a3                	je     101c68 <tsc_init+0xd8>
    KERN_DEBUG("pitcnt=%u, tscmin=%llu, tscmax=%llu\n",
  101cc5:	89 74 24 1c          	mov    %esi,0x1c(%esp)
  101cc9:	8b 44 24 28          	mov    0x28(%esp),%eax
  101ccd:	89 7c 24 10          	mov    %edi,0x10(%esp)
  101cd1:	8b 5c 24 38          	mov    0x38(%esp),%ebx
  101cd5:	89 6c 24 14          	mov    %ebp,0x14(%esp)
  101cd9:	c7 04 24 50 c4 10 00 	movl   $0x10c450,(%esp)
  101ce0:	89 44 24 18          	mov    %eax,0x18(%esp)
  101ce4:	8b 44 24 34          	mov    0x34(%esp),%eax
  101ce8:	89 44 24 0c          	mov    %eax,0xc(%esp)
  101cec:	b8 10 d3 10 00       	mov    $0x10d310,%eax
  101cf1:	89 44 24 08          	mov    %eax,0x8(%esp)
  101cf5:	b8 39 00 00 00       	mov    $0x39,%eax
  101cfa:	89 44 24 04          	mov    %eax,0x4(%esp)
  101cfe:	e8 dd 2a 00 00       	call   1047e0 <debug_normal>
    if (pitcnt < loopmin || tscmax > 10 * tscmin)
  101d03:	81 7c 24 34 e7 03 00 	cmpl   $0x3e7,0x34(%esp)
  101d0a:	00 
  101d0b:	0f 8e 1f 01 00 00    	jle    101e30 <tsc_init+0x2a0>
  101d11:	89 f8                	mov    %edi,%eax
  101d13:	89 ea                	mov    %ebp,%edx
  101d15:	c1 e0 02             	shl    $0x2,%eax
  101d18:	0f a4 fa 02          	shld   $0x2,%edi,%edx
  101d1c:	01 f8                	add    %edi,%eax
  101d1e:	11 ea                	adc    %ebp,%edx
  101d20:	01 c0                	add    %eax,%eax
  101d22:	11 d2                	adc    %edx,%edx
  101d24:	3b 44 24 28          	cmp    0x28(%esp),%eax
  101d28:	89 d0                	mov    %edx,%eax
  101d2a:	19 f0                	sbb    %esi,%eax
  101d2c:	0f 82 fe 00 00 00    	jb     101e30 <tsc_init+0x2a0>
    delta = t2 - t1;
  101d32:	8b 4c 24 2c          	mov    0x2c(%esp),%ecx
  101d36:	2b 4c 24 3c          	sub    0x3c(%esp),%ecx
  101d3a:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  101d3e:	1b 5c 24 40          	sbb    0x40(%esp),%ebx
    return delta / ms;
  101d42:	31 c0                	xor    %eax,%eax
  101d44:	89 ce                	mov    %ecx,%esi
  101d46:	01 de                	add    %ebx,%esi
  101d48:	0f 82 2b 02 00 00    	jb     101f79 <tsc_init+0x3e9>
  101d4e:	01 c6                	add    %eax,%esi
  101d50:	bf cd cc cc cc       	mov    $0xcccccccd,%edi
  101d55:	89 f0                	mov    %esi,%eax
  101d57:	f7 e7                	mul    %edi
  101d59:	89 d0                	mov    %edx,%eax
  101d5b:	83 e2 fc             	and    $0xfffffffc,%edx
  101d5e:	c1 e8 02             	shr    $0x2,%eax
  101d61:	01 c2                	add    %eax,%edx
  101d63:	29 d6                	sub    %edx,%esi
  101d65:	89 ca                	mov    %ecx,%edx
  101d67:	29 f2                	sub    %esi,%edx
  101d69:	89 d9                	mov    %ebx,%ecx
  101d6b:	83 d9 00             	sbb    $0x0,%ecx

        timer_hw_init();
        return 1;
    } else {
        tsc_per_ms = ret;
        KERN_DEBUG("TSC freq = %u.%03u MHz.\n",tsc_per_ms / 1000, tsc_per_ms % 1000);
  101d6e:	31 ed                	xor    %ebp,%ebp
  101d70:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
    return delta / ms;
  101d74:	69 d9 cd cc cc cc    	imul   $0xcccccccd,%ecx,%ebx
  101d7a:	69 c2 cc cc cc cc    	imul   $0xcccccccc,%edx,%eax
  101d80:	01 c3                	add    %eax,%ebx
  101d82:	89 d0                	mov    %edx,%eax
  101d84:	f7 e7                	mul    %edi
  101d86:	01 da                	add    %ebx,%edx
        KERN_DEBUG("TSC freq = %u.%03u MHz.\n",tsc_per_ms / 1000, tsc_per_ms % 1000);
  101d88:	bb e8 03 00 00       	mov    $0x3e8,%ebx
  101d8d:	89 5c 24 08          	mov    %ebx,0x8(%esp)
    return delta / ms;
  101d91:	0f ac d0 01          	shrd   $0x1,%edx,%eax
        tsc_per_ms = ret;
  101d95:	a3 88 28 15 00       	mov    %eax,0x152888
    return delta / ms;
  101d9a:	d1 ea                	shr    $1,%edx
        tsc_per_ms = ret;
  101d9c:	89 15 8c 28 15 00    	mov    %edx,0x15288c
        KERN_DEBUG("TSC freq = %u.%03u MHz.\n",tsc_per_ms / 1000, tsc_per_ms % 1000);
  101da2:	a1 88 28 15 00       	mov    0x152888,%eax
  101da7:	8b 15 8c 28 15 00    	mov    0x15288c,%edx
  101dad:	8b 35 88 28 15 00    	mov    0x152888,%esi
  101db3:	8b 3d 8c 28 15 00    	mov    0x15288c,%edi
  101db9:	89 04 24             	mov    %eax,(%esp)
  101dbc:	89 54 24 04          	mov    %edx,0x4(%esp)
  101dc0:	e8 ab a3 00 00       	call   10c170 <__umoddi3>
  101dc5:	89 34 24             	mov    %esi,(%esp)
  101dc8:	89 7c 24 04          	mov    %edi,0x4(%esp)
  101dcc:	89 44 24 14          	mov    %eax,0x14(%esp)
  101dd0:	b8 e8 03 00 00       	mov    $0x3e8,%eax
  101dd5:	89 44 24 08          	mov    %eax,0x8(%esp)
  101dd9:	31 c0                	xor    %eax,%eax
  101ddb:	89 44 24 0c          	mov    %eax,0xc(%esp)
  101ddf:	89 54 24 18          	mov    %edx,0x18(%esp)
  101de3:	e8 68 a2 00 00       	call   10c050 <__udivdi3>
  101de8:	c7 04 24 50 c4 10 00 	movl   $0x10c450,(%esp)
  101def:	89 44 24 0c          	mov    %eax,0xc(%esp)
  101df3:	b8 5f c4 10 00       	mov    $0x10c45f,%eax
  101df8:	89 44 24 08          	mov    %eax,0x8(%esp)
  101dfc:	b8 68 00 00 00       	mov    $0x68,%eax
  101e01:	89 54 24 10          	mov    %edx,0x10(%esp)
  101e05:	89 44 24 04          	mov    %eax,0x4(%esp)
  101e09:	e8 d2 29 00 00       	call   1047e0 <debug_normal>

        timer_hw_init();
  101e0e:	e8 2d fd ff ff       	call   101b40 <timer_hw_init>
        return 0;
  101e13:	8b 6c 24 54          	mov    0x54(%esp),%ebp
    }
}
  101e17:	8b 44 24 44          	mov    0x44(%esp),%eax
  101e1b:	8b 5c 24 48          	mov    0x48(%esp),%ebx
  101e1f:	8b 74 24 4c          	mov    0x4c(%esp),%esi
  101e23:	8b 7c 24 50          	mov    0x50(%esp),%edi
  101e27:	83 c4 58             	add    $0x58,%esp
  101e2a:	c3                   	ret
  101e2b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
        KERN_DEBUG("[%d] Retry to calibrate TSC.\n", i + 1);
  101e30:	c7 04 24 50 c4 10 00 	movl   $0x10c450,(%esp)
  101e37:	b8 78 c4 10 00       	mov    $0x10c478,%eax
  101e3c:	43                   	inc    %ebx
  101e3d:	89 44 24 08          	mov    %eax,0x8(%esp)
  101e41:	b8 5c 00 00 00       	mov    $0x5c,%eax
  101e46:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
  101e4a:	89 44 24 04          	mov    %eax,0x4(%esp)
  101e4e:	e8 8d 29 00 00       	call   1047e0 <debug_normal>
    for (i = 0; i < 10; i++) {
  101e53:	83 fb 0a             	cmp    $0xa,%ebx
  101e56:	0f 85 74 fd ff ff    	jne    101bd0 <tsc_init+0x40>
        KERN_DEBUG("TSC calibration failed.\n");
  101e5c:	c7 04 24 50 c4 10 00 	movl   $0x10c450,(%esp)
  101e63:	b8 96 c4 10 00       	mov    $0x10c496,%eax
  101e68:	ba 60 00 00 00       	mov    $0x60,%edx
  101e6d:	89 44 24 08          	mov    %eax,0x8(%esp)
        KERN_DEBUG("Assume TSC freq = 1 GHz.\n");
  101e71:	bb 61 00 00 00       	mov    $0x61,%ebx
        return 1;
  101e76:	bd 01 00 00 00       	mov    $0x1,%ebp
        KERN_DEBUG("TSC calibration failed.\n");
  101e7b:	89 54 24 04          	mov    %edx,0x4(%esp)
        tsc_per_ms = 1000000;
  101e7f:	be 40 42 0f 00       	mov    $0xf4240,%esi
  101e84:	31 ff                	xor    %edi,%edi
        KERN_DEBUG("TSC calibration failed.\n");
  101e86:	e8 55 29 00 00       	call   1047e0 <debug_normal>
        KERN_DEBUG("Assume TSC freq = 1 GHz.\n");
  101e8b:	b9 af c4 10 00       	mov    $0x10c4af,%ecx
  101e90:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  101e94:	89 5c 24 04          	mov    %ebx,0x4(%esp)
  101e98:	c7 04 24 50 c4 10 00 	movl   $0x10c450,(%esp)
  101e9f:	e8 3c 29 00 00       	call   1047e0 <debug_normal>
        tsc_per_ms = 1000000;
  101ea4:	89 35 88 28 15 00    	mov    %esi,0x152888
  101eaa:	89 3d 8c 28 15 00    	mov    %edi,0x15288c
        timer_hw_init();
  101eb0:	e8 8b fc ff ff       	call   101b40 <timer_hw_init>
        return 1;
  101eb5:	89 6c 24 44          	mov    %ebp,0x44(%esp)
  101eb9:	8b 6c 24 54          	mov    0x54(%esp),%ebp
  101ebd:	e9 55 ff ff ff       	jmp    101e17 <tsc_init+0x287>
		tsc_per_ms = kvm_get_tsc_hz() / 1000llu;
  101ec2:	e8 39 24 00 00       	call   104300 <kvm_get_tsc_hz>
  101ec7:	bf e8 03 00 00       	mov    $0x3e8,%edi
  101ecc:	31 c9                	xor    %ecx,%ecx
  101ece:	89 7c 24 08          	mov    %edi,0x8(%esp)
		KERN_INFO ("TSC read from KVM: %u.%03u MHz.\n",
  101ed2:	31 f6                	xor    %esi,%esi
		tsc_per_ms = kvm_get_tsc_hz() / 1000llu;
  101ed4:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  101ed8:	89 04 24             	mov    %eax,(%esp)
  101edb:	89 54 24 04          	mov    %edx,0x4(%esp)
  101edf:	e8 6c a1 00 00       	call   10c050 <__udivdi3>
		KERN_INFO ("TSC read from KVM: %u.%03u MHz.\n",
  101ee4:	89 74 24 0c          	mov    %esi,0xc(%esp)
		tsc_per_ms = kvm_get_tsc_hz() / 1000llu;
  101ee8:	a3 88 28 15 00       	mov    %eax,0x152888
  101eed:	89 15 8c 28 15 00    	mov    %edx,0x15288c
		KERN_INFO ("TSC read from KVM: %u.%03u MHz.\n",
  101ef3:	a1 88 28 15 00       	mov    0x152888,%eax
  101ef8:	8b 15 8c 28 15 00    	mov    0x15288c,%edx
  101efe:	8b 0d 88 28 15 00    	mov    0x152888,%ecx
  101f04:	8b 1d 8c 28 15 00    	mov    0x15288c,%ebx
  101f0a:	89 04 24             	mov    %eax,(%esp)
  101f0d:	89 54 24 04          	mov    %edx,0x4(%esp)
  101f11:	89 4c 24 20          	mov    %ecx,0x20(%esp)
  101f15:	89 5c 24 24          	mov    %ebx,0x24(%esp)
  101f19:	bb e8 03 00 00       	mov    $0x3e8,%ebx
  101f1e:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  101f22:	e8 49 a2 00 00       	call   10c170 <__umoddi3>
  101f27:	8b 4c 24 20          	mov    0x20(%esp),%ecx
  101f2b:	8b 5c 24 24          	mov    0x24(%esp),%ebx
  101f2f:	89 0c 24             	mov    %ecx,(%esp)
  101f32:	89 5c 24 04          	mov    %ebx,0x4(%esp)
  101f36:	89 44 24 0c          	mov    %eax,0xc(%esp)
  101f3a:	b8 e8 03 00 00       	mov    $0x3e8,%eax
  101f3f:	89 44 24 08          	mov    %eax,0x8(%esp)
  101f43:	31 c0                	xor    %eax,%eax
  101f45:	8b 7c 24 0c          	mov    0xc(%esp),%edi
  101f49:	89 44 24 0c          	mov    %eax,0xc(%esp)
  101f4d:	89 54 24 10          	mov    %edx,0x10(%esp)
  101f51:	e8 fa a0 00 00       	call   10c050 <__udivdi3>
  101f56:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  101f5a:	c7 04 24 ec d2 10 00 	movl   $0x10d2ec,(%esp)
  101f61:	89 44 24 04          	mov    %eax,0x4(%esp)
  101f65:	89 54 24 08          	mov    %edx,0x8(%esp)
  101f69:	e8 32 28 00 00       	call   1047a0 <debug_info>
		return (0);
  101f6e:	31 c0                	xor    %eax,%eax
  101f70:	89 44 24 44          	mov    %eax,0x44(%esp)
  101f74:	e9 9e fe ff ff       	jmp    101e17 <tsc_init+0x287>
    return delta / ms;
  101f79:	b8 01 00 00 00       	mov    $0x1,%eax
  101f7e:	e9 cb fd ff ff       	jmp    101d4e <tsc_init+0x1be>
  101f83:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  101f88:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  101f8f:	00 

00101f90 <delay>:

/*
 * Wait for ms millisecond.
 */
void delay(uint32_t ms)
{
  101f90:	83 ec 14             	sub    $0x14,%esp
  101f93:	89 5c 24 10          	mov    %ebx,0x10(%esp)
    volatile uint64_t ticks = tsc_per_ms * ms;
  101f97:	8b 15 88 28 15 00    	mov    0x152888,%edx
{
  101f9d:	8b 44 24 18          	mov    0x18(%esp),%eax
    volatile uint64_t ticks = tsc_per_ms * ms;
  101fa1:	8b 1d 8c 28 15 00    	mov    0x15288c,%ebx
  101fa7:	0f af d8             	imul   %eax,%ebx
  101faa:	f7 e2                	mul    %edx
  101fac:	89 04 24             	mov    %eax,(%esp)
  101faf:	01 da                	add    %ebx,%edx
  101fb1:	89 54 24 04          	mov    %edx,0x4(%esp)
    volatile uint64_t start = rdtsc();
  101fb5:	e8 e6 34 00 00       	call   1054a0 <rdtsc>
  101fba:	89 44 24 08          	mov    %eax,0x8(%esp)
  101fbe:	89 54 24 0c          	mov    %edx,0xc(%esp)
    while (rdtsc() < start + ticks);
  101fc2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  101fc8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  101fcf:	00 
  101fd0:	e8 cb 34 00 00       	call   1054a0 <rdtsc>
  101fd5:	89 c3                	mov    %eax,%ebx
  101fd7:	8b 44 24 08          	mov    0x8(%esp),%eax
  101fdb:	89 d1                	mov    %edx,%ecx
  101fdd:	8b 54 24 0c          	mov    0xc(%esp),%edx
  101fe1:	03 04 24             	add    (%esp),%eax
  101fe4:	13 54 24 04          	adc    0x4(%esp),%edx
  101fe8:	39 c3                	cmp    %eax,%ebx
  101fea:	19 d1                	sbb    %edx,%ecx
  101fec:	72 e2                	jb     101fd0 <delay+0x40>
}
  101fee:	8b 5c 24 10          	mov    0x10(%esp),%ebx
  101ff2:	83 c4 14             	add    $0x14,%esp
  101ff5:	c3                   	ret
  101ff6:	66 90                	xchg   %ax,%ax
  101ff8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  101fff:	00 

00102000 <udelay>:

/*
 * Wait for us microsecond.
 */
void udelay(uint32_t us)
{
  102000:	83 ec 24             	sub    $0x24,%esp
    volatile uint64_t ticks = tsc_per_ms / 1000 * us;
  102003:	b9 e8 03 00 00       	mov    $0x3e8,%ecx
  102008:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  10200c:	a1 88 28 15 00       	mov    0x152888,%eax
  102011:	31 c9                	xor    %ecx,%ecx
  102013:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  102017:	8b 15 8c 28 15 00    	mov    0x15288c,%edx
{
  10201d:	89 5c 24 20          	mov    %ebx,0x20(%esp)
  102021:	8b 5c 24 28          	mov    0x28(%esp),%ebx
    volatile uint64_t ticks = tsc_per_ms / 1000 * us;
  102025:	89 04 24             	mov    %eax,(%esp)
  102028:	89 54 24 04          	mov    %edx,0x4(%esp)
  10202c:	e8 1f a0 00 00       	call   10c050 <__udivdi3>
  102031:	0f af d3             	imul   %ebx,%edx
  102034:	89 d1                	mov    %edx,%ecx
  102036:	f7 e3                	mul    %ebx
  102038:	89 44 24 10          	mov    %eax,0x10(%esp)
  10203c:	01 ca                	add    %ecx,%edx
  10203e:	89 54 24 14          	mov    %edx,0x14(%esp)
    volatile uint64_t start = rdtsc();
  102042:	e8 59 34 00 00       	call   1054a0 <rdtsc>
  102047:	89 44 24 18          	mov    %eax,0x18(%esp)
  10204b:	89 54 24 1c          	mov    %edx,0x1c(%esp)
    while (rdtsc() < start + ticks);
  10204f:	90                   	nop
  102050:	e8 4b 34 00 00       	call   1054a0 <rdtsc>
  102055:	89 c3                	mov    %eax,%ebx
  102057:	8b 44 24 18          	mov    0x18(%esp),%eax
  10205b:	89 d1                	mov    %edx,%ecx
  10205d:	8b 54 24 1c          	mov    0x1c(%esp),%edx
  102061:	03 44 24 10          	add    0x10(%esp),%eax
  102065:	13 54 24 14          	adc    0x14(%esp),%edx
  102069:	39 c3                	cmp    %eax,%ebx
  10206b:	19 d1                	sbb    %edx,%ecx
  10206d:	72 e1                	jb     102050 <udelay+0x50>
}
  10206f:	8b 5c 24 20          	mov    0x20(%esp),%ebx
  102073:	83 c4 24             	add    $0x24,%esp
  102076:	c3                   	ret
  102077:	66 90                	xchg   %ax,%ax
  102079:	66 90                	xchg   %ax,%ax
  10207b:	66 90                	xchg   %ax,%ax
  10207d:	66 90                	xchg   %ax,%ax
  10207f:	90                   	nop

00102080 <Xdivide>:
	jmp	_alltraps

.text

/* exceptions  */
TRAPHANDLER_NOEC(Xdivide,	T_DIVIDE)
  102080:	6a 00                	push   $0x0
  102082:	6a 00                	push   $0x0
  102084:	e9 17 01 00 00       	jmp    1021a0 <_alltraps>
  102089:	90                   	nop

0010208a <Xdebug>:
TRAPHANDLER_NOEC(Xdebug,	T_DEBUG)
  10208a:	6a 00                	push   $0x0
  10208c:	6a 01                	push   $0x1
  10208e:	e9 0d 01 00 00       	jmp    1021a0 <_alltraps>
  102093:	90                   	nop

00102094 <Xnmi>:
TRAPHANDLER_NOEC(Xnmi,		T_NMI)
  102094:	6a 00                	push   $0x0
  102096:	6a 02                	push   $0x2
  102098:	e9 03 01 00 00       	jmp    1021a0 <_alltraps>
  10209d:	90                   	nop

0010209e <Xbrkpt>:
TRAPHANDLER_NOEC(Xbrkpt,	T_BRKPT)
  10209e:	6a 00                	push   $0x0
  1020a0:	6a 03                	push   $0x3
  1020a2:	e9 f9 00 00 00       	jmp    1021a0 <_alltraps>
  1020a7:	90                   	nop

001020a8 <Xoflow>:
TRAPHANDLER_NOEC(Xoflow,	T_OFLOW)
  1020a8:	6a 00                	push   $0x0
  1020aa:	6a 04                	push   $0x4
  1020ac:	e9 ef 00 00 00       	jmp    1021a0 <_alltraps>
  1020b1:	90                   	nop

001020b2 <Xbound>:
TRAPHANDLER_NOEC(Xbound,	T_BOUND)
  1020b2:	6a 00                	push   $0x0
  1020b4:	6a 05                	push   $0x5
  1020b6:	e9 e5 00 00 00       	jmp    1021a0 <_alltraps>
  1020bb:	90                   	nop

001020bc <Xillop>:
TRAPHANDLER_NOEC(Xillop,	T_ILLOP)
  1020bc:	6a 00                	push   $0x0
  1020be:	6a 06                	push   $0x6
  1020c0:	e9 db 00 00 00       	jmp    1021a0 <_alltraps>
  1020c5:	90                   	nop

001020c6 <Xdevice>:
TRAPHANDLER_NOEC(Xdevice,	T_DEVICE)
  1020c6:	6a 00                	push   $0x0
  1020c8:	6a 07                	push   $0x7
  1020ca:	e9 d1 00 00 00       	jmp    1021a0 <_alltraps>
  1020cf:	90                   	nop

001020d0 <Xdblflt>:
TRAPHANDLER     (Xdblflt,	T_DBLFLT)
  1020d0:	6a 08                	push   $0x8
  1020d2:	e9 c9 00 00 00       	jmp    1021a0 <_alltraps>
  1020d7:	90                   	nop

001020d8 <Xcoproc>:
TRAPHANDLER_NOEC(Xcoproc,	T_COPROC)
  1020d8:	6a 00                	push   $0x0
  1020da:	6a 09                	push   $0x9
  1020dc:	e9 bf 00 00 00       	jmp    1021a0 <_alltraps>
  1020e1:	90                   	nop

001020e2 <Xtss>:
TRAPHANDLER     (Xtss,		T_TSS)
  1020e2:	6a 0a                	push   $0xa
  1020e4:	e9 b7 00 00 00       	jmp    1021a0 <_alltraps>
  1020e9:	90                   	nop

001020ea <Xsegnp>:
TRAPHANDLER     (Xsegnp,	T_SEGNP)
  1020ea:	6a 0b                	push   $0xb
  1020ec:	e9 af 00 00 00       	jmp    1021a0 <_alltraps>
  1020f1:	90                   	nop

001020f2 <Xstack>:
TRAPHANDLER     (Xstack,	T_STACK)
  1020f2:	6a 0c                	push   $0xc
  1020f4:	e9 a7 00 00 00       	jmp    1021a0 <_alltraps>
  1020f9:	90                   	nop

001020fa <Xgpflt>:
TRAPHANDLER     (Xgpflt,	T_GPFLT)
  1020fa:	6a 0d                	push   $0xd
  1020fc:	e9 9f 00 00 00       	jmp    1021a0 <_alltraps>
  102101:	90                   	nop

00102102 <Xpgflt>:
TRAPHANDLER     (Xpgflt,	T_PGFLT)
  102102:	6a 0e                	push   $0xe
  102104:	e9 97 00 00 00       	jmp    1021a0 <_alltraps>
  102109:	90                   	nop

0010210a <Xres>:
TRAPHANDLER_NOEC(Xres,		T_RES)
  10210a:	6a 00                	push   $0x0
  10210c:	6a 0f                	push   $0xf
  10210e:	e9 8d 00 00 00       	jmp    1021a0 <_alltraps>
  102113:	90                   	nop

00102114 <Xfperr>:
TRAPHANDLER_NOEC(Xfperr,	T_FPERR)
  102114:	6a 00                	push   $0x0
  102116:	6a 10                	push   $0x10
  102118:	e9 83 00 00 00       	jmp    1021a0 <_alltraps>
  10211d:	90                   	nop

0010211e <Xalign>:
TRAPHANDLER     (Xalign,	T_ALIGN)
  10211e:	6a 11                	push   $0x11
  102120:	eb 7e                	jmp    1021a0 <_alltraps>

00102122 <Xmchk>:
TRAPHANDLER_NOEC(Xmchk,		T_MCHK)
  102122:	6a 00                	push   $0x0
  102124:	6a 12                	push   $0x12
  102126:	eb 78                	jmp    1021a0 <_alltraps>

00102128 <Xirq_timer>:

/* ISA interrupts  */
TRAPHANDLER_NOEC(Xirq_timer,	T_IRQ0 + IRQ_TIMER)
  102128:	6a 00                	push   $0x0
  10212a:	6a 20                	push   $0x20
  10212c:	eb 72                	jmp    1021a0 <_alltraps>

0010212e <Xirq_kbd>:
TRAPHANDLER_NOEC(Xirq_kbd,	T_IRQ0 + IRQ_KBD)
  10212e:	6a 00                	push   $0x0
  102130:	6a 21                	push   $0x21
  102132:	eb 6c                	jmp    1021a0 <_alltraps>

00102134 <Xirq_slave>:
TRAPHANDLER_NOEC(Xirq_slave,	T_IRQ0 + IRQ_SLAVE)
  102134:	6a 00                	push   $0x0
  102136:	6a 22                	push   $0x22
  102138:	eb 66                	jmp    1021a0 <_alltraps>

0010213a <Xirq_serial2>:
TRAPHANDLER_NOEC(Xirq_serial2,	T_IRQ0 + IRQ_SERIAL24)
  10213a:	6a 00                	push   $0x0
  10213c:	6a 23                	push   $0x23
  10213e:	eb 60                	jmp    1021a0 <_alltraps>

00102140 <Xirq_serial1>:
TRAPHANDLER_NOEC(Xirq_serial1,	T_IRQ0 + IRQ_SERIAL13)
  102140:	6a 00                	push   $0x0
  102142:	6a 24                	push   $0x24
  102144:	eb 5a                	jmp    1021a0 <_alltraps>

00102146 <Xirq_lpt>:
TRAPHANDLER_NOEC(Xirq_lpt,	T_IRQ0 + IRQ_LPT2)
  102146:	6a 00                	push   $0x0
  102148:	6a 25                	push   $0x25
  10214a:	eb 54                	jmp    1021a0 <_alltraps>

0010214c <Xirq_floppy>:
TRAPHANDLER_NOEC(Xirq_floppy,	T_IRQ0 + IRQ_FLOPPY)
  10214c:	6a 00                	push   $0x0
  10214e:	6a 26                	push   $0x26
  102150:	eb 4e                	jmp    1021a0 <_alltraps>

00102152 <Xirq_spurious>:
TRAPHANDLER_NOEC(Xirq_spurious,	T_IRQ0 + IRQ_SPURIOUS)
  102152:	6a 00                	push   $0x0
  102154:	6a 27                	push   $0x27
  102156:	eb 48                	jmp    1021a0 <_alltraps>

00102158 <Xirq_rtc>:
TRAPHANDLER_NOEC(Xirq_rtc,	T_IRQ0 + IRQ_RTC)
  102158:	6a 00                	push   $0x0
  10215a:	6a 28                	push   $0x28
  10215c:	eb 42                	jmp    1021a0 <_alltraps>

0010215e <Xirq9>:
TRAPHANDLER_NOEC(Xirq9,		T_IRQ0 + 9)
  10215e:	6a 00                	push   $0x0
  102160:	6a 29                	push   $0x29
  102162:	eb 3c                	jmp    1021a0 <_alltraps>

00102164 <Xirq10>:
TRAPHANDLER_NOEC(Xirq10,	T_IRQ0 + 10)
  102164:	6a 00                	push   $0x0
  102166:	6a 2a                	push   $0x2a
  102168:	eb 36                	jmp    1021a0 <_alltraps>

0010216a <Xirq11>:
TRAPHANDLER_NOEC(Xirq11,	T_IRQ0 + 11)
  10216a:	6a 00                	push   $0x0
  10216c:	6a 2b                	push   $0x2b
  10216e:	eb 30                	jmp    1021a0 <_alltraps>

00102170 <Xirq_mouse>:
TRAPHANDLER_NOEC(Xirq_mouse,	T_IRQ0 + IRQ_MOUSE)
  102170:	6a 00                	push   $0x0
  102172:	6a 2c                	push   $0x2c
  102174:	eb 2a                	jmp    1021a0 <_alltraps>

00102176 <Xirq_coproc>:
TRAPHANDLER_NOEC(Xirq_coproc,	T_IRQ0 + IRQ_COPROCESSOR)
  102176:	6a 00                	push   $0x0
  102178:	6a 2d                	push   $0x2d
  10217a:	eb 24                	jmp    1021a0 <_alltraps>

0010217c <Xirq_ide1>:
TRAPHANDLER_NOEC(Xirq_ide1,	T_IRQ0 + IRQ_IDE1)
  10217c:	6a 00                	push   $0x0
  10217e:	6a 2e                	push   $0x2e
  102180:	eb 1e                	jmp    1021a0 <_alltraps>

00102182 <Xirq_ide2>:
TRAPHANDLER_NOEC(Xirq_ide2,	T_IRQ0 + IRQ_IDE2)
  102182:	6a 00                	push   $0x0
  102184:	6a 2f                	push   $0x2f
  102186:	eb 18                	jmp    1021a0 <_alltraps>

00102188 <Xsyscall>:

/* syscall */
TRAPHANDLER_NOEC(Xsyscall,	T_SYSCALL)
  102188:	6a 00                	push   $0x0
  10218a:	6a 30                	push   $0x30
  10218c:	eb 12                	jmp    1021a0 <_alltraps>

0010218e <Xdefault>:

/* default ? */
TRAPHANDLER     (Xdefault,	T_DEFAULT)
  10218e:	68 fe 00 00 00       	push   $0xfe
  102193:	eb 0b                	jmp    1021a0 <_alltraps>
  102195:	8d 76 00             	lea    0x0(%esi),%esi
  102198:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10219f:	00 

001021a0 <_alltraps>:

	.globl _alltraps
	.type _alltraps, @function
	.p2align 4, 0x90	/* 16-byte alignment, nop filled */
_alltraps:
	cli			# make sure there is no nested trap
  1021a0:	fa                   	cli
	cld
  1021a1:	fc                   	cld

	pushl	%ds		# build context
  1021a2:	1e                   	push   %ds
	pushl	%es
  1021a3:	06                   	push   %es
	pushal
  1021a4:	60                   	pusha

	movl	$CPU_GDT_KDATA, %eax	# load kernel's data segment
  1021a5:	b8 10 00 00 00       	mov    $0x10,%eax
	movw	%ax, %ds
  1021aa:	8e d8                	mov    %eax,%ds
	movw	%ax, %es
  1021ac:	8e c0                	mov    %eax,%es

	pushl	%esp		# pass pointer to this trapframe
  1021ae:	54                   	push   %esp

	call	trap		# and call trap (does not return)
  1021af:	e8 1c 78 00 00       	call   1099d0 <trap>

1:	hlt			# should never get here; just spin...
  1021b4:	f4                   	hlt
  1021b5:	8d 76 00             	lea    0x0(%esi),%esi
  1021b8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1021bf:	00 

001021c0 <trap_return>:
//
	.globl trap_return
	.type trap_return, @function
	.p2align 4, 0x90	/* 16-byte alignment, nop filled */
trap_return:
	movl	4(%esp), %esp	// reset stack pointer to point to trap frame
  1021c0:	8b 64 24 04          	mov    0x4(%esp),%esp
	popal			// restore general-purpose registers except esp
  1021c4:	61                   	popa
	popl	%es		// restore data segment registers
  1021c5:	07                   	pop    %es
	popl	%ds
  1021c6:	1f                   	pop    %ds
	addl	$8, %esp	// skip tf_trapno and tf_errcode
  1021c7:	83 c4 08             	add    $0x8,%esp
	iret			// return from trap handler
  1021ca:	cf                   	iret
  1021cb:	66 90                	xchg   %ax,%ax
  1021cd:	66 90                	xchg   %ax,%ax
  1021cf:	66 90                	xchg   %ax,%ax
  1021d1:	66 90                	xchg   %ax,%ax
  1021d3:	66 90                	xchg   %ax,%ax
  1021d5:	66 90                	xchg   %ax,%ax
  1021d7:	66 90                	xchg   %ax,%ax
  1021d9:	66 90                	xchg   %ax,%ax
  1021db:	66 90                	xchg   %ax,%ax
  1021dd:	66 90                	xchg   %ax,%ax
  1021df:	90                   	nop

001021e0 <acpi_probe_rsdp>:

    return NULL;
}

acpi_rsdp_t *acpi_probe_rsdp(void)
{
  1021e0:	83 ec 0c             	sub    $0xc,%esp
  1021e3:	89 1c 24             	mov    %ebx,(%esp)
  1021e6:	89 74 24 04          	mov    %esi,0x4(%esp)
    uint8_t *bda;
    uint32_t p;
    acpi_rsdp_t *rsdp;

    bda = (uint8_t *) 0x400;
    if ((p = ((bda[0x0F] << 8) | bda[0x0E]) << 4)) {
  1021ea:	0f b6 05 0f 04 00 00 	movzbl 0x40f,%eax
  1021f1:	0f b6 15 0e 04 00 00 	movzbl 0x40e,%edx
  1021f8:	c1 e0 08             	shl    $0x8,%eax
  1021fb:	09 d0                	or     %edx,%eax
  1021fd:	c1 e0 04             	shl    $0x4,%eax
  102200:	74 5e                	je     102260 <acpi_probe_rsdp+0x80>
    e = addr + length;
  102202:	8d 98 00 04 00 00    	lea    0x400(%eax),%ebx
    for (p = addr; p < e; p += 16) {
  102208:	eb 0d                	jmp    102217 <acpi_probe_rsdp+0x37>
  10220a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  102210:	83 c0 10             	add    $0x10,%eax
  102213:	39 d8                	cmp    %ebx,%eax
  102215:	73 49                	jae    102260 <acpi_probe_rsdp+0x80>
        if (*(uint32_t *) p == ACPI_RSDP_SIG1 &&
  102217:	81 38 52 53 44 20    	cmpl   $0x20445352,(%eax)
  10221d:	75 f1                	jne    102210 <acpi_probe_rsdp+0x30>
  10221f:	81 78 04 50 54 52 20 	cmpl   $0x20525450,0x4(%eax)
  102226:	75 e8                	jne    102210 <acpi_probe_rsdp+0x30>
  102228:	89 7c 24 08          	mov    %edi,0x8(%esp)
  10222c:	89 c2                	mov    %eax,%edx
    sum = 0;
  10222e:	31 c9                	xor    %ecx,%ecx
  102230:	8d 70 14             	lea    0x14(%eax),%esi
  102233:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  102238:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10223f:	00 
        sum += addr[i];
  102240:	0f b6 3a             	movzbl (%edx),%edi
    for (i = 0; i < len; i++) {
  102243:	42                   	inc    %edx
        sum += addr[i];
  102244:	01 f9                	add    %edi,%ecx
    for (i = 0; i < len; i++) {
  102246:	39 f2                	cmp    %esi,%edx
  102248:	75 f6                	jne    102240 <acpi_probe_rsdp+0x60>
            *(uint32_t *) (p + 4) == ACPI_RSDP_SIG2 &&
  10224a:	84 c9                	test   %cl,%cl
  10224c:	8b 7c 24 08          	mov    0x8(%esp),%edi
  102250:	75 be                	jne    102210 <acpi_probe_rsdp+0x30>
        if ((rsdp = acpi_probe_rsdp_aux((uint8_t *) p, 1024)))
            return rsdp;
    }

    return acpi_probe_rsdp_aux((uint8_t *) 0xE0000, 0x1FFFF);
}
  102252:	8b 1c 24             	mov    (%esp),%ebx
  102255:	8b 74 24 04          	mov    0x4(%esp),%esi
  102259:	83 c4 0c             	add    $0xc,%esp
  10225c:	c3                   	ret
  10225d:	8d 76 00             	lea    0x0(%esi),%esi
    for (p = addr; p < e; p += 16) {
  102260:	b8 00 00 0e 00       	mov    $0xe0000,%eax
  102265:	eb 23                	jmp    10228a <acpi_probe_rsdp+0xaa>
  102267:	eb 17                	jmp    102280 <acpi_probe_rsdp+0xa0>
  102269:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  102270:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  102277:	00 
  102278:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10227f:	00 
  102280:	83 c0 10             	add    $0x10,%eax
  102283:	3d 00 00 10 00       	cmp    $0x100000,%eax
  102288:	74 3e                	je     1022c8 <acpi_probe_rsdp+0xe8>
        if (*(uint32_t *) p == ACPI_RSDP_SIG1 &&
  10228a:	81 38 52 53 44 20    	cmpl   $0x20445352,(%eax)
  102290:	75 ee                	jne    102280 <acpi_probe_rsdp+0xa0>
  102292:	81 78 04 50 54 52 20 	cmpl   $0x20525450,0x4(%eax)
  102299:	75 e5                	jne    102280 <acpi_probe_rsdp+0xa0>
  10229b:	89 c2                	mov    %eax,%edx
    sum = 0;
  10229d:	31 c9                	xor    %ecx,%ecx
  10229f:	8d 70 14             	lea    0x14(%eax),%esi
  1022a2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  1022a8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1022af:	00 
        sum += addr[i];
  1022b0:	0f b6 1a             	movzbl (%edx),%ebx
    for (i = 0; i < len; i++) {
  1022b3:	42                   	inc    %edx
        sum += addr[i];
  1022b4:	01 d9                	add    %ebx,%ecx
    for (i = 0; i < len; i++) {
  1022b6:	39 f2                	cmp    %esi,%edx
  1022b8:	75 f6                	jne    1022b0 <acpi_probe_rsdp+0xd0>
            *(uint32_t *) (p + 4) == ACPI_RSDP_SIG2 &&
  1022ba:	84 c9                	test   %cl,%cl
  1022bc:	74 94                	je     102252 <acpi_probe_rsdp+0x72>
    for (p = addr; p < e; p += 16) {
  1022be:	83 c0 10             	add    $0x10,%eax
  1022c1:	3d 00 00 10 00       	cmp    $0x100000,%eax
  1022c6:	75 c2                	jne    10228a <acpi_probe_rsdp+0xaa>
}
  1022c8:	8b 1c 24             	mov    (%esp),%ebx
    return NULL;
  1022cb:	31 c0                	xor    %eax,%eax
}
  1022cd:	8b 74 24 04          	mov    0x4(%esp),%esi
  1022d1:	83 c4 0c             	add    $0xc,%esp
  1022d4:	c3                   	ret
  1022d5:	8d 76 00             	lea    0x0(%esi),%esi
  1022d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1022df:	00 

001022e0 <acpi_probe_rsdt>:

acpi_rsdt_t *acpi_probe_rsdt(acpi_rsdp_t *rsdp)
{
  1022e0:	56                   	push   %esi
  1022e1:	53                   	push   %ebx
  1022e2:	83 ec 10             	sub    $0x10,%esp
  1022e5:	8b 5c 24 1c          	mov    0x1c(%esp),%ebx
    KERN_ASSERT(rsdp != NULL);
  1022e9:	85 db                	test   %ebx,%ebx
  1022eb:	74 53                	je     102340 <acpi_probe_rsdt+0x60>

    acpi_rsdt_t *rsdt = (acpi_rsdt_t *) (rsdp->rsdt_addr);
  1022ed:	8b 43 10             	mov    0x10(%ebx),%eax
    if (rsdt == NULL)
  1022f0:	85 c0                	test   %eax,%eax
  1022f2:	74 3c                	je     102330 <acpi_probe_rsdt+0x50>
        return NULL;
    if (rsdt->sig == ACPI_RSDT_SIG && sum((uint8_t *) rsdt, rsdt->length) == 0) {
  1022f4:	81 38 52 53 44 54    	cmpl   $0x54445352,(%eax)
    acpi_rsdt_t *rsdt = (acpi_rsdt_t *) (rsdp->rsdt_addr);
  1022fa:	89 c6                	mov    %eax,%esi
    if (rsdt->sig == ACPI_RSDT_SIG && sum((uint8_t *) rsdt, rsdt->length) == 0) {
  1022fc:	75 32                	jne    102330 <acpi_probe_rsdt+0x50>
  1022fe:	8b 58 04             	mov    0x4(%eax),%ebx
    for (i = 0; i < len; i++) {
  102301:	85 db                	test   %ebx,%ebx
  102303:	7e 2d                	jle    102332 <acpi_probe_rsdt+0x52>
  102305:	01 c3                	add    %eax,%ebx
    sum = 0;
  102307:	31 d2                	xor    %edx,%edx
  102309:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        sum += addr[i];
  102310:	0f b6 08             	movzbl (%eax),%ecx
    for (i = 0; i < len; i++) {
  102313:	40                   	inc    %eax
        sum += addr[i];
  102314:	01 ca                	add    %ecx,%edx
    for (i = 0; i < len; i++) {
  102316:	39 c3                	cmp    %eax,%ebx
  102318:	75 f6                	jne    102310 <acpi_probe_rsdt+0x30>
        return NULL;
  10231a:	31 c0                	xor    %eax,%eax
  10231c:	84 d2                	test   %dl,%dl
  10231e:	0f 45 f0             	cmovne %eax,%esi
        return rsdt;
    }

    return NULL;
}
  102321:	83 c4 10             	add    $0x10,%esp
  102324:	5b                   	pop    %ebx
  102325:	89 f0                	mov    %esi,%eax
  102327:	5e                   	pop    %esi
  102328:	c3                   	ret
  102329:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        return NULL;
  102330:	31 f6                	xor    %esi,%esi
}
  102332:	83 c4 10             	add    $0x10,%esp
  102335:	89 f0                	mov    %esi,%eax
  102337:	5b                   	pop    %ebx
  102338:	5e                   	pop    %esi
  102339:	c3                   	ret
  10233a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    KERN_ASSERT(rsdp != NULL);
  102340:	b8 c9 c4 10 00       	mov    $0x10c4c9,%eax
  102345:	ba 6c c3 10 00       	mov    $0x10c36c,%edx
  10234a:	89 44 24 0c          	mov    %eax,0xc(%esp)
  10234e:	b9 34 00 00 00       	mov    $0x34,%ecx
  102353:	89 54 24 08          	mov    %edx,0x8(%esp)
  102357:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  10235b:	c7 04 24 d6 c4 10 00 	movl   $0x10c4d6,(%esp)
  102362:	e8 c9 24 00 00       	call   104830 <debug_panic>
  102367:	eb 84                	jmp    1022ed <acpi_probe_rsdt+0xd>
  102369:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

00102370 <acpi_probe_rsdt_ent>:

acpi_sdt_hdr_t *acpi_probe_rsdt_ent(acpi_rsdt_t *rsdt, const uint32_t sig)
{
  102370:	83 ec 24             	sub    $0x24,%esp
  102373:	89 5c 24 14          	mov    %ebx,0x14(%esp)
  102377:	8b 5c 24 28          	mov    0x28(%esp),%ebx
  10237b:	89 6c 24 20          	mov    %ebp,0x20(%esp)
  10237f:	8b 6c 24 2c          	mov    0x2c(%esp),%ebp
  102383:	89 7c 24 1c          	mov    %edi,0x1c(%esp)
    KERN_ASSERT(rsdt != NULL);
  102387:	85 db                	test   %ebx,%ebx
  102389:	74 7d                	je     102408 <acpi_probe_rsdt_ent+0x98>

    uint8_t *p = (uint8_t *) &rsdt->ent[0];
    uint8_t *e = (uint8_t *) rsdt + rsdt->length;
  10238b:	8b 7b 04             	mov    0x4(%ebx),%edi
  10238e:	8d 53 24             	lea    0x24(%ebx),%edx
  102391:	01 df                	add    %ebx,%edi

    int i;
    for (i = 0; p < e; i++) {
  102393:	39 fa                	cmp    %edi,%edx
  102395:	73 5d                	jae    1023f4 <acpi_probe_rsdt_ent+0x84>
  102397:	89 74 24 18          	mov    %esi,0x18(%esp)
  10239b:	eb 0a                	jmp    1023a7 <acpi_probe_rsdt_ent+0x37>
  10239d:	8d 76 00             	lea    0x0(%esi),%esi
  1023a0:	83 c2 04             	add    $0x4,%edx
  1023a3:	39 fa                	cmp    %edi,%edx
  1023a5:	73 49                	jae    1023f0 <acpi_probe_rsdt_ent+0x80>
        acpi_sdt_hdr_t *hdr = (acpi_sdt_hdr_t *) (rsdt->ent[i]);
  1023a7:	8b 02                	mov    (%edx),%eax
        if (hdr->sig == sig && sum((uint8_t *) hdr, hdr->length) == 0) {
  1023a9:	39 28                	cmp    %ebp,(%eax)
        acpi_sdt_hdr_t *hdr = (acpi_sdt_hdr_t *) (rsdt->ent[i]);
  1023ab:	89 c3                	mov    %eax,%ebx
        if (hdr->sig == sig && sum((uint8_t *) hdr, hdr->length) == 0) {
  1023ad:	75 f1                	jne    1023a0 <acpi_probe_rsdt_ent+0x30>
  1023af:	8b 70 04             	mov    0x4(%eax),%esi
    for (i = 0; i < len; i++) {
  1023b2:	85 f6                	test   %esi,%esi
  1023b4:	7e 2a                	jle    1023e0 <acpi_probe_rsdt_ent+0x70>
    sum = 0;
  1023b6:	89 7c 24 10          	mov    %edi,0x10(%esp)
  1023ba:	01 c6                	add    %eax,%esi
  1023bc:	31 c9                	xor    %ecx,%ecx
  1023be:	66 90                	xchg   %ax,%ax
        sum += addr[i];
  1023c0:	0f b6 38             	movzbl (%eax),%edi
    for (i = 0; i < len; i++) {
  1023c3:	40                   	inc    %eax
        sum += addr[i];
  1023c4:	01 f9                	add    %edi,%ecx
    for (i = 0; i < len; i++) {
  1023c6:	39 c6                	cmp    %eax,%esi
  1023c8:	75 f6                	jne    1023c0 <acpi_probe_rsdt_ent+0x50>
        if (hdr->sig == sig && sum((uint8_t *) hdr, hdr->length) == 0) {
  1023ca:	84 c9                	test   %cl,%cl
  1023cc:	8b 7c 24 10          	mov    0x10(%esp),%edi
  1023d0:	75 ce                	jne    1023a0 <acpi_probe_rsdt_ent+0x30>
  1023d2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  1023d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1023df:	00 
  1023e0:	8b 74 24 18          	mov    0x18(%esp),%esi
  1023e4:	eb 10                	jmp    1023f6 <acpi_probe_rsdt_ent+0x86>
  1023e6:	66 90                	xchg   %ax,%ax
  1023e8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1023ef:	00 
  1023f0:	8b 74 24 18          	mov    0x18(%esp),%esi
            return hdr;
        }
        p = (uint8_t *) &rsdt->ent[i + 1];
    }

    return NULL;
  1023f4:	31 db                	xor    %ebx,%ebx
}
  1023f6:	89 d8                	mov    %ebx,%eax
  1023f8:	8b 7c 24 1c          	mov    0x1c(%esp),%edi
  1023fc:	8b 5c 24 14          	mov    0x14(%esp),%ebx
  102400:	8b 6c 24 20          	mov    0x20(%esp),%ebp
  102404:	83 c4 24             	add    $0x24,%esp
  102407:	c3                   	ret
    KERN_ASSERT(rsdt != NULL);
  102408:	b8 e6 c4 10 00       	mov    $0x10c4e6,%eax
  10240d:	ba 6c c3 10 00       	mov    $0x10c36c,%edx
  102412:	89 44 24 0c          	mov    %eax,0xc(%esp)
  102416:	b9 42 00 00 00       	mov    $0x42,%ecx
  10241b:	89 54 24 08          	mov    %edx,0x8(%esp)
  10241f:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  102423:	c7 04 24 d6 c4 10 00 	movl   $0x10c4d6,(%esp)
  10242a:	e8 01 24 00 00       	call   104830 <debug_panic>
  10242f:	e9 57 ff ff ff       	jmp    10238b <acpi_probe_rsdt_ent+0x1b>
  102434:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  102438:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10243f:	00 

00102440 <acpi_probe_xsdt>:

acpi_xsdt_t *acpi_probe_xsdt(acpi_rsdp_t *rsdp)
{
  102440:	56                   	push   %esi
  102441:	53                   	push   %ebx
  102442:	83 ec 10             	sub    $0x10,%esp
  102445:	8b 5c 24 1c          	mov    0x1c(%esp),%ebx
    KERN_ASSERT(rsdp != NULL);
  102449:	85 db                	test   %ebx,%ebx
  10244b:	74 53                	je     1024a0 <acpi_probe_xsdt+0x60>

    acpi_xsdt_t *xsdt = (acpi_xsdt_t *) (uintptr_t) rsdp->xsdt_addr;
  10244d:	8b 43 18             	mov    0x18(%ebx),%eax
    if (xsdt == NULL)
  102450:	85 c0                	test   %eax,%eax
  102452:	74 3c                	je     102490 <acpi_probe_xsdt+0x50>
        return NULL;
    if (xsdt->sig == ACPI_XSDT_SIG && sum((uint8_t *) xsdt, xsdt->length) == 0) {
  102454:	81 38 58 53 44 54    	cmpl   $0x54445358,(%eax)
    acpi_xsdt_t *xsdt = (acpi_xsdt_t *) (uintptr_t) rsdp->xsdt_addr;
  10245a:	89 c6                	mov    %eax,%esi
    if (xsdt->sig == ACPI_XSDT_SIG && sum((uint8_t *) xsdt, xsdt->length) == 0) {
  10245c:	75 32                	jne    102490 <acpi_probe_xsdt+0x50>
  10245e:	8b 58 04             	mov    0x4(%eax),%ebx
    for (i = 0; i < len; i++) {
  102461:	85 db                	test   %ebx,%ebx
  102463:	7e 2d                	jle    102492 <acpi_probe_xsdt+0x52>
  102465:	01 c3                	add    %eax,%ebx
    sum = 0;
  102467:	31 d2                	xor    %edx,%edx
  102469:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        sum += addr[i];
  102470:	0f b6 08             	movzbl (%eax),%ecx
    for (i = 0; i < len; i++) {
  102473:	40                   	inc    %eax
        sum += addr[i];
  102474:	01 ca                	add    %ecx,%edx
    for (i = 0; i < len; i++) {
  102476:	39 c3                	cmp    %eax,%ebx
  102478:	75 f6                	jne    102470 <acpi_probe_xsdt+0x30>
        return NULL;
  10247a:	31 c0                	xor    %eax,%eax
  10247c:	84 d2                	test   %dl,%dl
  10247e:	0f 45 f0             	cmovne %eax,%esi
        return xsdt;
    }

    return NULL;
}
  102481:	83 c4 10             	add    $0x10,%esp
  102484:	5b                   	pop    %ebx
  102485:	89 f0                	mov    %esi,%eax
  102487:	5e                   	pop    %esi
  102488:	c3                   	ret
  102489:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        return NULL;
  102490:	31 f6                	xor    %esi,%esi
}
  102492:	83 c4 10             	add    $0x10,%esp
  102495:	89 f0                	mov    %esi,%eax
  102497:	5b                   	pop    %ebx
  102498:	5e                   	pop    %esi
  102499:	c3                   	ret
  10249a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    KERN_ASSERT(rsdp != NULL);
  1024a0:	b8 c9 c4 10 00       	mov    $0x10c4c9,%eax
  1024a5:	ba 6c c3 10 00       	mov    $0x10c36c,%edx
  1024aa:	89 44 24 0c          	mov    %eax,0xc(%esp)
  1024ae:	b9 55 00 00 00       	mov    $0x55,%ecx
  1024b3:	89 54 24 08          	mov    %edx,0x8(%esp)
  1024b7:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  1024bb:	c7 04 24 d6 c4 10 00 	movl   $0x10c4d6,(%esp)
  1024c2:	e8 69 23 00 00       	call   104830 <debug_panic>
  1024c7:	eb 84                	jmp    10244d <acpi_probe_xsdt+0xd>
  1024c9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

001024d0 <acpi_probe_xsdt_ent>:

acpi_sdt_hdr_t *acpi_probe_xsdt_ent(acpi_xsdt_t *xsdt, const uint32_t sig)
{
  1024d0:	83 ec 24             	sub    $0x24,%esp
  1024d3:	89 5c 24 14          	mov    %ebx,0x14(%esp)
  1024d7:	8b 5c 24 28          	mov    0x28(%esp),%ebx
  1024db:	89 6c 24 20          	mov    %ebp,0x20(%esp)
  1024df:	8b 6c 24 2c          	mov    0x2c(%esp),%ebp
  1024e3:	89 7c 24 1c          	mov    %edi,0x1c(%esp)
    KERN_ASSERT(xsdt != NULL);
  1024e7:	85 db                	test   %ebx,%ebx
  1024e9:	74 7d                	je     102568 <acpi_probe_xsdt_ent+0x98>

    uint8_t *p = (uint8_t *) &xsdt->ent[0];
    uint8_t *e = (uint8_t *) xsdt + xsdt->length;
  1024eb:	8b 7b 04             	mov    0x4(%ebx),%edi
  1024ee:	8d 53 24             	lea    0x24(%ebx),%edx
  1024f1:	01 df                	add    %ebx,%edi

    int i;
    for (i = 0; p < e; i++) {
  1024f3:	39 fa                	cmp    %edi,%edx
  1024f5:	73 5d                	jae    102554 <acpi_probe_xsdt_ent+0x84>
  1024f7:	89 74 24 18          	mov    %esi,0x18(%esp)
  1024fb:	eb 0a                	jmp    102507 <acpi_probe_xsdt_ent+0x37>
  1024fd:	8d 76 00             	lea    0x0(%esi),%esi
  102500:	83 c2 08             	add    $0x8,%edx
  102503:	39 fa                	cmp    %edi,%edx
  102505:	73 49                	jae    102550 <acpi_probe_xsdt_ent+0x80>
        acpi_sdt_hdr_t *hdr = (acpi_sdt_hdr_t *) (uintptr_t) xsdt->ent[i];
  102507:	8b 02                	mov    (%edx),%eax
        if (hdr->sig == sig && sum((uint8_t *) hdr, hdr->length) == 0) {
  102509:	39 28                	cmp    %ebp,(%eax)
        acpi_sdt_hdr_t *hdr = (acpi_sdt_hdr_t *) (uintptr_t) xsdt->ent[i];
  10250b:	89 c3                	mov    %eax,%ebx
        if (hdr->sig == sig && sum((uint8_t *) hdr, hdr->length) == 0) {
  10250d:	75 f1                	jne    102500 <acpi_probe_xsdt_ent+0x30>
  10250f:	8b 70 04             	mov    0x4(%eax),%esi
    for (i = 0; i < len; i++) {
  102512:	85 f6                	test   %esi,%esi
  102514:	7e 2a                	jle    102540 <acpi_probe_xsdt_ent+0x70>
    sum = 0;
  102516:	89 7c 24 10          	mov    %edi,0x10(%esp)
  10251a:	01 c6                	add    %eax,%esi
  10251c:	31 c9                	xor    %ecx,%ecx
  10251e:	66 90                	xchg   %ax,%ax
        sum += addr[i];
  102520:	0f b6 38             	movzbl (%eax),%edi
    for (i = 0; i < len; i++) {
  102523:	40                   	inc    %eax
        sum += addr[i];
  102524:	01 f9                	add    %edi,%ecx
    for (i = 0; i < len; i++) {
  102526:	39 c6                	cmp    %eax,%esi
  102528:	75 f6                	jne    102520 <acpi_probe_xsdt_ent+0x50>
        if (hdr->sig == sig && sum((uint8_t *) hdr, hdr->length) == 0) {
  10252a:	84 c9                	test   %cl,%cl
  10252c:	8b 7c 24 10          	mov    0x10(%esp),%edi
  102530:	75 ce                	jne    102500 <acpi_probe_xsdt_ent+0x30>
  102532:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  102538:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10253f:	00 
  102540:	8b 74 24 18          	mov    0x18(%esp),%esi
  102544:	eb 10                	jmp    102556 <acpi_probe_xsdt_ent+0x86>
  102546:	66 90                	xchg   %ax,%ax
  102548:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10254f:	00 
  102550:	8b 74 24 18          	mov    0x18(%esp),%esi
            return hdr;
        }
        p = (uint8_t *) &xsdt->ent[i + 1];
    }

    return NULL;
  102554:	31 db                	xor    %ebx,%ebx
}
  102556:	89 d8                	mov    %ebx,%eax
  102558:	8b 7c 24 1c          	mov    0x1c(%esp),%edi
  10255c:	8b 5c 24 14          	mov    0x14(%esp),%ebx
  102560:	8b 6c 24 20          	mov    0x20(%esp),%ebp
  102564:	83 c4 24             	add    $0x24,%esp
  102567:	c3                   	ret
    KERN_ASSERT(xsdt != NULL);
  102568:	b8 f3 c4 10 00       	mov    $0x10c4f3,%eax
  10256d:	ba 6c c3 10 00       	mov    $0x10c36c,%edx
  102572:	89 44 24 0c          	mov    %eax,0xc(%esp)
  102576:	b9 63 00 00 00       	mov    $0x63,%ecx
  10257b:	89 54 24 08          	mov    %edx,0x8(%esp)
  10257f:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  102583:	c7 04 24 d6 c4 10 00 	movl   $0x10c4d6,(%esp)
  10258a:	e8 a1 22 00 00       	call   104830 <debug_panic>
  10258f:	e9 57 ff ff ff       	jmp    1024eb <acpi_probe_xsdt_ent+0x1b>
  102594:	66 90                	xchg   %ax,%ax
  102596:	66 90                	xchg   %ax,%ax
  102598:	66 90                	xchg   %ax,%ax
  10259a:	66 90                	xchg   %ax,%ax
  10259c:	66 90                	xchg   %ax,%ax
  10259e:	66 90                	xchg   %ax,%ax

001025a0 <lapic_register>:
{
}

void lapic_register(uintptr_t lapic_addr)
{
    lapic = (lapic_t *) lapic_addr;
  1025a0:	8b 44 24 04          	mov    0x4(%esp),%eax
  1025a4:	a3 90 28 15 00       	mov    %eax,0x152890
}
  1025a9:	c3                   	ret
  1025aa:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

001025b0 <lapic_init>:

/*
 * Initialize local APIC.
 */
void lapic_init()
{
  1025b0:	55                   	push   %ebp
  1025b1:	57                   	push   %edi
  1025b2:	56                   	push   %esi
  1025b3:	53                   	push   %ebx
  1025b4:	83 ec 1c             	sub    $0x1c,%esp
    if (!lapic)
  1025b7:	a1 90 28 15 00       	mov    0x152890,%eax
  1025bc:	85 c0                	test   %eax,%eax
  1025be:	0f 84 c2 02 00 00    	je     102886 <lapic_init+0x2d6>
    lapic[index] = value;
  1025c4:	bf 27 01 00 00       	mov    $0x127,%edi
  1025c9:	bd 0b 00 00 00       	mov    $0xb,%ebp
  1025ce:	89 b8 f0 00 00 00    	mov    %edi,0xf0(%eax)
     * Calibrate the internal timer of LAPIC using TSC.
     * XXX: TSC should be already calibrated before here.
     */
    uint32_t lapic_ticks_per_ms;
    int i;
    for (i = 0; i < 5; i++) {
  1025d4:	31 c9                	xor    %ecx,%ecx
  1025d6:	89 4c 24 14          	mov    %ecx,0x14(%esp)
    lapic[LAPIC_ID];
  1025da:	8b 50 20             	mov    0x20(%eax),%edx
    lapic[index] = value;
  1025dd:	89 a8 e0 03 00 00    	mov    %ebp,0x3e0(%eax)
    lapic[LAPIC_ID];
  1025e3:	8b 50 20             	mov    0x20(%eax),%edx
    lapic[index] = value;
  1025e6:	ba 20 00 02 00       	mov    $0x20020,%edx
  1025eb:	89 90 20 03 00 00    	mov    %edx,0x320(%eax)
    lapic[LAPIC_ID];
  1025f1:	8b 50 20             	mov    0x20(%eax),%edx
    lapic[index] = value;
  1025f4:	ba ff ff ff ff       	mov    $0xffffffff,%edx
    outb(0x42, latch & 0xff);
  1025f9:	bb 9b 00 00 00       	mov    $0x9b,%ebx
    lapic[index] = value;
  1025fe:	89 90 80 03 00 00    	mov    %edx,0x380(%eax)
    outb(0x42, latch >> 8);
  102604:	be 2e 00 00 00       	mov    $0x2e,%esi
    timermax = 0;
  102609:	31 ff                	xor    %edi,%edi
    lapic[LAPIC_ID];
  10260b:	8b 40 20             	mov    0x20(%eax),%eax
    timermin = ~(uint32_t) 0x0;
  10260e:	bd ff ff ff ff       	mov    $0xffffffff,%ebp
    outb(0x61, (inb(0x61) & ~0x02) | 0x01);
  102613:	c7 04 24 61 00 00 00 	movl   $0x61,(%esp)
  10261a:	e8 51 30 00 00       	call   105670 <inb>
  10261f:	c7 04 24 61 00 00 00 	movl   $0x61,(%esp)
  102626:	24 fc                	and    $0xfc,%al
  102628:	0c 01                	or     $0x1,%al
  10262a:	0f b6 c0             	movzbl %al,%eax
  10262d:	89 44 24 04          	mov    %eax,0x4(%esp)
  102631:	e8 6a 30 00 00       	call   1056a0 <outb>
    outb(0x43, 0xb0);
  102636:	b9 b0 00 00 00       	mov    $0xb0,%ecx
  10263b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  10263f:	c7 04 24 43 00 00 00 	movl   $0x43,(%esp)
  102646:	e8 55 30 00 00       	call   1056a0 <outb>
    outb(0x42, latch & 0xff);
  10264b:	89 5c 24 04          	mov    %ebx,0x4(%esp)
  10264f:	c7 04 24 42 00 00 00 	movl   $0x42,(%esp)
  102656:	e8 45 30 00 00       	call   1056a0 <outb>
    outb(0x42, latch >> 8);
  10265b:	89 74 24 04          	mov    %esi,0x4(%esp)
    pitcnt = 0;
  10265f:	31 f6                	xor    %esi,%esi
    outb(0x42, latch >> 8);
  102661:	c7 04 24 42 00 00 00 	movl   $0x42,(%esp)
  102668:	e8 33 30 00 00       	call   1056a0 <outb>
    return lapic[index];
  10266d:	a1 90 28 15 00       	mov    0x152890,%eax
  102672:	8b 80 90 03 00 00    	mov    0x390(%eax),%eax
  102678:	89 44 24 18          	mov    %eax,0x18(%esp)
    timer = timer1 = timer2 = lapic_read(LAPIC_TCCR);
  10267c:	89 c3                	mov    %eax,%ebx
    while ((inb(0x61) & 0x20) == 0) {
  10267e:	eb 1a                	jmp    10269a <lapic_init+0xea>
    return lapic[index];
  102680:	a1 90 28 15 00       	mov    0x152890,%eax
  102685:	8b 80 90 03 00 00    	mov    0x390(%eax),%eax
        delta = timer - timer2;
  10268b:	29 c3                	sub    %eax,%ebx
        if (delta < timermin)
  10268d:	39 dd                	cmp    %ebx,%ebp
  10268f:	0f 47 eb             	cmova  %ebx,%ebp
        if (delta > timermax)
  102692:	39 df                	cmp    %ebx,%edi
  102694:	0f 42 fb             	cmovb  %ebx,%edi
        pitcnt++;
  102697:	46                   	inc    %esi
        timer = timer2;
  102698:	89 c3                	mov    %eax,%ebx
    while ((inb(0x61) & 0x20) == 0) {
  10269a:	c7 04 24 61 00 00 00 	movl   $0x61,(%esp)
  1026a1:	e8 ca 2f 00 00       	call   105670 <inb>
  1026a6:	a8 20                	test   $0x20,%al
  1026a8:	74 d6                	je     102680 <lapic_init+0xd0>
    if (pitcnt < loopmin || timermax > 10 * timermin)
  1026aa:	81 fe e7 03 00 00    	cmp    $0x3e7,%esi
  1026b0:	0f 8e 4a 01 00 00    	jle    102800 <lapic_init+0x250>
  1026b6:	8d 44 ad 00          	lea    0x0(%ebp,%ebp,4),%eax
  1026ba:	01 c0                	add    %eax,%eax
  1026bc:	39 f8                	cmp    %edi,%eax
  1026be:	0f 82 3c 01 00 00    	jb     102800 <lapic_init+0x250>
    if (lapic_ticks_per_ms == ~(uint32_t) 0x0) {
        KERN_WARN("Failed to calibrate internal timer of LAPIC.\n");
        KERN_DEBUG("Assume LAPIC timer freq = 0.5 GHz.\n");
        lapic_ticks_per_ms = 500000;
    } else
        KERN_DEBUG("LAPIC timer freq = %llu Hz.\n",
  1026c4:	c7 04 24 09 c5 10 00 	movl   $0x10c509,(%esp)
    delta = timer1 - timer2;
  1026cb:	8b 7c 24 18          	mov    0x18(%esp),%edi
    return delta / ms;
  1026cf:	b8 cd cc cc cc       	mov    $0xcccccccd,%eax
    delta = timer1 - timer2;
  1026d4:	29 df                	sub    %ebx,%edi
    return delta / ms;
  1026d6:	f7 e7                	mul    %edi
        KERN_DEBUG("LAPIC timer freq = %llu Hz.\n",
  1026d8:	b8 e8 03 00 00       	mov    $0x3e8,%eax
    return delta / ms;
  1026dd:	c1 ea 03             	shr    $0x3,%edx
  1026e0:	89 d7                	mov    %edx,%edi
        KERN_DEBUG("LAPIC timer freq = %llu Hz.\n",
  1026e2:	f7 e2                	mul    %edx
  1026e4:	89 44 24 0c          	mov    %eax,0xc(%esp)
  1026e8:	b8 1a c5 10 00       	mov    $0x10c51a,%eax
  1026ed:	89 44 24 08          	mov    %eax,0x8(%esp)
  1026f1:	b8 7d 00 00 00       	mov    $0x7d,%eax
  1026f6:	89 54 24 10          	mov    %edx,0x10(%esp)
  1026fa:	89 44 24 04          	mov    %eax,0x4(%esp)
  1026fe:	e8 dd 20 00 00       	call   1047e0 <debug_normal>
                   (uint64_t) lapic_ticks_per_ms * 1000);

    uint32_t ticr = lapic_ticks_per_ms * 1000 / LAPIC_TIMER_INTR_FREQ;
  102703:	69 c7 e8 03 00 00    	imul   $0x3e8,%edi,%eax
  102709:	b9 d3 4d 62 10       	mov    $0x10624dd3,%ecx
  10270e:	f7 e1                	mul    %ecx
  102710:	c1 ea 06             	shr    $0x6,%edx
  102713:	89 d7                	mov    %edx,%edi
    KERN_DEBUG("Set LAPIC TICR = %x.\n", ticr);
  102715:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  102719:	b8 81 00 00 00       	mov    $0x81,%eax
  10271e:	bd 37 c5 10 00       	mov    $0x10c537,%ebp
  102723:	89 44 24 04          	mov    %eax,0x4(%esp)
  102727:	89 6c 24 08          	mov    %ebp,0x8(%esp)
  10272b:	c7 04 24 09 c5 10 00 	movl   $0x10c509,(%esp)
  102732:	e8 a9 20 00 00       	call   1047e0 <debug_normal>
    lapic[index] = value;
  102737:	a1 90 28 15 00       	mov    0x152890,%eax
  10273c:	b9 00 00 01 00       	mov    $0x10000,%ecx
  102741:	89 b8 80 03 00 00    	mov    %edi,0x380(%eax)
    lapic[LAPIC_ID];
  102747:	8b 50 20             	mov    0x20(%eax),%edx
    lapic[index] = value;
  10274a:	ba 00 00 01 00       	mov    $0x10000,%edx
  10274f:	89 90 50 03 00 00    	mov    %edx,0x350(%eax)
    lapic[LAPIC_ID];
  102755:	8b 50 20             	mov    0x20(%eax),%edx
    lapic[index] = value;
  102758:	89 88 60 03 00 00    	mov    %ecx,0x360(%eax)
    lapic[LAPIC_ID];
  10275e:	8b 50 20             	mov    0x20(%eax),%edx
    lapic_write(LAPIC_LINT0, LAPIC_LINT_MASKED);
    lapic_write(LAPIC_LINT1, LAPIC_LINT_MASKED);

    // Disable performance counter overflow interrupts
    // on machines that provide that interrupt entry.
    if (((lapic_read(LAPIC_VER) >> 16) & 0xFF) >= 4)
  102761:	f7 40 30 00 00 fc 00 	testl  $0xfc0000,0x30(%eax)
  102768:	74 0e                	je     102778 <lapic_init+0x1c8>
    lapic[index] = value;
  10276a:	be 00 00 01 00       	mov    $0x10000,%esi
  10276f:	89 b0 40 03 00 00    	mov    %esi,0x340(%eax)
    lapic[LAPIC_ID];
  102775:	8b 50 20             	mov    0x20(%eax),%edx
    lapic[index] = value;
  102778:	b9 00 00 00 f0       	mov    $0xf0000000,%ecx
  10277d:	31 db                	xor    %ebx,%ebx
  10277f:	89 88 e0 00 00 00    	mov    %ecx,0xe0(%eax)
  102785:	be 32 00 00 00       	mov    $0x32,%esi
  10278a:	31 ff                	xor    %edi,%edi
    lapic[LAPIC_ID];
  10278c:	8b 50 20             	mov    0x20(%eax),%edx
    lapic[index] = value;
  10278f:	31 ed                	xor    %ebp,%ebp
  102791:	31 c9                	xor    %ecx,%ecx
  102793:	89 98 d0 00 00 00    	mov    %ebx,0xd0(%eax)
  102799:	bb 00 85 08 00       	mov    $0x88500,%ebx
    lapic[LAPIC_ID];
  10279e:	8b 50 20             	mov    0x20(%eax),%edx
    lapic[index] = value;
  1027a1:	89 b0 70 03 00 00    	mov    %esi,0x370(%eax)
    lapic[LAPIC_ID];
  1027a7:	8b 50 20             	mov    0x20(%eax),%edx
    lapic[index] = value;
  1027aa:	89 b8 80 02 00 00    	mov    %edi,0x280(%eax)
    lapic[LAPIC_ID];
  1027b0:	8b 50 20             	mov    0x20(%eax),%edx
    lapic[index] = value;
  1027b3:	89 a8 80 02 00 00    	mov    %ebp,0x280(%eax)
    lapic[LAPIC_ID];
  1027b9:	8b 50 20             	mov    0x20(%eax),%edx
    lapic[index] = value;
  1027bc:	31 d2                	xor    %edx,%edx
  1027be:	89 90 b0 00 00 00    	mov    %edx,0xb0(%eax)
    lapic[LAPIC_ID];
  1027c4:	8b 50 20             	mov    0x20(%eax),%edx
    lapic[index] = value;
  1027c7:	89 88 10 03 00 00    	mov    %ecx,0x310(%eax)
    lapic[LAPIC_ID];
  1027cd:	8b 50 20             	mov    0x20(%eax),%edx
    lapic[index] = value;
  1027d0:	89 98 00 03 00 00    	mov    %ebx,0x300(%eax)
    lapic[LAPIC_ID];
  1027d6:	8b 50 20             	mov    0x20(%eax),%edx

    // Send an Init Level De-Assert to synchronise arbitration ID's.
    lapic_write(LAPIC_ICRHI, 0);
    lapic_write(LAPIC_ICRLO,
                LAPIC_ICRLO_BCAST | LAPIC_ICRLO_INIT | LAPIC_ICRLO_LEVEL);
    while (lapic_read(LAPIC_ICRLO) & LAPIC_ICRLO_DELIVS);
  1027d9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  1027e0:	f7 80 00 03 00 00 00 	testl  $0x1000,0x300(%eax)
  1027e7:	10 00 00 
  1027ea:	75 f4                	jne    1027e0 <lapic_init+0x230>
    lapic[index] = value;
  1027ec:	31 d2                	xor    %edx,%edx
  1027ee:	89 90 80 00 00 00    	mov    %edx,0x80(%eax)
    lapic[LAPIC_ID];
  1027f4:	8b 40 20             	mov    0x20(%eax),%eax

    // Enable interrupts on the APIC (but not on the processor).
    lapic_write(LAPIC_TPR, 0);
}
  1027f7:	83 c4 1c             	add    $0x1c,%esp
  1027fa:	5b                   	pop    %ebx
  1027fb:	5e                   	pop    %esi
  1027fc:	5f                   	pop    %edi
  1027fd:	5d                   	pop    %ebp
  1027fe:	c3                   	ret
  1027ff:	90                   	nop
        KERN_DEBUG("[%d] Retry to calibrate internal timer of LAPIC.\n", i);
  102800:	c7 04 24 09 c5 10 00 	movl   $0x10c509,(%esp)
  102807:	8b 74 24 14          	mov    0x14(%esp),%esi
  10280b:	b8 38 d3 10 00       	mov    $0x10d338,%eax
  102810:	89 44 24 08          	mov    %eax,0x8(%esp)
  102814:	b8 75 00 00 00       	mov    $0x75,%eax
  102819:	89 44 24 04          	mov    %eax,0x4(%esp)
  10281d:	89 74 24 0c          	mov    %esi,0xc(%esp)
  102821:	e8 ba 1f 00 00       	call   1047e0 <debug_normal>
    for (i = 0; i < 5; i++) {
  102826:	8d 46 01             	lea    0x1(%esi),%eax
  102829:	89 44 24 14          	mov    %eax,0x14(%esp)
  10282d:	83 f8 05             	cmp    $0x5,%eax
  102830:	74 0e                	je     102840 <lapic_init+0x290>
    lapic[index] = value;
  102832:	a1 90 28 15 00       	mov    0x152890,%eax
  102837:	e9 b8 fd ff ff       	jmp    1025f4 <lapic_init+0x44>
  10283c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        KERN_WARN("Failed to calibrate internal timer of LAPIC.\n");
  102840:	bb 6c d3 10 00       	mov    $0x10d36c,%ebx
  102845:	be 79 00 00 00       	mov    $0x79,%esi
  10284a:	89 5c 24 08          	mov    %ebx,0x8(%esp)
        KERN_DEBUG("Assume LAPIC timer freq = 0.5 GHz.\n");
  10284e:	bf 9c d3 10 00       	mov    $0x10d39c,%edi
  102853:	bd 7a 00 00 00       	mov    $0x7a,%ebp
        KERN_WARN("Failed to calibrate internal timer of LAPIC.\n");
  102858:	89 74 24 04          	mov    %esi,0x4(%esp)
  10285c:	c7 04 24 09 c5 10 00 	movl   $0x10c509,(%esp)
  102863:	e8 e8 20 00 00       	call   104950 <debug_warn>
        KERN_DEBUG("Assume LAPIC timer freq = 0.5 GHz.\n");
  102868:	89 7c 24 08          	mov    %edi,0x8(%esp)
  10286c:	bf 20 a1 07 00       	mov    $0x7a120,%edi
  102871:	89 6c 24 04          	mov    %ebp,0x4(%esp)
  102875:	c7 04 24 09 c5 10 00 	movl   $0x10c509,(%esp)
  10287c:	e8 5f 1f 00 00       	call   1047e0 <debug_normal>
        lapic_ticks_per_ms = 500000;
  102881:	e9 8f fe ff ff       	jmp    102715 <lapic_init+0x165>
        KERN_PANIC("NO LAPIC");
  102886:	c7 04 24 09 c5 10 00 	movl   $0x10c509,(%esp)
  10288d:	bb 00 c5 10 00       	mov    $0x10c500,%ebx
  102892:	be 62 00 00 00       	mov    $0x62,%esi
  102897:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  10289b:	89 74 24 04          	mov    %esi,0x4(%esp)
  10289f:	e8 8c 1f 00 00       	call   104830 <debug_panic>
    lapic[index] = value;
  1028a4:	a1 90 28 15 00       	mov    0x152890,%eax
  1028a9:	e9 16 fd ff ff       	jmp    1025c4 <lapic_init+0x14>
  1028ae:	66 90                	xchg   %ax,%ax

001028b0 <lapic_eoi>:
/*
 * Acknowledge the end of interrupts.
 */
void lapic_eoi(void)
{
    if (lapic)
  1028b0:	a1 90 28 15 00       	mov    0x152890,%eax
  1028b5:	85 c0                	test   %eax,%eax
  1028b7:	74 0b                	je     1028c4 <lapic_eoi+0x14>
    lapic[index] = value;
  1028b9:	31 d2                	xor    %edx,%edx
  1028bb:	89 90 b0 00 00 00    	mov    %edx,0xb0(%eax)
    lapic[LAPIC_ID];
  1028c1:	8b 40 20             	mov    0x20(%eax),%eax
        lapic_write(LAPIC_EOI, 0);
}
  1028c4:	c3                   	ret
  1028c5:	8d 76 00             	lea    0x0(%esi),%esi
  1028c8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1028cf:	00 

001028d0 <lapic_startcpu>:
/*
 * Start additional processor running bootstrap code at addr.
 * See Appendix B of MultiProcessor Specification.
 */
void lapic_startcpu(lapicid_t apicid, uintptr_t addr)
{
  1028d0:	56                   	push   %esi
    uint16_t *wrv;

    // "The BSP must initialize CMOS shutdown code to 0AH
    // and the warm reset vector (DWORD based at 40:67) to point at
    // the AP startup code prior to the [universal startup algorithm]."
    outb(IO_RTC, 0xF);                      // offset 0xF is shutdown code
  1028d1:	b8 0f 00 00 00       	mov    $0xf,%eax
{
  1028d6:	53                   	push   %ebx
    lapic[index] = value;
  1028d7:	be 00 c5 00 00       	mov    $0xc500,%esi
{
  1028dc:	83 ec 08             	sub    $0x8,%esp
    outb(IO_RTC, 0xF);                      // offset 0xF is shutdown code
  1028df:	89 44 24 04          	mov    %eax,0x4(%esp)
{
  1028e3:	8b 5c 24 18          	mov    0x18(%esp),%ebx
    outb(IO_RTC, 0xF);                      // offset 0xF is shutdown code
  1028e7:	c7 04 24 70 00 00 00 	movl   $0x70,(%esp)
  1028ee:	e8 ad 2d 00 00       	call   1056a0 <outb>
    outb(IO_RTC + 1, 0x0A);
  1028f3:	ba 0a 00 00 00       	mov    $0xa,%edx
  1028f8:	89 54 24 04          	mov    %edx,0x4(%esp)
  1028fc:	c7 04 24 71 00 00 00 	movl   $0x71,(%esp)
  102903:	e8 98 2d 00 00       	call   1056a0 <outb>
    wrv = (uint16_t *) (0x40 << 4 | 0x67);  // Warm reset vector
    wrv[0] = 0;
    wrv[1] = addr >> 4;
  102908:	89 d8                	mov    %ebx,%eax
    wrv[0] = 0;
  10290a:	31 c9                	xor    %ecx,%ecx
  10290c:	66 89 0d 67 04 00 00 	mov    %cx,0x467
    wrv[1] = addr >> 4;
  102913:	c1 e8 04             	shr    $0x4,%eax
  102916:	66 a3 69 04 00 00    	mov    %ax,0x469
    // when it is in the halted state due to an INIT. So the second
    // should be ignored, but it is part of the official Intel algorithm.
    // Bochs complains about the second one. Too bad for Bochs.
    for (i = 0; i < 2; i++) {
        lapic_write(LAPIC_ICRHI, apicid << 24);
        lapic_write(LAPIC_ICRLO, LAPIC_ICRLO_STARTUP | (addr >> 12));
  10291c:	c1 eb 0c             	shr    $0xc,%ebx
    lapic[index] = value;
  10291f:	0f b6 4c 24 14       	movzbl 0x14(%esp),%ecx
  102924:	a1 90 28 15 00       	mov    0x152890,%eax
  102929:	c1 e1 18             	shl    $0x18,%ecx
  10292c:	89 88 10 03 00 00    	mov    %ecx,0x310(%eax)
    lapic[LAPIC_ID];
  102932:	8b 50 20             	mov    0x20(%eax),%edx
    lapic[index] = value;
  102935:	89 b0 00 03 00 00    	mov    %esi,0x300(%eax)
    lapic[LAPIC_ID];
  10293b:	8b 50 20             	mov    0x20(%eax),%edx
    lapic[index] = value;
  10293e:	ba 00 85 00 00       	mov    $0x8500,%edx
  102943:	89 90 00 03 00 00    	mov    %edx,0x300(%eax)
    lapic[LAPIC_ID];
  102949:	8b 50 20             	mov    0x20(%eax),%edx
        lapic_write(LAPIC_ICRLO, LAPIC_ICRLO_STARTUP | (addr >> 12));
  10294c:	89 da                	mov    %ebx,%edx
  10294e:	bb 02 00 00 00       	mov    $0x2,%ebx
  102953:	81 ca 00 06 00 00    	or     $0x600,%edx
    lapic[index] = value;
  102959:	89 88 10 03 00 00    	mov    %ecx,0x310(%eax)
    for (i = 0; i < 2; i++) {
  10295f:	4b                   	dec    %ebx
    lapic[LAPIC_ID];
  102960:	8b 70 20             	mov    0x20(%eax),%esi
    lapic[index] = value;
  102963:	89 90 00 03 00 00    	mov    %edx,0x300(%eax)
    lapic[LAPIC_ID];
  102969:	8b 70 20             	mov    0x20(%eax),%esi
    for (i = 0; i < 2; i++) {
  10296c:	75 0a                	jne    102978 <lapic_startcpu+0xa8>
        microdelay(200);
    }
}
  10296e:	83 c4 08             	add    $0x8,%esp
  102971:	5b                   	pop    %ebx
  102972:	5e                   	pop    %esi
  102973:	c3                   	ret
  102974:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    for (i = 0; i < 2; i++) {
  102978:	bb 01 00 00 00       	mov    $0x1,%ebx
  10297d:	eb da                	jmp    102959 <lapic_startcpu+0x89>
  10297f:	90                   	nop

00102980 <lapic_read_debug>:
    return lapic[index];
  102980:	8b 54 24 04          	mov    0x4(%esp),%edx
  102984:	a1 90 28 15 00       	mov    0x152890,%eax
  102989:	8b 04 90             	mov    (%eax,%edx,4),%eax

uint32_t lapic_read_debug(int index)
{
    return lapic_read(index);
}
  10298c:	c3                   	ret
  10298d:	8d 76 00             	lea    0x0(%esi),%esi

00102990 <lapic_send_ipi>:
/*
 * Send an IPI.
 */
void lapic_send_ipi(lapicid_t apicid, uint8_t vector,
                    uint32_t deliver_mode, uint32_t shorthand_mode)
{
  102990:	56                   	push   %esi
  102991:	53                   	push   %ebx
  102992:	83 ec 10             	sub    $0x10,%esp
  102995:	8b 5c 24 24          	mov    0x24(%esp),%ebx
  102999:	8b 74 24 28          	mov    0x28(%esp),%esi
    KERN_ASSERT(deliver_mode != LAPIC_ICRLO_INIT &&
  10299d:	8d 83 00 fb ff ff    	lea    -0x500(%ebx),%eax
  1029a3:	a9 ff fe ff ff       	test   $0xfffffeff,%eax
  1029a8:	74 6e                	je     102a18 <lapic_send_ipi+0x88>
                deliver_mode != LAPIC_ICRLO_STARTUP);
    KERN_ASSERT(vector >= T_IPI0);
  1029aa:	80 7c 24 20 3e       	cmpb   $0x3e,0x20(%esp)
  1029af:	0f 86 95 00 00 00    	jbe    102a4a <lapic_send_ipi+0xba>
    return lapic[index];
  1029b5:	a1 90 28 15 00       	mov    0x152890,%eax

    while (lapic_read(LAPIC_ICRLO) & LAPIC_ICRLO_DELIVS)
  1029ba:	f7 80 00 03 00 00 00 	testl  $0x1000,0x300(%eax)
  1029c1:	10 00 00 
  1029c4:	74 20                	je     1029e6 <lapic_send_ipi+0x56>
  1029c6:	66 90                	xchg   %ax,%ax
  1029c8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1029cf:	00 
        pause();
  1029d0:	e8 8b 2a 00 00       	call   105460 <pause>
    return lapic[index];
  1029d5:	a1 90 28 15 00       	mov    0x152890,%eax
    while (lapic_read(LAPIC_ICRLO) & LAPIC_ICRLO_DELIVS)
  1029da:	f7 80 00 03 00 00 00 	testl  $0x1000,0x300(%eax)
  1029e1:	10 00 00 
  1029e4:	75 ea                	jne    1029d0 <lapic_send_ipi+0x40>

    if (shorthand_mode == LAPIC_ICRLO_NOBCAST)
  1029e6:	85 f6                	test   %esi,%esi
  1029e8:	75 11                	jne    1029fb <lapic_send_ipi+0x6b>
    lapic[index] = value;
  1029ea:	0f b6 54 24 1c       	movzbl 0x1c(%esp),%edx
  1029ef:	c1 e2 18             	shl    $0x18,%edx
  1029f2:	89 90 10 03 00 00    	mov    %edx,0x310(%eax)
    lapic[LAPIC_ID];
  1029f8:	8b 50 20             	mov    0x20(%eax),%edx
        lapic_write(LAPIC_ICRHI,
                    (apicid << LAPIC_ICRHI_DEST_SHIFT) & LAPIC_ICRHI_DEST_MASK);

    lapic_write(LAPIC_ICRLO,
                shorthand_mode |  /* LAPIC_ICRLO_LEVEL | */
                deliver_mode | (vector & LAPIC_ICRLO_VECTOR));
  1029fb:	0f b6 54 24 20       	movzbl 0x20(%esp),%edx
  102a00:	09 f2                	or     %esi,%edx
  102a02:	09 da                	or     %ebx,%edx
    lapic[index] = value;
  102a04:	89 90 00 03 00 00    	mov    %edx,0x300(%eax)
    lapic[LAPIC_ID];
  102a0a:	8b 40 20             	mov    0x20(%eax),%eax
}
  102a0d:	83 c4 10             	add    $0x10,%esp
  102a10:	5b                   	pop    %ebx
  102a11:	5e                   	pop    %esi
  102a12:	c3                   	ret
  102a13:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    KERN_ASSERT(deliver_mode != LAPIC_ICRLO_INIT &&
  102a18:	c7 04 24 09 c5 10 00 	movl   $0x10c509,(%esp)
  102a1f:	b8 c0 d3 10 00       	mov    $0x10d3c0,%eax
  102a24:	89 44 24 0c          	mov    %eax,0xc(%esp)
  102a28:	b8 6c c3 10 00       	mov    $0x10c36c,%eax
  102a2d:	89 44 24 08          	mov    %eax,0x8(%esp)
  102a31:	b8 e4 00 00 00       	mov    $0xe4,%eax
  102a36:	89 44 24 04          	mov    %eax,0x4(%esp)
  102a3a:	e8 f1 1d 00 00       	call   104830 <debug_panic>
    KERN_ASSERT(vector >= T_IPI0);
  102a3f:	80 7c 24 20 3e       	cmpb   $0x3e,0x20(%esp)
  102a44:	0f 87 6b ff ff ff    	ja     1029b5 <lapic_send_ipi+0x25>
  102a4a:	b8 4d c5 10 00       	mov    $0x10c54d,%eax
  102a4f:	ba 6c c3 10 00       	mov    $0x10c36c,%edx
  102a54:	89 44 24 0c          	mov    %eax,0xc(%esp)
  102a58:	b9 e6 00 00 00       	mov    $0xe6,%ecx
  102a5d:	89 54 24 08          	mov    %edx,0x8(%esp)
  102a61:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  102a65:	c7 04 24 09 c5 10 00 	movl   $0x10c509,(%esp)
  102a6c:	e8 bf 1d 00 00       	call   104830 <debug_panic>
  102a71:	e9 3f ff ff ff       	jmp    1029b5 <lapic_send_ipi+0x25>
  102a76:	66 90                	xchg   %ax,%ax
  102a78:	66 90                	xchg   %ax,%ax
  102a7a:	66 90                	xchg   %ax,%ax
  102a7c:	66 90                	xchg   %ax,%ax
  102a7e:	66 90                	xchg   %ax,%ax

00102a80 <ioapic_register>:
    base->reg = reg;
    base->data = data;
}

void ioapic_register(uintptr_t addr, lapicid_t id, int g)
{
  102a80:	83 ec 10             	sub    $0x10,%esp
    if (ioapic_num >= MAX_IOAPIC) {
  102a83:	83 3d a0 28 15 00 0f 	cmpl   $0xf,0x1528a0
  102a8a:	7f 44                	jg     102ad0 <ioapic_register+0x50>
        KERN_WARN("CertiKOS cannot manipulate more than %d IOAPICs.\n", MAX_IOAPIC);
        return;
    }

    ioapics[ioapic_num] = (ioapic_t *) addr;
  102a8c:	a1 a0 28 15 00       	mov    0x1528a0,%eax
  102a91:	8b 54 24 14          	mov    0x14(%esp),%edx
    ioapicid[ioapic_num] = id;
  102a95:	0f b6 4c 24 18       	movzbl 0x18(%esp),%ecx
    ioapics[ioapic_num] = (ioapic_t *) addr;
  102a9a:	89 14 85 20 29 15 00 	mov    %edx,0x152920(,%eax,4)
    ioapicid[ioapic_num] = id;
  102aa1:	a1 a0 28 15 00       	mov    0x1528a0,%eax
    gsi[ioapic_num] = g;
  102aa6:	8b 54 24 1c          	mov    0x1c(%esp),%edx
    ioapicid[ioapic_num] = id;
  102aaa:	88 88 00 29 15 00    	mov    %cl,0x152900(%eax)
    gsi[ioapic_num] = g;
  102ab0:	a1 a0 28 15 00       	mov    0x1528a0,%eax
  102ab5:	89 14 85 c0 28 15 00 	mov    %edx,0x1528c0(,%eax,4)

    ioapic_num++;
  102abc:	ff 05 a0 28 15 00    	incl   0x1528a0
}
  102ac2:	83 c4 10             	add    $0x10,%esp
  102ac5:	c3                   	ret
  102ac6:	66 90                	xchg   %ax,%ax
  102ac8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  102acf:	00 
        KERN_WARN("CertiKOS cannot manipulate more than %d IOAPICs.\n", MAX_IOAPIC);
  102ad0:	b8 10 00 00 00       	mov    $0x10,%eax
  102ad5:	ba 08 d4 10 00       	mov    $0x10d408,%edx
  102ada:	89 44 24 0c          	mov    %eax,0xc(%esp)
  102ade:	b9 1f 00 00 00       	mov    $0x1f,%ecx
  102ae3:	89 54 24 08          	mov    %edx,0x8(%esp)
  102ae7:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  102aeb:	c7 04 24 5e c5 10 00 	movl   $0x10c55e,(%esp)
  102af2:	e8 59 1e 00 00       	call   104950 <debug_warn>
}
  102af7:	83 c4 10             	add    $0x10,%esp
  102afa:	c3                   	ret
  102afb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

00102b00 <ioapic_init>:

void ioapic_init(void)
{
    int i;
    for (i = 0; i < ioapic_num; i++) {
  102b00:	a1 a0 28 15 00       	mov    0x1528a0,%eax
  102b05:	85 c0                	test   %eax,%eax
  102b07:	0f 8e 0f 01 00 00    	jle    102c1c <ioapic_init+0x11c>
{
  102b0d:	55                   	push   %ebp
  102b0e:	57                   	push   %edi
    for (i = 0; i < ioapic_num; i++) {
  102b0f:	31 ff                	xor    %edi,%edi
{
  102b11:	56                   	push   %esi
  102b12:	53                   	push   %ebx
  102b13:	83 ec 14             	sub    $0x14,%esp
  102b16:	66 90                	xchg   %ax,%ax
  102b18:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  102b1f:	00 
        volatile ioapic_t *ioapic = ioapics[i];
  102b20:	8b 1c bd 20 29 15 00 	mov    0x152920(,%edi,4),%ebx
        KERN_ASSERT(ioapic != NULL);
  102b27:	85 db                	test   %ebx,%ebx
  102b29:	0f 84 c1 00 00 00    	je     102bf0 <ioapic_init+0xf0>
    base->reg = reg;
  102b2f:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
    return base->data;
  102b35:	8b 43 10             	mov    0x10(%ebx),%eax

        lapicid_t id = ioapic_read(ioapic, IOAPIC_ID) >> 24;
        if (id == 0) {
  102b38:	c1 e8 18             	shr    $0x18,%eax
  102b3b:	75 1a                	jne    102b57 <ioapic_init+0x57>
            // I/O APIC ID not initialized yet - have to do it ourselves.
            ioapic_write(ioapic, IOAPIC_ID, ioapicid[i] << 24);
  102b3d:	0f b6 87 00 29 15 00 	movzbl 0x152900(%edi),%eax
    base->reg = reg;
  102b44:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
            ioapic_write(ioapic, IOAPIC_ID, ioapicid[i] << 24);
  102b4a:	c1 e0 18             	shl    $0x18,%eax
    base->data = data;
  102b4d:	89 43 10             	mov    %eax,0x10(%ebx)
            id = ioapicid[i];
  102b50:	0f b6 87 00 29 15 00 	movzbl 0x152900(%edi),%eax
        }

        if (id != ioapicid[i])
  102b57:	38 87 00 29 15 00    	cmp    %al,0x152900(%edi)
  102b5d:	74 30                	je     102b8f <ioapic_init+0x8f>
            KERN_WARN("ioapic_init: id %d != ioapicid %d\n", id, ioapicid[i]);
  102b5f:	0f b6 97 00 29 15 00 	movzbl 0x152900(%edi),%edx
  102b66:	0f b6 c0             	movzbl %al,%eax
  102b69:	89 44 24 0c          	mov    %eax,0xc(%esp)
  102b6d:	b8 3c d4 10 00       	mov    $0x10d43c,%eax
  102b72:	89 44 24 08          	mov    %eax,0x8(%esp)
  102b76:	c7 04 24 5e c5 10 00 	movl   $0x10c55e,(%esp)
  102b7d:	89 54 24 10          	mov    %edx,0x10(%esp)
  102b81:	ba 39 00 00 00       	mov    $0x39,%edx
  102b86:	89 54 24 04          	mov    %edx,0x4(%esp)
  102b8a:	e8 c1 1d 00 00       	call   104950 <debug_warn>
    base->reg = reg;
  102b8f:	c7 03 01 00 00 00    	movl   $0x1,(%ebx)
    return base->data;
  102b95:	8b 43 10             	mov    0x10(%ebx),%eax

        int maxintr = (ioapic_read(ioapic, IOAPIC_VER) >> 16) & 0xFF;
  102b98:	c1 e8 10             	shr    $0x10,%eax
  102b9b:	0f b6 c0             	movzbl %al,%eax
  102b9e:	8d 70 21             	lea    0x21(%eax),%esi
  102ba1:	b8 20 00 00 00       	mov    $0x20,%eax
  102ba6:	66 90                	xchg   %ax,%ax
  102ba8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  102baf:	00 

        // Mark all interrupts edge-triggered, active high, disabled,
        // and not routed to any CPUs.
        int j;
        for (j = 0; j <= maxintr; j++) {
            ioapic_write(ioapic, IOAPIC_TABLE + 2 * j,
  102bb0:	8d 14 00             	lea    (%eax,%eax,1),%edx
  102bb3:	89 c1                	mov    %eax,%ecx
        for (j = 0; j <= maxintr; j++) {
  102bb5:	40                   	inc    %eax
  102bb6:	81 c9 00 00 01 00    	or     $0x10000,%ecx
    base->reg = reg;
  102bbc:	8d 6a d0             	lea    -0x30(%edx),%ebp
  102bbf:	83 ea 2f             	sub    $0x2f,%edx
  102bc2:	89 2b                	mov    %ebp,(%ebx)
        for (j = 0; j <= maxintr; j++) {
  102bc4:	39 c6                	cmp    %eax,%esi
    base->data = data;
  102bc6:	89 4b 10             	mov    %ecx,0x10(%ebx)
    base->reg = reg;
  102bc9:	89 13                	mov    %edx,(%ebx)
    base->data = data;
  102bcb:	c7 43 10 00 00 00 00 	movl   $0x0,0x10(%ebx)
        for (j = 0; j <= maxintr; j++) {
  102bd2:	75 dc                	jne    102bb0 <ioapic_init+0xb0>
    for (i = 0; i < ioapic_num; i++) {
  102bd4:	47                   	inc    %edi
  102bd5:	39 3d a0 28 15 00    	cmp    %edi,0x1528a0
  102bdb:	0f 8f 3f ff ff ff    	jg     102b20 <ioapic_init+0x20>
                         IOAPIC_INT_DISABLED | (T_IRQ0 + j));
            ioapic_write(ioapic, IOAPIC_TABLE + 2 * j + 1, 0);
        }
    }
}
  102be1:	83 c4 14             	add    $0x14,%esp
  102be4:	5b                   	pop    %ebx
  102be5:	5e                   	pop    %esi
  102be6:	5f                   	pop    %edi
  102be7:	5d                   	pop    %ebp
  102be8:	c3                   	ret
  102be9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        KERN_ASSERT(ioapic != NULL);
  102bf0:	b9 70 c5 10 00       	mov    $0x10c570,%ecx
  102bf5:	be 6c c3 10 00       	mov    $0x10c36c,%esi
  102bfa:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  102bfe:	bd 2f 00 00 00       	mov    $0x2f,%ebp
  102c03:	89 74 24 08          	mov    %esi,0x8(%esp)
  102c07:	89 6c 24 04          	mov    %ebp,0x4(%esp)
  102c0b:	c7 04 24 5e c5 10 00 	movl   $0x10c55e,(%esp)
  102c12:	e8 19 1c 00 00       	call   104830 <debug_panic>
  102c17:	e9 13 ff ff ff       	jmp    102b2f <ioapic_init+0x2f>
  102c1c:	c3                   	ret
  102c1d:	8d 76 00             	lea    0x0(%esi),%esi

00102c20 <ioapic_enable>:

void ioapic_enable(uint8_t irq, lapicid_t apicid, bool trigger_mode, bool polarity)
{
  102c20:	83 ec 14             	sub    $0x14,%esp
  102c23:	89 5c 24 04          	mov    %ebx,0x4(%esp)
  102c27:	0f b6 44 24 1c       	movzbl 0x1c(%esp),%eax
  102c2c:	0f b6 5c 24 18       	movzbl 0x18(%esp),%ebx
  102c31:	89 74 24 08          	mov    %esi,0x8(%esp)
  102c35:	0f b6 54 24 20       	movzbl 0x20(%esp),%edx
  102c3a:	0f b6 4c 24 24       	movzbl 0x24(%esp),%ecx
  102c3f:	88 44 24 03          	mov    %al,0x3(%esp)
    // Mark interrupt edge-triggered, active high,
    // enabled, and routed to the given APIC ID,
    int i;
    for (i = 0; i < ioapic_num; i++) {
  102c43:	a1 a0 28 15 00       	mov    0x1528a0,%eax
  102c48:	85 c0                	test   %eax,%eax
  102c4a:	0f 8e da 00 00 00    	jle    102d2a <ioapic_enable+0x10a>
  102c50:	89 6c 24 10          	mov    %ebp,0x10(%esp)
  102c54:	31 f6                	xor    %esi,%esi
        ioapic_t *ioapic = ioapics[i];
        int maxintr = (ioapic_read(ioapic, IOAPIC_VER) >> 16) & 0xFF;

        if (irq >= gsi[i] && irq <= gsi[i] + maxintr) {
  102c56:	0f b6 eb             	movzbl %bl,%ebp
  102c59:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  102c5d:	8d 76 00             	lea    0x0(%esi),%esi
        ioapic_t *ioapic = ioapics[i];
  102c60:	8b 3c b5 20 29 15 00 	mov    0x152920(,%esi,4),%edi
    base->reg = reg;
  102c67:	c7 07 01 00 00 00    	movl   $0x1,(%edi)
    return base->data;
  102c6d:	8b 47 10             	mov    0x10(%edi),%eax
        if (irq >= gsi[i] && irq <= gsi[i] + maxintr) {
  102c70:	3b 2c b5 c0 28 15 00 	cmp    0x1528c0(,%esi,4),%ebp
  102c77:	7c 11                	jl     102c8a <ioapic_enable+0x6a>
        int maxintr = (ioapic_read(ioapic, IOAPIC_VER) >> 16) & 0xFF;
  102c79:	c1 e8 10             	shr    $0x10,%eax
  102c7c:	0f b6 c0             	movzbl %al,%eax
        if (irq >= gsi[i] && irq <= gsi[i] + maxintr) {
  102c7f:	03 04 b5 c0 28 15 00 	add    0x1528c0(,%esi,4),%eax
  102c86:	39 c5                	cmp    %eax,%ebp
  102c88:	7e 26                	jle    102cb0 <ioapic_enable+0x90>
    for (i = 0; i < ioapic_num; i++) {
  102c8a:	46                   	inc    %esi
  102c8b:	39 35 a0 28 15 00    	cmp    %esi,0x1528a0
  102c91:	7f cd                	jg     102c60 <ioapic_enable+0x40>
  102c93:	8b 7c 24 0c          	mov    0xc(%esp),%edi
  102c97:	8b 6c 24 10          	mov    0x10(%esp),%ebp
                         apicid << 24);
            break;
        }
    }

    if (i == ioapic_num)
  102c9b:	39 35 a0 28 15 00    	cmp    %esi,0x1528a0
  102ca1:	74 58                	je     102cfb <ioapic_enable+0xdb>
        KERN_PANIC("Cannot enable IRQ %d on IOAPIC.\n", irq);
}
  102ca3:	8b 5c 24 04          	mov    0x4(%esp),%ebx
  102ca7:	8b 74 24 08          	mov    0x8(%esp),%esi
  102cab:	83 c4 14             	add    $0x14,%esp
  102cae:	c3                   	ret
  102caf:	90                   	nop
                         ((trigger_mode << 15) | (polarity << 13) | (T_IRQ0 + irq)));
  102cb0:	c1 e1 0d             	shl    $0xd,%ecx
  102cb3:	c1 e2 0f             	shl    $0xf,%edx
  102cb6:	8d 45 20             	lea    0x20(%ebp),%eax
  102cb9:	09 ca                	or     %ecx,%edx
                         IOAPIC_TABLE + 2 * (irq - gsi[i]),
  102cbb:	8b 0c b5 c0 28 15 00 	mov    0x1528c0(,%esi,4),%ecx
                         ((trigger_mode << 15) | (polarity << 13) | (T_IRQ0 + irq)));
  102cc2:	09 c2                	or     %eax,%edx
                         IOAPIC_TABLE + 2 * (irq - gsi[i]),
  102cc4:	89 e8                	mov    %ebp,%eax
  102cc6:	29 c8                	sub    %ecx,%eax
            ioapic_write(ioapic,
  102cc8:	8d 44 00 10          	lea    0x10(%eax,%eax,1),%eax
    base->reg = reg;
  102ccc:	89 07                	mov    %eax,(%edi)
                         apicid << 24);
  102cce:	0f b6 44 24 03       	movzbl 0x3(%esp),%eax
    base->data = data;
  102cd3:	89 57 10             	mov    %edx,0x10(%edi)
                         IOAPIC_TABLE + 2 * (irq - gsi[i]) + 1,
  102cd6:	8b 14 b5 c0 28 15 00 	mov    0x1528c0(,%esi,4),%edx
            ioapic_write(ioapic,
  102cdd:	c1 e0 18             	shl    $0x18,%eax
                         IOAPIC_TABLE + 2 * (irq - gsi[i]) + 1,
  102ce0:	29 d5                	sub    %edx,%ebp
            ioapic_write(ioapic,
  102ce2:	8d 54 2d 11          	lea    0x11(%ebp,%ebp,1),%edx
            break;
  102ce6:	8b 6c 24 10          	mov    0x10(%esp),%ebp
    base->reg = reg;
  102cea:	89 17                	mov    %edx,(%edi)
    base->data = data;
  102cec:	89 47 10             	mov    %eax,0x10(%edi)
            break;
  102cef:	8b 7c 24 0c          	mov    0xc(%esp),%edi
    if (i == ioapic_num)
  102cf3:	39 35 a0 28 15 00    	cmp    %esi,0x1528a0
  102cf9:	75 a8                	jne    102ca3 <ioapic_enable+0x83>
        KERN_PANIC("Cannot enable IRQ %d on IOAPIC.\n", irq);
  102cfb:	89 5c 24 24          	mov    %ebx,0x24(%esp)
}
  102cff:	8b 74 24 08          	mov    0x8(%esp),%esi
        KERN_PANIC("Cannot enable IRQ %d on IOAPIC.\n", irq);
  102d03:	b8 60 d4 10 00       	mov    $0x10d460,%eax
}
  102d08:	8b 5c 24 04          	mov    0x4(%esp),%ebx
        KERN_PANIC("Cannot enable IRQ %d on IOAPIC.\n", irq);
  102d0c:	ba 5d 00 00 00       	mov    $0x5d,%edx
  102d11:	b9 5e c5 10 00       	mov    $0x10c55e,%ecx
  102d16:	89 44 24 20          	mov    %eax,0x20(%esp)
  102d1a:	89 54 24 1c          	mov    %edx,0x1c(%esp)
  102d1e:	89 4c 24 18          	mov    %ecx,0x18(%esp)
}
  102d22:	83 c4 14             	add    $0x14,%esp
        KERN_PANIC("Cannot enable IRQ %d on IOAPIC.\n", irq);
  102d25:	e9 06 1b 00 00       	jmp    104830 <debug_panic>
    for (i = 0; i < ioapic_num; i++) {
  102d2a:	31 f6                	xor    %esi,%esi
  102d2c:	e9 6a ff ff ff       	jmp    102c9b <ioapic_enable+0x7b>
  102d31:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  102d38:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  102d3f:	00 

00102d40 <ioapic_number>:

int ioapic_number(void)
{
    return ioapic_num;
  102d40:	a1 a0 28 15 00       	mov    0x1528a0,%eax
}
  102d45:	c3                   	ret
  102d46:	66 90                	xchg   %ax,%ax
  102d48:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  102d4f:	00 

00102d50 <ioapic_get>:

ioapic_t *ioapic_get(uint32_t idx)
{
  102d50:	8b 44 24 04          	mov    0x4(%esp),%eax
    if (idx >= ioapic_num)
  102d54:	3b 05 a0 28 15 00    	cmp    0x1528a0,%eax
  102d5a:	73 0c                	jae    102d68 <ioapic_get+0x18>
        return NULL;
    return ioapics[idx];
  102d5c:	8b 04 85 20 29 15 00 	mov    0x152920(,%eax,4),%eax
  102d63:	c3                   	ret
  102d64:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        return NULL;
  102d68:	31 c0                	xor    %eax,%eax
}
  102d6a:	c3                   	ret
  102d6b:	66 90                	xchg   %ax,%ax
  102d6d:	66 90                	xchg   %ax,%ax
  102d6f:	90                   	nop

00102d70 <mpsearch1>:
    return sum;
}

/* Look for an MP structure in the len bytes at addr. */
static struct mp *mpsearch1(uint8_t *addr, int len)
{
  102d70:	83 ec 18             	sub    $0x18,%esp
  102d73:	89 74 24 10          	mov    %esi,0x10(%esp)
    uint8_t *e, *p;

    e = addr + len;
  102d77:	8d 34 10             	lea    (%eax,%edx,1),%esi
    for (p = addr; p < e; p += sizeof(struct mp))
  102d7a:	39 f0                	cmp    %esi,%eax
  102d7c:	73 6a                	jae    102de8 <mpsearch1+0x78>
  102d7e:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
  102d82:	89 c3                	mov    %eax,%ebx
  102d84:	89 7c 24 14          	mov    %edi,0x14(%esp)
  102d88:	eb 0c                	jmp    102d96 <mpsearch1+0x26>
  102d8a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  102d90:	39 f7                	cmp    %esi,%edi
  102d92:	89 fb                	mov    %edi,%ebx
  102d94:	73 4a                	jae    102de0 <mpsearch1+0x70>
        if (memcmp(p, "_MP_", 4) == 0 && sum(p, sizeof(struct mp)) == 0)
  102d96:	89 1c 24             	mov    %ebx,(%esp)
  102d99:	ba 7f c5 10 00       	mov    $0x10c57f,%edx
  102d9e:	b8 04 00 00 00       	mov    $0x4,%eax
  102da3:	89 54 24 04          	mov    %edx,0x4(%esp)
  102da7:	8d 7b 10             	lea    0x10(%ebx),%edi
  102daa:	89 44 24 08          	mov    %eax,0x8(%esp)
  102dae:	e8 bd 18 00 00       	call   104670 <memcmp>
  102db3:	85 c0                	test   %eax,%eax
  102db5:	89 c2                	mov    %eax,%edx
  102db7:	75 d7                	jne    102d90 <mpsearch1+0x20>
  102db9:	89 d8                	mov    %ebx,%eax
  102dbb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
        sum += addr[i];
  102dc0:	0f b6 08             	movzbl (%eax),%ecx
    for (i = 0; i < len; i++)
  102dc3:	40                   	inc    %eax
        sum += addr[i];
  102dc4:	01 ca                	add    %ecx,%edx
    for (i = 0; i < len; i++)
  102dc6:	39 f8                	cmp    %edi,%eax
  102dc8:	75 f6                	jne    102dc0 <mpsearch1+0x50>
        if (memcmp(p, "_MP_", 4) == 0 && sum(p, sizeof(struct mp)) == 0)
  102dca:	84 d2                	test   %dl,%dl
  102dcc:	75 c2                	jne    102d90 <mpsearch1+0x20>
            return (struct mp *) p;
  102dce:	89 d8                	mov    %ebx,%eax
  102dd0:	8b 7c 24 14          	mov    0x14(%esp),%edi
  102dd4:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
    return 0;
}
  102dd8:	8b 74 24 10          	mov    0x10(%esp),%esi
  102ddc:	83 c4 18             	add    $0x18,%esp
  102ddf:	c3                   	ret
  102de0:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
  102de4:	8b 7c 24 14          	mov    0x14(%esp),%edi
  102de8:	8b 74 24 10          	mov    0x10(%esp),%esi
    return 0;
  102dec:	31 c0                	xor    %eax,%eax
}
  102dee:	83 c4 18             	add    $0x18,%esp
  102df1:	c3                   	ret
  102df2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  102df8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  102dff:	00 

00102e00 <pcpu_mp_init>:
    acpi_xsdt_t *xsdt;
    acpi_madt_t *madt;
    uint32_t ap_idx = 1;
    bool found_bsp = FALSE;

    if (mp_inited == TRUE)
  102e00:	0f b6 05 61 29 15 00 	movzbl 0x152961,%eax
  102e07:	3c 01                	cmp    $0x1,%al
  102e09:	0f 84 b9 01 00 00    	je     102fc8 <pcpu_mp_init+0x1c8>
{
  102e0f:	83 ec 24             	sub    $0x24,%esp
        return TRUE;

    KERN_INFO("\n");
  102e12:	c7 04 24 f4 c8 10 00 	movl   $0x10c8f4,(%esp)
{
  102e19:	89 5c 24 14          	mov    %ebx,0x14(%esp)
  102e1d:	89 74 24 18          	mov    %esi,0x18(%esp)
    KERN_INFO("\n");
  102e21:	e8 7a 19 00 00       	call   1047a0 <debug_info>

    if ((rsdp = acpi_probe_rsdp()) == NULL) {
  102e26:	e8 b5 f3 ff ff       	call   1021e0 <acpi_probe_rsdp>
  102e2b:	85 c0                	test   %eax,%eax
  102e2d:	89 c3                	mov    %eax,%ebx
  102e2f:	0f 84 3b 02 00 00    	je     103070 <pcpu_mp_init+0x270>
        KERN_DEBUG("Not found RSDP.\n");
        goto fallback;
    }

    xsdt = NULL;
    if ((xsdt = acpi_probe_xsdt(rsdp)) == NULL &&
  102e35:	89 04 24             	mov    %eax,(%esp)
  102e38:	e8 03 f6 ff ff       	call   102440 <acpi_probe_xsdt>
  102e3d:	85 c0                	test   %eax,%eax
  102e3f:	0f 84 c3 01 00 00    	je     103008 <pcpu_mp_init+0x208>
        goto fallback;
    }

    if ((madt =
         (xsdt != NULL) ?
         (acpi_madt_t *) acpi_probe_xsdt_ent(xsdt, ACPI_MADT_SIG) :
  102e45:	89 04 24             	mov    %eax,(%esp)
  102e48:	b9 41 50 49 43       	mov    $0x43495041,%ecx
  102e4d:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  102e51:	e8 7a f6 ff ff       	call   1024d0 <acpi_probe_xsdt_ent>
  102e56:	89 c6                	mov    %eax,%esi
    if ((madt =
  102e58:	85 f6                	test   %esi,%esi
  102e5a:	0f 84 60 04 00 00    	je     1032c0 <pcpu_mp_init+0x4c0>
  102e60:	89 7c 24 1c          	mov    %edi,0x1c(%esp)

    ismp = TRUE;
    lapic_register(madt->lapic_addr);
    ncpu = 0;

    p = (uint8_t *) madt->ent;
  102e64:	8d 7e 2c             	lea    0x2c(%esi),%edi
    ismp = TRUE;
  102e67:	b0 01                	mov    $0x1,%al
  102e69:	a2 60 29 15 00       	mov    %al,0x152960
    lapic_register(madt->lapic_addr);
  102e6e:	8b 46 24             	mov    0x24(%esi),%eax
  102e71:	89 04 24             	mov    %eax,(%esp)
  102e74:	e8 27 f7 ff ff       	call   1025a0 <lapic_register>
    e = (uint8_t *) madt + madt->length;
  102e79:	8b 5e 04             	mov    0x4(%esi),%ebx
    ncpu = 0;
  102e7c:	31 c0                	xor    %eax,%eax
  102e7e:	a3 64 29 15 00       	mov    %eax,0x152964
    e = (uint8_t *) madt + madt->length;
  102e83:	01 f3                	add    %esi,%ebx

    while (p < e) {
  102e85:	39 df                	cmp    %ebx,%edi
  102e87:	0f 83 b7 00 00 00    	jae    102f44 <pcpu_mp_init+0x144>
  102e8d:	89 6c 24 20          	mov    %ebp,0x20(%esp)
    uint32_t ap_idx = 1;
  102e91:	bd 01 00 00 00       	mov    $0x1,%ebp
    bool found_bsp = FALSE;
  102e96:	c6 44 24 10 00       	movb   $0x0,0x10(%esp)
  102e9b:	eb 25                	jmp    102ec2 <pcpu_mp_init+0xc2>
  102e9d:	8d 76 00             	lea    0x0(%esi),%esi
        acpi_madt_apic_hdr_t *hdr = (acpi_madt_apic_hdr_t *) p;

        switch (hdr->type) {
  102ea0:	3c 01                	cmp    $0x1,%al
  102ea2:	0f 84 e0 00 00 00    	je     102f88 <pcpu_mp_init+0x188>

            ioapic_register(ioapic_ent->ioapic_addr, ioapic_ent->ioapic_id,
                            ioapic_ent->gsi);
            break;
        default:
            KERN_INFO("\tUnhandled ACPI entry (type=%x)\n", hdr->type);
  102ea8:	89 44 24 04          	mov    %eax,0x4(%esp)
  102eac:	c7 04 24 c8 d4 10 00 	movl   $0x10d4c8,(%esp)
  102eb3:	e8 e8 18 00 00       	call   1047a0 <debug_info>
            break;
        }

        p += hdr->length;
  102eb8:	0f b6 47 01          	movzbl 0x1(%edi),%eax
  102ebc:	01 c7                	add    %eax,%edi
    while (p < e) {
  102ebe:	39 df                	cmp    %ebx,%edi
  102ec0:	73 7e                	jae    102f40 <pcpu_mp_init+0x140>
        switch (hdr->type) {
  102ec2:	0f b6 07             	movzbl (%edi),%eax
  102ec5:	84 c0                	test   %al,%al
  102ec7:	75 d7                	jne    102ea0 <pcpu_mp_init+0xa0>
            if (!(lapic_ent->flags & ACPI_APIC_ENABLED)) {
  102ec9:	f6 47 04 01          	testb  $0x1,0x4(%edi)
  102ecd:	74 e9                	je     102eb8 <pcpu_mp_init+0xb8>
            KERN_INFO("\tCPU%d: APIC id = %x, ", ncpu, lapic_ent->lapic_id);
  102ecf:	0f b6 47 03          	movzbl 0x3(%edi),%eax
  102ed3:	c7 04 24 b9 c5 10 00 	movl   $0x10c5b9,(%esp)
  102eda:	89 44 24 08          	mov    %eax,0x8(%esp)
  102ede:	a1 64 29 15 00       	mov    0x152964,%eax
  102ee3:	89 44 24 04          	mov    %eax,0x4(%esp)
  102ee7:	e8 b4 18 00 00       	call   1047a0 <debug_info>
            if (!found_bsp) {
  102eec:	80 7c 24 10 00       	cmpb   $0x0,0x10(%esp)
  102ef1:	0f 85 d9 00 00 00    	jne    102fd0 <pcpu_mp_init+0x1d0>
                KERN_INFO("BSP\n");
  102ef7:	c7 04 24 d0 c5 10 00 	movl   $0x10c5d0,(%esp)
  102efe:	e8 9d 18 00 00       	call   1047a0 <debug_info>
                pcpu_mp_init_cpu(0, lapic_ent->lapic_id, TRUE);
  102f03:	0f b6 47 03          	movzbl 0x3(%edi),%eax
    struct pcpuinfo *info = (struct pcpuinfo *) get_pcpu_arch_info_pointer(idx);
  102f07:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
                pcpu_mp_init_cpu(0, lapic_ent->lapic_id, TRUE);
  102f0e:	88 44 24 10          	mov    %al,0x10(%esp)
    struct pcpuinfo *info = (struct pcpuinfo *) get_pcpu_arch_info_pointer(idx);
  102f12:	e8 29 35 00 00       	call   106440 <get_pcpu_arch_info_pointer>
  102f17:	89 c2                	mov    %eax,%edx
    info->lapicid = lapic_id;
  102f19:	0f b6 44 24 10       	movzbl 0x10(%esp),%eax
    info->bsp = is_bsp;
  102f1e:	c6 42 04 01          	movb   $0x1,0x4(%edx)
    info->lapicid = lapic_id;
  102f22:	89 02                	mov    %eax,(%edx)
            break;
  102f24:	c6 44 24 10 01       	movb   $0x1,0x10(%esp)
        p += hdr->length;
  102f29:	0f b6 47 01          	movzbl 0x1(%edi),%eax
            ncpu++;
  102f2d:	ff 05 64 29 15 00    	incl   0x152964
        p += hdr->length;
  102f33:	01 c7                	add    %eax,%edi
    while (p < e) {
  102f35:	39 df                	cmp    %ebx,%edi
  102f37:	72 89                	jb     102ec2 <pcpu_mp_init+0xc2>
  102f39:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  102f40:	8b 6c 24 20          	mov    0x20(%esp),%ebp
    /*
     * Force NMI and 8259 signals to APIC when PIC mode
     * is not implemented.
     *
     */
    if ((madt->flags & APIC_MADT_PCAT_COMPAT) == 0) {
  102f44:	f6 46 28 01          	testb  $0x1,0x28(%esi)
  102f48:	0f 84 e2 00 00 00    	je     103030 <pcpu_mp_init+0x230>
    }

    /*
     * Copy AP boot code to 0x8000.
     */
    memmove((uint8_t *) 0x8000,
  102f4e:	c7 04 24 00 80 00 00 	movl   $0x8000,(%esp)
  102f55:	b9 62 00 00 00       	mov    $0x62,%ecx
  102f5a:	bb 10 43 11 00       	mov    $0x114310,%ebx
  102f5f:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  102f63:	89 5c 24 04          	mov    %ebx,0x4(%esp)
  102f67:	e8 14 15 00 00       	call   104480 <memmove>
            _binary___obj_kern_init_boot_ap_start,
            (size_t) _binary___obj_kern_init_boot_ap_size);

    mp_inited = TRUE;
  102f6c:	b0 01                	mov    $0x1,%al
  102f6e:	a2 61 29 15 00       	mov    %al,0x152961
    return TRUE;
  102f73:	8b 7c 24 1c          	mov    0x1c(%esp),%edi
        return TRUE;
  102f77:	b0 01                	mov    $0x1,%al
        ismp = 0;
        ncpu = 1;
        return FALSE;
    } else
        return TRUE;
}
  102f79:	8b 5c 24 14          	mov    0x14(%esp),%ebx
  102f7d:	8b 74 24 18          	mov    0x18(%esp),%esi
  102f81:	83 c4 24             	add    $0x24,%esp
  102f84:	c3                   	ret
  102f85:	8d 76 00             	lea    0x0(%esi),%esi
            KERN_INFO("\tIOAPIC: APIC id = %x, base = %x\n",
  102f88:	8b 47 04             	mov    0x4(%edi),%eax
  102f8b:	89 44 24 08          	mov    %eax,0x8(%esp)
  102f8f:	0f b6 47 02          	movzbl 0x2(%edi),%eax
  102f93:	c7 04 24 a4 d4 10 00 	movl   $0x10d4a4,(%esp)
  102f9a:	89 44 24 04          	mov    %eax,0x4(%esp)
  102f9e:	e8 fd 17 00 00       	call   1047a0 <debug_info>
            ioapic_register(ioapic_ent->ioapic_addr, ioapic_ent->ioapic_id,
  102fa3:	8b 47 08             	mov    0x8(%edi),%eax
  102fa6:	89 44 24 08          	mov    %eax,0x8(%esp)
  102faa:	0f b6 47 02          	movzbl 0x2(%edi),%eax
  102fae:	89 44 24 04          	mov    %eax,0x4(%esp)
  102fb2:	8b 47 04             	mov    0x4(%edi),%eax
  102fb5:	89 04 24             	mov    %eax,(%esp)
  102fb8:	e8 c3 fa ff ff       	call   102a80 <ioapic_register>
            break;
  102fbd:	e9 f6 fe ff ff       	jmp    102eb8 <pcpu_mp_init+0xb8>
  102fc2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
}
  102fc8:	c3                   	ret
  102fc9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
                KERN_INFO("AP\n");
  102fd0:	c7 04 24 d5 c5 10 00 	movl   $0x10c5d5,(%esp)
  102fd7:	e8 c4 17 00 00       	call   1047a0 <debug_info>
    if (idx >= NUM_CPUS)
  102fdc:	83 fd 07             	cmp    $0x7,%ebp
  102fdf:	77 1d                	ja     102ffe <pcpu_mp_init+0x1fe>
                pcpu_mp_init_cpu(ap_idx, lapic_ent->lapic_id, FALSE);
  102fe1:	0f b6 47 03          	movzbl 0x3(%edi),%eax
    struct pcpuinfo *info = (struct pcpuinfo *) get_pcpu_arch_info_pointer(idx);
  102fe5:	89 2c 24             	mov    %ebp,(%esp)
                pcpu_mp_init_cpu(ap_idx, lapic_ent->lapic_id, FALSE);
  102fe8:	88 44 24 10          	mov    %al,0x10(%esp)
    struct pcpuinfo *info = (struct pcpuinfo *) get_pcpu_arch_info_pointer(idx);
  102fec:	e8 4f 34 00 00       	call   106440 <get_pcpu_arch_info_pointer>
  102ff1:	89 c2                	mov    %eax,%edx
    info->lapicid = lapic_id;
  102ff3:	0f b6 44 24 10       	movzbl 0x10(%esp),%eax
    info->bsp = is_bsp;
  102ff8:	c6 42 04 00          	movb   $0x0,0x4(%edx)
    info->lapicid = lapic_id;
  102ffc:	89 02                	mov    %eax,(%edx)
                ap_idx++;
  102ffe:	45                   	inc    %ebp
  102fff:	e9 20 ff ff ff       	jmp    102f24 <pcpu_mp_init+0x124>
  103004:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        (rsdt = acpi_probe_rsdt(rsdp)) == NULL) {
  103008:	89 1c 24             	mov    %ebx,(%esp)
  10300b:	e8 d0 f2 ff ff       	call   1022e0 <acpi_probe_rsdt>
    if ((xsdt = acpi_probe_xsdt(rsdp)) == NULL &&
  103010:	85 c0                	test   %eax,%eax
  103012:	0f 84 fd 03 00 00    	je     103415 <pcpu_mp_init+0x615>
         (acpi_madt_t *) acpi_probe_rsdt_ent(rsdt, ACPI_MADT_SIG)) == NULL) {
  103018:	89 04 24             	mov    %eax,(%esp)
  10301b:	bb 41 50 49 43       	mov    $0x43495041,%ebx
  103020:	89 5c 24 04          	mov    %ebx,0x4(%esp)
  103024:	e8 47 f3 ff ff       	call   102370 <acpi_probe_rsdt_ent>
  103029:	89 c6                	mov    %eax,%esi
  10302b:	e9 28 fe ff ff       	jmp    102e58 <pcpu_mp_init+0x58>
        outb(0x22, 0x70);
  103030:	c7 04 24 22 00 00 00 	movl   $0x22,(%esp)
  103037:	b8 70 00 00 00       	mov    $0x70,%eax
  10303c:	89 44 24 04          	mov    %eax,0x4(%esp)
  103040:	e8 5b 26 00 00       	call   1056a0 <outb>
        outb(0x23, inb(0x23) | 1);
  103045:	c7 04 24 23 00 00 00 	movl   $0x23,(%esp)
  10304c:	e8 1f 26 00 00       	call   105670 <inb>
  103051:	c7 04 24 23 00 00 00 	movl   $0x23,(%esp)
  103058:	0c 01                	or     $0x1,%al
  10305a:	0f b6 c0             	movzbl %al,%eax
  10305d:	89 44 24 04          	mov    %eax,0x4(%esp)
  103061:	e8 3a 26 00 00       	call   1056a0 <outb>
  103066:	e9 e3 fe ff ff       	jmp    102f4e <pcpu_mp_init+0x14e>
  10306b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
        KERN_DEBUG("Not found RSDP.\n");
  103070:	c7 04 24 95 c5 10 00 	movl   $0x10c595,(%esp)
  103077:	b8 84 c5 10 00       	mov    $0x10c584,%eax
  10307c:	89 44 24 08          	mov    %eax,0x8(%esp)
  103080:	b8 4f 01 00 00       	mov    $0x14f,%eax
  103085:	89 44 24 04          	mov    %eax,0x4(%esp)
  103089:	e8 52 17 00 00       	call   1047e0 <debug_normal>
    KERN_DEBUG("Use the fallback multiprocessor initialization.\n");
  10308e:	c7 04 24 95 c5 10 00 	movl   $0x10c595,(%esp)
  103095:	b8 ec d4 10 00       	mov    $0x10d4ec,%eax
  10309a:	ba ac 01 00 00       	mov    $0x1ac,%edx
  10309f:	89 44 24 08          	mov    %eax,0x8(%esp)
  1030a3:	89 54 24 04          	mov    %edx,0x4(%esp)
  1030a7:	e8 34 17 00 00       	call   1047e0 <debug_normal>
    if (mp_inited == TRUE)
  1030ac:	0f b6 05 61 29 15 00 	movzbl 0x152961,%eax
  1030b3:	3c 01                	cmp    $0x1,%al
  1030b5:	0f 84 be fe ff ff    	je     102f79 <pcpu_mp_init+0x179>
    if ((p = ((bda[0x0F] << 8) | bda[0x0E]) << 4)) {
  1030bb:	0f b6 05 0f 04 00 00 	movzbl 0x40f,%eax
  1030c2:	0f b6 15 0e 04 00 00 	movzbl 0x40e,%edx
  1030c9:	c1 e0 08             	shl    $0x8,%eax
  1030cc:	09 d0                	or     %edx,%eax
  1030ce:	c1 e0 04             	shl    $0x4,%eax
  1030d1:	75 1b                	jne    1030ee <pcpu_mp_init+0x2ee>
        p = ((bda[0x14] << 8) | bda[0x13]) * 1024;
  1030d3:	0f b6 05 14 04 00 00 	movzbl 0x414,%eax
  1030da:	0f b6 15 13 04 00 00 	movzbl 0x413,%edx
  1030e1:	c1 e0 08             	shl    $0x8,%eax
  1030e4:	09 d0                	or     %edx,%eax
  1030e6:	c1 e0 0a             	shl    $0xa,%eax
        if ((mp = mpsearch1((uint8_t *) p - 1024, 1024)))
  1030e9:	2d 00 04 00 00       	sub    $0x400,%eax
        if ((mp = mpsearch1((uint8_t *) p, 1024)))
  1030ee:	ba 00 04 00 00       	mov    $0x400,%edx
  1030f3:	e8 78 fc ff ff       	call   102d70 <mpsearch1>
  1030f8:	85 c0                	test   %eax,%eax
  1030fa:	89 c6                	mov    %eax,%esi
  1030fc:	0f 84 4e 02 00 00    	je     103350 <pcpu_mp_init+0x550>
  103102:	89 6c 24 20          	mov    %ebp,0x20(%esp)
    if ((mp = mpsearch()) == 0 || mp->physaddr == 0)
  103106:	8b 6e 04             	mov    0x4(%esi),%ebp
  103109:	85 ed                	test   %ebp,%ebp
  10310b:	0f 84 ff 00 00 00    	je     103210 <pcpu_mp_init+0x410>
    if (memcmp(conf, "PCMP", 4) != 0)
  103111:	89 2c 24             	mov    %ebp,(%esp)
  103114:	b8 04 00 00 00       	mov    $0x4,%eax
  103119:	89 44 24 08          	mov    %eax,0x8(%esp)
  10311d:	b8 d9 c5 10 00       	mov    $0x10c5d9,%eax
  103122:	89 44 24 04          	mov    %eax,0x4(%esp)
  103126:	e8 45 15 00 00       	call   104670 <memcmp>
  10312b:	85 c0                	test   %eax,%eax
  10312d:	89 c2                	mov    %eax,%edx
  10312f:	0f 85 db 00 00 00    	jne    103210 <pcpu_mp_init+0x410>
    if (conf->version != 1 && conf->version != 4)
  103135:	0f b6 45 06          	movzbl 0x6(%ebp),%eax
  103139:	3c 01                	cmp    $0x1,%al
  10313b:	74 08                	je     103145 <pcpu_mp_init+0x345>
  10313d:	3c 04                	cmp    $0x4,%al
  10313f:	0f 85 cb 00 00 00    	jne    103210 <pcpu_mp_init+0x410>
  103145:	89 7c 24 1c          	mov    %edi,0x1c(%esp)
    if (sum((uint8_t *) conf, conf->length) != 0)
  103149:	0f b7 5d 04          	movzwl 0x4(%ebp),%ebx
    for (i = 0; i < len; i++)
  10314d:	85 db                	test   %ebx,%ebx
  10314f:	74 21                	je     103172 <pcpu_mp_init+0x372>
  103151:	89 e8                	mov    %ebp,%eax
  103153:	01 eb                	add    %ebp,%ebx
  103155:	8d 76 00             	lea    0x0(%esi),%esi
  103158:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10315f:	00 
        sum += addr[i];
  103160:	0f b6 08             	movzbl (%eax),%ecx
    for (i = 0; i < len; i++)
  103163:	40                   	inc    %eax
        sum += addr[i];
  103164:	01 ca                	add    %ecx,%edx
    for (i = 0; i < len; i++)
  103166:	39 d8                	cmp    %ebx,%eax
  103168:	75 f6                	jne    103160 <pcpu_mp_init+0x360>
    if (sum((uint8_t *) conf, conf->length) != 0)
  10316a:	84 d2                	test   %dl,%dl
  10316c:	0f 85 94 00 00 00    	jne    103206 <pcpu_mp_init+0x406>
    lapic_register((uintptr_t) conf->lapicaddr);
  103172:	8b 45 24             	mov    0x24(%ebp),%eax
    ncpu = 0;
  103175:	31 db                	xor    %ebx,%ebx
    ismp = 1;
  103177:	b1 01                	mov    $0x1,%cl
    ncpu = 0;
  103179:	89 1d 64 29 15 00    	mov    %ebx,0x152964
    for (p = (uint8_t *) (conf + 1), e = (uint8_t *) conf + conf->length; p < e;) {
  10317f:	8d 5d 2c             	lea    0x2c(%ebp),%ebx
    ismp = 1;
  103182:	88 0d 60 29 15 00    	mov    %cl,0x152960
    lapic_register((uintptr_t) conf->lapicaddr);
  103188:	89 04 24             	mov    %eax,(%esp)
  10318b:	e8 10 f4 ff ff       	call   1025a0 <lapic_register>
    for (p = (uint8_t *) (conf + 1), e = (uint8_t *) conf + conf->length; p < e;) {
  103190:	0f b7 45 04          	movzwl 0x4(%ebp),%eax
  103194:	01 c5                	add    %eax,%ebp
  103196:	39 eb                	cmp    %ebp,%ebx
  103198:	0f 83 ea 00 00 00    	jae    103288 <pcpu_mp_init+0x488>
    uint32_t ap_idx = 1;
  10319e:	ba 01 00 00 00       	mov    $0x1,%edx
  1031a3:	89 54 24 10          	mov    %edx,0x10(%esp)
  1031a7:	eb 1d                	jmp    1031c6 <pcpu_mp_init+0x3c6>
  1031a9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        switch (*p) {
  1031b0:	0f 87 9a 00 00 00    	ja     103250 <pcpu_mp_init+0x450>
  1031b6:	84 c0                	test   %al,%al
  1031b8:	74 7e                	je     103238 <pcpu_mp_init+0x438>
            p += 8;
  1031ba:	83 c3 08             	add    $0x8,%ebx
    for (p = (uint8_t *) (conf + 1), e = (uint8_t *) conf + conf->length; p < e;) {
  1031bd:	39 eb                	cmp    %ebp,%ebx
  1031bf:	90                   	nop
  1031c0:	0f 83 c2 00 00 00    	jae    103288 <pcpu_mp_init+0x488>
        switch (*p) {
  1031c6:	0f b6 03             	movzbl (%ebx),%eax
  1031c9:	3c 02                	cmp    $0x2,%al
  1031cb:	75 e3                	jne    1031b0 <pcpu_mp_init+0x3b0>
            KERN_INFO("\tIOAPIC: APIC id = %x, base = %x\n",
  1031cd:	8b 43 04             	mov    0x4(%ebx),%eax
            p += sizeof(struct mpioapic);
  1031d0:	83 c3 08             	add    $0x8,%ebx
            KERN_INFO("\tIOAPIC: APIC id = %x, base = %x\n",
  1031d3:	89 44 24 08          	mov    %eax,0x8(%esp)
  1031d7:	0f b6 43 f9          	movzbl -0x7(%ebx),%eax
  1031db:	c7 04 24 a4 d4 10 00 	movl   $0x10d4a4,(%esp)
  1031e2:	89 44 24 04          	mov    %eax,0x4(%esp)
  1031e6:	e8 b5 15 00 00       	call   1047a0 <debug_info>
            ioapic_register((uintptr_t) mpio->addr, mpio->apicno, 0);
  1031eb:	31 c0                	xor    %eax,%eax
  1031ed:	89 44 24 08          	mov    %eax,0x8(%esp)
  1031f1:	0f b6 43 f9          	movzbl -0x7(%ebx),%eax
  1031f5:	89 44 24 04          	mov    %eax,0x4(%esp)
  1031f9:	8b 43 fc             	mov    -0x4(%ebx),%eax
  1031fc:	89 04 24             	mov    %eax,(%esp)
  1031ff:	e8 7c f8 ff ff       	call   102a80 <ioapic_register>
            continue;
  103204:	eb b7                	jmp    1031bd <pcpu_mp_init+0x3bd>
  103206:	8b 7c 24 1c          	mov    0x1c(%esp),%edi
  10320a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  103210:	8b 6c 24 20          	mov    0x20(%esp),%ebp
        ismp = 0;
  103214:	31 c0                	xor    %eax,%eax
        ncpu = 1;
  103216:	ba 01 00 00 00       	mov    $0x1,%edx
}
  10321b:	8b 5c 24 14          	mov    0x14(%esp),%ebx
        ismp = 0;
  10321f:	a2 60 29 15 00       	mov    %al,0x152960
}
  103224:	8b 74 24 18          	mov    0x18(%esp),%esi
        return FALSE;
  103228:	31 c0                	xor    %eax,%eax
        ncpu = 1;
  10322a:	89 15 64 29 15 00    	mov    %edx,0x152964
}
  103230:	83 c4 24             	add    $0x24,%esp
  103233:	c3                   	ret
  103234:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
            if (!(proc->flags & MPENAB))
  103238:	f6 43 03 01          	testb  $0x1,0x3(%ebx)
            p += sizeof(struct mpproc);
  10323c:	8d 7b 14             	lea    0x14(%ebx),%edi
            if (!(proc->flags & MPENAB))
  10323f:	0f 85 a3 00 00 00    	jne    1032e8 <pcpu_mp_init+0x4e8>
            p += sizeof(struct mpproc);
  103245:	89 fb                	mov    %edi,%ebx
  103247:	e9 71 ff ff ff       	jmp    1031bd <pcpu_mp_init+0x3bd>
  10324c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        switch (*p) {
  103250:	88 c2                	mov    %al,%dl
  103252:	80 ea 03             	sub    $0x3,%dl
  103255:	80 fa 01             	cmp    $0x1,%dl
  103258:	0f 86 5c ff ff ff    	jbe    1031ba <pcpu_mp_init+0x3ba>
            KERN_WARN("mpinit: unknown config type %x\n", *p);
  10325e:	89 44 24 0c          	mov    %eax,0xc(%esp)
  103262:	b8 20 d5 10 00       	mov    $0x10d520,%eax
  103267:	89 44 24 08          	mov    %eax,0x8(%esp)
  10326b:	b8 28 01 00 00       	mov    $0x128,%eax
  103270:	89 44 24 04          	mov    %eax,0x4(%esp)
  103274:	c7 04 24 95 c5 10 00 	movl   $0x10c595,(%esp)
  10327b:	e8 d0 16 00 00       	call   104950 <debug_warn>
  103280:	e9 38 ff ff ff       	jmp    1031bd <pcpu_mp_init+0x3bd>
  103285:	8d 76 00             	lea    0x0(%esi),%esi
    if (mp->imcrp) {
  103288:	80 7e 0c 00          	cmpb   $0x0,0xc(%esi)
  10328c:	0f 85 48 01 00 00    	jne    1033da <pcpu_mp_init+0x5da>
    memcpy((uint8_t *) 0x8000,
  103292:	c7 04 24 00 80 00 00 	movl   $0x8000,(%esp)
  103299:	b9 62 00 00 00       	mov    $0x62,%ecx
  10329e:	bb 10 43 11 00       	mov    $0x114310,%ebx
  1032a3:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  1032a7:	89 5c 24 04          	mov    %ebx,0x4(%esp)
  1032ab:	e8 70 12 00 00       	call   104520 <memcpy>
    mp_inited = TRUE;
  1032b0:	b0 01                	mov    $0x1,%al
  1032b2:	8b 6c 24 20          	mov    0x20(%esp),%ebp
  1032b6:	a2 61 29 15 00       	mov    %al,0x152961
    return TRUE;
  1032bb:	e9 b3 fc ff ff       	jmp    102f73 <pcpu_mp_init+0x173>
        KERN_DEBUG("Not found MADT.\n");
  1032c0:	c7 04 24 95 c5 10 00 	movl   $0x10c595,(%esp)
  1032c7:	b8 a8 c5 10 00       	mov    $0x10c5a8,%eax
  1032cc:	ba 5e 01 00 00       	mov    $0x15e,%edx
  1032d1:	89 44 24 08          	mov    %eax,0x8(%esp)
  1032d5:	89 54 24 04          	mov    %edx,0x4(%esp)
  1032d9:	e8 02 15 00 00       	call   1047e0 <debug_normal>
        goto fallback;
  1032de:	e9 ab fd ff ff       	jmp    10308e <pcpu_mp_init+0x28e>
  1032e3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
            KERN_INFO("\tCPU%d: APIC id = %x, ", ncpu, proc->apicid);
  1032e8:	0f b6 43 01          	movzbl 0x1(%ebx),%eax
  1032ec:	c7 04 24 b9 c5 10 00 	movl   $0x10c5b9,(%esp)
  1032f3:	89 44 24 08          	mov    %eax,0x8(%esp)
  1032f7:	a1 64 29 15 00       	mov    0x152964,%eax
  1032fc:	89 44 24 04          	mov    %eax,0x4(%esp)
  103300:	e8 9b 14 00 00       	call   1047a0 <debug_info>
            if (proc->flags & MPBOOT) {
  103305:	f6 43 03 02          	testb  $0x2,0x3(%ebx)
  103309:	0f 85 a4 00 00 00    	jne    1033b3 <pcpu_mp_init+0x5b3>
                KERN_INFO("AP.\n");
  10330f:	c7 04 24 e4 c5 10 00 	movl   $0x10c5e4,(%esp)
  103316:	e8 85 14 00 00       	call   1047a0 <debug_info>
    if (idx >= NUM_CPUS)
  10331b:	8b 44 24 10          	mov    0x10(%esp),%eax
  10331f:	83 f8 07             	cmp    $0x7,%eax
  103322:	77 12                	ja     103336 <pcpu_mp_init+0x536>
                pcpu_mp_init_cpu(ap_idx, proc->apicid, FALSE);
  103324:	0f b6 5b 01          	movzbl 0x1(%ebx),%ebx
    struct pcpuinfo *info = (struct pcpuinfo *) get_pcpu_arch_info_pointer(idx);
  103328:	89 04 24             	mov    %eax,(%esp)
  10332b:	e8 10 31 00 00       	call   106440 <get_pcpu_arch_info_pointer>
    info->lapicid = lapic_id;
  103330:	89 18                	mov    %ebx,(%eax)
    info->bsp = is_bsp;
  103332:	c6 40 04 00          	movb   $0x0,0x4(%eax)
                ap_idx++;
  103336:	ff 44 24 10          	incl   0x10(%esp)
            ncpu++;
  10333a:	ff 05 64 29 15 00    	incl   0x152964
            p += sizeof(struct mpproc);
  103340:	89 fb                	mov    %edi,%ebx
            continue;
  103342:	e9 76 fe ff ff       	jmp    1031bd <pcpu_mp_init+0x3bd>
  103347:	90                   	nop
  103348:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10334f:	00 
    for (p = addr; p < e; p += sizeof(struct mp))
  103350:	be 00 00 0f 00       	mov    $0xf0000,%esi
  103355:	eb 17                	jmp    10336e <pcpu_mp_init+0x56e>
  103357:	90                   	nop
  103358:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10335f:	00 
  103360:	81 fb 00 00 10 00    	cmp    $0x100000,%ebx
  103366:	89 de                	mov    %ebx,%esi
  103368:	0f 84 a6 fe ff ff    	je     103214 <pcpu_mp_init+0x414>
        if (memcmp(p, "_MP_", 4) == 0 && sum(p, sizeof(struct mp)) == 0)
  10336e:	89 34 24             	mov    %esi,(%esp)
  103371:	8d 5e 10             	lea    0x10(%esi),%ebx
  103374:	b8 04 00 00 00       	mov    $0x4,%eax
  103379:	89 44 24 08          	mov    %eax,0x8(%esp)
  10337d:	b8 7f c5 10 00       	mov    $0x10c57f,%eax
  103382:	89 44 24 04          	mov    %eax,0x4(%esp)
  103386:	e8 e5 12 00 00       	call   104670 <memcmp>
  10338b:	85 c0                	test   %eax,%eax
  10338d:	89 c2                	mov    %eax,%edx
  10338f:	75 cf                	jne    103360 <pcpu_mp_init+0x560>
  103391:	89 f0                	mov    %esi,%eax
  103393:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  103398:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10339f:	00 
        sum += addr[i];
  1033a0:	0f b6 08             	movzbl (%eax),%ecx
    for (i = 0; i < len; i++)
  1033a3:	40                   	inc    %eax
        sum += addr[i];
  1033a4:	01 ca                	add    %ecx,%edx
    for (i = 0; i < len; i++)
  1033a6:	39 d8                	cmp    %ebx,%eax
  1033a8:	75 f6                	jne    1033a0 <pcpu_mp_init+0x5a0>
        if (memcmp(p, "_MP_", 4) == 0 && sum(p, sizeof(struct mp)) == 0)
  1033aa:	84 d2                	test   %dl,%dl
  1033ac:	75 b2                	jne    103360 <pcpu_mp_init+0x560>
  1033ae:	e9 4f fd ff ff       	jmp    103102 <pcpu_mp_init+0x302>
                KERN_INFO("BSP.\n");
  1033b3:	c7 04 24 de c5 10 00 	movl   $0x10c5de,(%esp)
  1033ba:	e8 e1 13 00 00       	call   1047a0 <debug_info>
                pcpu_mp_init_cpu(0, proc->apicid, TRUE);
  1033bf:	0f b6 5b 01          	movzbl 0x1(%ebx),%ebx
    struct pcpuinfo *info = (struct pcpuinfo *) get_pcpu_arch_info_pointer(idx);
  1033c3:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
  1033ca:	e8 71 30 00 00       	call   106440 <get_pcpu_arch_info_pointer>
    info->lapicid = lapic_id;
  1033cf:	89 18                	mov    %ebx,(%eax)
    info->bsp = is_bsp;
  1033d1:	c6 40 04 01          	movb   $0x1,0x4(%eax)
  1033d5:	e9 60 ff ff ff       	jmp    10333a <pcpu_mp_init+0x53a>
        outb(0x22, 0x70);
  1033da:	c7 04 24 22 00 00 00 	movl   $0x22,(%esp)
  1033e1:	b8 70 00 00 00       	mov    $0x70,%eax
  1033e6:	89 44 24 04          	mov    %eax,0x4(%esp)
  1033ea:	e8 b1 22 00 00       	call   1056a0 <outb>
        outb(0x23, inb(0x23) | 1);
  1033ef:	c7 04 24 23 00 00 00 	movl   $0x23,(%esp)
  1033f6:	e8 75 22 00 00       	call   105670 <inb>
  1033fb:	c7 04 24 23 00 00 00 	movl   $0x23,(%esp)
  103402:	0c 01                	or     $0x1,%al
  103404:	0f b6 c0             	movzbl %al,%eax
  103407:	89 44 24 04          	mov    %eax,0x4(%esp)
  10340b:	e8 90 22 00 00       	call   1056a0 <outb>
  103410:	e9 7d fe ff ff       	jmp    103292 <pcpu_mp_init+0x492>
        KERN_DEBUG("Not found either RSDT or XSDT.\n");
  103415:	c7 04 24 95 c5 10 00 	movl   $0x10c595,(%esp)
  10341c:	be 84 d4 10 00       	mov    $0x10d484,%esi
  103421:	b8 56 01 00 00       	mov    $0x156,%eax
  103426:	89 74 24 08          	mov    %esi,0x8(%esp)
  10342a:	89 44 24 04          	mov    %eax,0x4(%esp)
  10342e:	e8 ad 13 00 00       	call   1047e0 <debug_normal>
        goto fallback;
  103433:	e9 56 fc ff ff       	jmp    10308e <pcpu_mp_init+0x28e>
  103438:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10343f:	00 

00103440 <pcpu_boot_ap>:

int pcpu_boot_ap(uint32_t cpu_idx, void (*f)(void), uintptr_t stack_addr)
{
  103440:	83 ec 18             	sub    $0x18,%esp
  103443:	89 5c 24 14          	mov    %ebx,0x14(%esp)
  103447:	8b 5c 24 1c          	mov    0x1c(%esp),%ebx
    KERN_ASSERT(cpu_idx > 0 && cpu_idx < pcpu_ncpu());
  10344b:	85 db                	test   %ebx,%ebx
  10344d:	74 71                	je     1034c0 <pcpu_boot_ap+0x80>
  10344f:	3b 1d 64 29 15 00    	cmp    0x152964,%ebx
  103455:	73 69                	jae    1034c0 <pcpu_boot_ap+0x80>
    KERN_ASSERT(get_pcpu_inited_info(cpu_idx) == TRUE);
  103457:	89 1c 24             	mov    %ebx,(%esp)
  10345a:	e8 f1 2f 00 00       	call   106450 <get_pcpu_inited_info>
  10345f:	fe c8                	dec    %al
  103461:	74 27                	je     10348a <pcpu_boot_ap+0x4a>
  103463:	c7 04 24 95 c5 10 00 	movl   $0x10c595,(%esp)
  10346a:	b8 68 d5 10 00       	mov    $0x10d568,%eax
  10346f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  103473:	b8 6c c3 10 00       	mov    $0x10c36c,%eax
  103478:	89 44 24 08          	mov    %eax,0x8(%esp)
  10347c:	b8 b8 01 00 00       	mov    $0x1b8,%eax
  103481:	89 44 24 04          	mov    %eax,0x4(%esp)
  103485:	e8 a6 13 00 00       	call   104830 <debug_panic>
    KERN_ASSERT(f != NULL);
  10348a:	8b 4c 24 20          	mov    0x20(%esp),%ecx
  10348e:	85 c9                	test   %ecx,%ecx
  103490:	0f 84 52 01 00 00    	je     1035e8 <pcpu_boot_ap+0x1a8>
    return ismp;
}

bool pcpu_onboot(void)
{
    int cpu_idx = get_pcpu_idx();
  103496:	e8 c5 2e 00 00       	call   106360 <get_pcpu_idx>
    struct pcpuinfo *arch_info = (struct pcpuinfo *) get_pcpu_arch_info_pointer(cpu_idx);
  10349b:	89 04 24             	mov    %eax,(%esp)
  10349e:	e8 9d 2f 00 00       	call   106440 <get_pcpu_arch_info_pointer>
    return (mp_inited == TRUE) ? arch_info->bsp : (get_pcpu_idx() == 0);
  1034a3:	80 3d 61 29 15 00 01 	cmpb   $0x1,0x152961
  1034aa:	75 44                	jne    1034f0 <pcpu_boot_ap+0xb0>
    if (pcpu_onboot() == FALSE)
  1034ac:	80 78 04 00          	cmpb   $0x0,0x4(%eax)
  1034b0:	75 47                	jne    1034f9 <pcpu_boot_ap+0xb9>
}
  1034b2:	8b 5c 24 14          	mov    0x14(%esp),%ebx
        return 1;
  1034b6:	b8 01 00 00 00       	mov    $0x1,%eax
}
  1034bb:	83 c4 18             	add    $0x18,%esp
  1034be:	c3                   	ret
  1034bf:	90                   	nop
    KERN_ASSERT(cpu_idx > 0 && cpu_idx < pcpu_ncpu());
  1034c0:	c7 04 24 95 c5 10 00 	movl   $0x10c595,(%esp)
  1034c7:	b8 40 d5 10 00       	mov    $0x10d540,%eax
  1034cc:	ba b7 01 00 00       	mov    $0x1b7,%edx
  1034d1:	89 44 24 0c          	mov    %eax,0xc(%esp)
  1034d5:	b8 6c c3 10 00       	mov    $0x10c36c,%eax
  1034da:	89 44 24 08          	mov    %eax,0x8(%esp)
  1034de:	89 54 24 04          	mov    %edx,0x4(%esp)
  1034e2:	e8 49 13 00 00       	call   104830 <debug_panic>
  1034e7:	e9 6b ff ff ff       	jmp    103457 <pcpu_boot_ap+0x17>
  1034ec:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    return (mp_inited == TRUE) ? arch_info->bsp : (get_pcpu_idx() == 0);
  1034f0:	e8 6b 2e 00 00       	call   106360 <get_pcpu_idx>
    if (pcpu_onboot() == FALSE)
  1034f5:	85 c0                	test   %eax,%eax
  1034f7:	75 b9                	jne    1034b2 <pcpu_boot_ap+0x72>
    if (get_pcpu_boot_info(cpu_idx) == TRUE)
  1034f9:	89 1c 24             	mov    %ebx,(%esp)
  1034fc:	e8 df 2e 00 00       	call   1063e0 <get_pcpu_boot_info>
  103501:	fe c8                	dec    %al
  103503:	74 68                	je     10356d <pcpu_boot_ap+0x12d>
    *(uintptr_t *) (boot - 4) = stack_addr + PAGE_SIZE;
  103505:	8b 44 24 24          	mov    0x24(%esp),%eax
  103509:	05 00 10 00 00       	add    $0x1000,%eax
  10350e:	a3 fc 7f 00 00       	mov    %eax,0x7ffc
    *(uintptr_t *) (boot - 8) = (uintptr_t) f;
  103513:	8b 44 24 20          	mov    0x20(%esp),%eax
  103517:	a3 f8 7f 00 00       	mov    %eax,0x7ff8
    *(uintptr_t *) (boot - 12) = (uintptr_t) kern_init_ap;
  10351c:	b8 20 66 10 00       	mov    $0x106620,%eax
  103521:	a3 f4 7f 00 00       	mov    %eax,0x7ff4
}

lapicid_t pcpu_cpu_lapicid(int cpu_idx)
{
    struct pcpuinfo *arch_info = (struct pcpuinfo *) get_pcpu_arch_info_pointer(cpu_idx);
  103526:	89 1c 24             	mov    %ebx,(%esp)
  103529:	e8 12 2f 00 00       	call   106440 <get_pcpu_arch_info_pointer>
    KERN_ASSERT(0 <= cpu_idx && cpu_idx < ncpu);
  10352e:	85 db                	test   %ebx,%ebx
  103530:	78 7e                	js     1035b0 <pcpu_boot_ap+0x170>
  103532:	3b 1d 64 29 15 00    	cmp    0x152964,%ebx
  103538:	73 76                	jae    1035b0 <pcpu_boot_ap+0x170>
    lapic_startcpu(pcpu_cpu_lapicid(cpu_idx), (uintptr_t) boot);
  10353a:	ba 00 80 00 00       	mov    $0x8000,%edx
  10353f:	89 54 24 04          	mov    %edx,0x4(%esp)
  103543:	0f b6 00             	movzbl (%eax),%eax
  103546:	89 04 24             	mov    %eax,(%esp)
  103549:	e8 82 f3 ff ff       	call   1028d0 <lapic_startcpu>
    while (get_pcpu_boot_info(cpu_idx) == FALSE)
  10354e:	eb 05                	jmp    103555 <pcpu_boot_ap+0x115>
        pause();
  103550:	e8 0b 1f 00 00       	call   105460 <pause>
    while (get_pcpu_boot_info(cpu_idx) == FALSE)
  103555:	89 1c 24             	mov    %ebx,(%esp)
  103558:	e8 83 2e 00 00       	call   1063e0 <get_pcpu_boot_info>
  10355d:	84 c0                	test   %al,%al
  10355f:	74 ef                	je     103550 <pcpu_boot_ap+0x110>
    KERN_ASSERT(get_pcpu_boot_info(cpu_idx) == TRUE);
  103561:	89 1c 24             	mov    %ebx,(%esp)
  103564:	e8 77 2e 00 00       	call   1063e0 <get_pcpu_boot_info>
  103569:	fe c8                	dec    %al
  10356b:	75 13                	jne    103580 <pcpu_boot_ap+0x140>
        return 0;
  10356d:	31 c0                	xor    %eax,%eax
}
  10356f:	8b 5c 24 14          	mov    0x14(%esp),%ebx
  103573:	83 c4 18             	add    $0x18,%esp
  103576:	c3                   	ret
  103577:	90                   	nop
  103578:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10357f:	00 
    KERN_ASSERT(get_pcpu_boot_info(cpu_idx) == TRUE);
  103580:	b8 b0 d5 10 00       	mov    $0x10d5b0,%eax
  103585:	ba 6c c3 10 00       	mov    $0x10c36c,%edx
  10358a:	89 44 24 0c          	mov    %eax,0xc(%esp)
  10358e:	b9 cd 01 00 00       	mov    $0x1cd,%ecx
  103593:	89 54 24 08          	mov    %edx,0x8(%esp)
  103597:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  10359b:	c7 04 24 95 c5 10 00 	movl   $0x10c595,(%esp)
  1035a2:	e8 89 12 00 00       	call   104830 <debug_panic>
        return 0;
  1035a7:	31 c0                	xor    %eax,%eax
  1035a9:	eb c4                	jmp    10356f <pcpu_boot_ap+0x12f>
  1035ab:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  1035b0:	89 44 24 10          	mov    %eax,0x10(%esp)
    KERN_ASSERT(0 <= cpu_idx && cpu_idx < ncpu);
  1035b4:	b8 6c c3 10 00       	mov    $0x10c36c,%eax
  1035b9:	b9 90 d5 10 00       	mov    $0x10d590,%ecx
  1035be:	89 44 24 08          	mov    %eax,0x8(%esp)
  1035c2:	b8 ea 01 00 00       	mov    $0x1ea,%eax
  1035c7:	89 44 24 04          	mov    %eax,0x4(%esp)
  1035cb:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  1035cf:	c7 04 24 95 c5 10 00 	movl   $0x10c595,(%esp)
  1035d6:	e8 55 12 00 00       	call   104830 <debug_panic>
  1035db:	8b 44 24 10          	mov    0x10(%esp),%eax
  1035df:	e9 56 ff ff ff       	jmp    10353a <pcpu_boot_ap+0xfa>
  1035e4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    KERN_ASSERT(f != NULL);
  1035e8:	c7 04 24 95 c5 10 00 	movl   $0x10c595,(%esp)
  1035ef:	b8 e9 c5 10 00       	mov    $0x10c5e9,%eax
  1035f4:	ba b9 01 00 00       	mov    $0x1b9,%edx
  1035f9:	89 44 24 0c          	mov    %eax,0xc(%esp)
  1035fd:	b8 6c c3 10 00       	mov    $0x10c36c,%eax
  103602:	89 44 24 08          	mov    %eax,0x8(%esp)
  103606:	89 54 24 04          	mov    %edx,0x4(%esp)
  10360a:	e8 21 12 00 00       	call   104830 <debug_panic>
  10360f:	e9 82 fe ff ff       	jmp    103496 <pcpu_boot_ap+0x56>
  103614:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  103618:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10361f:	00 

00103620 <pcpu_init_cpu>:
{
  103620:	55                   	push   %ebp
  103621:	57                   	push   %edi
  103622:	56                   	push   %esi
  103623:	53                   	push   %ebx
  103624:	81 ec 88 00 00 00    	sub    $0x88,%esp
    int cpu_idx = get_pcpu_idx();
  10362a:	e8 31 2d 00 00       	call   106360 <get_pcpu_idx>
    uint32_t *regs[4] = { &eax, &ebx, &ecx, &edx };
  10362f:	8d 6c 24 68          	lea    0x68(%esp),%ebp
  103633:	8d 74 24 74          	lea    0x74(%esp),%esi
    struct pcpuinfo *cpuinfo = (struct pcpuinfo *) get_pcpu_arch_info_pointer(cpu_idx);
  103637:	89 04 24             	mov    %eax,(%esp)
  10363a:	e8 01 2e 00 00       	call   106440 <get_pcpu_arch_info_pointer>
    cpuid(0x0, &eax, &ebx, &ecx, &edx);
  10363f:	89 74 24 10          	mov    %esi,0x10(%esp)
  103643:	89 6c 24 04          	mov    %ebp,0x4(%esp)
  103647:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
    uint32_t *regs[4] = { &eax, &ebx, &ecx, &edx };
  10364e:	89 6c 24 78          	mov    %ebp,0x78(%esp)
  103652:	89 b4 24 84 00 00 00 	mov    %esi,0x84(%esp)
    struct pcpuinfo *cpuinfo = (struct pcpuinfo *) get_pcpu_arch_info_pointer(cpu_idx);
  103659:	89 c3                	mov    %eax,%ebx
    uint32_t *regs[4] = { &eax, &ebx, &ecx, &edx };
  10365b:	8d 44 24 6c          	lea    0x6c(%esp),%eax
  10365f:	89 44 24 7c          	mov    %eax,0x7c(%esp)
  103663:	8d 44 24 70          	lea    0x70(%esp),%eax
  103667:	89 84 24 80 00 00 00 	mov    %eax,0x80(%esp)
    cpuid(0x0, &eax, &ebx, &ecx, &edx);
  10366e:	89 44 24 0c          	mov    %eax,0xc(%esp)
  103672:	8d 44 24 6c          	lea    0x6c(%esp),%eax
  103676:	89 44 24 08          	mov    %eax,0x8(%esp)
  10367a:	e8 81 1e 00 00       	call   105500 <cpuid>
    cpuinfo->cpuid_high = eax;
  10367f:	8b 44 24 68          	mov    0x68(%esp),%eax
    if (strncmp(cpuinfo->vendor, "GenuineIntel", 20) == 0)
  103683:	ba 14 00 00 00       	mov    $0x14,%edx
    cpuinfo->vendor[12] = '\0';
  103688:	c6 43 18 00          	movb   $0x0,0x18(%ebx)
    if (strncmp(cpuinfo->vendor, "GenuineIntel", 20) == 0)
  10368c:	b9 28 c6 10 00       	mov    $0x10c628,%ecx
    cpuinfo->cpuid_high = eax;
  103691:	89 43 08             	mov    %eax,0x8(%ebx)
    ((uint32_t *) cpuinfo->vendor)[0] = ebx;
  103694:	8b 44 24 6c          	mov    0x6c(%esp),%eax
  103698:	89 43 0c             	mov    %eax,0xc(%ebx)
    ((uint32_t *) cpuinfo->vendor)[1] = edx;
  10369b:	8b 44 24 74          	mov    0x74(%esp),%eax
  10369f:	89 43 10             	mov    %eax,0x10(%ebx)
    ((uint32_t *) cpuinfo->vendor)[2] = ecx;
  1036a2:	8b 44 24 70          	mov    0x70(%esp),%eax
  1036a6:	89 43 14             	mov    %eax,0x14(%ebx)
    if (strncmp(cpuinfo->vendor, "GenuineIntel", 20) == 0)
  1036a9:	8d 43 0c             	lea    0xc(%ebx),%eax
  1036ac:	89 54 24 08          	mov    %edx,0x8(%esp)
  1036b0:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  1036b4:	89 04 24             	mov    %eax,(%esp)
  1036b7:	89 44 24 50          	mov    %eax,0x50(%esp)
  1036bb:	e8 70 0e 00 00       	call   104530 <strncmp>
  1036c0:	85 c0                	test   %eax,%eax
  1036c2:	0f 85 30 03 00 00    	jne    1039f8 <pcpu_init_cpu+0x3d8>
  1036c8:	b8 01 00 00 00       	mov    $0x1,%eax
        cpuinfo->cpu_vendor = INTEL;
  1036cd:	89 43 20             	mov    %eax,0x20(%ebx)
    cpuid(0x1, &eax, &ebx, &ecx, &edx);
  1036d0:	8d 44 24 70          	lea    0x70(%esp),%eax
  1036d4:	89 44 24 0c          	mov    %eax,0xc(%esp)
  1036d8:	8d 44 24 6c          	lea    0x6c(%esp),%eax
  1036dc:	89 44 24 08          	mov    %eax,0x8(%esp)
  1036e0:	89 74 24 10          	mov    %esi,0x10(%esp)
  1036e4:	89 6c 24 04          	mov    %ebp,0x4(%esp)
  1036e8:	c7 04 24 01 00 00 00 	movl   $0x1,(%esp)
  1036ef:	e8 0c 1e 00 00       	call   105500 <cpuid>
    cpuinfo->family = (eax >> 8) & 0xf;
  1036f4:	8b 44 24 68          	mov    0x68(%esp),%eax
  1036f8:	89 c2                	mov    %eax,%edx
  1036fa:	c1 ea 08             	shr    $0x8,%edx
  1036fd:	80 e2 0f             	and    $0xf,%dl
  103700:	88 53 24             	mov    %dl,0x24(%ebx)
    cpuinfo->model = (eax >> 4) & 0xf;
  103703:	88 c2                	mov    %al,%dl
  103705:	c0 ea 04             	shr    $0x4,%dl
  103708:	88 53 25             	mov    %dl,0x25(%ebx)
    cpuinfo->step = eax & 0xf;
  10370b:	88 c2                	mov    %al,%dl
  10370d:	80 e2 0f             	and    $0xf,%dl
  103710:	88 53 26             	mov    %dl,0x26(%ebx)
    cpuinfo->ext_family = (eax >> 20) & 0xff;
  103713:	89 c2                	mov    %eax,%edx
    cpuinfo->ext_model = (eax >> 16) & 0xff;
  103715:	c1 e8 10             	shr    $0x10,%eax
  103718:	88 43 28             	mov    %al,0x28(%ebx)
    cpuinfo->brand_idx = ebx & 0xff;
  10371b:	8b 44 24 6c          	mov    0x6c(%esp),%eax
    cpuinfo->ext_family = (eax >> 20) & 0xff;
  10371f:	c1 ea 14             	shr    $0x14,%edx
  103722:	88 53 27             	mov    %dl,0x27(%ebx)
    cpuinfo->brand_idx = ebx & 0xff;
  103725:	89 43 29             	mov    %eax,0x29(%ebx)
    cpuinfo->feature1 = ecx;
  103728:	8b 44 24 70          	mov    0x70(%esp),%eax
  10372c:	89 43 30             	mov    %eax,0x30(%ebx)
    cpuinfo->feature2 = edx;
  10372f:	8b 44 24 74          	mov    0x74(%esp),%eax
  103733:	89 43 34             	mov    %eax,0x34(%ebx)
    switch (cpuinfo->cpu_vendor) {
  103736:	8b 43 20             	mov    0x20(%ebx),%eax
  103739:	83 f8 01             	cmp    $0x1,%eax
  10373c:	0f 84 a6 01 00 00    	je     1038e8 <pcpu_init_cpu+0x2c8>
  103742:	83 f8 02             	cmp    $0x2,%eax
  103745:	0f 85 85 01 00 00    	jne    1038d0 <pcpu_init_cpu+0x2b0>
        cpuid(0x80000005, &eax, &ebx, &ecx, &edx);
  10374b:	89 74 24 10          	mov    %esi,0x10(%esp)
  10374f:	8d 44 24 70          	lea    0x70(%esp),%eax
  103753:	89 44 24 0c          	mov    %eax,0xc(%esp)
  103757:	8d 44 24 6c          	lea    0x6c(%esp),%eax
  10375b:	89 44 24 08          	mov    %eax,0x8(%esp)
  10375f:	89 6c 24 04          	mov    %ebp,0x4(%esp)
  103763:	c7 04 24 05 00 00 80 	movl   $0x80000005,(%esp)
  10376a:	e8 91 1d 00 00       	call   105500 <cpuid>
        cpuinfo->l1_cache_size = (ecx & 0xff000000) >> 24;
  10376f:	8b 44 24 70          	mov    0x70(%esp),%eax
  103773:	89 c2                	mov    %eax,%edx
        cpuinfo->l1_cache_line_size = (ecx & 0x000000ff);
  103775:	25 ff 00 00 00       	and    $0xff,%eax
  10377a:	89 43 3c             	mov    %eax,0x3c(%ebx)
        cpuinfo->l1_cache_size = (ecx & 0xff000000) >> 24;
  10377d:	c1 ea 18             	shr    $0x18,%edx
  103780:	89 53 38             	mov    %edx,0x38(%ebx)
    cpuid(0x80000000, &eax, &ebx, &ecx, &edx);
  103783:	89 74 24 10          	mov    %esi,0x10(%esp)
  103787:	8d 44 24 70          	lea    0x70(%esp),%eax
    KERN_INFO("CPU%d: %s, FAMILY %d(%d), MODEL %d(%d), STEP %d, "
  10378b:	bf fc c5 10 00       	mov    $0x10c5fc,%edi
    cpuid(0x80000000, &eax, &ebx, &ecx, &edx);
  103790:	89 44 24 0c          	mov    %eax,0xc(%esp)
  103794:	8d 44 24 6c          	lea    0x6c(%esp),%eax
  103798:	89 44 24 08          	mov    %eax,0x8(%esp)
  10379c:	89 6c 24 04          	mov    %ebp,0x4(%esp)
    KERN_INFO("CPU%d: %s, FAMILY %d(%d), MODEL %d(%d), STEP %d, "
  1037a0:	bd 0c c6 10 00       	mov    $0x10c60c,%ebp
    cpuid(0x80000000, &eax, &ebx, &ecx, &edx);
  1037a5:	c7 04 24 00 00 00 80 	movl   $0x80000000,(%esp)
  1037ac:	e8 4f 1d 00 00       	call   105500 <cpuid>
    cpuinfo->cpuid_exthigh = eax;
  1037b1:	8b 44 24 68          	mov    0x68(%esp),%eax
  1037b5:	89 43 40             	mov    %eax,0x40(%ebx)
    pcpu_print_cpuinfo(get_pcpu_idx(), cpuinfo);
  1037b8:	e8 a3 2b 00 00       	call   106360 <get_pcpu_idx>
    KERN_INFO("CPU%d: %s, FAMILY %d(%d), MODEL %d(%d), STEP %d, "
  1037bd:	8b 53 30             	mov    0x30(%ebx),%edx
  1037c0:	b9 f3 c5 10 00       	mov    $0x10c5f3,%ecx
  1037c5:	8b 73 38             	mov    0x38(%ebx),%esi
  1037c8:	f7 c2 00 00 80 00    	test   $0x800000,%edx
  1037ce:	89 74 24 4c          	mov    %esi,0x4c(%esp)
  1037d2:	be 1b c6 10 00       	mov    $0x10c61b,%esi
    pcpu_print_cpuinfo(get_pcpu_idx(), cpuinfo);
  1037d7:	89 44 24 64          	mov    %eax,0x64(%esp)
    KERN_INFO("CPU%d: %s, FAMILY %d(%d), MODEL %d(%d), STEP %d, "
  1037db:	b8 f5 c8 10 00       	mov    $0x10c8f5,%eax
  1037e0:	0f 44 c8             	cmove  %eax,%ecx
  1037e3:	f7 c2 00 00 10 00    	test   $0x100000,%edx
  1037e9:	89 4c 24 60          	mov    %ecx,0x60(%esp)
  1037ed:	0f 44 f8             	cmove  %eax,%edi
  1037f0:	b9 04 c6 10 00       	mov    $0x10c604,%ecx
  1037f5:	89 7c 24 5c          	mov    %edi,0x5c(%esp)
  1037f9:	f7 c2 00 00 08 00    	test   $0x80000,%edx
  1037ff:	bf 14 c6 10 00       	mov    $0x10c614,%edi
  103804:	0f 44 c8             	cmove  %eax,%ecx
  103807:	f6 c6 02             	test   $0x2,%dh
  10380a:	89 4c 24 58          	mov    %ecx,0x58(%esp)
  10380e:	8b 4b 34             	mov    0x34(%ebx),%ecx
  103811:	0f 44 e8             	cmove  %eax,%ebp
  103814:	f6 c2 01             	test   $0x1,%dl
  103817:	0f 44 f8             	cmove  %eax,%edi
  10381a:	f7 c1 00 00 00 04    	test   $0x4000000,%ecx
  103820:	0f 44 f0             	cmove  %eax,%esi
  103823:	f7 c1 00 00 00 02    	test   $0x2000000,%ecx
  103829:	89 74 24 54          	mov    %esi,0x54(%esp)
  10382d:	be 22 c6 10 00       	mov    $0x10c622,%esi
  103832:	0f 45 c6             	cmovne %esi,%eax
  103835:	8b 73 3c             	mov    0x3c(%ebx),%esi
  103838:	89 6c 24 34          	mov    %ebp,0x34(%esp)
  10383c:	89 7c 24 30          	mov    %edi,0x30(%esp)
  103840:	89 4c 24 24          	mov    %ecx,0x24(%esp)
  103844:	89 74 24 48          	mov    %esi,0x48(%esp)
  103848:	8b 74 24 4c          	mov    0x4c(%esp),%esi
  10384c:	89 54 24 20          	mov    %edx,0x20(%esp)
  103850:	89 44 24 28          	mov    %eax,0x28(%esp)
  103854:	89 74 24 44          	mov    %esi,0x44(%esp)
  103858:	8b 74 24 60          	mov    0x60(%esp),%esi
  10385c:	89 74 24 40          	mov    %esi,0x40(%esp)
  103860:	8b 74 24 5c          	mov    0x5c(%esp),%esi
  103864:	89 74 24 3c          	mov    %esi,0x3c(%esp)
  103868:	8b 74 24 58          	mov    0x58(%esp),%esi
  10386c:	89 74 24 38          	mov    %esi,0x38(%esp)
  103870:	8b 74 24 54          	mov    0x54(%esp),%esi
  103874:	89 74 24 2c          	mov    %esi,0x2c(%esp)
  103878:	0f b6 43 26          	movzbl 0x26(%ebx),%eax
  10387c:	89 44 24 1c          	mov    %eax,0x1c(%esp)
  103880:	0f b6 43 28          	movzbl 0x28(%ebx),%eax
  103884:	89 44 24 18          	mov    %eax,0x18(%esp)
  103888:	0f b6 43 25          	movzbl 0x25(%ebx),%eax
  10388c:	89 44 24 14          	mov    %eax,0x14(%esp)
  103890:	0f b6 43 27          	movzbl 0x27(%ebx),%eax
  103894:	8b 74 24 50          	mov    0x50(%esp),%esi
  103898:	89 44 24 10          	mov    %eax,0x10(%esp)
  10389c:	0f b6 43 24          	movzbl 0x24(%ebx),%eax
  1038a0:	89 74 24 08          	mov    %esi,0x8(%esp)
  1038a4:	c7 04 24 d4 d5 10 00 	movl   $0x10d5d4,(%esp)
  1038ab:	89 44 24 0c          	mov    %eax,0xc(%esp)
  1038af:	8b 44 24 64          	mov    0x64(%esp),%eax
  1038b3:	89 44 24 04          	mov    %eax,0x4(%esp)
  1038b7:	e8 e4 0e 00 00       	call   1047a0 <debug_info>
}
  1038bc:	81 c4 88 00 00 00    	add    $0x88,%esp
  1038c2:	5b                   	pop    %ebx
  1038c3:	5e                   	pop    %esi
  1038c4:	5f                   	pop    %edi
  1038c5:	5d                   	pop    %ebp
  1038c6:	c3                   	ret
  1038c7:	90                   	nop
  1038c8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1038cf:	00 
        cpuinfo->l1_cache_size = 0;
  1038d0:	c7 43 38 00 00 00 00 	movl   $0x0,0x38(%ebx)
        cpuinfo->l1_cache_line_size = 0;
  1038d7:	c7 43 3c 00 00 00 00 	movl   $0x0,0x3c(%ebx)
        break;
  1038de:	e9 a0 fe ff ff       	jmp    103783 <pcpu_init_cpu+0x163>
  1038e3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
        cpuid(0x00000002, &eax, &ebx, &ecx, &edx);
  1038e8:	89 74 24 10          	mov    %esi,0x10(%esp)
  1038ec:	8d 44 24 70          	lea    0x70(%esp),%eax
  1038f0:	89 44 24 0c          	mov    %eax,0xc(%esp)
  1038f4:	8d 44 24 6c          	lea    0x6c(%esp),%eax
  1038f8:	89 44 24 08          	mov    %eax,0x8(%esp)
  1038fc:	89 6c 24 04          	mov    %ebp,0x4(%esp)
  103900:	c7 04 24 02 00 00 00 	movl   $0x2,(%esp)
  103907:	e8 f4 1b 00 00       	call   105500 <cpuid>
        i = eax & 0x000000ff;
  10390c:	0f b6 7c 24 68       	movzbl 0x68(%esp),%edi
        while (i--)
  103911:	85 ff                	test   %edi,%edi
  103913:	74 32                	je     103947 <pcpu_init_cpu+0x327>
  103915:	8d 76 00             	lea    0x0(%esi),%esi
  103918:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10391f:	00 
            cpuid(0x00000002, &eax, &ebx, &ecx, &edx);
  103920:	89 74 24 10          	mov    %esi,0x10(%esp)
  103924:	8d 44 24 70          	lea    0x70(%esp),%eax
  103928:	89 44 24 0c          	mov    %eax,0xc(%esp)
  10392c:	8d 44 24 6c          	lea    0x6c(%esp),%eax
  103930:	89 44 24 08          	mov    %eax,0x8(%esp)
  103934:	89 6c 24 04          	mov    %ebp,0x4(%esp)
  103938:	c7 04 24 02 00 00 00 	movl   $0x2,(%esp)
  10393f:	e8 bc 1b 00 00       	call   105500 <cpuid>
        while (i--)
  103944:	4f                   	dec    %edi
  103945:	75 d9                	jne    103920 <pcpu_init_cpu+0x300>
        for (i = 0; i < 4; i++) {
  103947:	8d 44 24 78          	lea    0x78(%esp),%eax
  10394b:	89 44 24 4c          	mov    %eax,0x4c(%esp)
            for (j = 0; j < 4; j++) {
  10394f:	8b 44 24 4c          	mov    0x4c(%esp),%eax
  103953:	8b 00                	mov    (%eax),%eax
  103955:	8d 78 04             	lea    0x4(%eax),%edi
                cpuinfo->l1_cache_size = intel_cache_info[desc[j]][0];
  103958:	0f b6 10             	movzbl (%eax),%edx
            for (j = 0; j < 4; j++) {
  10395b:	40                   	inc    %eax
                cpuinfo->l1_cache_size = intel_cache_info[desc[j]][0];
  10395c:	8b 14 d5 00 e5 10 00 	mov    0x10e500(,%edx,8),%edx
  103963:	89 53 38             	mov    %edx,0x38(%ebx)
                cpuinfo->l1_cache_line_size = intel_cache_info[desc[j]][1];
  103966:	0f b6 48 ff          	movzbl -0x1(%eax),%ecx
            for (j = 0; j < 4; j++) {
  10396a:	39 f8                	cmp    %edi,%eax
                cpuinfo->l1_cache_line_size = intel_cache_info[desc[j]][1];
  10396c:	8b 0c cd 04 e5 10 00 	mov    0x10e504(,%ecx,8),%ecx
  103973:	89 4b 3c             	mov    %ecx,0x3c(%ebx)
            for (j = 0; j < 4; j++) {
  103976:	75 e0                	jne    103958 <pcpu_init_cpu+0x338>
        for (i = 0; i < 4; i++) {
  103978:	83 44 24 4c 04       	addl   $0x4,0x4c(%esp)
  10397d:	8d bc 24 88 00 00 00 	lea    0x88(%esp),%edi
  103984:	3b 7c 24 4c          	cmp    0x4c(%esp),%edi
  103988:	75 c5                	jne    10394f <pcpu_init_cpu+0x32f>
        if (cpuinfo->l1_cache_size && cpuinfo->l1_cache_line_size)
  10398a:	85 d2                	test   %edx,%edx
  10398c:	0f 85 96 00 00 00    	jne    103a28 <pcpu_init_cpu+0x408>
  103992:	31 ff                	xor    %edi,%edi
            cpuid_subleaf(0x00000004, i, &eax, &ebx, &ecx, &edx);
  103994:	89 74 24 14          	mov    %esi,0x14(%esp)
  103998:	8d 44 24 70          	lea    0x70(%esp),%eax
  10399c:	89 44 24 10          	mov    %eax,0x10(%esp)
  1039a0:	8d 44 24 6c          	lea    0x6c(%esp),%eax
  1039a4:	89 44 24 0c          	mov    %eax,0xc(%esp)
  1039a8:	89 6c 24 08          	mov    %ebp,0x8(%esp)
  1039ac:	89 7c 24 04          	mov    %edi,0x4(%esp)
  1039b0:	c7 04 24 04 00 00 00 	movl   $0x4,(%esp)
  1039b7:	e8 a4 1b 00 00       	call   105560 <cpuid_subleaf>
            if ((eax & 0xf) == 1 && ((eax & 0xe0) >> 5) == 1)
  1039bc:	8b 44 24 68          	mov    0x68(%esp),%eax
  1039c0:	25 ef 00 00 00       	and    $0xef,%eax
  1039c5:	83 f8 21             	cmp    $0x21,%eax
  1039c8:	74 6b                	je     103a35 <pcpu_init_cpu+0x415>
        for (i = 0; i < 3; i++) {
  1039ca:	47                   	inc    %edi
  1039cb:	83 ff 03             	cmp    $0x3,%edi
  1039ce:	75 c4                	jne    103994 <pcpu_init_cpu+0x374>
            KERN_WARN("Cannot determine L1 cache size.\n");
  1039d0:	c7 04 24 95 c5 10 00 	movl   $0x10c595,(%esp)
  1039d7:	b8 44 d6 10 00       	mov    $0x10d644,%eax
  1039dc:	ba 7c 00 00 00       	mov    $0x7c,%edx
  1039e1:	89 44 24 08          	mov    %eax,0x8(%esp)
  1039e5:	89 54 24 04          	mov    %edx,0x4(%esp)
  1039e9:	e8 62 0f 00 00       	call   104950 <debug_warn>
            break;
  1039ee:	e9 90 fd ff ff       	jmp    103783 <pcpu_init_cpu+0x163>
  1039f3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    else if (strncmp(cpuinfo->vendor, "AuthenticAMD", 20) == 0)
  1039f8:	8b 44 24 50          	mov    0x50(%esp),%eax
  1039fc:	b9 14 00 00 00       	mov    $0x14,%ecx
  103a01:	bf 35 c6 10 00       	mov    $0x10c635,%edi
  103a06:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  103a0a:	89 7c 24 04          	mov    %edi,0x4(%esp)
  103a0e:	89 04 24             	mov    %eax,(%esp)
  103a11:	e8 1a 0b 00 00       	call   104530 <strncmp>
  103a16:	85 c0                	test   %eax,%eax
  103a18:	0f 94 c0             	sete   %al
  103a1b:	0f b6 c0             	movzbl %al,%eax
  103a1e:	01 c0                	add    %eax,%eax
  103a20:	e9 a8 fc ff ff       	jmp    1036cd <pcpu_init_cpu+0xad>
  103a25:	8d 76 00             	lea    0x0(%esi),%esi
        if (cpuinfo->l1_cache_size && cpuinfo->l1_cache_line_size)
  103a28:	85 c9                	test   %ecx,%ecx
  103a2a:	0f 85 53 fd ff ff    	jne    103783 <pcpu_init_cpu+0x163>
  103a30:	e9 5d ff ff ff       	jmp    103992 <pcpu_init_cpu+0x372>
            (((ebx & 0xffc00000) >> 22) + 1) *  /* ways */
  103a35:	8b 7c 24 6c          	mov    0x6c(%esp),%edi
            (ecx + 1) /                         /* sets */
  103a39:	8b 54 24 70          	mov    0x70(%esp),%edx
            (((ebx & 0x00000fff)) + 1) *        /* line size */
  103a3d:	89 f8                	mov    %edi,%eax
  103a3f:	25 ff 0f 00 00       	and    $0xfff,%eax
            (ecx + 1) /                         /* sets */
  103a44:	42                   	inc    %edx
            (((ebx & 0x00000fff)) + 1) *        /* line size */
  103a45:	8d 48 01             	lea    0x1(%eax),%ecx
            (((ebx & 0xffc00000) >> 22) + 1) *  /* ways */
  103a48:	89 f8                	mov    %edi,%eax
        cpuinfo->l1_cache_line_size = ((ebx & 0x00000fff)) + 1;
  103a4a:	89 4b 3c             	mov    %ecx,0x3c(%ebx)
            (((ebx & 0xffc00000) >> 22) + 1) *  /* ways */
  103a4d:	c1 e8 16             	shr    $0x16,%eax
            (((ebx & 0x003ff000) >> 12) + 1) *  /* partitions */
  103a50:	c1 ef 0c             	shr    $0xc,%edi
            (((ebx & 0xffc00000) >> 22) + 1) *  /* ways */
  103a53:	40                   	inc    %eax
            (((ebx & 0x00000fff)) + 1) *        /* line size */
  103a54:	0f af c1             	imul   %ecx,%eax
  103a57:	0f af c2             	imul   %edx,%eax
            (((ebx & 0x003ff000) >> 12) + 1) *  /* partitions */
  103a5a:	89 fa                	mov    %edi,%edx
  103a5c:	81 e2 ff 03 00 00    	and    $0x3ff,%edx
  103a62:	42                   	inc    %edx
            (((ebx & 0x00000fff)) + 1) *        /* line size */
  103a63:	0f af c2             	imul   %edx,%eax
            (ecx + 1) /                         /* sets */
  103a66:	c1 e8 0a             	shr    $0xa,%eax
  103a69:	89 43 38             	mov    %eax,0x38(%ebx)
        break;
  103a6c:	e9 12 fd ff ff       	jmp    103783 <pcpu_init_cpu+0x163>
  103a71:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  103a78:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  103a7f:	00 

00103a80 <pcpu_ncpu>:
}
  103a80:	a1 64 29 15 00       	mov    0x152964,%eax
  103a85:	c3                   	ret
  103a86:	66 90                	xchg   %ax,%ax
  103a88:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  103a8f:	00 

00103a90 <pcpu_is_smp>:
}
  103a90:	0f b6 05 60 29 15 00 	movzbl 0x152960,%eax
  103a97:	c3                   	ret
  103a98:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  103a9f:	00 

00103aa0 <pcpu_onboot>:
{
  103aa0:	83 ec 04             	sub    $0x4,%esp
    int cpu_idx = get_pcpu_idx();
  103aa3:	e8 b8 28 00 00       	call   106360 <get_pcpu_idx>
    struct pcpuinfo *arch_info = (struct pcpuinfo *) get_pcpu_arch_info_pointer(cpu_idx);
  103aa8:	89 04 24             	mov    %eax,(%esp)
  103aab:	e8 90 29 00 00       	call   106440 <get_pcpu_arch_info_pointer>
    return (mp_inited == TRUE) ? arch_info->bsp : (get_pcpu_idx() == 0);
  103ab0:	80 3d 61 29 15 00 01 	cmpb   $0x1,0x152961
  103ab7:	75 07                	jne    103ac0 <pcpu_onboot+0x20>
  103ab9:	0f b6 40 04          	movzbl 0x4(%eax),%eax
}
  103abd:	5a                   	pop    %edx
  103abe:	c3                   	ret
  103abf:	90                   	nop
    return (mp_inited == TRUE) ? arch_info->bsp : (get_pcpu_idx() == 0);
  103ac0:	e8 9b 28 00 00       	call   106360 <get_pcpu_idx>
}
  103ac5:	5a                   	pop    %edx
    return (mp_inited == TRUE) ? arch_info->bsp : (get_pcpu_idx() == 0);
  103ac6:	85 c0                	test   %eax,%eax
  103ac8:	0f 94 c0             	sete   %al
}
  103acb:	c3                   	ret
  103acc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

00103ad0 <pcpu_cpu_lapicid>:
{
  103ad0:	83 ec 18             	sub    $0x18,%esp
  103ad3:	89 5c 24 14          	mov    %ebx,0x14(%esp)
  103ad7:	8b 5c 24 1c          	mov    0x1c(%esp),%ebx
    struct pcpuinfo *arch_info = (struct pcpuinfo *) get_pcpu_arch_info_pointer(cpu_idx);
  103adb:	89 1c 24             	mov    %ebx,(%esp)
  103ade:	e8 5d 29 00 00       	call   106440 <get_pcpu_arch_info_pointer>
    KERN_ASSERT(0 <= cpu_idx && cpu_idx < ncpu);
  103ae3:	85 db                	test   %ebx,%ebx
  103ae5:	78 08                	js     103aef <pcpu_cpu_lapicid+0x1f>
  103ae7:	3b 1d 64 29 15 00    	cmp    0x152964,%ebx
  103aed:	72 2f                	jb     103b1e <pcpu_cpu_lapicid+0x4e>
  103aef:	89 44 24 10          	mov    %eax,0x10(%esp)
  103af3:	ba 6c c3 10 00       	mov    $0x10c36c,%edx
  103af8:	b8 90 d5 10 00       	mov    $0x10d590,%eax
  103afd:	89 44 24 0c          	mov    %eax,0xc(%esp)
  103b01:	b9 ea 01 00 00       	mov    $0x1ea,%ecx
  103b06:	89 54 24 08          	mov    %edx,0x8(%esp)
  103b0a:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  103b0e:	c7 04 24 95 c5 10 00 	movl   $0x10c595,(%esp)
  103b15:	e8 16 0d 00 00       	call   104830 <debug_panic>
  103b1a:	8b 44 24 10          	mov    0x10(%esp),%eax
    return arch_info->lapicid;
  103b1e:	0f b6 00             	movzbl (%eax),%eax
}
  103b21:	8b 5c 24 14          	mov    0x14(%esp),%ebx
  103b25:	83 c4 18             	add    $0x18,%esp
  103b28:	c3                   	ret
  103b29:	66 90                	xchg   %ax,%ax
  103b2b:	66 90                	xchg   %ax,%ax
  103b2d:	66 90                	xchg   %ax,%ax
  103b2f:	90                   	nop

00103b30 <ioapicinit>:
    ioapic->reg = reg;
    ioapic->data = data;
}

void ioapicinit(void)
{
  103b30:	53                   	push   %ebx
    ioapic->reg = reg;
  103b31:	b8 01 00 00 00       	mov    $0x1,%eax
    int32_t i, maxintr;
    int32_t id __attribute__((unused));

    ioapic = (volatile struct ioapic *) IOAPIC;
  103b36:	bb 00 00 c0 fe       	mov    $0xfec00000,%ebx
    ioapic->reg = reg;
  103b3b:	31 d2                	xor    %edx,%edx
    ioapic = (volatile struct ioapic *) IOAPIC;
  103b3d:	89 1d 68 29 15 00    	mov    %ebx,0x152968
    ioapic->reg = reg;
  103b43:	a3 00 00 c0 fe       	mov    %eax,0xfec00000
    return ioapic->data;
  103b48:	a1 10 00 c0 fe       	mov    0xfec00010,%eax
    ioapic->reg = reg;
  103b4d:	89 15 00 00 c0 fe    	mov    %edx,0xfec00000
    return ioapic->data;
  103b53:	8b 15 10 00 c0 fe    	mov    0xfec00010,%edx
  103b59:	ba 20 00 00 00       	mov    $0x20,%edx
    maxintr = (ioapicread(REG_VER) >> 16) & 0xFF;
  103b5e:	c1 e8 10             	shr    $0x10,%eax
  103b61:	0f b6 c0             	movzbl %al,%eax
  103b64:	8d 5c 00 12          	lea    0x12(%eax,%eax,1),%ebx
    return ioapic->data;
  103b68:	b8 10 00 00 00       	mov    $0x10,%eax
  103b6d:	8d 76 00             	lea    0x0(%esi),%esi
    ioapic->reg = reg;
  103b70:	a3 00 00 c0 fe       	mov    %eax,0xfec00000
  103b75:	89 d1                	mov    %edx,%ecx
    id = ioapicread(REG_ID) >> 24;

    // Mark all interrupts edge-triggered, active high, disabled,
    // and not routed to any CPUs.
    for (i = 0; i <= maxintr; i++) {
  103b77:	42                   	inc    %edx
  103b78:	81 c9 00 00 01 00    	or     $0x10000,%ecx
    ioapic->data = data;
  103b7e:	89 0d 10 00 c0 fe    	mov    %ecx,0xfec00010
    ioapic->reg = reg;
  103b84:	8d 48 01             	lea    0x1(%eax),%ecx
    for (i = 0; i <= maxintr; i++) {
  103b87:	83 c0 02             	add    $0x2,%eax
    ioapic->reg = reg;
  103b8a:	89 0d 00 00 c0 fe    	mov    %ecx,0xfec00000
    ioapic->data = data;
  103b90:	31 c9                	xor    %ecx,%ecx
    for (i = 0; i <= maxintr; i++) {
  103b92:	39 d8                	cmp    %ebx,%eax
    ioapic->data = data;
  103b94:	89 0d 10 00 c0 fe    	mov    %ecx,0xfec00010
    for (i = 0; i <= maxintr; i++) {
  103b9a:	75 d4                	jne    103b70 <ioapicinit+0x40>
        ioapicwrite(REG_TABLE + 2 * i, INT_DISABLED | (T_IRQ0 + i));
        ioapicwrite(REG_TABLE + 2 * i + 1, 0);
    }
}
  103b9c:	5b                   	pop    %ebx
  103b9d:	c3                   	ret
  103b9e:	66 90                	xchg   %ax,%ax

00103ba0 <ioapicenable>:

void ioapicenable(int irq, int cpunum)
{
  103ba0:	8b 44 24 04          	mov    0x4(%esp),%eax
    // Mark interrupt edge-triggered, active high,
    // enabled, and routed to the given cpunum,
    // which happens to be that cpu's APIC ID.
    ioapicwrite(REG_TABLE + 2 * irq, T_IRQ0 + irq);
  103ba4:	8d 48 20             	lea    0x20(%eax),%ecx
  103ba7:	8d 54 00 10          	lea    0x10(%eax,%eax,1),%edx
    ioapic->reg = reg;
  103bab:	a1 68 29 15 00       	mov    0x152968,%eax
  103bb0:	89 10                	mov    %edx,(%eax)
    ioapicwrite(REG_TABLE + 2 * irq + 1, cpunum << 24);
  103bb2:	42                   	inc    %edx
    ioapic->data = data;
  103bb3:	89 48 10             	mov    %ecx,0x10(%eax)
    ioapicwrite(REG_TABLE + 2 * irq + 1, cpunum << 24);
  103bb6:	8b 4c 24 08          	mov    0x8(%esp),%ecx
    ioapic->reg = reg;
  103bba:	89 10                	mov    %edx,(%eax)
    ioapicwrite(REG_TABLE + 2 * irq + 1, cpunum << 24);
  103bbc:	c1 e1 18             	shl    $0x18,%ecx
    ioapic->data = data;
  103bbf:	89 48 10             	mov    %ecx,0x10(%eax)
}
  103bc2:	c3                   	ret
  103bc3:	66 90                	xchg   %ax,%ax
  103bc5:	66 90                	xchg   %ax,%ax
  103bc7:	66 90                	xchg   %ax,%ax
  103bc9:	66 90                	xchg   %ax,%ax
  103bcb:	66 90                	xchg   %ax,%ax
  103bcd:	66 90                	xchg   %ax,%ax
  103bcf:	90                   	nop

00103bd0 <picenable>:
    outb(IO_PIC1 + 1, mask);
    outb(IO_PIC2 + 1, mask >> 8);
}

void picenable(int32_t irq)
{
  103bd0:	83 ec 0c             	sub    $0xc,%esp
  103bd3:	89 5c 24 08          	mov    %ebx,0x8(%esp)
    picsetmask(irqmask & ~(1 << irq));
  103bd7:	8b 4c 24 10          	mov    0x10(%esp),%ecx
  103bdb:	bb fe ff ff ff       	mov    $0xfffffffe,%ebx
    outb(IO_PIC1 + 1, mask);
  103be0:	c7 04 24 21 00 00 00 	movl   $0x21,(%esp)
    picsetmask(irqmask & ~(1 << irq));
  103be7:	0f b7 05 08 43 11 00 	movzwl 0x114308,%eax
  103bee:	d3 c3                	rol    %cl,%ebx
  103bf0:	21 c3                	and    %eax,%ebx
  103bf2:	0f b7 db             	movzwl %bx,%ebx
    irqmask = mask;
  103bf5:	66 89 1d 08 43 11 00 	mov    %bx,0x114308
    outb(IO_PIC1 + 1, mask);
  103bfc:	0f b6 c3             	movzbl %bl,%eax
    outb(IO_PIC2 + 1, mask >> 8);
  103bff:	0f b6 df             	movzbl %bh,%ebx
    outb(IO_PIC1 + 1, mask);
  103c02:	89 44 24 04          	mov    %eax,0x4(%esp)
    outb(IO_PIC2 + 1, mask >> 8);
  103c06:	0f b6 db             	movzbl %bl,%ebx
    outb(IO_PIC1 + 1, mask);
  103c09:	e8 92 1a 00 00       	call   1056a0 <outb>
    outb(IO_PIC2 + 1, mask >> 8);
  103c0e:	89 5c 24 04          	mov    %ebx,0x4(%esp)
  103c12:	c7 04 24 a1 00 00 00 	movl   $0xa1,(%esp)
  103c19:	e8 82 1a 00 00       	call   1056a0 <outb>
}
  103c1e:	8b 5c 24 08          	mov    0x8(%esp),%ebx
  103c22:	83 c4 0c             	add    $0xc,%esp
  103c25:	c3                   	ret
  103c26:	66 90                	xchg   %ax,%ax
  103c28:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  103c2f:	00 

00103c30 <picinit>:

// Initialize the 8259A interrupt controllers.
void picinit(void)
{
  103c30:	83 ec 0c             	sub    $0xc,%esp
    // mask all interrupts
    outb(IO_PIC1 + 1, 0xFF);
  103c33:	b8 ff 00 00 00       	mov    $0xff,%eax
  103c38:	89 44 24 04          	mov    %eax,0x4(%esp)
  103c3c:	c7 04 24 21 00 00 00 	movl   $0x21,(%esp)
  103c43:	e8 58 1a 00 00       	call   1056a0 <outb>
    outb(IO_PIC2 + 1, 0xFF);
  103c48:	ba ff 00 00 00       	mov    $0xff,%edx
  103c4d:	89 54 24 04          	mov    %edx,0x4(%esp)
  103c51:	c7 04 24 a1 00 00 00 	movl   $0xa1,(%esp)
  103c58:	e8 43 1a 00 00       	call   1056a0 <outb>

    // ICW1: 0001g0hi
    //    g: 0 = edge triggering, 1 = level triggering
    //    h: 0 = cascaded PICs, 1 = master only
    //    i: 0 = no ICW4, 1 = ICW4 required
    outb(IO_PIC1, 0x11);
  103c5d:	b9 11 00 00 00       	mov    $0x11,%ecx
  103c62:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  103c66:	c7 04 24 20 00 00 00 	movl   $0x20,(%esp)
  103c6d:	e8 2e 1a 00 00       	call   1056a0 <outb>

    // ICW2: Vector offset
    outb(IO_PIC1 + 1, T_IRQ0);
  103c72:	b8 20 00 00 00       	mov    $0x20,%eax
  103c77:	89 44 24 04          	mov    %eax,0x4(%esp)
  103c7b:	c7 04 24 21 00 00 00 	movl   $0x21,(%esp)
  103c82:	e8 19 1a 00 00       	call   1056a0 <outb>

    // ICW3: (master PIC) bit mask of IR lines connected to slaves
    //       (slave PIC) 3-bit # of slave's connection to master
    outb(IO_PIC1 + 1, 1 << IRQ_SLAVE);
  103c87:	b8 04 00 00 00       	mov    $0x4,%eax
  103c8c:	89 44 24 04          	mov    %eax,0x4(%esp)
  103c90:	c7 04 24 21 00 00 00 	movl   $0x21,(%esp)
  103c97:	e8 04 1a 00 00       	call   1056a0 <outb>
    //    m: 0 = slave PIC, 1 = master PIC
    //       (ignored when b is 0, as the master/slave role
    //       can be hardwired).
    //    a: 1 = Automatic EOI mode
    //    p: 0 = MCS-80/85 mode, 1 = intel x86 mode
    outb(IO_PIC1 + 1, 0x3);
  103c9c:	b8 03 00 00 00       	mov    $0x3,%eax
  103ca1:	89 44 24 04          	mov    %eax,0x4(%esp)
  103ca5:	c7 04 24 21 00 00 00 	movl   $0x21,(%esp)
  103cac:	e8 ef 19 00 00       	call   1056a0 <outb>

    // Set up slave (8259A-2)
    outb(IO_PIC2, 0x11);            // ICW1
  103cb1:	b8 11 00 00 00       	mov    $0x11,%eax
  103cb6:	89 44 24 04          	mov    %eax,0x4(%esp)
  103cba:	c7 04 24 a0 00 00 00 	movl   $0xa0,(%esp)
  103cc1:	e8 da 19 00 00       	call   1056a0 <outb>
    outb(IO_PIC2 + 1, T_IRQ0 + 8);  // ICW2
  103cc6:	b8 28 00 00 00       	mov    $0x28,%eax
  103ccb:	89 44 24 04          	mov    %eax,0x4(%esp)
  103ccf:	c7 04 24 a1 00 00 00 	movl   $0xa1,(%esp)
  103cd6:	e8 c5 19 00 00       	call   1056a0 <outb>
    outb(IO_PIC2 + 1, IRQ_SLAVE);   // ICW3
  103cdb:	ba 02 00 00 00       	mov    $0x2,%edx
  103ce0:	89 54 24 04          	mov    %edx,0x4(%esp)
  103ce4:	c7 04 24 a1 00 00 00 	movl   $0xa1,(%esp)
  103ceb:	e8 b0 19 00 00       	call   1056a0 <outb>
    // NB Automatic EOI mode doesn't tend to work on the slave.
    // Linux source code says it's "to be investigated".
    outb(IO_PIC2 + 1, 0x3);         // ICW4
  103cf0:	b9 03 00 00 00       	mov    $0x3,%ecx
  103cf5:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  103cf9:	c7 04 24 a1 00 00 00 	movl   $0xa1,(%esp)
  103d00:	e8 9b 19 00 00       	call   1056a0 <outb>

    // OCW3: 0ef01prs
    //   ef: 0x = NOP, 10 = clear specific mask, 11 = set specific mask
    //    p: 0 = no polling, 1 = polling mode
    //   rs: 0x = NOP, 10 = read IRR, 11 = read ISR
    outb(IO_PIC1, 0x68);  // clear specific mask
  103d05:	b8 68 00 00 00       	mov    $0x68,%eax
  103d0a:	89 44 24 04          	mov    %eax,0x4(%esp)
  103d0e:	c7 04 24 20 00 00 00 	movl   $0x20,(%esp)
  103d15:	e8 86 19 00 00       	call   1056a0 <outb>
    outb(IO_PIC1, 0x0a);  // read IRR by default
  103d1a:	b8 0a 00 00 00       	mov    $0xa,%eax
  103d1f:	89 44 24 04          	mov    %eax,0x4(%esp)
  103d23:	c7 04 24 20 00 00 00 	movl   $0x20,(%esp)
  103d2a:	e8 71 19 00 00       	call   1056a0 <outb>

    outb(IO_PIC2, 0x68);  // OCW3
  103d2f:	b8 68 00 00 00       	mov    $0x68,%eax
  103d34:	89 44 24 04          	mov    %eax,0x4(%esp)
  103d38:	c7 04 24 a0 00 00 00 	movl   $0xa0,(%esp)
  103d3f:	e8 5c 19 00 00       	call   1056a0 <outb>
    outb(IO_PIC2, 0x0a);  // OCW3
  103d44:	b8 0a 00 00 00       	mov    $0xa,%eax
  103d49:	89 44 24 04          	mov    %eax,0x4(%esp)
  103d4d:	c7 04 24 a0 00 00 00 	movl   $0xa0,(%esp)
  103d54:	e8 47 19 00 00       	call   1056a0 <outb>

    if (irqmask != 0xFFFF)
  103d59:	0f b7 05 08 43 11 00 	movzwl 0x114308,%eax
  103d60:	3d ff ff 00 00       	cmp    $0xffff,%eax
  103d65:	74 31                	je     103d98 <picinit+0x168>
    outb(IO_PIC1 + 1, mask);
  103d67:	c7 04 24 21 00 00 00 	movl   $0x21,(%esp)
  103d6e:	0f b6 d0             	movzbl %al,%edx
  103d71:	89 54 24 04          	mov    %edx,0x4(%esp)
  103d75:	89 44 24 08          	mov    %eax,0x8(%esp)
  103d79:	e8 22 19 00 00       	call   1056a0 <outb>
    outb(IO_PIC2 + 1, mask >> 8);
  103d7e:	8b 44 24 08          	mov    0x8(%esp),%eax
  103d82:	c7 04 24 a1 00 00 00 	movl   $0xa1,(%esp)
  103d89:	0f b6 c4             	movzbl %ah,%eax
  103d8c:	0f b6 c0             	movzbl %al,%eax
  103d8f:	89 44 24 04          	mov    %eax,0x4(%esp)
  103d93:	e8 08 19 00 00       	call   1056a0 <outb>
        picsetmask(irqmask);
}
  103d98:	83 c4 0c             	add    $0xc,%esp
  103d9b:	c3                   	ret
  103d9c:	66 90                	xchg   %ax,%ax
  103d9e:	66 90                	xchg   %ax,%ax

00103da0 <ide_start>:

/**
 * Start the request for b.  Caller must hold ide_lk.
 */
static void ide_start(struct buf *b)
{
  103da0:	83 ec 10             	sub    $0x10,%esp
    if (b == 0)
  103da3:	85 c0                	test   %eax,%eax
{
  103da5:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
  103da9:	89 c3                	mov    %eax,%ebx
    if (b == 0)
  103dab:	0f 84 0f 01 00 00    	je     103ec0 <ide_start+0x120>
  103db1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  103db8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  103dbf:	00 
    while (((r = inb(0x1f7)) & (IDE_BSY | IDE_DRDY)) != IDE_DRDY);
  103dc0:	c7 04 24 f7 01 00 00 	movl   $0x1f7,(%esp)
  103dc7:	e8 a4 18 00 00       	call   105670 <inb>
  103dcc:	24 c0                	and    $0xc0,%al
  103dce:	3c 40                	cmp    $0x40,%al
  103dd0:	75 ee                	jne    103dc0 <ide_start+0x20>
        KERN_PANIC("ide_start");

    ide_wait(0);
    outb(0x3f6, 0);  // generate interrupt
  103dd2:	c7 04 24 f6 03 00 00 	movl   $0x3f6,(%esp)
  103dd9:	31 c0                	xor    %eax,%eax
  103ddb:	89 44 24 04          	mov    %eax,0x4(%esp)
  103ddf:	e8 bc 18 00 00       	call   1056a0 <outb>
    outb(0x1f2, 1);  // number of sectors
  103de4:	b8 01 00 00 00       	mov    $0x1,%eax
  103de9:	89 44 24 04          	mov    %eax,0x4(%esp)
  103ded:	c7 04 24 f2 01 00 00 	movl   $0x1f2,(%esp)
  103df4:	e8 a7 18 00 00       	call   1056a0 <outb>
    outb(0x1f3, b->sector & 0xff);
  103df9:	0f b6 43 08          	movzbl 0x8(%ebx),%eax
  103dfd:	c7 04 24 f3 01 00 00 	movl   $0x1f3,(%esp)
  103e04:	89 44 24 04          	mov    %eax,0x4(%esp)
  103e08:	e8 93 18 00 00       	call   1056a0 <outb>
    outb(0x1f4, (b->sector >> 8) & 0xff);
  103e0d:	0f b6 43 09          	movzbl 0x9(%ebx),%eax
  103e11:	c7 04 24 f4 01 00 00 	movl   $0x1f4,(%esp)
  103e18:	89 44 24 04          	mov    %eax,0x4(%esp)
  103e1c:	e8 7f 18 00 00       	call   1056a0 <outb>
    outb(0x1f5, (b->sector >> 16) & 0xff);
  103e21:	0f b6 43 0a          	movzbl 0xa(%ebx),%eax
  103e25:	c7 04 24 f5 01 00 00 	movl   $0x1f5,(%esp)
  103e2c:	89 44 24 04          	mov    %eax,0x4(%esp)
  103e30:	e8 6b 18 00 00       	call   1056a0 <outb>
    outb(0x1f6, 0xe0 | ((b->dev & 1) << 4) | ((b->sector >> 24) & 0x0f));
  103e35:	0f b6 43 04          	movzbl 0x4(%ebx),%eax
  103e39:	0f b6 53 0b          	movzbl 0xb(%ebx),%edx
  103e3d:	c7 04 24 f6 01 00 00 	movl   $0x1f6,(%esp)
  103e44:	c0 e0 04             	shl    $0x4,%al
  103e47:	80 e2 0f             	and    $0xf,%dl
  103e4a:	24 10                	and    $0x10,%al
  103e4c:	08 d0                	or     %dl,%al
  103e4e:	0c e0                	or     $0xe0,%al
  103e50:	0f b6 c0             	movzbl %al,%eax
  103e53:	89 44 24 04          	mov    %eax,0x4(%esp)
  103e57:	e8 44 18 00 00       	call   1056a0 <outb>
    if (b->flags & B_DIRTY) {
  103e5c:	f6 03 04             	testb  $0x4,(%ebx)
  103e5f:	74 3f                	je     103ea0 <ide_start+0x100>
        outb(0x1f7, IDE_CMD_WRITE);
  103e61:	c7 04 24 f7 01 00 00 	movl   $0x1f7,(%esp)
  103e68:	ba 30 00 00 00       	mov    $0x30,%edx
        outsl(0x1f0, b->data, 512 / 4);
  103e6d:	83 c3 18             	add    $0x18,%ebx
        outb(0x1f7, IDE_CMD_WRITE);
  103e70:	89 54 24 04          	mov    %edx,0x4(%esp)
  103e74:	e8 27 18 00 00       	call   1056a0 <outb>
        outsl(0x1f0, b->data, 512 / 4);
  103e79:	b9 80 00 00 00       	mov    $0x80,%ecx
  103e7e:	89 5c 24 04          	mov    %ebx,0x4(%esp)
  103e82:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  103e86:	c7 04 24 f0 01 00 00 	movl   $0x1f0,(%esp)
  103e8d:	e8 3e 18 00 00       	call   1056d0 <outsl>
    } else {
        outb(0x1f7, IDE_CMD_READ);
    }
}
  103e92:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
  103e96:	83 c4 10             	add    $0x10,%esp
  103e99:	c3                   	ret
  103e9a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
        outb(0x1f7, IDE_CMD_READ);
  103ea0:	c7 04 24 f7 01 00 00 	movl   $0x1f7,(%esp)
  103ea7:	b8 20 00 00 00       	mov    $0x20,%eax
  103eac:	89 44 24 04          	mov    %eax,0x4(%esp)
  103eb0:	e8 eb 17 00 00       	call   1056a0 <outb>
}
  103eb5:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
  103eb9:	83 c4 10             	add    $0x10,%esp
  103ebc:	c3                   	ret
  103ebd:	8d 76 00             	lea    0x0(%esi),%esi
        KERN_PANIC("ide_start");
  103ec0:	c7 04 24 4c c6 10 00 	movl   $0x10c64c,(%esp)
  103ec7:	b8 42 c6 10 00       	mov    $0x10c642,%eax
  103ecc:	89 44 24 08          	mov    %eax,0x8(%esp)
  103ed0:	b8 3e 00 00 00       	mov    $0x3e,%eax
  103ed5:	89 44 24 04          	mov    %eax,0x4(%esp)
  103ed9:	e8 52 09 00 00       	call   104830 <debug_panic>
    while (((r = inb(0x1f7)) & (IDE_BSY | IDE_DRDY)) != IDE_DRDY);
  103ede:	e9 dd fe ff ff       	jmp    103dc0 <ide_start+0x20>
  103ee3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  103ee8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  103eef:	00 

00103ef0 <ide_init>:
{
  103ef0:	83 ec 0c             	sub    $0xc,%esp
    spinlock_init(&ide_lk);
  103ef3:	c7 04 24 74 29 15 00 	movl   $0x152974,(%esp)
{
  103efa:	89 5c 24 08          	mov    %ebx,0x8(%esp)
    spinlock_init(&ide_lk);
  103efe:	e8 0d 21 00 00       	call   106010 <spinlock_init>
    picenable(IRQ_IDE1);
  103f03:	c7 04 24 0e 00 00 00 	movl   $0xe,(%esp)
  103f0a:	e8 c1 fc ff ff       	call   103bd0 <picenable>
    ioapicenable(IRQ_IDE1, pcpu_ncpu() - 1);
  103f0f:	e8 6c fb ff ff       	call   103a80 <pcpu_ncpu>
  103f14:	c7 04 24 0e 00 00 00 	movl   $0xe,(%esp)
  103f1b:	48                   	dec    %eax
  103f1c:	89 44 24 04          	mov    %eax,0x4(%esp)
  103f20:	e8 7b fc ff ff       	call   103ba0 <ioapicenable>
    while (((r = inb(0x1f7)) & (IDE_BSY | IDE_DRDY)) != IDE_DRDY);
  103f25:	8d 76 00             	lea    0x0(%esi),%esi
  103f28:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  103f2f:	00 
  103f30:	c7 04 24 f7 01 00 00 	movl   $0x1f7,(%esp)
  103f37:	e8 34 17 00 00       	call   105670 <inb>
  103f3c:	24 c0                	and    $0xc0,%al
  103f3e:	3c 40                	cmp    $0x40,%al
  103f40:	75 ee                	jne    103f30 <ide_init+0x40>
    outb(0x1f6, 0xe0 | (1 << 4));
  103f42:	c7 04 24 f6 01 00 00 	movl   $0x1f6,(%esp)
  103f49:	b9 f0 00 00 00       	mov    $0xf0,%ecx
  103f4e:	bb e8 03 00 00       	mov    $0x3e8,%ebx
  103f53:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  103f57:	e8 44 17 00 00       	call   1056a0 <outb>
    for (i = 0; i < 1000; i++) {
  103f5c:	eb 05                	jmp    103f63 <ide_init+0x73>
  103f5e:	66 90                	xchg   %ax,%ax
  103f60:	4b                   	dec    %ebx
  103f61:	74 1b                	je     103f7e <ide_init+0x8e>
        if (inb(0x1f7) != 0) {
  103f63:	c7 04 24 f7 01 00 00 	movl   $0x1f7,(%esp)
  103f6a:	e8 01 17 00 00       	call   105670 <inb>
  103f6f:	84 c0                	test   %al,%al
  103f71:	74 ed                	je     103f60 <ide_init+0x70>
            havedisk1 = 1;
  103f73:	ba 01 00 00 00       	mov    $0x1,%edx
  103f78:	89 15 6c 29 15 00    	mov    %edx,0x15296c
    outb(0x1f6, 0xe0 | (0 << 4));
  103f7e:	c7 04 24 f6 01 00 00 	movl   $0x1f6,(%esp)
  103f85:	b8 e0 00 00 00       	mov    $0xe0,%eax
  103f8a:	89 44 24 04          	mov    %eax,0x4(%esp)
  103f8e:	e8 0d 17 00 00       	call   1056a0 <outb>
}
  103f93:	8b 5c 24 08          	mov    0x8(%esp),%ebx
  103f97:	83 c4 0c             	add    $0xc,%esp
  103f9a:	c3                   	ret
  103f9b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

00103fa0 <ide_intr>:

/**
 * Interrupt handler.
 */
void ide_intr(void)
{
  103fa0:	83 ec 10             	sub    $0x10,%esp
    struct buf *b;

    // First queued buffer is the active request.
    spinlock_acquire(&ide_lk);
  103fa3:	c7 04 24 74 29 15 00 	movl   $0x152974,(%esp)
{
  103faa:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
    spinlock_acquire(&ide_lk);
  103fae:	e8 ed 20 00 00       	call   1060a0 <spinlock_acquire>
    if ((b = idequeue) == 0) {
  103fb3:	8b 1d 70 29 15 00    	mov    0x152970,%ebx
  103fb9:	85 db                	test   %ebx,%ebx
  103fbb:	0f 84 87 00 00 00    	je     104048 <ide_intr+0xa8>
        spinlock_release(&ide_lk);
        KERN_INFO("spurious IDE interrupt\n");
        return;
    }
    idequeue = b->qnext;
  103fc1:	8b 43 14             	mov    0x14(%ebx),%eax
  103fc4:	a3 70 29 15 00       	mov    %eax,0x152970

    // Read data if needed.
    if (!(b->flags & B_DIRTY) && ide_wait(1) >= 0)
  103fc9:	8b 03                	mov    (%ebx),%eax
  103fcb:	a8 04                	test   $0x4,%al
  103fcd:	74 39                	je     104008 <ide_intr+0x68>
        insl(0x1f0, b->data, 512 / 4);

    // Wake process waiting for this buf.
    b->flags |= B_VALID;
    b->flags &= ~B_DIRTY;
  103fcf:	83 e0 fb             	and    $0xfffffffb,%eax
  103fd2:	83 c8 02             	or     $0x2,%eax
  103fd5:	89 03                	mov    %eax,(%ebx)
    thread_wakeup(b);
  103fd7:	89 1c 24             	mov    %ebx,(%esp)
  103fda:	e8 91 49 00 00       	call   108970 <thread_wakeup>

    // Start disk on next buf in queue.
    if (idequeue != 0)
  103fdf:	a1 70 29 15 00       	mov    0x152970,%eax
  103fe4:	85 c0                	test   %eax,%eax
  103fe6:	74 05                	je     103fed <ide_intr+0x4d>
        ide_start(idequeue);
  103fe8:	e8 b3 fd ff ff       	call   103da0 <ide_start>

    spinlock_release(&ide_lk);
  103fed:	c7 04 24 74 29 15 00 	movl   $0x152974,(%esp)
  103ff4:	e8 27 21 00 00       	call   106120 <spinlock_release>
}
  103ff9:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
  103ffd:	83 c4 10             	add    $0x10,%esp
  104000:	c3                   	ret
  104001:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    while (((r = inb(0x1f7)) & (IDE_BSY | IDE_DRDY)) != IDE_DRDY);
  104008:	c7 04 24 f7 01 00 00 	movl   $0x1f7,(%esp)
  10400f:	e8 5c 16 00 00       	call   105670 <inb>
  104014:	88 c2                	mov    %al,%dl
  104016:	80 e2 c0             	and    $0xc0,%dl
  104019:	80 fa 40             	cmp    $0x40,%dl
  10401c:	75 ea                	jne    104008 <ide_intr+0x68>
    if (checkerr && (r & (IDE_DF | IDE_ERR)) != 0)
  10401e:	a8 21                	test   $0x21,%al
  104020:	75 1c                	jne    10403e <ide_intr+0x9e>
        insl(0x1f0, b->data, 512 / 4);
  104022:	c7 04 24 f0 01 00 00 	movl   $0x1f0,(%esp)
  104029:	b8 80 00 00 00       	mov    $0x80,%eax
  10402e:	89 44 24 08          	mov    %eax,0x8(%esp)
  104032:	8d 43 18             	lea    0x18(%ebx),%eax
  104035:	89 44 24 04          	mov    %eax,0x4(%esp)
  104039:	e8 42 16 00 00       	call   105680 <insl>
    b->flags |= B_VALID;
  10403e:	8b 03                	mov    (%ebx),%eax
  104040:	eb 8d                	jmp    103fcf <ide_intr+0x2f>
  104042:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
        spinlock_release(&ide_lk);
  104048:	c7 04 24 74 29 15 00 	movl   $0x152974,(%esp)
  10404f:	e8 cc 20 00 00       	call   106120 <spinlock_release>
        KERN_INFO("spurious IDE interrupt\n");
  104054:	c7 04 24 60 c6 10 00 	movl   $0x10c660,(%esp)
  10405b:	e8 40 07 00 00       	call   1047a0 <debug_info>
        return;
  104060:	eb 97                	jmp    103ff9 <ide_intr+0x59>
  104062:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  104068:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10406f:	00 

00104070 <ide_rw>:
 * Sync buf with disk.
 * If B_DIRTY is set, write buf to disk, clear B_DIRTY, set B_VALID.
 * Else if B_VALID is not set, read buf from disk, set B_VALID.
 */
void ide_rw(struct buf *b)
{
  104070:	83 ec 10             	sub    $0x10,%esp
  104073:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
  104077:	8b 5c 24 14          	mov    0x14(%esp),%ebx
    struct buf **pp;

    if (!(b->flags & B_BUSY))
  10407b:	8b 03                	mov    (%ebx),%eax
  10407d:	a8 01                	test   $0x1,%al
  10407f:	0f 84 ab 00 00 00    	je     104130 <ide_rw+0xc0>
        KERN_PANIC("ide_rw: buf not busy");
    if ((b->flags & (B_VALID | B_DIRTY)) == B_VALID)
  104085:	83 e0 06             	and    $0x6,%eax
  104088:	83 f8 02             	cmp    $0x2,%eax
  10408b:	0f 84 cb 00 00 00    	je     10415c <ide_rw+0xec>
        KERN_PANIC("ide_rw: nothing to do");
    if (b->dev != 0 && !havedisk1)
  104091:	8b 43 04             	mov    0x4(%ebx),%eax
  104094:	85 c0                	test   %eax,%eax
  104096:	74 0d                	je     1040a5 <ide_rw+0x35>
  104098:	a1 6c 29 15 00       	mov    0x15296c,%eax
  10409d:	85 c0                	test   %eax,%eax
  10409f:	0f 84 db 00 00 00    	je     104180 <ide_rw+0x110>
        KERN_PANIC("ide_rw: ide disk 1 not present");

    spinlock_acquire(&ide_lk);
  1040a5:	c7 04 24 74 29 15 00 	movl   $0x152974,(%esp)
  1040ac:	e8 ef 1f 00 00       	call   1060a0 <spinlock_acquire>

    // Append b to idequeue.
    b->qnext = 0;
    for (pp = &idequeue; *pp; pp = &(*pp)->qnext)
  1040b1:	a1 70 29 15 00       	mov    0x152970,%eax
    b->qnext = 0;
  1040b6:	c7 43 14 00 00 00 00 	movl   $0x0,0x14(%ebx)
    for (pp = &idequeue; *pp; pp = &(*pp)->qnext)
  1040bd:	85 c0                	test   %eax,%eax
  1040bf:	0f 84 f3 00 00 00    	je     1041b8 <ide_rw+0x148>
  1040c5:	8d 76 00             	lea    0x0(%esi),%esi
  1040c8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1040cf:	00 
  1040d0:	89 c2                	mov    %eax,%edx
  1040d2:	8b 40 14             	mov    0x14(%eax),%eax
  1040d5:	85 c0                	test   %eax,%eax
  1040d7:	75 f7                	jne    1040d0 <ide_rw+0x60>
  1040d9:	83 c2 14             	add    $0x14,%edx
        ;
    *pp = b;
  1040dc:	89 1a                	mov    %ebx,(%edx)

    // Start disk if necessary.
    if (idequeue == b)
  1040de:	39 1d 70 29 15 00    	cmp    %ebx,0x152970
  1040e4:	0f 84 be 00 00 00    	je     1041a8 <ide_rw+0x138>
        ide_start(b);

    // Wait for request to finish.
    while ((b->flags & (B_VALID | B_DIRTY)) != B_VALID) {
  1040ea:	8b 03                	mov    (%ebx),%eax
  1040ec:	83 e0 06             	and    $0x6,%eax
  1040ef:	83 f8 02             	cmp    $0x2,%eax
  1040f2:	74 27                	je     10411b <ide_rw+0xab>
  1040f4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  1040f8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1040ff:	00 
        thread_sleep(b, &ide_lk);
  104100:	89 1c 24             	mov    %ebx,(%esp)
  104103:	ba 74 29 15 00       	mov    $0x152974,%edx
  104108:	89 54 24 04          	mov    %edx,0x4(%esp)
  10410c:	e8 2f 48 00 00       	call   108940 <thread_sleep>
    while ((b->flags & (B_VALID | B_DIRTY)) != B_VALID) {
  104111:	8b 03                	mov    (%ebx),%eax
  104113:	83 e0 06             	and    $0x6,%eax
  104116:	83 f8 02             	cmp    $0x2,%eax
  104119:	75 e5                	jne    104100 <ide_rw+0x90>
    }

    spinlock_release(&ide_lk);
}
  10411b:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
    spinlock_release(&ide_lk);
  10411f:	b8 74 29 15 00       	mov    $0x152974,%eax
  104124:	89 44 24 14          	mov    %eax,0x14(%esp)
}
  104128:	83 c4 10             	add    $0x10,%esp
    spinlock_release(&ide_lk);
  10412b:	e9 f0 1f 00 00       	jmp    106120 <spinlock_release>
        KERN_PANIC("ide_rw: buf not busy");
  104130:	c7 04 24 4c c6 10 00 	movl   $0x10c64c,(%esp)
  104137:	ba 78 c6 10 00       	mov    $0x10c678,%edx
  10413c:	b9 79 00 00 00       	mov    $0x79,%ecx
  104141:	89 54 24 08          	mov    %edx,0x8(%esp)
  104145:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  104149:	e8 e2 06 00 00       	call   104830 <debug_panic>
    if ((b->flags & (B_VALID | B_DIRTY)) == B_VALID)
  10414e:	8b 03                	mov    (%ebx),%eax
  104150:	83 e0 06             	and    $0x6,%eax
  104153:	83 f8 02             	cmp    $0x2,%eax
  104156:	0f 85 35 ff ff ff    	jne    104091 <ide_rw+0x21>
        KERN_PANIC("ide_rw: nothing to do");
  10415c:	c7 04 24 4c c6 10 00 	movl   $0x10c64c,(%esp)
  104163:	b8 8d c6 10 00       	mov    $0x10c68d,%eax
  104168:	89 44 24 08          	mov    %eax,0x8(%esp)
  10416c:	b8 7b 00 00 00       	mov    $0x7b,%eax
  104171:	89 44 24 04          	mov    %eax,0x4(%esp)
  104175:	e8 b6 06 00 00       	call   104830 <debug_panic>
  10417a:	e9 12 ff ff ff       	jmp    104091 <ide_rw+0x21>
  10417f:	90                   	nop
        KERN_PANIC("ide_rw: ide disk 1 not present");
  104180:	c7 04 24 4c c6 10 00 	movl   $0x10c64c,(%esp)
  104187:	b9 68 d6 10 00       	mov    $0x10d668,%ecx
  10418c:	b8 7d 00 00 00       	mov    $0x7d,%eax
  104191:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  104195:	89 44 24 04          	mov    %eax,0x4(%esp)
  104199:	e8 92 06 00 00       	call   104830 <debug_panic>
  10419e:	e9 02 ff ff ff       	jmp    1040a5 <ide_rw+0x35>
  1041a3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
        ide_start(b);
  1041a8:	89 d8                	mov    %ebx,%eax
  1041aa:	e8 f1 fb ff ff       	call   103da0 <ide_start>
  1041af:	90                   	nop
  1041b0:	e9 35 ff ff ff       	jmp    1040ea <ide_rw+0x7a>
  1041b5:	8d 76 00             	lea    0x0(%esi),%esi
    for (pp = &idequeue; *pp; pp = &(*pp)->qnext)
  1041b8:	ba 70 29 15 00       	mov    $0x152970,%edx
  1041bd:	e9 1a ff ff ff       	jmp    1040dc <ide_rw+0x6c>
  1041c2:	66 90                	xchg   %ax,%ax
  1041c4:	66 90                	xchg   %ax,%ax
  1041c6:	66 90                	xchg   %ax,%ax
  1041c8:	66 90                	xchg   %ax,%ax
  1041ca:	66 90                	xchg   %ax,%ax
  1041cc:	66 90                	xchg   %ax,%ax
  1041ce:	66 90                	xchg   %ax,%ax

001041d0 <detect_kvm>:
}

#define CPUID_FEATURE_HYPERVISOR	(1<<31) /* Running on a hypervisor */

int detect_kvm(void)
{
  1041d0:	83 ec 28             	sub    $0x28,%esp
	__asm __volatile("cpuid"
  1041d3:	b8 01 00 00 00       	mov    $0x1,%eax
{
  1041d8:	89 5c 24 24          	mov    %ebx,0x24(%esp)
	__asm __volatile("cpuid"
  1041dc:	31 c9                	xor    %ecx,%ecx
  1041de:	0f a2                	cpuid
	uint32_t eax;

	if (cpu_has (CPUID_FEATURE_HYPERVISOR))
  1041e0:	f6 c2 01             	test   $0x1,%dl
  1041e3:	75 0b                	jne    1041f0 <detect_kvm+0x20>
		{
			return 1;
		}
	}
	return 0;
}
  1041e5:	8b 5c 24 24          	mov    0x24(%esp),%ebx
	return 0;
  1041e9:	31 c0                	xor    %eax,%eax
}
  1041eb:	83 c4 28             	add    $0x28,%esp
  1041ee:	c3                   	ret
  1041ef:	90                   	nop
		cpuid (CPUID_KVM_SIGNATURE, &eax, &hyper_vendor_id[0],
  1041f0:	c7 04 24 00 00 00 40 	movl   $0x40000000,(%esp)
  1041f7:	8d 54 24 20          	lea    0x20(%esp),%edx
  1041fb:	89 54 24 10          	mov    %edx,0x10(%esp)
  1041ff:	8d 54 24 1c          	lea    0x1c(%esp),%edx
  104203:	89 54 24 0c          	mov    %edx,0xc(%esp)
  104207:	8d 44 24 18          	lea    0x18(%esp),%eax
  10420b:	89 44 24 08          	mov    %eax,0x8(%esp)
  10420f:	8d 54 24 14          	lea    0x14(%esp),%edx
  104213:	89 54 24 04          	mov    %edx,0x4(%esp)
  104217:	e8 e4 12 00 00       	call   105500 <cpuid>
		if (!strncmp ("KVMKVMKVM", (const char *) hyper_vendor_id, 9))
  10421c:	b8 09 00 00 00       	mov    $0x9,%eax
  104221:	89 44 24 08          	mov    %eax,0x8(%esp)
  104225:	8d 44 24 18          	lea    0x18(%esp),%eax
  104229:	89 44 24 04          	mov    %eax,0x4(%esp)
  10422d:	c7 04 24 a3 c6 10 00 	movl   $0x10c6a3,(%esp)
  104234:	e8 f7 02 00 00       	call   104530 <strncmp>
  104239:	85 c0                	test   %eax,%eax
  10423b:	75 a8                	jne    1041e5 <detect_kvm+0x15>
}
  10423d:	8b 5c 24 24          	mov    0x24(%esp),%ebx
			return 1;
  104241:	b8 01 00 00 00       	mov    $0x1,%eax
}
  104246:	83 c4 28             	add    $0x28,%esp
  104249:	c3                   	ret
  10424a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

00104250 <kvm_has_feature>:

int
kvm_has_feature(uint32_t feature)
{
  104250:	83 ec 24             	sub    $0x24,%esp
	uint32_t eax, ebx, ecx, edx;
	eax = 0; edx = 0;
  104253:	31 c0                	xor    %eax,%eax
  104255:	89 44 24 14          	mov    %eax,0x14(%esp)
	cpuid(CPUID_KVM_FEATURES, &eax, &ebx, &ecx, &edx);
  104259:	8d 44 24 20          	lea    0x20(%esp),%eax
	eax = 0; edx = 0;
  10425d:	31 d2                	xor    %edx,%edx
	cpuid(CPUID_KVM_FEATURES, &eax, &ebx, &ecx, &edx);
  10425f:	89 44 24 10          	mov    %eax,0x10(%esp)
  104263:	8d 44 24 1c          	lea    0x1c(%esp),%eax
  104267:	89 44 24 0c          	mov    %eax,0xc(%esp)
  10426b:	8d 44 24 18          	lea    0x18(%esp),%eax
  10426f:	89 44 24 08          	mov    %eax,0x8(%esp)
  104273:	8d 44 24 14          	lea    0x14(%esp),%eax
  104277:	89 44 24 04          	mov    %eax,0x4(%esp)
  10427b:	c7 04 24 01 00 00 40 	movl   $0x40000001,(%esp)
	eax = 0; edx = 0;
  104282:	89 54 24 20          	mov    %edx,0x20(%esp)
	cpuid(CPUID_KVM_FEATURES, &eax, &ebx, &ecx, &edx);
  104286:	e8 75 12 00 00       	call   105500 <cpuid>

	return ((eax & feature) != 0 ? 1 : 0);
  10428b:	8b 44 24 28          	mov    0x28(%esp),%eax
  10428f:	85 44 24 14          	test   %eax,0x14(%esp)
  104293:	0f 95 c0             	setne  %al
}
  104296:	83 c4 24             	add    $0x24,%esp
	return ((eax & feature) != 0 ? 1 : 0);
  104299:	0f b6 c0             	movzbl %al,%eax
}
  10429c:	c3                   	ret
  10429d:	8d 76 00             	lea    0x0(%esi),%esi

001042a0 <kvm_enable_feature>:

int
kvm_enable_feature(uint32_t feature)
{
  1042a0:	83 ec 24             	sub    $0x24,%esp
	uint32_t eax, ebx, ecx, edx;
	eax = 1 << feature; edx = 0;
  1042a3:	b8 01 00 00 00       	mov    $0x1,%eax
	cpuid(CPUID_KVM_FEATURES, &eax, &ebx, &ecx, &edx);
  1042a8:	c7 04 24 01 00 00 40 	movl   $0x40000001,(%esp)
	eax = 1 << feature; edx = 0;
  1042af:	8b 4c 24 28          	mov    0x28(%esp),%ecx
  1042b3:	d3 e0                	shl    %cl,%eax
  1042b5:	89 44 24 14          	mov    %eax,0x14(%esp)
  1042b9:	31 c0                	xor    %eax,%eax
  1042bb:	89 44 24 20          	mov    %eax,0x20(%esp)
	cpuid(CPUID_KVM_FEATURES, &eax, &ebx, &ecx, &edx);
  1042bf:	8d 44 24 20          	lea    0x20(%esp),%eax
  1042c3:	89 44 24 10          	mov    %eax,0x10(%esp)
  1042c7:	8d 44 24 1c          	lea    0x1c(%esp),%eax
  1042cb:	89 44 24 0c          	mov    %eax,0xc(%esp)
  1042cf:	8d 44 24 18          	lea    0x18(%esp),%eax
  1042d3:	89 44 24 08          	mov    %eax,0x8(%esp)
  1042d7:	8d 44 24 14          	lea    0x14(%esp),%eax
  1042db:	89 44 24 04          	mov    %eax,0x4(%esp)
  1042df:	e8 1c 12 00 00       	call   105500 <cpuid>

	return (ebx == 0 ? 1 : 0);
  1042e4:	8b 54 24 18          	mov    0x18(%esp),%edx
  1042e8:	31 c0                	xor    %eax,%eax
  1042ea:	85 d2                	test   %edx,%edx
  1042ec:	0f 94 c0             	sete   %al
}
  1042ef:	83 c4 24             	add    $0x24,%esp
  1042f2:	c3                   	ret
  1042f3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  1042f8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1042ff:	00 

00104300 <kvm_get_tsc_hz>:

uint64_t
kvm_get_tsc_hz(void)
{
  104300:	55                   	push   %ebp
	eax = 0; edx = 0;
  104301:	31 c0                	xor    %eax,%eax
{
  104303:	89 e5                	mov    %esp,%ebp
  104305:	83 ec 30             	sub    $0x30,%esp
  104308:	89 5d f4             	mov    %ebx,-0xc(%ebp)
	cpuid(CPUID_KVM_FEATURES, &eax, &ebx, &ecx, &edx);
  10430b:	8d 5c 24 14          	lea    0x14(%esp),%ebx
{
  10430f:	89 75 f8             	mov    %esi,-0x8(%ebp)
	cpuid(CPUID_KVM_FEATURES, &eax, &ebx, &ecx, &edx);
  104312:	8d 74 24 18          	lea    0x18(%esp),%esi
{
  104316:	89 7d fc             	mov    %edi,-0x4(%ebp)
	cpuid(CPUID_KVM_FEATURES, &eax, &ebx, &ecx, &edx);
  104319:	8d 7c 24 1c          	lea    0x1c(%esp),%edi
	eax = 0; edx = 0;
  10431d:	89 44 24 14          	mov    %eax,0x14(%esp)
  104321:	31 c0                	xor    %eax,%eax
  104323:	89 44 24 20          	mov    %eax,0x20(%esp)
	cpuid(CPUID_KVM_FEATURES, &eax, &ebx, &ecx, &edx);
  104327:	8d 44 24 20          	lea    0x20(%esp),%eax
  10432b:	89 44 24 10          	mov    %eax,0x10(%esp)
  10432f:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  104333:	89 74 24 08          	mov    %esi,0x8(%esp)
  104337:	89 5c 24 04          	mov    %ebx,0x4(%esp)
  10433b:	c7 04 24 01 00 00 40 	movl   $0x40000001,(%esp)
  104342:	e8 b9 11 00 00       	call   105500 <cpuid>
	uint64_t tsc_hz = 0llu;
	uint32_t msr_sys_time;

	if (kvm_has_feature(KVM_FEATURE_CLOCKSOURCE2))
  104347:	f6 44 24 14 03       	testb  $0x3,0x14(%esp)
  10434c:	75 42                	jne    104390 <kvm_get_tsc_hz+0x90>
	cpuid(CPUID_KVM_FEATURES, &eax, &ebx, &ecx, &edx);
  10434e:	89 7c 24 0c          	mov    %edi,0xc(%esp)
	eax = 0; edx = 0;
  104352:	31 c0                	xor    %eax,%eax
  104354:	31 c9                	xor    %ecx,%ecx
  104356:	89 44 24 20          	mov    %eax,0x20(%esp)
	cpuid(CPUID_KVM_FEATURES, &eax, &ebx, &ecx, &edx);
  10435a:	8d 44 24 20          	lea    0x20(%esp),%eax
	{
		msr_sys_time = MSR_KVM_SYSTEM_TIME;
	}
	else
	{
		return (0llu);
  10435e:	31 ff                	xor    %edi,%edi
	cpuid(CPUID_KVM_FEATURES, &eax, &ebx, &ecx, &edx);
  104360:	89 74 24 08          	mov    %esi,0x8(%esp)
		return (0llu);
  104364:	31 f6                	xor    %esi,%esi
	eax = 0; edx = 0;
  104366:	89 4c 24 14          	mov    %ecx,0x14(%esp)
	cpuid(CPUID_KVM_FEATURES, &eax, &ebx, &ecx, &edx);
  10436a:	89 44 24 10          	mov    %eax,0x10(%esp)
  10436e:	89 5c 24 04          	mov    %ebx,0x4(%esp)
  104372:	c7 04 24 01 00 00 40 	movl   $0x40000001,(%esp)
  104379:	e8 82 11 00 00       	call   105500 <cpuid>

	/* disable update */
	wrmsr(msr_sys_time, (uint64_t) ((uint32_t) &pvclock));

	return tsc_hz;
}
  10437e:	8b 5d f4             	mov    -0xc(%ebp),%ebx
  104381:	89 f0                	mov    %esi,%eax
  104383:	89 fa                	mov    %edi,%edx
  104385:	8b 75 f8             	mov    -0x8(%ebp),%esi
  104388:	8b 7d fc             	mov    -0x4(%ebp),%edi
  10438b:	89 ec                	mov    %ebp,%esp
  10438d:	5d                   	pop    %ebp
  10438e:	c3                   	ret
  10438f:	90                   	nop
	wrmsr(msr_sys_time, (uint64_t) ((uint32_t) &pvclock) | 0x1llu);
  104390:	c7 04 24 01 4d 56 4b 	movl   $0x4b564d01,(%esp)
  104397:	bb 80 29 15 00       	mov    $0x152980,%ebx
	tsc_hz = (uint64_t) pvclock.tsc_to_system_mul;
  10439c:	31 ff                	xor    %edi,%edi
	wrmsr(msr_sys_time, (uint64_t) ((uint32_t) &pvclock) | 0x1llu);
  10439e:	89 d8                	mov    %ebx,%eax
  1043a0:	83 c8 01             	or     $0x1,%eax
  1043a3:	89 44 24 04          	mov    %eax,0x4(%esp)
  1043a7:	31 c0                	xor    %eax,%eax
  1043a9:	89 44 24 08          	mov    %eax,0x8(%esp)
  1043ad:	e8 8e 10 00 00       	call   105440 <wrmsr>
	wrmsr(msr_sys_time, (uint64_t) ((uint32_t) &pvclock));
  1043b2:	31 d2                	xor    %edx,%edx
	tsc_hz = (uint64_t) pvclock.tsc_to_system_mul;
  1043b4:	8b 35 98 29 15 00    	mov    0x152998,%esi
	wrmsr(msr_sys_time, (uint64_t) ((uint32_t) &pvclock));
  1043ba:	89 5c 24 04          	mov    %ebx,0x4(%esp)
  1043be:	89 54 24 08          	mov    %edx,0x8(%esp)
  1043c2:	c7 04 24 01 4d 56 4b 	movl   $0x4b564d01,(%esp)
  1043c9:	e8 72 10 00 00       	call   105440 <wrmsr>
	return tsc_hz;
  1043ce:	eb ae                	jmp    10437e <kvm_get_tsc_hz+0x7e>

001043d0 <aesenc128>:

	return y;
}

uint128_t aesenc128 (uint128_t a, uint128_t round_key)
{
  1043d0:	55                   	push   %ebp
  1043d1:	89 e5                	mov    %esp,%ebp
  1043d3:	83 e4 f0             	and    $0xfffffff0,%esp
  1043d6:	83 ec 20             	sub    $0x20,%esp
  1043d9:	8b 55 0c             	mov    0xc(%ebp),%edx
  1043dc:	8b 45 08             	mov    0x8(%ebp),%eax
  1043df:	89 54 24 10          	mov    %edx,0x10(%esp)
  1043e3:	8b 55 10             	mov    0x10(%ebp),%edx
  1043e6:	89 54 24 14          	mov    %edx,0x14(%esp)
  1043ea:	8b 55 14             	mov    0x14(%ebp),%edx
	*((uint64_t *) &y + 1) = x.v[1];
  1043ed:	f3 0f 7e 44 24 10    	movq   0x10(%esp),%xmm0
{
  1043f3:	89 54 24 18          	mov    %edx,0x18(%esp)
  1043f7:	8b 55 18             	mov    0x18(%ebp),%edx
  1043fa:	89 54 24 1c          	mov    %edx,0x1c(%esp)
  1043fe:	8b 55 1c             	mov    0x1c(%ebp),%edx
	*((uint64_t *) &y + 1) = x.v[1];
  104401:	0f 16 44 24 18       	movhps 0x18(%esp),%xmm0
{
  104406:	89 14 24             	mov    %edx,(%esp)
  104409:	8b 55 20             	mov    0x20(%ebp),%edx
  10440c:	89 54 24 04          	mov    %edx,0x4(%esp)
  104410:	8b 55 24             	mov    0x24(%ebp),%edx
	*((uint64_t *) &y + 1) = x.v[1];
  104413:	f3 0f 7e 0c 24       	movq   (%esp),%xmm1
{
  104418:	89 54 24 08          	mov    %edx,0x8(%esp)
  10441c:	8b 55 28             	mov    0x28(%ebp),%edx
  10441f:	89 54 24 0c          	mov    %edx,0xc(%esp)
	*((uint64_t *) &y + 1) = x.v[1];
  104423:	0f 16 4c 24 08       	movhps 0x8(%esp),%xmm1
	v2di _a = v2di_cast(a);
	v2di _round_key = v2di_cast(round_key);

	v2di _ret = __builtin_ia32_aesenc128(_a, _round_key);
  104428:	66 0f 38 dc c1       	aesenc %xmm1,%xmm0

	uint128_t ret = uint128_cast(_ret);
	return ret;
  10442d:	66 0f d6 00          	movq   %xmm0,(%eax)
  104431:	0f 17 40 08          	movhps %xmm0,0x8(%eax)
}
  104435:	89 ec                	mov    %ebp,%esp
  104437:	5d                   	pop    %ebp
  104438:	c2 04 00             	ret    $0x4
  10443b:	66 90                	xchg   %ax,%ax
  10443d:	66 90                	xchg   %ax,%ax
  10443f:	90                   	nop

00104440 <memset>:
#include "string.h"
#include "types.h"

void *memset(void *v, int c, size_t n)
{
  104440:	57                   	push   %edi
  104441:	8b 4c 24 10          	mov    0x10(%esp),%ecx
  104445:	8b 54 24 08          	mov    0x8(%esp),%edx
    if (n == 0)
  104449:	85 c9                	test   %ecx,%ecx
  10444b:	74 1b                	je     104468 <memset+0x28>
        return v;
    if ((int) v % 4 == 0 && n % 4 == 0) {
  10444d:	89 d0                	mov    %edx,%eax
  10444f:	09 c8                	or     %ecx,%eax
  104451:	a8 03                	test   $0x3,%al
  104453:	75 1b                	jne    104470 <memset+0x30>
        c &= 0xFF;
  104455:	0f b6 44 24 0c       	movzbl 0xc(%esp),%eax
        c = (c << 24) | (c << 16) | (c << 8) | c;
        asm volatile ("cld; rep stosl\n"
                      :: "D" (v), "a" (c), "c" (n / 4)
  10445a:	c1 e9 02             	shr    $0x2,%ecx
        asm volatile ("cld; rep stosl\n"
  10445d:	89 d7                	mov    %edx,%edi
  10445f:	69 c0 01 01 01 01    	imul   $0x1010101,%eax,%eax
  104465:	fc                   	cld
  104466:	f3 ab                	rep stos %eax,%es:(%edi)
    } else
        asm volatile ("cld; rep stosb\n"
                      :: "D" (v), "a" (c), "c" (n)
                      : "cc", "memory");
    return v;
}
  104468:	5f                   	pop    %edi
  104469:	89 d0                	mov    %edx,%eax
  10446b:	c3                   	ret
  10446c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        asm volatile ("cld; rep stosb\n"
  104470:	8b 44 24 0c          	mov    0xc(%esp),%eax
  104474:	89 d7                	mov    %edx,%edi
  104476:	fc                   	cld
  104477:	f3 aa                	rep stos %al,%es:(%edi)
}
  104479:	5f                   	pop    %edi
  10447a:	89 d0                	mov    %edx,%eax
  10447c:	c3                   	ret
  10447d:	8d 76 00             	lea    0x0(%esi),%esi

00104480 <memmove>:

void *memmove(void *dst, const void *src, size_t n)
{
  104480:	83 ec 0c             	sub    $0xc,%esp
  104483:	8b 44 24 10          	mov    0x10(%esp),%eax
  104487:	89 1c 24             	mov    %ebx,(%esp)
  10448a:	8b 54 24 14          	mov    0x14(%esp),%edx
  10448e:	89 74 24 04          	mov    %esi,0x4(%esp)
  104492:	8b 4c 24 18          	mov    0x18(%esp),%ecx
  104496:	89 7c 24 08          	mov    %edi,0x8(%esp)
    const char *s;
    char *d;

    s = src;
    d = dst;
    if (s < d && s + n > d) {
  10449a:	39 c2                	cmp    %eax,%edx
  10449c:	73 32                	jae    1044d0 <memmove+0x50>
  10449e:	8d 1c 0a             	lea    (%edx,%ecx,1),%ebx
  1044a1:	39 d8                	cmp    %ebx,%eax
  1044a3:	73 2b                	jae    1044d0 <memmove+0x50>
        s += n;
        d += n;
        if ((int) s % 4 == 0 && (int) d % 4 == 0 && n % 4 == 0)
  1044a5:	8d 34 08             	lea    (%eax,%ecx,1),%esi
  1044a8:	09 ce                	or     %ecx,%esi
  1044aa:	09 de                	or     %ebx,%esi
  1044ac:	83 e6 03             	and    $0x3,%esi
  1044af:	74 57                	je     104508 <memmove+0x88>
            asm volatile ("std; rep movsl\n"
                          :: "D" (d - 4), "S" (s - 4), "c" (n / 4)
                          : "cc", "memory");
        else
            asm volatile ("std; rep movsb\n"
  1044b1:	8d 7c 08 ff          	lea    -0x1(%eax,%ecx,1),%edi
  1044b5:	8d 73 ff             	lea    -0x1(%ebx),%esi
  1044b8:	fd                   	std
  1044b9:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
                          :: "D" (d - 1), "S" (s - 1), "c" (n)
                          : "cc", "memory");
        // Some versions of GCC rely on DF being clear
        asm volatile ("cld" ::: "cc");
  1044bb:	fc                   	cld
            asm volatile ("cld; rep movsb\n"
                          :: "D" (d), "S" (s), "c" (n)
                          : "cc", "memory");
    }
    return dst;
}
  1044bc:	8b 1c 24             	mov    (%esp),%ebx
  1044bf:	8b 74 24 04          	mov    0x4(%esp),%esi
  1044c3:	8b 7c 24 08          	mov    0x8(%esp),%edi
  1044c7:	83 c4 0c             	add    $0xc,%esp
  1044ca:	c3                   	ret
  1044cb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
        if ((int) s % 4 == 0 && (int) d % 4 == 0 && n % 4 == 0)
  1044d0:	89 c3                	mov    %eax,%ebx
  1044d2:	09 cb                	or     %ecx,%ebx
  1044d4:	09 d3                	or     %edx,%ebx
  1044d6:	f6 c3 03             	test   $0x3,%bl
  1044d9:	74 1d                	je     1044f8 <memmove+0x78>
            asm volatile ("cld; rep movsb\n"
  1044db:	89 c7                	mov    %eax,%edi
  1044dd:	89 d6                	mov    %edx,%esi
  1044df:	fc                   	cld
  1044e0:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
}
  1044e2:	8b 1c 24             	mov    (%esp),%ebx
  1044e5:	8b 74 24 04          	mov    0x4(%esp),%esi
  1044e9:	8b 7c 24 08          	mov    0x8(%esp),%edi
  1044ed:	83 c4 0c             	add    $0xc,%esp
  1044f0:	c3                   	ret
  1044f1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
                          :: "D" (d), "S" (s), "c" (n / 4)
  1044f8:	c1 e9 02             	shr    $0x2,%ecx
            asm volatile ("cld; rep movsl\n"
  1044fb:	89 c7                	mov    %eax,%edi
  1044fd:	89 d6                	mov    %edx,%esi
  1044ff:	fc                   	cld
  104500:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  104502:	eb de                	jmp    1044e2 <memmove+0x62>
  104504:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
            asm volatile ("std; rep movsl\n"
  104508:	8d 7c 08 fc          	lea    -0x4(%eax,%ecx,1),%edi
  10450c:	8d 73 fc             	lea    -0x4(%ebx),%esi
                          :: "D" (d - 4), "S" (s - 4), "c" (n / 4)
  10450f:	c1 e9 02             	shr    $0x2,%ecx
            asm volatile ("std; rep movsl\n"
  104512:	fd                   	std
  104513:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  104515:	eb a4                	jmp    1044bb <memmove+0x3b>
  104517:	90                   	nop
  104518:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10451f:	00 

00104520 <memcpy>:

void *memcpy(void *dst, const void *src, size_t n)
{
    return memmove(dst, src, n);
  104520:	e9 5b ff ff ff       	jmp    104480 <memmove>
  104525:	8d 76 00             	lea    0x0(%esi),%esi
  104528:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10452f:	00 

00104530 <strncmp>:
}

int strncmp(const char *p, const char *q, size_t n)
{
  104530:	53                   	push   %ebx
  104531:	8b 54 24 10          	mov    0x10(%esp),%edx
  104535:	8b 44 24 08          	mov    0x8(%esp),%eax
  104539:	8b 4c 24 0c          	mov    0xc(%esp),%ecx
    while (n > 0 && *p && *p == *q)
  10453d:	85 d2                	test   %edx,%edx
  10453f:	75 11                	jne    104552 <strncmp+0x22>
  104541:	eb 25                	jmp    104568 <strncmp+0x38>
  104543:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  104548:	3a 19                	cmp    (%ecx),%bl
  10454a:	75 0d                	jne    104559 <strncmp+0x29>
        n--, p++, q++;
  10454c:	40                   	inc    %eax
  10454d:	41                   	inc    %ecx
    while (n > 0 && *p && *p == *q)
  10454e:	4a                   	dec    %edx
  10454f:	90                   	nop
  104550:	74 16                	je     104568 <strncmp+0x38>
  104552:	0f b6 18             	movzbl (%eax),%ebx
  104555:	84 db                	test   %bl,%bl
  104557:	75 ef                	jne    104548 <strncmp+0x18>
    if (n == 0)
        return 0;
    else
        return (int) ((unsigned char) *p - (unsigned char) *q);
  104559:	0f b6 00             	movzbl (%eax),%eax
  10455c:	0f b6 11             	movzbl (%ecx),%edx
}
  10455f:	5b                   	pop    %ebx
        return (int) ((unsigned char) *p - (unsigned char) *q);
  104560:	29 d0                	sub    %edx,%eax
}
  104562:	c3                   	ret
  104563:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  104568:	5b                   	pop    %ebx
        return 0;
  104569:	31 c0                	xor    %eax,%eax
}
  10456b:	c3                   	ret
  10456c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

00104570 <strnlen>:

int strnlen(const char *s, size_t size)
{
  104570:	8b 54 24 08          	mov    0x8(%esp),%edx
    int n;

    for (n = 0; size > 0 && *s != '\0'; s++, size--)
  104574:	31 c0                	xor    %eax,%eax
{
  104576:	8b 4c 24 04          	mov    0x4(%esp),%ecx
    for (n = 0; size > 0 && *s != '\0'; s++, size--)
  10457a:	85 d2                	test   %edx,%edx
  10457c:	75 07                	jne    104585 <strnlen+0x15>
  10457e:	c3                   	ret
  10457f:	90                   	nop
        n++;
  104580:	40                   	inc    %eax
    for (n = 0; size > 0 && *s != '\0'; s++, size--)
  104581:	39 c2                	cmp    %eax,%edx
  104583:	74 0b                	je     104590 <strnlen+0x20>
  104585:	80 3c 01 00          	cmpb   $0x0,(%ecx,%eax,1)
  104589:	75 f5                	jne    104580 <strnlen+0x10>
  10458b:	c3                   	ret
  10458c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    return n;
}
  104590:	c3                   	ret
  104591:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  104598:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10459f:	00 

001045a0 <strcmp>:

int strcmp(const char *p, const char *q)
{
  1045a0:	53                   	push   %ebx
  1045a1:	8b 54 24 08          	mov    0x8(%esp),%edx
  1045a5:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
    while (*p && *p == *q)
  1045a9:	0f b6 02             	movzbl (%edx),%eax
  1045ac:	84 c0                	test   %al,%al
  1045ae:	75 1a                	jne    1045ca <strcmp+0x2a>
  1045b0:	eb 26                	jmp    1045d8 <strcmp+0x38>
  1045b2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  1045b8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1045bf:	00 
  1045c0:	0f b6 42 01          	movzbl 0x1(%edx),%eax
        p++, q++;
  1045c4:	42                   	inc    %edx
  1045c5:	43                   	inc    %ebx
    while (*p && *p == *q)
  1045c6:	84 c0                	test   %al,%al
  1045c8:	74 0e                	je     1045d8 <strcmp+0x38>
  1045ca:	0f b6 0b             	movzbl (%ebx),%ecx
  1045cd:	38 c1                	cmp    %al,%cl
  1045cf:	74 ef                	je     1045c0 <strcmp+0x20>
    return (int) ((unsigned char) *p - (unsigned char) *q);
}
  1045d1:	5b                   	pop    %ebx
    return (int) ((unsigned char) *p - (unsigned char) *q);
  1045d2:	29 c8                	sub    %ecx,%eax
}
  1045d4:	c3                   	ret
  1045d5:	8d 76 00             	lea    0x0(%esi),%esi
    return (int) ((unsigned char) *p - (unsigned char) *q);
  1045d8:	0f b6 0b             	movzbl (%ebx),%ecx
  1045db:	31 c0                	xor    %eax,%eax
}
  1045dd:	5b                   	pop    %ebx
    return (int) ((unsigned char) *p - (unsigned char) *q);
  1045de:	29 c8                	sub    %ecx,%eax
}
  1045e0:	c3                   	ret
  1045e1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  1045e8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1045ef:	00 

001045f0 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *strchr(const char *s, char c)
{
  1045f0:	8b 44 24 04          	mov    0x4(%esp),%eax
  1045f4:	0f b6 4c 24 08       	movzbl 0x8(%esp),%ecx
    for (; *s; s++)
  1045f9:	0f b6 10             	movzbl (%eax),%edx
  1045fc:	84 d2                	test   %dl,%dl
  1045fe:	75 19                	jne    104619 <strchr+0x29>
  104600:	eb 1e                	jmp    104620 <strchr+0x30>
  104602:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  104608:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10460f:	00 
  104610:	0f b6 50 01          	movzbl 0x1(%eax),%edx
  104614:	40                   	inc    %eax
  104615:	84 d2                	test   %dl,%dl
  104617:	74 07                	je     104620 <strchr+0x30>
        if (*s == c)
  104619:	38 d1                	cmp    %dl,%cl
  10461b:	75 f3                	jne    104610 <strchr+0x20>
            return (char *) s;
    return 0;
}
  10461d:	c3                   	ret
  10461e:	66 90                	xchg   %ax,%ax
    return 0;
  104620:	31 c0                	xor    %eax,%eax
  104622:	c3                   	ret
  104623:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  104628:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10462f:	00 

00104630 <memzero>:

void *memzero(void *v, size_t n)
{
  104630:	57                   	push   %edi
  104631:	8b 4c 24 0c          	mov    0xc(%esp),%ecx
  104635:	8b 54 24 08          	mov    0x8(%esp),%edx
    if (n == 0)
  104639:	85 c9                	test   %ecx,%ecx
  10463b:	74 11                	je     10464e <memzero+0x1e>
    if ((int) v % 4 == 0 && n % 4 == 0) {
  10463d:	89 d0                	mov    %edx,%eax
  10463f:	09 c8                	or     %ecx,%eax
  104641:	83 e0 03             	and    $0x3,%eax
  104644:	75 12                	jne    104658 <memzero+0x28>
                      :: "D" (v), "a" (c), "c" (n / 4)
  104646:	c1 e9 02             	shr    $0x2,%ecx
        asm volatile ("cld; rep stosl\n"
  104649:	89 d7                	mov    %edx,%edi
  10464b:	fc                   	cld
  10464c:	f3 ab                	rep stos %eax,%es:(%edi)
    return memset(v, 0, n);
}
  10464e:	5f                   	pop    %edi
  10464f:	89 d0                	mov    %edx,%eax
  104651:	c3                   	ret
  104652:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
        asm volatile ("cld; rep stosb\n"
  104658:	89 d7                	mov    %edx,%edi
  10465a:	31 c0                	xor    %eax,%eax
  10465c:	fc                   	cld
  10465d:	f3 aa                	rep stos %al,%es:(%edi)
}
  10465f:	5f                   	pop    %edi
  104660:	89 d0                	mov    %edx,%eax
  104662:	c3                   	ret
  104663:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  104668:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10466f:	00 

00104670 <memcmp>:

int memcmp(const void *v1, const void *v2, size_t n)
{
  104670:	83 ec 08             	sub    $0x8,%esp
  104673:	89 74 24 04          	mov    %esi,0x4(%esp)
  104677:	8b 4c 24 14          	mov    0x14(%esp),%ecx
  10467b:	8b 44 24 0c          	mov    0xc(%esp),%eax
  10467f:	8b 54 24 10          	mov    0x10(%esp),%edx
    const uint8_t *s1 = (const uint8_t *) v1;
    const uint8_t *s2 = (const uint8_t *) v2;

    while (n-- > 0) {
  104683:	85 c9                	test   %ecx,%ecx
  104685:	8d 34 08             	lea    (%eax,%ecx,1),%esi
  104688:	74 29                	je     1046b3 <memcmp+0x43>
  10468a:	89 1c 24             	mov    %ebx,(%esp)
  10468d:	eb 07                	jmp    104696 <memcmp+0x26>
  10468f:	90                   	nop
        if (*s1 != *s2)
            return (int) *s1 - (int) *s2;
        s1++, s2++;
  104690:	40                   	inc    %eax
  104691:	42                   	inc    %edx
    while (n-- > 0) {
  104692:	39 f0                	cmp    %esi,%eax
  104694:	74 1a                	je     1046b0 <memcmp+0x40>
        if (*s1 != *s2)
  104696:	0f b6 08             	movzbl (%eax),%ecx
  104699:	0f b6 1a             	movzbl (%edx),%ebx
  10469c:	38 d9                	cmp    %bl,%cl
  10469e:	74 f0                	je     104690 <memcmp+0x20>
            return (int) *s1 - (int) *s2;
  1046a0:	0f b6 c1             	movzbl %cl,%eax
    }

    return 0;
}
  1046a3:	8b 74 24 04          	mov    0x4(%esp),%esi
            return (int) *s1 - (int) *s2;
  1046a7:	29 d8                	sub    %ebx,%eax
  1046a9:	8b 1c 24             	mov    (%esp),%ebx
}
  1046ac:	83 c4 08             	add    $0x8,%esp
  1046af:	c3                   	ret
  1046b0:	8b 1c 24             	mov    (%esp),%ebx
  1046b3:	8b 74 24 04          	mov    0x4(%esp),%esi
    return 0;
  1046b7:	31 c0                	xor    %eax,%eax
}
  1046b9:	83 c4 08             	add    $0x8,%esp
  1046bc:	c3                   	ret
  1046bd:	8d 76 00             	lea    0x0(%esi),%esi

001046c0 <strncpy>:

char *strncpy(char *s, const char *t, int n)
{
  1046c0:	53                   	push   %ebx
  1046c1:	8b 4c 24 0c          	mov    0xc(%esp),%ecx
  1046c5:	8b 54 24 10          	mov    0x10(%esp),%edx
    char *os;

    os = s;
    while (n-- > 0 && (*s++ = *t++) != 0) {}
  1046c9:	8b 44 24 08          	mov    0x8(%esp),%eax
  1046cd:	eb 1e                	jmp    1046ed <strncpy+0x2d>
  1046cf:	90                   	nop
  1046d0:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1046d7:	00 
  1046d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1046df:	00 
  1046e0:	0f b6 19             	movzbl (%ecx),%ebx
  1046e3:	41                   	inc    %ecx
  1046e4:	40                   	inc    %eax
  1046e5:	88 58 ff             	mov    %bl,-0x1(%eax)
  1046e8:	84 db                	test   %bl,%bl
  1046ea:	74 14                	je     104700 <strncpy+0x40>
  1046ec:	4a                   	dec    %edx
  1046ed:	85 d2                	test   %edx,%edx
  1046ef:	7f ef                	jg     1046e0 <strncpy+0x20>
    while (n-- > 0)
        *s++ = 0;
    return os;
}
  1046f1:	8b 44 24 08          	mov    0x8(%esp),%eax
  1046f5:	5b                   	pop    %ebx
  1046f6:	c3                   	ret
  1046f7:	90                   	nop
  1046f8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1046ff:	00 
    while (n-- > 0)
  104700:	8d 4c 10 ff          	lea    -0x1(%eax,%edx,1),%ecx
  104704:	83 fa 01             	cmp    $0x1,%edx
  104707:	74 e8                	je     1046f1 <strncpy+0x31>
  104709:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        *s++ = 0;
  104710:	c6 00 00             	movb   $0x0,(%eax)
  104713:	40                   	inc    %eax
    while (n-- > 0)
  104714:	89 ca                	mov    %ecx,%edx
  104716:	29 c2                	sub    %eax,%edx
  104718:	85 d2                	test   %edx,%edx
  10471a:	7f f4                	jg     104710 <strncpy+0x50>
}
  10471c:	8b 44 24 08          	mov    0x8(%esp),%eax
  104720:	5b                   	pop    %ebx
  104721:	c3                   	ret
  104722:	66 90                	xchg   %ax,%ax
  104724:	66 90                	xchg   %ax,%ax
  104726:	66 90                	xchg   %ax,%ax
  104728:	66 90                	xchg   %ax,%ax
  10472a:	66 90                	xchg   %ax,%ax
  10472c:	66 90                	xchg   %ax,%ax
  10472e:	66 90                	xchg   %ax,%ax
  104730:	66 90                	xchg   %ax,%ax
  104732:	66 90                	xchg   %ax,%ax
  104734:	66 90                	xchg   %ax,%ax
  104736:	66 90                	xchg   %ax,%ax
  104738:	66 90                	xchg   %ax,%ax
  10473a:	66 90                	xchg   %ax,%ax
  10473c:	66 90                	xchg   %ax,%ax
  10473e:	66 90                	xchg   %ax,%ax

00104740 <debug_init>:
#include <lib/reentrant_lock.h>

static reentrantlock debug_lk;

void debug_init(void)
{
  104740:	83 ec 04             	sub    $0x4,%esp
    reentrantlock_init(&debug_lk);
  104743:	c7 04 24 a0 29 15 00 	movl   $0x1529a0,(%esp)
  10474a:	e8 b1 1a 00 00       	call   106200 <reentrantlock_init>
}
  10474f:	58                   	pop    %eax
  104750:	c3                   	ret
  104751:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  104758:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10475f:	00 

00104760 <debug_lock>:

void debug_lock(void)
{
  104760:	83 ec 04             	sub    $0x4,%esp
    reentrantlock_acquire(&debug_lk);
  104763:	c7 04 24 a0 29 15 00 	movl   $0x1529a0,(%esp)
  10476a:	e8 c1 1a 00 00       	call   106230 <reentrantlock_acquire>
}
  10476f:	58                   	pop    %eax
  104770:	c3                   	ret
  104771:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  104778:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10477f:	00 

00104780 <debug_unlock>:

void debug_unlock(void)
{
  104780:	83 ec 04             	sub    $0x4,%esp
    reentrantlock_release(&debug_lk);
  104783:	c7 04 24 a0 29 15 00 	movl   $0x1529a0,(%esp)
  10478a:	e8 41 1b 00 00       	call   1062d0 <reentrantlock_release>
}
  10478f:	58                   	pop    %eax
  104790:	c3                   	ret
  104791:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  104798:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10479f:	00 

001047a0 <debug_info>:

extern int vdprintf(const char *fmt, va_list ap);

void debug_info(const char *fmt, ...)
{
  1047a0:	83 ec 08             	sub    $0x8,%esp
    reentrantlock_acquire(&debug_lk);
  1047a3:	c7 04 24 a0 29 15 00 	movl   $0x1529a0,(%esp)
  1047aa:	e8 81 1a 00 00       	call   106230 <reentrantlock_acquire>
#ifdef DEBUG_MSG
    debug_lock();
    va_list ap;
    va_start(ap, fmt);
  1047af:	8d 44 24 10          	lea    0x10(%esp),%eax
    vdprintf(fmt, ap);
  1047b3:	89 44 24 04          	mov    %eax,0x4(%esp)
  1047b7:	8b 44 24 0c          	mov    0xc(%esp),%eax
  1047bb:	89 04 24             	mov    %eax,(%esp)
  1047be:	e8 5d 02 00 00       	call   104a20 <vdprintf>
    reentrantlock_release(&debug_lk);
  1047c3:	c7 04 24 a0 29 15 00 	movl   $0x1529a0,(%esp)
  1047ca:	e8 01 1b 00 00       	call   1062d0 <reentrantlock_release>
    va_end(ap);
    debug_unlock();
#endif
}
  1047cf:	83 c4 08             	add    $0x8,%esp
  1047d2:	c3                   	ret
  1047d3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  1047d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1047df:	00 

001047e0 <debug_normal>:

#ifdef DEBUG_MSG

void debug_normal(const char *file, int line, const char *fmt, ...)
{
  1047e0:	83 ec 0c             	sub    $0xc,%esp
    reentrantlock_acquire(&debug_lk);
  1047e3:	c7 04 24 a0 29 15 00 	movl   $0x1529a0,(%esp)
  1047ea:	e8 41 1a 00 00       	call   106230 <reentrantlock_acquire>
    debug_lock();
    dprintf("[D] %s:%d: ", file, line);
  1047ef:	8b 44 24 14          	mov    0x14(%esp),%eax
  1047f3:	c7 04 24 ad c6 10 00 	movl   $0x10c6ad,(%esp)
  1047fa:	89 44 24 08          	mov    %eax,0x8(%esp)
  1047fe:	8b 44 24 10          	mov    0x10(%esp),%eax
  104802:	89 44 24 04          	mov    %eax,0x4(%esp)
  104806:	e8 a5 02 00 00       	call   104ab0 <dprintf>

    va_list ap;
    va_start(ap, fmt);
  10480b:	8d 44 24 1c          	lea    0x1c(%esp),%eax
    vdprintf(fmt, ap);
  10480f:	89 44 24 04          	mov    %eax,0x4(%esp)
  104813:	8b 44 24 18          	mov    0x18(%esp),%eax
  104817:	89 04 24             	mov    %eax,(%esp)
  10481a:	e8 01 02 00 00       	call   104a20 <vdprintf>
    reentrantlock_release(&debug_lk);
  10481f:	c7 04 24 a0 29 15 00 	movl   $0x1529a0,(%esp)
  104826:	e8 a5 1a 00 00       	call   1062d0 <reentrantlock_release>
    va_end(ap);
    debug_unlock();
}
  10482b:	83 c4 0c             	add    $0xc,%esp
  10482e:	c3                   	ret
  10482f:	90                   	nop

00104830 <debug_panic>:
    for (; i < DEBUG_TRACEFRAMES; i++)
        eips[i] = 0;
}

gcc_noinline void debug_panic(const char *file, int line, const char *fmt, ...)
{
  104830:	83 ec 38             	sub    $0x38,%esp
    reentrantlock_acquire(&debug_lk);
  104833:	c7 04 24 a0 29 15 00 	movl   $0x1529a0,(%esp)
{
  10483a:	89 5c 24 34          	mov    %ebx,0x34(%esp)
  10483e:	8d 5c 24 0c          	lea    0xc(%esp),%ebx
    reentrantlock_acquire(&debug_lk);
  104842:	e8 e9 19 00 00       	call   106230 <reentrantlock_acquire>
    int i;
    uintptr_t eips[DEBUG_TRACEFRAMES];
    va_list ap;

    debug_lock();
    dprintf("[P] %s:%d: ", file, line);
  104847:	8b 44 24 40          	mov    0x40(%esp),%eax
  10484b:	c7 04 24 b9 c6 10 00 	movl   $0x10c6b9,(%esp)
  104852:	89 44 24 08          	mov    %eax,0x8(%esp)
  104856:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  10485a:	89 44 24 04          	mov    %eax,0x4(%esp)
  10485e:	e8 4d 02 00 00       	call   104ab0 <dprintf>

    va_start(ap, fmt);
  104863:	8d 44 24 48          	lea    0x48(%esp),%eax
    vdprintf(fmt, ap);
  104867:	89 44 24 04          	mov    %eax,0x4(%esp)
  10486b:	8b 44 24 44          	mov    0x44(%esp),%eax
  10486f:	89 04 24             	mov    %eax,(%esp)
  104872:	e8 a9 01 00 00       	call   104a20 <vdprintf>
    va_end(ap);

    debug_trace(read_ebp(), eips);
  104877:	e8 74 0b 00 00       	call   1053f0 <read_ebp>
    for (i = 0; i < DEBUG_TRACEFRAMES && frame; i++) {
  10487c:	31 d2                	xor    %edx,%edx
  10487e:	85 c0                	test   %eax,%eax
  104880:	74 35                	je     1048b7 <debug_panic+0x87>
  104882:	eb 1c                	jmp    1048a0 <debug_panic+0x70>
  104884:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  104888:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10488f:	00 
  104890:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  104897:	00 
  104898:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10489f:	00 
        eips[i] = frame[1];              /* saved %eip */
  1048a0:	8b 48 04             	mov    0x4(%eax),%ecx
        frame = (uintptr_t *) frame[0];  /* saved %ebp */
  1048a3:	8b 00                	mov    (%eax),%eax
        eips[i] = frame[1];              /* saved %eip */
  1048a5:	89 0c 93             	mov    %ecx,(%ebx,%edx,4)
    for (i = 0; i < DEBUG_TRACEFRAMES && frame; i++) {
  1048a8:	42                   	inc    %edx
  1048a9:	83 fa 0a             	cmp    $0xa,%edx
  1048ac:	74 52                	je     104900 <debug_panic+0xd0>
  1048ae:	85 c0                	test   %eax,%eax
  1048b0:	75 ee                	jne    1048a0 <debug_panic+0x70>
    for (; i < DEBUG_TRACEFRAMES; i++)
  1048b2:	83 fa 0a             	cmp    $0xa,%edx
  1048b5:	74 49                	je     104900 <debug_panic+0xd0>
  1048b7:	8d 04 93             	lea    (%ebx,%edx,4),%eax
  1048ba:	8d 54 24 34          	lea    0x34(%esp),%edx
  1048be:	29 c2                	sub    %eax,%edx
  1048c0:	f6 c2 04             	test   $0x4,%dl
  1048c3:	74 1b                	je     1048e0 <debug_panic+0xb0>
        eips[i] = 0;
  1048c5:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
    for (; i < DEBUG_TRACEFRAMES; i++)
  1048cb:	8d 4c 24 34          	lea    0x34(%esp),%ecx
  1048cf:	83 c0 04             	add    $0x4,%eax
  1048d2:	39 c8                	cmp    %ecx,%eax
  1048d4:	74 2a                	je     104900 <debug_panic+0xd0>
  1048d6:	66 90                	xchg   %ax,%ax
  1048d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1048df:	00 
        eips[i] = 0;
  1048e0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
    for (; i < DEBUG_TRACEFRAMES; i++)
  1048e6:	8d 4c 24 34          	lea    0x34(%esp),%ecx
  1048ea:	83 c0 08             	add    $0x8,%eax
        eips[i] = 0;
  1048ed:	c7 40 fc 00 00 00 00 	movl   $0x0,-0x4(%eax)
    for (; i < DEBUG_TRACEFRAMES; i++)
  1048f4:	39 c8                	cmp    %ecx,%eax
  1048f6:	75 e8                	jne    1048e0 <debug_panic+0xb0>
  1048f8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1048ff:	00 
    for (i = 0; i < DEBUG_TRACEFRAMES && eips[i] != 0; i++)
  104900:	8b 03                	mov    (%ebx),%eax
  104902:	85 c0                	test   %eax,%eax
  104904:	74 1b                	je     104921 <debug_panic+0xf1>
        dprintf("\tfrom 0x%08x\n", eips[i]);
  104906:	89 44 24 04          	mov    %eax,0x4(%esp)
    for (i = 0; i < DEBUG_TRACEFRAMES && eips[i] != 0; i++)
  10490a:	83 c3 04             	add    $0x4,%ebx
        dprintf("\tfrom 0x%08x\n", eips[i]);
  10490d:	c7 04 24 c5 c6 10 00 	movl   $0x10c6c5,(%esp)
  104914:	e8 97 01 00 00       	call   104ab0 <dprintf>
    for (i = 0; i < DEBUG_TRACEFRAMES && eips[i] != 0; i++)
  104919:	8d 44 24 34          	lea    0x34(%esp),%eax
  10491d:	39 d8                	cmp    %ebx,%eax
  10491f:	75 df                	jne    104900 <debug_panic+0xd0>

    dprintf("Kernel Panic !!!\n");
  104921:	c7 04 24 d3 c6 10 00 	movl   $0x10c6d3,(%esp)
  104928:	e8 83 01 00 00       	call   104ab0 <dprintf>
    reentrantlock_release(&debug_lk);
  10492d:	c7 04 24 a0 29 15 00 	movl   $0x1529a0,(%esp)
  104934:	e8 97 19 00 00       	call   1062d0 <reentrantlock_release>

    debug_unlock();
    halt();
  104939:	e8 12 0b 00 00       	call   105450 <halt>
}
  10493e:	8b 5c 24 34          	mov    0x34(%esp),%ebx
  104942:	83 c4 38             	add    $0x38,%esp
  104945:	c3                   	ret
  104946:	66 90                	xchg   %ax,%ax
  104948:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10494f:	00 

00104950 <debug_warn>:

void debug_warn(const char *file, int line, const char *fmt, ...)
{
  104950:	83 ec 0c             	sub    $0xc,%esp
    reentrantlock_acquire(&debug_lk);
  104953:	c7 04 24 a0 29 15 00 	movl   $0x1529a0,(%esp)
  10495a:	e8 d1 18 00 00       	call   106230 <reentrantlock_acquire>
    debug_lock();
    dprintf("[W] %s:%d: ", file, line);
  10495f:	8b 44 24 14          	mov    0x14(%esp),%eax
  104963:	c7 04 24 e5 c6 10 00 	movl   $0x10c6e5,(%esp)
  10496a:	89 44 24 08          	mov    %eax,0x8(%esp)
  10496e:	8b 44 24 10          	mov    0x10(%esp),%eax
  104972:	89 44 24 04          	mov    %eax,0x4(%esp)
  104976:	e8 35 01 00 00       	call   104ab0 <dprintf>

    va_list ap;
    va_start(ap, fmt);
  10497b:	8d 44 24 1c          	lea    0x1c(%esp),%eax
    vdprintf(fmt, ap);
  10497f:	89 44 24 04          	mov    %eax,0x4(%esp)
  104983:	8b 44 24 18          	mov    0x18(%esp),%eax
  104987:	89 04 24             	mov    %eax,(%esp)
  10498a:	e8 91 00 00 00       	call   104a20 <vdprintf>
    reentrantlock_release(&debug_lk);
  10498f:	c7 04 24 a0 29 15 00 	movl   $0x1529a0,(%esp)
  104996:	e8 35 19 00 00       	call   1062d0 <reentrantlock_release>
    va_end(ap);
    debug_unlock();
}
  10499b:	83 c4 0c             	add    $0xc,%esp
  10499e:	c3                   	ret
  10499f:	90                   	nop

001049a0 <putch>:
        str += 1;
    }
}

static void putch(int ch, struct dprintbuf *b)
{
  1049a0:	83 ec 0c             	sub    $0xc,%esp
  1049a3:	89 5c 24 04          	mov    %ebx,0x4(%esp)
  1049a7:	8b 5c 24 14          	mov    0x14(%esp),%ebx
    b->buf[b->idx++] = ch;
  1049ab:	0f b6 4c 24 10       	movzbl 0x10(%esp),%ecx
  1049b0:	8b 13                	mov    (%ebx),%edx
  1049b2:	8d 42 01             	lea    0x1(%edx),%eax
  1049b5:	89 03                	mov    %eax,(%ebx)
    if (b->idx == CONSOLE_BUFFER_SIZE - 1) {
  1049b7:	3d ff 01 00 00       	cmp    $0x1ff,%eax
    b->buf[b->idx++] = ch;
  1049bc:	88 4c 13 08          	mov    %cl,0x8(%ebx,%edx,1)
    if (b->idx == CONSOLE_BUFFER_SIZE - 1) {
  1049c0:	74 0e                	je     1049d0 <putch+0x30>
        b->buf[b->idx] = 0;
        cputs(b->buf);
        b->idx = 0;
    }
    b->cnt++;
  1049c2:	ff 43 04             	incl   0x4(%ebx)
}
  1049c5:	8b 5c 24 04          	mov    0x4(%esp),%ebx
  1049c9:	83 c4 0c             	add    $0xc,%esp
  1049cc:	c3                   	ret
  1049cd:	8d 76 00             	lea    0x0(%esi),%esi
        b->buf[b->idx] = 0;
  1049d0:	c6 83 07 02 00 00 00 	movb   $0x0,0x207(%ebx)
    while (*str) {
  1049d7:	0f be 43 08          	movsbl 0x8(%ebx),%eax
  1049db:	84 c0                	test   %al,%al
  1049dd:	74 25                	je     104a04 <putch+0x64>
  1049df:	89 74 24 08          	mov    %esi,0x8(%esp)
        cputs(b->buf);
  1049e3:	8d 73 08             	lea    0x8(%ebx),%esi
  1049e6:	66 90                	xchg   %ax,%ax
  1049e8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1049ef:	00 
        cons_putc(*str);
  1049f0:	89 04 24             	mov    %eax,(%esp)
        str += 1;
  1049f3:	46                   	inc    %esi
        cons_putc(*str);
  1049f4:	e8 c7 ba ff ff       	call   1004c0 <cons_putc>
    while (*str) {
  1049f9:	0f be 06             	movsbl (%esi),%eax
  1049fc:	84 c0                	test   %al,%al
  1049fe:	75 f0                	jne    1049f0 <putch+0x50>
  104a00:	8b 74 24 08          	mov    0x8(%esp),%esi
    b->cnt++;
  104a04:	ff 43 04             	incl   0x4(%ebx)
        b->idx = 0;
  104a07:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
}
  104a0d:	8b 5c 24 04          	mov    0x4(%esp),%ebx
  104a11:	83 c4 0c             	add    $0xc,%esp
  104a14:	c3                   	ret
  104a15:	8d 76 00             	lea    0x0(%esi),%esi
  104a18:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  104a1f:	00 

00104a20 <vdprintf>:

int vdprintf(const char *fmt, va_list ap)
{
  104a20:	81 ec 1c 02 00 00    	sub    $0x21c,%esp
    struct dprintbuf b;

    debug_lock();
  104a26:	e8 35 fd ff ff       	call   104760 <debug_lock>
    b.idx = 0;
  104a2b:	31 c0                	xor    %eax,%eax
    b.cnt = 0;
  104a2d:	31 d2                	xor    %edx,%edx
    b.idx = 0;
  104a2f:	89 44 24 10          	mov    %eax,0x10(%esp)
    vprintfmt((void *) putch, &b, fmt, ap);
  104a33:	8b 84 24 24 02 00 00 	mov    0x224(%esp),%eax
  104a3a:	c7 04 24 a0 49 10 00 	movl   $0x1049a0,(%esp)
    b.cnt = 0;
  104a41:	89 54 24 14          	mov    %edx,0x14(%esp)
    vprintfmt((void *) putch, &b, fmt, ap);
  104a45:	89 44 24 0c          	mov    %eax,0xc(%esp)
  104a49:	8b 84 24 20 02 00 00 	mov    0x220(%esp),%eax
  104a50:	89 44 24 08          	mov    %eax,0x8(%esp)
  104a54:	8d 44 24 10          	lea    0x10(%esp),%eax
  104a58:	89 44 24 04          	mov    %eax,0x4(%esp)
  104a5c:	e8 8f 01 00 00       	call   104bf0 <vprintfmt>

    b.buf[b.idx] = 0;
  104a61:	8b 44 24 10          	mov    0x10(%esp),%eax
  104a65:	c6 44 04 18 00       	movb   $0x0,0x18(%esp,%eax,1)
    while (*str) {
  104a6a:	0f be 44 24 18       	movsbl 0x18(%esp),%eax
  104a6f:	84 c0                	test   %al,%al
  104a71:	74 24                	je     104a97 <vdprintf+0x77>
  104a73:	89 9c 24 18 02 00 00 	mov    %ebx,0x218(%esp)
  104a7a:	8d 5c 24 18          	lea    0x18(%esp),%ebx
  104a7e:	66 90                	xchg   %ax,%ax
        cons_putc(*str);
  104a80:	89 04 24             	mov    %eax,(%esp)
        str += 1;
  104a83:	43                   	inc    %ebx
        cons_putc(*str);
  104a84:	e8 37 ba ff ff       	call   1004c0 <cons_putc>
    while (*str) {
  104a89:	0f be 03             	movsbl (%ebx),%eax
  104a8c:	84 c0                	test   %al,%al
  104a8e:	75 f0                	jne    104a80 <vdprintf+0x60>
  104a90:	8b 9c 24 18 02 00 00 	mov    0x218(%esp),%ebx
    cputs(b.buf);
    debug_unlock();
  104a97:	e8 e4 fc ff ff       	call   104780 <debug_unlock>

    return b.cnt;
}
  104a9c:	8b 44 24 14          	mov    0x14(%esp),%eax
  104aa0:	81 c4 1c 02 00 00    	add    $0x21c,%esp
  104aa6:	c3                   	ret
  104aa7:	90                   	nop
  104aa8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  104aaf:	00 

00104ab0 <dprintf>:

int dprintf(const char *fmt, ...)
{
  104ab0:	83 ec 08             	sub    $0x8,%esp
    va_list ap;
    int cnt;

    va_start(ap, fmt);
  104ab3:	8d 44 24 10          	lea    0x10(%esp),%eax
    cnt = vdprintf(fmt, ap);
  104ab7:	89 44 24 04          	mov    %eax,0x4(%esp)
  104abb:	8b 44 24 0c          	mov    0xc(%esp),%eax
  104abf:	89 04 24             	mov    %eax,(%esp)
  104ac2:	e8 59 ff ff ff       	call   104a20 <vdprintf>
    va_end(ap);

    return cnt;
}
  104ac7:	83 c4 08             	add    $0x8,%esp
  104aca:	c3                   	ret
  104acb:	66 90                	xchg   %ax,%ax
  104acd:	66 90                	xchg   %ax,%ax
  104acf:	66 90                	xchg   %ax,%ax
  104ad1:	66 90                	xchg   %ax,%ax
  104ad3:	66 90                	xchg   %ax,%ax
  104ad5:	66 90                	xchg   %ax,%ax
  104ad7:	66 90                	xchg   %ax,%ax
  104ad9:	66 90                	xchg   %ax,%ax
  104adb:	66 90                	xchg   %ax,%ax
  104add:	66 90                	xchg   %ax,%ax
  104adf:	90                   	nop

00104ae0 <printnum>:
 * Print a number (base <= 16) in reverse order,
 * using specified putch function and associated pointer putdat.
 */
static void printnum(putch_t putch, void *putdat, unsigned long long num,
                     unsigned base, int width, int padc)
{
  104ae0:	55                   	push   %ebp
  104ae1:	57                   	push   %edi
  104ae2:	89 d7                	mov    %edx,%edi
  104ae4:	56                   	push   %esi
  104ae5:	89 c6                	mov    %eax,%esi
  104ae7:	53                   	push   %ebx
  104ae8:	83 ec 2c             	sub    $0x2c,%esp
  104aeb:	8b 6c 24 50          	mov    0x50(%esp),%ebp
  104aef:	8b 44 24 40          	mov    0x40(%esp),%eax
  104af3:	8b 5c 24 48          	mov    0x48(%esp),%ebx
  104af7:	8b 4c 24 44          	mov    0x44(%esp),%ecx
  104afb:	89 6c 24 20          	mov    %ebp,0x20(%esp)
    /* first recursively print all preceding (more significant) digits */
    if (num >= base) {
  104aff:	31 ed                	xor    %ebp,%ebp
{
  104b01:	8b 54 24 4c          	mov    0x4c(%esp),%edx
    if (num >= base) {
  104b05:	89 6c 24 18          	mov    %ebp,0x18(%esp)
{
  104b09:	89 44 24 1c          	mov    %eax,0x1c(%esp)
    if (num >= base) {
  104b0d:	39 d8                	cmp    %ebx,%eax
  104b0f:	89 5c 24 14          	mov    %ebx,0x14(%esp)
  104b13:	89 c8                	mov    %ecx,%eax
  104b15:	1b 44 24 18          	sbb    0x18(%esp),%eax
        printnum(putch, putdat, num / base, base, width - 1, padc);
    } else {
        /* print any needed pad characters before first digit */
        while (--width > 0)
  104b19:	8d 6a ff             	lea    -0x1(%edx),%ebp
    if (num >= base) {
  104b1c:	73 62                	jae    104b80 <printnum+0xa0>
        while (--width > 0)
  104b1e:	4a                   	dec    %edx
  104b1f:	7e 1f                	jle    104b40 <printnum+0x60>
  104b21:	89 eb                	mov    %ebp,%ebx
  104b23:	8b 6c 24 20          	mov    0x20(%esp),%ebp
  104b27:	89 4c 24 20          	mov    %ecx,0x20(%esp)
  104b2b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
            putch(padc, putdat);
  104b30:	89 7c 24 04          	mov    %edi,0x4(%esp)
  104b34:	89 2c 24             	mov    %ebp,(%esp)
  104b37:	ff d6                	call   *%esi
        while (--width > 0)
  104b39:	4b                   	dec    %ebx
  104b3a:	75 f4                	jne    104b30 <printnum+0x50>
  104b3c:	8b 4c 24 20          	mov    0x20(%esp),%ecx
    }

    // then print this (the least significant) digit
    putch("0123456789abcdef"[num % base], putdat);
  104b40:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  104b44:	8b 44 24 14          	mov    0x14(%esp),%eax
  104b48:	89 7c 24 44          	mov    %edi,0x44(%esp)
  104b4c:	8b 54 24 18          	mov    0x18(%esp),%edx
  104b50:	89 44 24 08          	mov    %eax,0x8(%esp)
  104b54:	8b 44 24 1c          	mov    0x1c(%esp),%eax
  104b58:	89 54 24 0c          	mov    %edx,0xc(%esp)
  104b5c:	89 04 24             	mov    %eax,(%esp)
  104b5f:	e8 0c 76 00 00       	call   10c170 <__umoddi3>
  104b64:	0f be 80 f1 c6 10 00 	movsbl 0x10c6f1(%eax),%eax
  104b6b:	89 44 24 40          	mov    %eax,0x40(%esp)
}
  104b6f:	83 c4 2c             	add    $0x2c,%esp
    putch("0123456789abcdef"[num % base], putdat);
  104b72:	89 f0                	mov    %esi,%eax
}
  104b74:	5b                   	pop    %ebx
  104b75:	5e                   	pop    %esi
  104b76:	5f                   	pop    %edi
  104b77:	5d                   	pop    %ebp
    putch("0123456789abcdef"[num % base], putdat);
  104b78:	ff e0                	jmp    *%eax
  104b7a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
        printnum(putch, putdat, num / base, base, width - 1, padc);
  104b80:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
  104b84:	8b 44 24 20          	mov    0x20(%esp),%eax
  104b88:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  104b8c:	8b 54 24 0c          	mov    0xc(%esp),%edx
  104b90:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  104b94:	89 4c 24 28          	mov    %ecx,0x28(%esp)
  104b98:	89 44 24 10          	mov    %eax,0x10(%esp)
  104b9c:	8b 44 24 08          	mov    0x8(%esp),%eax
  104ba0:	89 54 24 24          	mov    %edx,0x24(%esp)
  104ba4:	8b 54 24 18          	mov    0x18(%esp),%edx
  104ba8:	89 44 24 20          	mov    %eax,0x20(%esp)
  104bac:	8b 44 24 14          	mov    0x14(%esp),%eax
  104bb0:	89 54 24 0c          	mov    %edx,0xc(%esp)
  104bb4:	8b 54 24 1c          	mov    0x1c(%esp),%edx
  104bb8:	89 44 24 08          	mov    %eax,0x8(%esp)
  104bbc:	89 14 24             	mov    %edx,(%esp)
  104bbf:	e8 8c 74 00 00       	call   10c050 <__udivdi3>
  104bc4:	8b 4c 24 20          	mov    0x20(%esp),%ecx
  104bc8:	8b 5c 24 24          	mov    0x24(%esp),%ebx
  104bcc:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  104bd0:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
  104bd4:	89 04 24             	mov    %eax,(%esp)
  104bd7:	89 f0                	mov    %esi,%eax
  104bd9:	89 54 24 04          	mov    %edx,0x4(%esp)
  104bdd:	89 fa                	mov    %edi,%edx
  104bdf:	e8 fc fe ff ff       	call   104ae0 <printnum>
  104be4:	8b 4c 24 28          	mov    0x28(%esp),%ecx
  104be8:	e9 53 ff ff ff       	jmp    104b40 <printnum+0x60>
  104bed:	8d 76 00             	lea    0x0(%esi),%esi

00104bf0 <vprintfmt>:
    else
        return va_arg(*ap, int);
}

void vprintfmt(putch_t putch, void *putdat, const char *fmt, va_list ap)
{
  104bf0:	55                   	push   %ebp
  104bf1:	57                   	push   %edi
  104bf2:	56                   	push   %esi
  104bf3:	53                   	push   %ebx
  104bf4:	83 ec 30             	sub    $0x30,%esp
  104bf7:	8b 74 24 44          	mov    0x44(%esp),%esi
  104bfb:	8b 7c 24 48          	mov    0x48(%esp),%edi
  104bff:	8b 6c 24 4c          	mov    0x4c(%esp),%ebp
    unsigned long long num;
    int base, lflag, width, precision, altflag;
    char padc;

    while (1) {
        while ((ch = *(unsigned char *) fmt++) != '%') {
  104c03:	0f b6 45 00          	movzbl 0x0(%ebp),%eax
  104c07:	8d 5d 01             	lea    0x1(%ebp),%ebx
  104c0a:	83 f8 25             	cmp    $0x25,%eax
  104c0d:	75 1c                	jne    104c2b <vprintfmt+0x3b>
  104c0f:	eb 2f                	jmp    104c40 <vprintfmt+0x50>
  104c11:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
            if (ch == '\0')
                return;
            putch(ch, putdat);
  104c18:	89 04 24             	mov    %eax,(%esp)
        while ((ch = *(unsigned char *) fmt++) != '%') {
  104c1b:	43                   	inc    %ebx
            putch(ch, putdat);
  104c1c:	89 7c 24 04          	mov    %edi,0x4(%esp)
  104c20:	ff d6                	call   *%esi
        while ((ch = *(unsigned char *) fmt++) != '%') {
  104c22:	0f b6 43 ff          	movzbl -0x1(%ebx),%eax
  104c26:	83 f8 25             	cmp    $0x25,%eax
  104c29:	74 15                	je     104c40 <vprintfmt+0x50>
            if (ch == '\0')
  104c2b:	85 c0                	test   %eax,%eax
  104c2d:	75 e9                	jne    104c18 <vprintfmt+0x28>
            for (fmt--; fmt[-1] != '%'; fmt--)
                /* do nothing */ ;
            break;
        }
    }
}
  104c2f:	83 c4 30             	add    $0x30,%esp
  104c32:	5b                   	pop    %ebx
  104c33:	5e                   	pop    %esi
  104c34:	5f                   	pop    %edi
  104c35:	5d                   	pop    %ebp
  104c36:	c3                   	ret
  104c37:	90                   	nop
  104c38:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  104c3f:	00 
        padc = ' ';
  104c40:	c6 44 24 24 20       	movb   $0x20,0x24(%esp)
        altflag = 0;
  104c45:	31 c0                	xor    %eax,%eax
        precision = -1;
  104c47:	b9 ff ff ff ff       	mov    $0xffffffff,%ecx
        altflag = 0;
  104c4c:	89 44 24 18          	mov    %eax,0x18(%esp)
        width = -1;
  104c50:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  104c55:	89 44 24 14          	mov    %eax,0x14(%esp)
        lflag = 0;
  104c59:	31 c0                	xor    %eax,%eax
  104c5b:	89 44 24 20          	mov    %eax,0x20(%esp)
        switch (ch = *(unsigned char *) fmt++) {
  104c5f:	0f b6 13             	movzbl (%ebx),%edx
  104c62:	8d 6b 01             	lea    0x1(%ebx),%ebp
  104c65:	88 d0                	mov    %dl,%al
  104c67:	2c 23                	sub    $0x23,%al
  104c69:	3c 55                	cmp    $0x55,%al
  104c6b:	77 23                	ja     104c90 <vprintfmt+0xa0>
  104c6d:	0f b6 c0             	movzbl %al,%eax
  104c70:	ff 24 85 f8 ec 10 00 	jmp    *0x10ecf8(,%eax,4)
            lflag++;
  104c77:	ff 44 24 20          	incl   0x20(%esp)
        switch (ch = *(unsigned char *) fmt++) {
  104c7b:	89 eb                	mov    %ebp,%ebx
  104c7d:	0f b6 13             	movzbl (%ebx),%edx
  104c80:	8d 6b 01             	lea    0x1(%ebx),%ebp
  104c83:	88 d0                	mov    %dl,%al
  104c85:	2c 23                	sub    $0x23,%al
  104c87:	3c 55                	cmp    $0x55,%al
  104c89:	76 e2                	jbe    104c6d <vprintfmt+0x7d>
  104c8b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
            putch('%', putdat);
  104c90:	89 7c 24 04          	mov    %edi,0x4(%esp)
            for (fmt--; fmt[-1] != '%'; fmt--)
  104c94:	89 dd                	mov    %ebx,%ebp
            putch('%', putdat);
  104c96:	c7 04 24 25 00 00 00 	movl   $0x25,(%esp)
  104c9d:	ff d6                	call   *%esi
            for (fmt--; fmt[-1] != '%'; fmt--)
  104c9f:	80 7b ff 25          	cmpb   $0x25,-0x1(%ebx)
  104ca3:	0f 84 5a ff ff ff    	je     104c03 <vprintfmt+0x13>
  104ca9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  104cb0:	4d                   	dec    %ebp
  104cb1:	80 7d ff 25          	cmpb   $0x25,-0x1(%ebp)
  104cb5:	75 f9                	jne    104cb0 <vprintfmt+0xc0>
  104cb7:	e9 47 ff ff ff       	jmp    104c03 <vprintfmt+0x13>
  104cbc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
                if (ch < '0' || ch > '9')
  104cc0:	0f be 43 01          	movsbl 0x1(%ebx),%eax
                precision = precision * 10 + ch - '0';
  104cc4:	8d 4a d0             	lea    -0x30(%edx),%ecx
        switch (ch = *(unsigned char *) fmt++) {
  104cc7:	89 eb                	mov    %ebp,%ebx
                if (ch < '0' || ch > '9')
  104cc9:	8d 50 d0             	lea    -0x30(%eax),%edx
  104ccc:	83 fa 09             	cmp    $0x9,%edx
  104ccf:	77 22                	ja     104cf3 <vprintfmt+0x103>
  104cd1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  104cd8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  104cdf:	00 
                precision = precision * 10 + ch - '0';
  104ce0:	8d 14 89             	lea    (%ecx,%ecx,4),%edx
            for (precision = 0;; ++fmt) {
  104ce3:	43                   	inc    %ebx
                precision = precision * 10 + ch - '0';
  104ce4:	8d 4c 50 d0          	lea    -0x30(%eax,%edx,2),%ecx
                ch = *fmt;
  104ce8:	0f be 03             	movsbl (%ebx),%eax
                if (ch < '0' || ch > '9')
  104ceb:	8d 50 d0             	lea    -0x30(%eax),%edx
  104cee:	83 fa 09             	cmp    $0x9,%edx
  104cf1:	76 ed                	jbe    104ce0 <vprintfmt+0xf0>
            if (width < 0)
  104cf3:	8b 44 24 14          	mov    0x14(%esp),%eax
  104cf7:	85 c0                	test   %eax,%eax
                width = precision, precision = -1;
  104cf9:	0f 48 c1             	cmovs  %ecx,%eax
  104cfc:	89 44 24 14          	mov    %eax,0x14(%esp)
  104d00:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  104d05:	0f 48 c8             	cmovs  %eax,%ecx
  104d08:	e9 52 ff ff ff       	jmp    104c5f <vprintfmt+0x6f>
            putch('0', putdat);
  104d0d:	89 7c 24 04          	mov    %edi,0x4(%esp)
            goto number;
  104d11:	bb 10 00 00 00       	mov    $0x10,%ebx
            putch('0', putdat);
  104d16:	c7 04 24 30 00 00 00 	movl   $0x30,(%esp)
  104d1d:	ff d6                	call   *%esi
            putch('x', putdat);
  104d1f:	89 7c 24 04          	mov    %edi,0x4(%esp)
  104d23:	c7 04 24 78 00 00 00 	movl   $0x78,(%esp)
  104d2a:	ff d6                	call   *%esi
            num = (unsigned long long) (uintptr_t) va_arg(ap, void *);
  104d2c:	8b 44 24 50          	mov    0x50(%esp),%eax
  104d30:	31 c9                	xor    %ecx,%ecx
  104d32:	8b 10                	mov    (%eax),%edx
  104d34:	83 c0 04             	add    $0x4,%eax
  104d37:	89 44 24 50          	mov    %eax,0x50(%esp)
            printnum(putch, putdat, num, base, width, padc);
  104d3b:	89 14 24             	mov    %edx,(%esp)
  104d3e:	0f be 44 24 24       	movsbl 0x24(%esp),%eax
  104d43:	89 fa                	mov    %edi,%edx
  104d45:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  104d49:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  104d4d:	89 44 24 10          	mov    %eax,0x10(%esp)
  104d51:	8b 44 24 14          	mov    0x14(%esp),%eax
  104d55:	89 44 24 0c          	mov    %eax,0xc(%esp)
  104d59:	89 f0                	mov    %esi,%eax
  104d5b:	e8 80 fd ff ff       	call   104ae0 <printnum>
            break;
  104d60:	e9 9e fe ff ff       	jmp    104c03 <vprintfmt+0x13>
            putch(va_arg(ap, int), putdat);
  104d65:	89 7c 24 04          	mov    %edi,0x4(%esp)
  104d69:	8b 44 24 50          	mov    0x50(%esp),%eax
  104d6d:	8b 00                	mov    (%eax),%eax
  104d6f:	89 04 24             	mov    %eax,(%esp)
  104d72:	ff d6                	call   *%esi
  104d74:	8b 44 24 50          	mov    0x50(%esp),%eax
  104d78:	83 c0 04             	add    $0x4,%eax
  104d7b:	89 44 24 50          	mov    %eax,0x50(%esp)
            break;
  104d7f:	e9 7f fe ff ff       	jmp    104c03 <vprintfmt+0x13>
    if (lflag >= 2)
  104d84:	83 7c 24 20 01       	cmpl   $0x1,0x20(%esp)
        return va_arg(*ap, long long);
  104d89:	8b 44 24 50          	mov    0x50(%esp),%eax
    if (lflag >= 2)
  104d8d:	0f 8f ba 01 00 00    	jg     104f4d <vprintfmt+0x35d>
        return va_arg(*ap, long);
  104d93:	8b 4c 24 50          	mov    0x50(%esp),%ecx
  104d97:	8b 00                	mov    (%eax),%eax
  104d99:	83 c1 04             	add    $0x4,%ecx
  104d9c:	89 4c 24 50          	mov    %ecx,0x50(%esp)
  104da0:	99                   	cltd
            num = getint(&ap, lflag);
  104da1:	89 d1                	mov    %edx,%ecx
            if ((long long) num < 0) {
  104da3:	bb 0a 00 00 00       	mov    $0xa,%ebx
  104da8:	85 c9                	test   %ecx,%ecx
            num = getint(&ap, lflag);
  104daa:	89 c2                	mov    %eax,%edx
            if ((long long) num < 0) {
  104dac:	79 8d                	jns    104d3b <vprintfmt+0x14b>
  104dae:	89 4c 24 1c          	mov    %ecx,0x1c(%esp)
                putch('-', putdat);
  104db2:	89 44 24 18          	mov    %eax,0x18(%esp)
  104db6:	89 7c 24 04          	mov    %edi,0x4(%esp)
  104dba:	c7 04 24 2d 00 00 00 	movl   $0x2d,(%esp)
  104dc1:	ff d6                	call   *%esi
                num = -(long long) num;
  104dc3:	8b 54 24 18          	mov    0x18(%esp),%edx
  104dc7:	31 c9                	xor    %ecx,%ecx
  104dc9:	f7 da                	neg    %edx
  104dcb:	1b 4c 24 1c          	sbb    0x1c(%esp),%ecx
  104dcf:	e9 67 ff ff ff       	jmp    104d3b <vprintfmt+0x14b>
            altflag = 1;
  104dd4:	b8 01 00 00 00       	mov    $0x1,%eax
        switch (ch = *(unsigned char *) fmt++) {
  104dd9:	89 eb                	mov    %ebp,%ebx
            altflag = 1;
  104ddb:	89 44 24 18          	mov    %eax,0x18(%esp)
            goto reswitch;
  104ddf:	e9 7b fe ff ff       	jmp    104c5f <vprintfmt+0x6f>
            if (width < 0)
  104de4:	8b 54 24 14          	mov    0x14(%esp),%edx
  104de8:	31 c0                	xor    %eax,%eax
        switch (ch = *(unsigned char *) fmt++) {
  104dea:	89 eb                	mov    %ebp,%ebx
            if (width < 0)
  104dec:	85 d2                	test   %edx,%edx
  104dee:	0f 49 c2             	cmovns %edx,%eax
  104df1:	89 44 24 14          	mov    %eax,0x14(%esp)
            goto reswitch;
  104df5:	e9 65 fe ff ff       	jmp    104c5f <vprintfmt+0x6f>
        return va_arg(*ap, unsigned long long);
  104dfa:	8b 44 24 50          	mov    0x50(%esp),%eax
    if (lflag >= 2)
  104dfe:	83 7c 24 20 01       	cmpl   $0x1,0x20(%esp)
        return va_arg(*ap, unsigned long long);
  104e03:	8b 10                	mov    (%eax),%edx
    if (lflag >= 2)
  104e05:	0f 8f 57 01 00 00    	jg     104f62 <vprintfmt+0x372>
        return va_arg(*ap, unsigned long);
  104e0b:	83 c0 04             	add    $0x4,%eax
  104e0e:	31 c9                	xor    %ecx,%ecx
  104e10:	89 44 24 50          	mov    %eax,0x50(%esp)
  104e14:	bb 0a 00 00 00       	mov    $0xa,%ebx
  104e19:	e9 1d ff ff ff       	jmp    104d3b <vprintfmt+0x14b>
        return va_arg(*ap, unsigned long long);
  104e1e:	8b 44 24 50          	mov    0x50(%esp),%eax
    if (lflag >= 2)
  104e22:	83 7c 24 20 01       	cmpl   $0x1,0x20(%esp)
        return va_arg(*ap, unsigned long long);
  104e27:	8b 10                	mov    (%eax),%edx
    if (lflag >= 2)
  104e29:	0f 8f 47 01 00 00    	jg     104f76 <vprintfmt+0x386>
        return va_arg(*ap, unsigned long);
  104e2f:	83 c0 04             	add    $0x4,%eax
  104e32:	31 c9                	xor    %ecx,%ecx
  104e34:	89 44 24 50          	mov    %eax,0x50(%esp)
  104e38:	bb 10 00 00 00       	mov    $0x10,%ebx
  104e3d:	e9 f9 fe ff ff       	jmp    104d3b <vprintfmt+0x14b>
            if ((p = va_arg(ap, char *)) == NULL)
  104e42:	8b 44 24 50          	mov    0x50(%esp),%eax
  104e46:	83 c0 04             	add    $0x4,%eax
  104e49:	89 44 24 28          	mov    %eax,0x28(%esp)
  104e4d:	8b 44 24 50          	mov    0x50(%esp),%eax
  104e51:	8b 18                	mov    (%eax),%ebx
            if (width > 0 && padc != '-')
  104e53:	8b 44 24 14          	mov    0x14(%esp),%eax
            if ((p = va_arg(ap, char *)) == NULL)
  104e57:	89 5c 24 20          	mov    %ebx,0x20(%esp)
            if (width > 0 && padc != '-')
  104e5b:	85 c0                	test   %eax,%eax
  104e5d:	0f 9f c2             	setg   %dl
  104e60:	80 7c 24 24 2d       	cmpb   $0x2d,0x24(%esp)
  104e65:	0f 95 c0             	setne  %al
  104e68:	20 c2                	and    %al,%dl
            if ((p = va_arg(ap, char *)) == NULL)
  104e6a:	85 db                	test   %ebx,%ebx
  104e6c:	0f 84 30 01 00 00    	je     104fa2 <vprintfmt+0x3b2>
            if (width > 0 && padc != '-')
  104e72:	84 d2                	test   %dl,%dl
  104e74:	0f 85 43 01 00 00    	jne    104fbd <vprintfmt+0x3cd>
                 (ch = *p++) != '\0' && (precision < 0 || --precision >= 0);
  104e7a:	8b 44 24 20          	mov    0x20(%esp),%eax
  104e7e:	0f be 10             	movsbl (%eax),%edx
  104e81:	85 d2                	test   %edx,%edx
  104e83:	89 d0                	mov    %edx,%eax
  104e85:	0f 84 97 00 00 00    	je     104f22 <vprintfmt+0x332>
  104e8b:	89 6c 24 4c          	mov    %ebp,0x4c(%esp)
  104e8f:	8b 5c 24 20          	mov    0x20(%esp),%ebx
  104e93:	89 cd                	mov    %ecx,%ebp
  104e95:	43                   	inc    %ebx
  104e96:	eb 20                	jmp    104eb8 <vprintfmt+0x2c8>
  104e98:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  104e9f:	00 
                    putch(ch, putdat);
  104ea0:	89 14 24             	mov    %edx,(%esp)
                 (ch = *p++) != '\0' && (precision < 0 || --precision >= 0);
  104ea3:	43                   	inc    %ebx
                    putch(ch, putdat);
  104ea4:	89 7c 24 04          	mov    %edi,0x4(%esp)
  104ea8:	ff d6                	call   *%esi
                 (ch = *p++) != '\0' && (precision < 0 || --precision >= 0);
  104eaa:	0f be 53 ff          	movsbl -0x1(%ebx),%edx
                 width--)
  104eae:	ff 4c 24 14          	decl   0x14(%esp)
                 (ch = *p++) != '\0' && (precision < 0 || --precision >= 0);
  104eb2:	85 d2                	test   %edx,%edx
  104eb4:	89 d0                	mov    %edx,%eax
  104eb6:	74 66                	je     104f1e <vprintfmt+0x32e>
  104eb8:	85 ed                	test   %ebp,%ebp
  104eba:	78 05                	js     104ec1 <vprintfmt+0x2d1>
  104ebc:	83 ed 01             	sub    $0x1,%ebp
  104ebf:	72 5d                	jb     104f1e <vprintfmt+0x32e>
                if (altflag && (ch < ' ' || ch > '~'))
  104ec1:	8b 4c 24 18          	mov    0x18(%esp),%ecx
  104ec5:	85 c9                	test   %ecx,%ecx
  104ec7:	74 d7                	je     104ea0 <vprintfmt+0x2b0>
  104ec9:	0f be c8             	movsbl %al,%ecx
  104ecc:	83 e9 20             	sub    $0x20,%ecx
  104ecf:	83 f9 5e             	cmp    $0x5e,%ecx
  104ed2:	76 cc                	jbe    104ea0 <vprintfmt+0x2b0>
                    putch('?', putdat);
  104ed4:	89 7c 24 04          	mov    %edi,0x4(%esp)
                 (ch = *p++) != '\0' && (precision < 0 || --precision >= 0);
  104ed8:	43                   	inc    %ebx
                    putch('?', putdat);
  104ed9:	c7 04 24 3f 00 00 00 	movl   $0x3f,(%esp)
  104ee0:	ff d6                	call   *%esi
                 (ch = *p++) != '\0' && (precision < 0 || --precision >= 0);
  104ee2:	0f be 4b ff          	movsbl -0x1(%ebx),%ecx
                 width--)
  104ee6:	ff 4c 24 14          	decl   0x14(%esp)
                 (ch = *p++) != '\0' && (precision < 0 || --precision >= 0);
  104eea:	85 c9                	test   %ecx,%ecx
  104eec:	89 c8                	mov    %ecx,%eax
  104eee:	89 ca                	mov    %ecx,%edx
  104ef0:	74 2c                	je     104f1e <vprintfmt+0x32e>
  104ef2:	85 ed                	test   %ebp,%ebp
  104ef4:	79 c6                	jns    104ebc <vprintfmt+0x2cc>
  104ef6:	eb d4                	jmp    104ecc <vprintfmt+0x2dc>
            putch(ch, putdat);
  104ef8:	89 7c 24 04          	mov    %edi,0x4(%esp)
  104efc:	c7 04 24 25 00 00 00 	movl   $0x25,(%esp)
  104f03:	ff d6                	call   *%esi
            break;
  104f05:	e9 f9 fc ff ff       	jmp    104c03 <vprintfmt+0x13>
            precision = va_arg(ap, int);
  104f0a:	8b 44 24 50          	mov    0x50(%esp),%eax
        switch (ch = *(unsigned char *) fmt++) {
  104f0e:	89 eb                	mov    %ebp,%ebx
            precision = va_arg(ap, int);
  104f10:	8b 08                	mov    (%eax),%ecx
  104f12:	83 c0 04             	add    $0x4,%eax
  104f15:	89 44 24 50          	mov    %eax,0x50(%esp)
            goto process_precision;
  104f19:	e9 d5 fd ff ff       	jmp    104cf3 <vprintfmt+0x103>
  104f1e:	8b 6c 24 4c          	mov    0x4c(%esp),%ebp
            for (; width > 0; width--)
  104f22:	8b 5c 24 14          	mov    0x14(%esp),%ebx
  104f26:	85 db                	test   %ebx,%ebx
  104f28:	7e 16                	jle    104f40 <vprintfmt+0x350>
  104f2a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
                putch(' ', putdat);
  104f30:	89 7c 24 04          	mov    %edi,0x4(%esp)
  104f34:	c7 04 24 20 00 00 00 	movl   $0x20,(%esp)
  104f3b:	ff d6                	call   *%esi
            for (; width > 0; width--)
  104f3d:	4b                   	dec    %ebx
  104f3e:	75 f0                	jne    104f30 <vprintfmt+0x340>
            if ((p = va_arg(ap, char *)) == NULL)
  104f40:	8b 44 24 28          	mov    0x28(%esp),%eax
  104f44:	89 44 24 50          	mov    %eax,0x50(%esp)
  104f48:	e9 b6 fc ff ff       	jmp    104c03 <vprintfmt+0x13>
        return va_arg(*ap, long long);
  104f4d:	8b 4c 24 50          	mov    0x50(%esp),%ecx
  104f51:	8b 50 04             	mov    0x4(%eax),%edx
  104f54:	8b 00                	mov    (%eax),%eax
  104f56:	83 c1 08             	add    $0x8,%ecx
  104f59:	89 4c 24 50          	mov    %ecx,0x50(%esp)
  104f5d:	e9 3f fe ff ff       	jmp    104da1 <vprintfmt+0x1b1>
        return va_arg(*ap, unsigned long long);
  104f62:	8b 48 04             	mov    0x4(%eax),%ecx
  104f65:	83 c0 08             	add    $0x8,%eax
  104f68:	bb 0a 00 00 00       	mov    $0xa,%ebx
  104f6d:	89 44 24 50          	mov    %eax,0x50(%esp)
  104f71:	e9 c5 fd ff ff       	jmp    104d3b <vprintfmt+0x14b>
  104f76:	8b 48 04             	mov    0x4(%eax),%ecx
  104f79:	83 c0 08             	add    $0x8,%eax
  104f7c:	bb 10 00 00 00       	mov    $0x10,%ebx
  104f81:	89 44 24 50          	mov    %eax,0x50(%esp)
  104f85:	e9 b1 fd ff ff       	jmp    104d3b <vprintfmt+0x14b>
        switch (ch = *(unsigned char *) fmt++) {
  104f8a:	c6 44 24 24 30       	movb   $0x30,0x24(%esp)
  104f8f:	89 eb                	mov    %ebp,%ebx
  104f91:	e9 c9 fc ff ff       	jmp    104c5f <vprintfmt+0x6f>
            padc = '-';
  104f96:	c6 44 24 24 2d       	movb   $0x2d,0x24(%esp)
        switch (ch = *(unsigned char *) fmt++) {
  104f9b:	89 eb                	mov    %ebp,%ebx
  104f9d:	e9 bd fc ff ff       	jmp    104c5f <vprintfmt+0x6f>
            if (width > 0 && padc != '-')
  104fa2:	84 d2                	test   %dl,%dl
  104fa4:	75 76                	jne    10501c <vprintfmt+0x42c>
  104fa6:	89 6c 24 4c          	mov    %ebp,0x4c(%esp)
                 (ch = *p++) != '\0' && (precision < 0 || --precision >= 0);
  104faa:	bb 03 c7 10 00       	mov    $0x10c703,%ebx
  104faf:	b0 28                	mov    $0x28,%al
  104fb1:	ba 28 00 00 00       	mov    $0x28,%edx
  104fb6:	89 cd                	mov    %ecx,%ebp
  104fb8:	e9 fb fe ff ff       	jmp    104eb8 <vprintfmt+0x2c8>
                for (width -= strnlen(p, precision); width > 0; width--)
  104fbd:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  104fc1:	89 1c 24             	mov    %ebx,(%esp)
  104fc4:	89 4c 24 2c          	mov    %ecx,0x2c(%esp)
  104fc8:	e8 a3 f5 ff ff       	call   104570 <strnlen>
  104fcd:	8b 4c 24 2c          	mov    0x2c(%esp),%ecx
  104fd1:	29 44 24 14          	sub    %eax,0x14(%esp)
  104fd5:	8b 5c 24 14          	mov    0x14(%esp),%ebx
  104fd9:	85 db                	test   %ebx,%ebx
  104fdb:	7e 29                	jle    105006 <vprintfmt+0x416>
                    putch(padc, putdat);
  104fdd:	89 6c 24 4c          	mov    %ebp,0x4c(%esp)
  104fe1:	8b 6c 24 14          	mov    0x14(%esp),%ebp
  104fe5:	0f be 5c 24 24       	movsbl 0x24(%esp),%ebx
  104fea:	89 4c 24 24          	mov    %ecx,0x24(%esp)
  104fee:	89 7c 24 04          	mov    %edi,0x4(%esp)
  104ff2:	89 1c 24             	mov    %ebx,(%esp)
  104ff5:	ff d6                	call   *%esi
                for (width -= strnlen(p, precision); width > 0; width--)
  104ff7:	4d                   	dec    %ebp
  104ff8:	75 f4                	jne    104fee <vprintfmt+0x3fe>
  104ffa:	89 6c 24 14          	mov    %ebp,0x14(%esp)
  104ffe:	8b 4c 24 24          	mov    0x24(%esp),%ecx
  105002:	8b 6c 24 4c          	mov    0x4c(%esp),%ebp
                 (ch = *p++) != '\0' && (precision < 0 || --precision >= 0);
  105006:	8b 44 24 20          	mov    0x20(%esp),%eax
  10500a:	0f be 10             	movsbl (%eax),%edx
  10500d:	85 d2                	test   %edx,%edx
  10500f:	89 d0                	mov    %edx,%eax
  105011:	0f 85 74 fe ff ff    	jne    104e8b <vprintfmt+0x29b>
  105017:	e9 24 ff ff ff       	jmp    104f40 <vprintfmt+0x350>
                for (width -= strnlen(p, precision); width > 0; width--)
  10501c:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  105020:	c7 04 24 02 c7 10 00 	movl   $0x10c702,(%esp)
  105027:	89 4c 24 2c          	mov    %ecx,0x2c(%esp)
  10502b:	e8 40 f5 ff ff       	call   104570 <strnlen>
                p = "(null)";
  105030:	ba 02 c7 10 00       	mov    $0x10c702,%edx
                for (width -= strnlen(p, precision); width > 0; width--)
  105035:	8b 4c 24 2c          	mov    0x2c(%esp),%ecx
                p = "(null)";
  105039:	89 54 24 20          	mov    %edx,0x20(%esp)
                for (width -= strnlen(p, precision); width > 0; width--)
  10503d:	29 44 24 14          	sub    %eax,0x14(%esp)
  105041:	8b 44 24 14          	mov    0x14(%esp),%eax
  105045:	85 c0                	test   %eax,%eax
  105047:	7f 94                	jg     104fdd <vprintfmt+0x3ed>
                 (ch = *p++) != '\0' && (precision < 0 || --precision >= 0);
  105049:	b0 28                	mov    $0x28,%al
  10504b:	ba 28 00 00 00       	mov    $0x28,%edx
  105050:	e9 36 fe ff ff       	jmp    104e8b <vprintfmt+0x29b>
  105055:	66 90                	xchg   %ax,%ax
  105057:	66 90                	xchg   %ax,%ax
  105059:	66 90                	xchg   %ax,%ax
  10505b:	66 90                	xchg   %ax,%ax
  10505d:	66 90                	xchg   %ax,%ax
  10505f:	90                   	nop

00105060 <kstack_switch>:
#include "seg.h"

#define offsetof(type, member) __builtin_offsetof(type, member)

void kstack_switch(uint32_t pid)
{
  105060:	83 ec 08             	sub    $0x8,%esp
  105063:	89 5c 24 04          	mov    %ebx,0x4(%esp)
  105067:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
    int cpu_idx = get_pcpu_idx();
  10506b:	e8 f0 12 00 00       	call   106360 <get_pcpu_idx>
    struct kstack *ks = (struct kstack *) get_pcpu_kstack_pointer(cpu_idx);
  105070:	89 04 24             	mov    %eax,(%esp)
  105073:	e8 28 13 00 00       	call   1063a0 <get_pcpu_kstack_pointer>
  105078:	89 c2                	mov    %eax,%edx

    /*
     * Switch to the new TSS.
     */
    ks->tss.ts_esp0 = (uint32_t) proc_kstack[pid].kstack_hi;
    ks->tss.ts_ss0 = CPU_GDT_KDATA;
  10507a:	66 c7 42 38 10 00    	movw   $0x10,0x38(%edx)
  105080:	8d 43 01             	lea    0x1(%ebx),%eax
    ks->gdt[CPU_GDT_TSS >> 3] =
        SEGDESC16(STS_T32A, (uint32_t) &proc_kstack[pid].tss, sizeof(tss_t) - 1, 0);
    ks->gdt[CPU_GDT_TSS >> 3].sd_s = 0;
    ltr(CPU_GDT_TSS);
}
  105083:	8b 5c 24 04          	mov    0x4(%esp),%ebx
    ks->gdt[CPU_GDT_TSS >> 3] =
  105087:	66 c7 42 28 eb 00    	movw   $0xeb,0x28(%edx)
  10508d:	c1 e0 0c             	shl    $0xc,%eax
  105090:	66 c7 42 2d 89 40    	movw   $0x4089,0x2d(%edx)
    ks->tss.ts_esp0 = (uint32_t) proc_kstack[pid].kstack_hi;
  105096:	8d 88 00 30 15 00    	lea    0x153000(%eax),%ecx
        SEGDESC16(STS_T32A, (uint32_t) &proc_kstack[pid].tss, sizeof(tss_t) - 1, 0);
  10509c:	05 30 20 15 00       	add    $0x152030,%eax
    ks->tss.ts_esp0 = (uint32_t) proc_kstack[pid].kstack_hi;
  1050a1:	89 4a 34             	mov    %ecx,0x34(%edx)
        SEGDESC16(STS_T32A, (uint32_t) &proc_kstack[pid].tss, sizeof(tss_t) - 1, 0);
  1050a4:	89 c1                	mov    %eax,%ecx
    ks->gdt[CPU_GDT_TSS >> 3] =
  1050a6:	66 89 42 2a          	mov    %ax,0x2a(%edx)
        SEGDESC16(STS_T32A, (uint32_t) &proc_kstack[pid].tss, sizeof(tss_t) - 1, 0);
  1050aa:	c1 e8 18             	shr    $0x18,%eax
    ks->gdt[CPU_GDT_TSS >> 3] =
  1050ad:	88 42 2f             	mov    %al,0x2f(%edx)
        SEGDESC16(STS_T32A, (uint32_t) &proc_kstack[pid].tss, sizeof(tss_t) - 1, 0);
  1050b0:	c1 e9 10             	shr    $0x10,%ecx
    ltr(CPU_GDT_TSS);
  1050b3:	b8 28 00 00 00       	mov    $0x28,%eax
    ks->gdt[CPU_GDT_TSS >> 3] =
  1050b8:	88 4a 2c             	mov    %cl,0x2c(%edx)
    ltr(CPU_GDT_TSS);
  1050bb:	89 44 24 0c          	mov    %eax,0xc(%esp)
}
  1050bf:	83 c4 08             	add    $0x8,%esp
    ltr(CPU_GDT_TSS);
  1050c2:	e9 39 05 00 00       	jmp    105600 <ltr>
  1050c7:	90                   	nop
  1050c8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1050cf:	00 

001050d0 <seg_init>:

void seg_init(int cpu_idx)
{
  1050d0:	83 ec 14             	sub    $0x14,%esp
  1050d3:	89 5c 24 10          	mov    %ebx,0x10(%esp)
  1050d7:	8b 5c 24 18          	mov    0x18(%esp),%ebx
    /* clear BSS */
    if (cpu_idx == 0) {
  1050db:	85 db                	test   %ebx,%ebx
  1050dd:	0f 84 0d 01 00 00    	je     1051f0 <seg_init+0x120>

    /* other fields */
    /* Set the KSTACK_MAGIC value when we initialize the kstack */
    bsp_kstack[cpu_idx].magic = KSTACK_MAGIC;

    pseudodesc_t gdt_desc = {
  1050e3:	66 c7 44 24 0a 2f 00 	movw   $0x2f,0xa(%esp)
    bsp_kstack[cpu_idx].tss.ts_esp0 = (uint32_t) bsp_kstack[cpu_idx].kstack_hi;
  1050ea:	89 d9                	mov    %ebx,%ecx
  1050ec:	c1 e1 0c             	shl    $0xc,%ecx
    bsp_kstack[cpu_idx].gdt[0] = SEGDESC_NULL;
  1050ef:	c7 81 00 30 19 00 00 	movl   $0x0,0x193000(%ecx)
  1050f6:	00 00 00 
    bsp_kstack[cpu_idx].tss.ts_esp0 = (uint32_t) bsp_kstack[cpu_idx].kstack_hi;
  1050f9:	8d 81 00 30 19 00    	lea    0x193000(%ecx),%eax
    bsp_kstack[cpu_idx].gdt[0] = SEGDESC_NULL;
  1050ff:	c7 81 04 30 19 00 00 	movl   $0x0,0x193004(%ecx)
  105106:	00 00 00 
    bsp_kstack[cpu_idx].tss.ts_esp0 = (uint32_t) bsp_kstack[cpu_idx].kstack_hi;
  105109:	8d 91 00 40 19 00    	lea    0x194000(%ecx),%edx
  10510f:	89 50 34             	mov    %edx,0x34(%eax)
        SEGDESC16(STS_T32A, (uint32_t) &bsp_kstack[cpu_idx].tss, sizeof(tss_t) - 1, 0);
  105112:	8d 91 30 30 19 00    	lea    0x193030(%ecx),%edx
    bsp_kstack[cpu_idx].gdt[CPU_GDT_TSS >> 3] =
  105118:	66 89 50 2a          	mov    %dx,0x2a(%eax)
        SEGDESC16(STS_T32A, (uint32_t) &bsp_kstack[cpu_idx].tss, sizeof(tss_t) - 1, 0);
  10511c:	89 d1                	mov    %edx,%ecx
    bsp_kstack[cpu_idx].tss.ts_ss0 = CPU_GDT_KDATA;
  10511e:	66 c7 40 38 10 00    	movw   $0x10,0x38(%eax)
        SEGDESC16(STS_T32A, (uint32_t) &bsp_kstack[cpu_idx].tss, sizeof(tss_t) - 1, 0);
  105124:	c1 e9 10             	shr    $0x10,%ecx
    bsp_kstack[cpu_idx].gdt[CPU_GDT_TSS >> 3] =
  105127:	88 48 2c             	mov    %cl,0x2c(%eax)
        SEGDESC16(STS_T32A, (uint32_t) &bsp_kstack[cpu_idx].tss, sizeof(tss_t) - 1, 0);
  10512a:	c1 ea 18             	shr    $0x18,%edx
    bsp_kstack[cpu_idx].gdt[CPU_GDT_KCODE >> 3] =
  10512d:	c7 40 08 ff ff 00 00 	movl   $0xffff,0x8(%eax)
    bsp_kstack[cpu_idx].gdt[CPU_GDT_TSS >> 3] =
  105134:	8b 48 2c             	mov    0x2c(%eax),%ecx
    bsp_kstack[cpu_idx].gdt[CPU_GDT_KCODE >> 3] =
  105137:	c7 40 0c 00 9a cf 00 	movl   $0xcf9a00,0xc(%eax)
    bsp_kstack[cpu_idx].gdt[CPU_GDT_KDATA >> 3] =
  10513e:	c7 40 10 ff ff 00 00 	movl   $0xffff,0x10(%eax)
  105145:	c7 40 14 00 92 cf 00 	movl   $0xcf9200,0x14(%eax)
    bsp_kstack[cpu_idx].gdt[CPU_GDT_UCODE >> 3] =
  10514c:	c7 40 18 ff ff 00 00 	movl   $0xffff,0x18(%eax)
    bsp_kstack[cpu_idx].gdt[CPU_GDT_TSS >> 3] =
  105153:	81 e1 ff 10 c0 ff    	and    $0xffc010ff,%ecx
    bsp_kstack[cpu_idx].gdt[CPU_GDT_UCODE >> 3] =
  105159:	c7 40 1c 00 fa cf 00 	movl   $0xcffa00,0x1c(%eax)
    bsp_kstack[cpu_idx].gdt[CPU_GDT_TSS >> 3] =
  105160:	81 c9 00 89 00 00    	or     $0x8900,%ecx
  105166:	89 48 2c             	mov    %ecx,0x2c(%eax)
  105169:	88 50 2f             	mov    %dl,0x2f(%eax)
    bsp_kstack[cpu_idx].gdt[CPU_GDT_UDATA >> 3] =
  10516c:	c7 40 20 ff ff 00 00 	movl   $0xffff,0x20(%eax)
    bsp_kstack[cpu_idx].gdt[CPU_GDT_TSS >> 3].sd_s = 0;
  105173:	8b 50 2c             	mov    0x2c(%eax),%edx
    bsp_kstack[cpu_idx].gdt[CPU_GDT_UDATA >> 3] =
  105176:	c7 40 24 00 f2 cf 00 	movl   $0xcff200,0x24(%eax)
    bsp_kstack[cpu_idx].gdt[CPU_GDT_TSS >> 3] =
  10517d:	66 c7 40 28 eb 00    	movw   $0xeb,0x28(%eax)
        .pd_lim   = sizeof(bsp_kstack[cpu_idx].gdt) - 1,
        .pd_base  = (uint32_t) bsp_kstack[cpu_idx].gdt
  105183:	89 44 24 0c          	mov    %eax,0xc(%esp)
    bsp_kstack[cpu_idx].gdt[CPU_GDT_TSS >> 3].sd_s = 0;
  105187:	81 e2 ff ef 3f ff    	and    $0xff3fefff,%edx
  10518d:	81 ca 00 00 40 00    	or     $0x400000,%edx
  105193:	89 50 2c             	mov    %edx,0x2c(%eax)
    bsp_kstack[cpu_idx].magic = KSTACK_MAGIC;
  105196:	ba 32 54 76 98       	mov    $0x98765432,%edx
  10519b:	89 90 20 01 00 00    	mov    %edx,0x120(%eax)
    };
    asm volatile ("lgdt %0" :: "m" (gdt_desc));
  1051a1:	0f 01 54 24 0a       	lgdtl  0xa(%esp)
    asm volatile ("movw %%ax,%%gs" :: "a" (CPU_GDT_KDATA));
  1051a6:	b8 10 00 00 00       	mov    $0x10,%eax
  1051ab:	8e e8                	mov    %eax,%gs
    asm volatile ("movw %%ax,%%fs" :: "a" (CPU_GDT_KDATA));
  1051ad:	8e e0                	mov    %eax,%fs
    asm volatile ("movw %%ax,%%es" :: "a" (CPU_GDT_KDATA));
  1051af:	8e c0                	mov    %eax,%es
    asm volatile ("movw %%ax,%%ds" :: "a" (CPU_GDT_KDATA));
  1051b1:	8e d8                	mov    %eax,%ds
    asm volatile ("movw %%ax,%%ss" :: "a" (CPU_GDT_KDATA));
  1051b3:	8e d0                	mov    %eax,%ss
    /* reload %cs */
    asm volatile ("ljmp %0,$1f\n 1:\n" :: "i" (CPU_GDT_KCODE));
  1051b5:	ea bc 51 10 00 08 00 	ljmp   $0x8,$0x1051bc

    /*
     * Load a null LDT.
     */
    lldt(0);
  1051bc:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
  1051c3:	e8 38 02 00 00       	call   105400 <lldt>

    /*
     * Load the bootstrap TSS.
     */
    ltr(CPU_GDT_TSS);
  1051c8:	c7 04 24 28 00 00 00 	movl   $0x28,(%esp)
  1051cf:	e8 2c 04 00 00       	call   105600 <ltr>

    /*
     * Load IDT.
     */
    extern pseudodesc_t idt_pd;
    asm volatile ("lidt %0" :: "m" (idt_pd));
  1051d4:	0f 01 1d 00 43 11 00 	lidtl  0x114300

    /*
     * Initialize all TSS structures for processes.
     */
    if (cpu_idx == 0) {
  1051db:	85 db                	test   %ebx,%ebx
  1051dd:	74 51                	je     105230 <seg_init+0x160>
        memzero(&bsp_kstack[1], sizeof(struct kstack) * 7);
        memzero(proc_kstack, sizeof(struct kstack) * 64);
    }
}
  1051df:	8b 5c 24 10          	mov    0x10(%esp),%ebx
  1051e3:	83 c4 14             	add    $0x14,%esp
  1051e6:	c3                   	ret
  1051e7:	90                   	nop
  1051e8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1051ef:	00 
        memzero(edata, ((uint8_t *) &bsp_kstack[0]) - edata);
  1051f0:	c7 04 24 e2 09 15 00 	movl   $0x1509e2,(%esp)
  1051f7:	b8 00 30 19 00       	mov    $0x193000,%eax
  1051fc:	2d e2 09 15 00       	sub    $0x1509e2,%eax
  105201:	89 44 24 04          	mov    %eax,0x4(%esp)
  105205:	e8 26 f4 ff ff       	call   104630 <memzero>
        memzero(((uint8_t *) &bsp_kstack[0]) + 4096, end - ((uint8_t *) &bsp_kstack[0]) - 4096);
  10520a:	b8 b8 3f e2 00       	mov    $0xe23fb8,%eax
  10520f:	c7 04 24 00 40 19 00 	movl   $0x194000,(%esp)
  105216:	2d 00 40 19 00       	sub    $0x194000,%eax
  10521b:	89 44 24 04          	mov    %eax,0x4(%esp)
  10521f:	e8 0c f4 ff ff       	call   104630 <memzero>
  105224:	e9 ba fe ff ff       	jmp    1050e3 <seg_init+0x13>
  105229:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        memzero(&bsp_kstack[1], sizeof(struct kstack) * 7);
  105230:	c7 04 24 00 40 19 00 	movl   $0x194000,(%esp)
  105237:	b8 00 70 00 00       	mov    $0x7000,%eax
  10523c:	89 44 24 04          	mov    %eax,0x4(%esp)
  105240:	e8 eb f3 ff ff       	call   104630 <memzero>
        memzero(proc_kstack, sizeof(struct kstack) * 64);
  105245:	ba 00 00 04 00       	mov    $0x40000,%edx
  10524a:	89 54 24 04          	mov    %edx,0x4(%esp)
  10524e:	c7 04 24 00 30 15 00 	movl   $0x153000,(%esp)
  105255:	e8 d6 f3 ff ff       	call   104630 <memzero>
}
  10525a:	8b 5c 24 10          	mov    0x10(%esp),%ebx
  10525e:	83 c4 14             	add    $0x14,%esp
  105261:	c3                   	ret
  105262:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  105268:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10526f:	00 

00105270 <seg_init_proc>:

/* initialize the kernel stack for each process */
void seg_init_proc(int cpu_idx, int pid)
{
  105270:	83 ec 0c             	sub    $0xc,%esp
    /* setup GDT */
    proc_kstack[pid].gdt[0] = SEGDESC_NULL;
  105273:	31 c0                	xor    %eax,%eax
{
  105275:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  105279:	8b 5c 24 14          	mov    0x14(%esp),%ebx
    proc_kstack[pid].gdt[0] = SEGDESC_NULL;
  10527d:	31 d2                	xor    %edx,%edx
    /* 0x08: kernel code */
    proc_kstack[pid].gdt[CPU_GDT_KCODE >> 3] =
  10527f:	b9 ff ff 00 00       	mov    $0xffff,%ecx
  105284:	c1 e3 0c             	shl    $0xc,%ebx
    proc_kstack[pid].gdt[0] = SEGDESC_NULL;
  105287:	89 83 00 30 15 00    	mov    %eax,0x153000(%ebx)
    proc_kstack[pid].gdt[CPU_GDT_KCODE >> 3] =
  10528d:	b8 00 9a cf 00       	mov    $0xcf9a00,%eax
  105292:	89 83 0c 30 15 00    	mov    %eax,0x15300c(%ebx)
        SEGDESC32(STA_X | STA_R, 0x0, 0xffffffff, 0);
    /* 0x10: kernel data */
    proc_kstack[pid].gdt[CPU_GDT_KDATA >> 3] =
  105298:	b8 ff ff 00 00       	mov    $0xffff,%eax
  10529d:	89 83 10 30 15 00    	mov    %eax,0x153010(%ebx)
  1052a3:	b8 00 92 cf 00       	mov    $0xcf9200,%eax
  1052a8:	89 83 14 30 15 00    	mov    %eax,0x153014(%ebx)
        SEGDESC32(STA_W, 0x0, 0xffffffff, 0);
    /* 0x18: user code */
    proc_kstack[pid].gdt[CPU_GDT_UCODE >> 3] =
  1052ae:	b8 ff ff 00 00       	mov    $0xffff,%eax
  1052b3:	89 83 18 30 15 00    	mov    %eax,0x153018(%ebx)
  1052b9:	b8 00 fa cf 00       	mov    $0xcffa00,%eax
  1052be:	89 83 1c 30 15 00    	mov    %eax,0x15301c(%ebx)
    /* 0x20: user data */
    proc_kstack[pid].gdt[CPU_GDT_UDATA >> 3] =
        SEGDESC32(STA_W, 0x00000000, 0xffffffff, 3);

    /* setup TSS */
    proc_kstack[pid].tss.ts_esp0 = (uint32_t) proc_kstack[pid].kstack_hi;
  1052c4:	8d 83 00 40 15 00    	lea    0x154000(%ebx),%eax
  1052ca:	89 83 34 30 15 00    	mov    %eax,0x153034(%ebx)
    proc_kstack[pid].tss.ts_ss0 = CPU_GDT_KDATA;
  1052d0:	b8 10 00 00 00       	mov    $0x10,%eax
  1052d5:	66 89 83 38 30 15 00 	mov    %ax,0x153038(%ebx)
    proc_kstack[pid].tss.ts_iomb = offsetof(tss_t, ts_iopm);
  1052dc:	b8 68 00 00 00       	mov    $0x68,%eax
    proc_kstack[pid].gdt[0] = SEGDESC_NULL;
  1052e1:	89 93 04 30 15 00    	mov    %edx,0x153004(%ebx)
    proc_kstack[pid].gdt[CPU_GDT_UDATA >> 3] =
  1052e7:	ba ff ff 00 00       	mov    $0xffff,%edx
    proc_kstack[pid].gdt[CPU_GDT_KCODE >> 3] =
  1052ec:	89 8b 08 30 15 00    	mov    %ecx,0x153008(%ebx)
    proc_kstack[pid].gdt[CPU_GDT_UDATA >> 3] =
  1052f2:	b9 00 f2 cf 00       	mov    $0xcff200,%ecx
    proc_kstack[pid].tss.ts_iomb = offsetof(tss_t, ts_iopm);
  1052f7:	66 89 83 96 30 15 00 	mov    %ax,0x153096(%ebx)
    memzero (proc_kstack[pid].tss.ts_iopm, sizeof(uint8_t) * 128);
  1052fe:	b8 80 00 00 00       	mov    $0x80,%eax
    proc_kstack[pid].gdt[CPU_GDT_UDATA >> 3] =
  105303:	89 93 20 30 15 00    	mov    %edx,0x153020(%ebx)
  105309:	89 8b 24 30 15 00    	mov    %ecx,0x153024(%ebx)
    memzero (proc_kstack[pid].tss.ts_iopm, sizeof(uint8_t) * 128);
  10530f:	89 44 24 04          	mov    %eax,0x4(%esp)
  105313:	8d 83 98 30 15 00    	lea    0x153098(%ebx),%eax
  105319:	89 04 24             	mov    %eax,(%esp)
  10531c:	e8 0f f3 ff ff       	call   104630 <memzero>
    proc_kstack[pid].tss.ts_iopm[128] = 0xff;

    proc_kstack[pid].gdt[CPU_GDT_TSS >> 3] =
        SEGDESC16(STS_T32A, (uint32_t) &proc_kstack[pid].tss, sizeof(tss_t) - 1, 0);
  105321:	8d 83 30 30 15 00    	lea    0x153030(%ebx),%eax
    proc_kstack[pid].gdt[CPU_GDT_TSS >> 3] =
  105327:	ba eb 00 00 00       	mov    $0xeb,%edx
  10532c:	66 89 93 28 30 15 00 	mov    %dx,0x153028(%ebx)
        SEGDESC16(STS_T32A, (uint32_t) &proc_kstack[pid].tss, sizeof(tss_t) - 1, 0);
  105333:	89 c2                	mov    %eax,%edx
    proc_kstack[pid].gdt[CPU_GDT_TSS >> 3] =
  105335:	b9 89 40 00 00       	mov    $0x4089,%ecx
  10533a:	66 89 83 2a 30 15 00 	mov    %ax,0x15302a(%ebx)
        SEGDESC16(STS_T32A, (uint32_t) &proc_kstack[pid].tss, sizeof(tss_t) - 1, 0);
  105341:	c1 e8 18             	shr    $0x18,%eax
    proc_kstack[pid].gdt[CPU_GDT_TSS >> 3] =
  105344:	88 83 2f 30 15 00    	mov    %al,0x15302f(%ebx)
        SEGDESC16(STS_T32A, (uint32_t) &proc_kstack[pid].tss, sizeof(tss_t) - 1, 0);
  10534a:	c1 ea 10             	shr    $0x10,%edx
    proc_kstack[pid].gdt[CPU_GDT_TSS >> 3].sd_s = 0;

    /* other fields */
    proc_kstack[pid].magic = KSTACK_MAGIC;
  10534d:	b8 32 54 76 98       	mov    $0x98765432,%eax
  105352:	89 83 20 31 15 00    	mov    %eax,0x153120(%ebx)
    proc_kstack[pid].cpu_idx = cpu_idx;
  105358:	8b 44 24 10          	mov    0x10(%esp),%eax
    proc_kstack[pid].tss.ts_iopm[128] = 0xff;
  10535c:	c6 83 18 31 15 00 ff 	movb   $0xff,0x153118(%ebx)
    proc_kstack[pid].gdt[CPU_GDT_TSS >> 3] =
  105363:	88 93 2c 30 15 00    	mov    %dl,0x15302c(%ebx)
  105369:	66 89 8b 2d 30 15 00 	mov    %cx,0x15302d(%ebx)
    proc_kstack[pid].cpu_idx = cpu_idx;
  105370:	89 83 1c 31 15 00    	mov    %eax,0x15311c(%ebx)
}
  105376:	8b 5c 24 08          	mov    0x8(%esp),%ebx
  10537a:	83 c4 0c             	add    $0xc,%esp
  10537d:	c3                   	ret
  10537e:	66 90                	xchg   %ax,%ax

00105380 <max>:
#include "types.h"

uint32_t max(uint32_t a, uint32_t b)
{
  105380:	8b 44 24 08          	mov    0x8(%esp),%eax
    return (a > b) ? a : b;
  105384:	8b 54 24 04          	mov    0x4(%esp),%edx
  105388:	39 d0                	cmp    %edx,%eax
  10538a:	0f 42 c2             	cmovb  %edx,%eax
}
  10538d:	c3                   	ret
  10538e:	66 90                	xchg   %ax,%ax

00105390 <min>:

uint32_t min(uint32_t a, uint32_t b)
{
  105390:	8b 44 24 08          	mov    0x8(%esp),%eax
    return (a < b) ? a : b;
  105394:	8b 54 24 04          	mov    0x4(%esp),%edx
  105398:	39 d0                	cmp    %edx,%eax
  10539a:	0f 47 c2             	cmova  %edx,%eax
}
  10539d:	c3                   	ret
  10539e:	66 90                	xchg   %ax,%ax

001053a0 <rounddown>:

uint32_t rounddown(uint32_t a, uint32_t n)
{
    return a - a % n;
  1053a0:	8b 44 24 04          	mov    0x4(%esp),%eax
  1053a4:	31 d2                	xor    %edx,%edx
  1053a6:	f7 74 24 08          	divl   0x8(%esp)
  1053aa:	8b 44 24 04          	mov    0x4(%esp),%eax
  1053ae:	29 d0                	sub    %edx,%eax
}
  1053b0:	c3                   	ret
  1053b1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  1053b8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1053bf:	00 

001053c0 <roundup>:

uint32_t roundup(uint32_t a, uint32_t n)
{
  1053c0:	53                   	push   %ebx
    return a - a % n;
  1053c1:	31 d2                	xor    %edx,%edx
{
  1053c3:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
    return rounddown(a + n - 1, n);
  1053c7:	8b 44 24 08          	mov    0x8(%esp),%eax
  1053cb:	8d 4b ff             	lea    -0x1(%ebx),%ecx
  1053ce:	01 c1                	add    %eax,%ecx
    return a - a % n;
  1053d0:	89 c8                	mov    %ecx,%eax
  1053d2:	f7 f3                	div    %ebx
  1053d4:	89 c8                	mov    %ecx,%eax
}
  1053d6:	5b                   	pop    %ebx
    return a - a % n;
  1053d7:	29 d0                	sub    %edx,%eax
}
  1053d9:	c3                   	ret
  1053da:	66 90                	xchg   %ax,%ax
  1053dc:	66 90                	xchg   %ax,%ax
  1053de:	66 90                	xchg   %ax,%ax

001053e0 <read_esp>:
#include "x86.h"

gcc_inline uintptr_t read_esp(void)
{
    uint32_t esp;
    __asm __volatile ("movl %%esp,%0" : "=rm" (esp));
  1053e0:	89 e0                	mov    %esp,%eax
    return esp;
}
  1053e2:	c3                   	ret
  1053e3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  1053e8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1053ef:	00 

001053f0 <read_ebp>:

gcc_inline uint32_t read_ebp(void)
{
    uint32_t ebp;
    __asm __volatile ("movl %%ebp,%0" : "=rm" (ebp));
  1053f0:	89 e8                	mov    %ebp,%eax
    return ebp;
}
  1053f2:	c3                   	ret
  1053f3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  1053f8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1053ff:	00 

00105400 <lldt>:

gcc_inline void lldt(uint16_t sel)
{
    __asm __volatile ("lldt %0" :: "r" (sel));
  105400:	0f b7 44 24 04       	movzwl 0x4(%esp),%eax
  105405:	0f 00 d0             	lldt   %eax
}
  105408:	c3                   	ret
  105409:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

00105410 <cli>:

gcc_inline void cli(void)
{
    __asm __volatile ("cli" ::: "memory");
  105410:	fa                   	cli
}
  105411:	c3                   	ret
  105412:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  105418:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10541f:	00 

00105420 <sti>:

gcc_inline void sti(void)
{
    __asm __volatile ("sti; nop");
  105420:	fb                   	sti
  105421:	90                   	nop
}
  105422:	c3                   	ret
  105423:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  105428:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10542f:	00 

00105430 <rdmsr>:

gcc_inline uint64_t rdmsr(uint32_t msr)
{
  105430:	55                   	push   %ebp
  105431:	89 e5                	mov    %esp,%ebp
    uint64_t rv;
    __asm __volatile ("rdmsr"
  105433:	8b 4d 08             	mov    0x8(%ebp),%ecx
  105436:	0f 32                	rdmsr
                      : "=A" (rv)
                      : "c" (msr));
    return rv;
}
  105438:	5d                   	pop    %ebp
  105439:	c3                   	ret
  10543a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

00105440 <wrmsr>:

gcc_inline void wrmsr(uint32_t msr, uint64_t newval)
{
    __asm __volatile ("wrmsr" :: "A" (newval), "c" (msr));
  105440:	8b 4c 24 04          	mov    0x4(%esp),%ecx
  105444:	8b 44 24 08          	mov    0x8(%esp),%eax
  105448:	8b 54 24 0c          	mov    0xc(%esp),%edx
  10544c:	0f 30                	wrmsr
}
  10544e:	c3                   	ret
  10544f:	90                   	nop

00105450 <halt>:

gcc_inline void halt(void)
{
    __asm __volatile ("hlt");
  105450:	f4                   	hlt
}
  105451:	c3                   	ret
  105452:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  105458:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10545f:	00 

00105460 <pause>:

gcc_inline void pause(void)
{
    __asm __volatile ("pause" ::: "memory");
  105460:	f3 90                	pause
}
  105462:	c3                   	ret
  105463:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  105468:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10546f:	00 

00105470 <xchg>:

gcc_inline uint32_t xchg(volatile uint32_t *addr, uint32_t newval)
{
  105470:	8b 54 24 04          	mov    0x4(%esp),%edx
    uint32_t result;

    __asm __volatile ("lock; xchgl %0, %1"
  105474:	8b 44 24 08          	mov    0x8(%esp),%eax
  105478:	f0 87 02             	lock xchg %eax,(%edx)
                      : "+m" (*addr), "=a" (result)
                      : "1" (newval)
                      : "cc");

    return result;
}
  10547b:	c3                   	ret
  10547c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

00105480 <cmpxchg>:

gcc_inline uint32_t cmpxchg(volatile uint32_t *addr, uint32_t oldval, uint32_t newval)
{
  105480:	8b 4c 24 04          	mov    0x4(%esp),%ecx
    uint32_t result;

    __asm __volatile ("lock; cmpxchgl %2, %0"
  105484:	8b 44 24 08          	mov    0x8(%esp),%eax
  105488:	8b 54 24 0c          	mov    0xc(%esp),%edx
  10548c:	f0 0f b1 11          	lock cmpxchg %edx,(%ecx)
                      : "+m" (*addr), "=a" (result)
                      : "r" (newval), "a" (oldval)
                      : "memory", "cc");

    return result;
}
  105490:	c3                   	ret
  105491:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  105498:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10549f:	00 

001054a0 <rdtsc>:

gcc_inline uint64_t rdtsc(void)
{
    uint64_t rv;

    __asm __volatile ("rdtsc" : "=A" (rv));
  1054a0:	0f 31                	rdtsc
    return (rv);
}
  1054a2:	c3                   	ret
  1054a3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  1054a8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1054af:	00 

001054b0 <enable_sse>:
{
    asm volatile ("fninit");
}

gcc_inline void enable_sse(void)
{
  1054b0:	83 ec 08             	sub    $0x8,%esp
  1054b3:	89 1c 24             	mov    %ebx,(%esp)
  1054b6:	89 74 24 04          	mov    %esi,0x4(%esp)
    asm volatile ("fninit");
  1054ba:	db e3                	fninit
}

gcc_inline uint32_t rcr4(void)
{
    uint32_t cr4;
    __asm __volatile ("movl %%cr4,%0" : "=r" (cr4));
  1054bc:	0f 20 e6             	mov    %cr4,%esi
    __asm __volatile ("cpuid"
  1054bf:	b8 01 00 00 00       	mov    $0x1,%eax
  1054c4:	0f a2                	cpuid
    cr4 = rcr4() | CR4_OSFXSR | CR4_OSXMMEXCPT;
  1054c6:	89 f0                	mov    %esi,%eax
  1054c8:	81 ce 00 06 04 00    	or     $0x40600,%esi
  1054ce:	0d 00 06 00 00       	or     $0x600,%eax
  1054d3:	81 e1 00 00 00 04    	and    $0x4000000,%ecx
  1054d9:	0f 44 f0             	cmove  %eax,%esi
    FENCE();
  1054dc:	0f ae f0             	mfence
    __asm __volatile ("movl %0,%%cr4" :: "r" (val));
  1054df:	0f 22 e6             	mov    %esi,%cr4
    __asm __volatile ("movl %%cr0,%0" : "=r" (val));
  1054e2:	0f 20 c0             	mov    %cr0,%eax
    FENCE();
  1054e5:	0f ae f0             	mfence
    cr0 &= ~(CR0_EM | CR0_TS);
  1054e8:	83 e0 f3             	and    $0xfffffff3,%eax
  1054eb:	83 c8 02             	or     $0x2,%eax
    __asm __volatile ("movl %0,%%cr0" :: "r" (val));
  1054ee:	0f 22 c0             	mov    %eax,%cr0
    FENCE();
  1054f1:	0f ae f0             	mfence
}
  1054f4:	8b 1c 24             	mov    (%esp),%ebx
  1054f7:	8b 74 24 04          	mov    0x4(%esp),%esi
  1054fb:	83 c4 08             	add    $0x8,%esp
  1054fe:	c3                   	ret
  1054ff:	90                   	nop

00105500 <cpuid>:
{
  105500:	83 ec 08             	sub    $0x8,%esp
  105503:	89 1c 24             	mov    %ebx,(%esp)
  105506:	8b 44 24 0c          	mov    0xc(%esp),%eax
    __asm __volatile ("cpuid"
  10550a:	0f a2                	cpuid
    if (eaxp)
  10550c:	83 7c 24 10 00       	cmpl   $0x0,0x10(%esp)
  105511:	74 0e                	je     105521 <cpuid+0x21>
  105513:	89 74 24 04          	mov    %esi,0x4(%esp)
        *eaxp = eax;
  105517:	8b 74 24 10          	mov    0x10(%esp),%esi
  10551b:	89 06                	mov    %eax,(%esi)
  10551d:	8b 74 24 04          	mov    0x4(%esp),%esi
    if (ebxp)
  105521:	8b 44 24 14          	mov    0x14(%esp),%eax
  105525:	85 c0                	test   %eax,%eax
  105527:	74 06                	je     10552f <cpuid+0x2f>
        *ebxp = ebx;
  105529:	8b 44 24 14          	mov    0x14(%esp),%eax
  10552d:	89 18                	mov    %ebx,(%eax)
    if (ecxp)
  10552f:	8b 5c 24 18          	mov    0x18(%esp),%ebx
  105533:	85 db                	test   %ebx,%ebx
  105535:	74 06                	je     10553d <cpuid+0x3d>
        *ecxp = ecx;
  105537:	8b 44 24 18          	mov    0x18(%esp),%eax
  10553b:	89 08                	mov    %ecx,(%eax)
    if (edxp)
  10553d:	8b 44 24 1c          	mov    0x1c(%esp),%eax
  105541:	85 c0                	test   %eax,%eax
  105543:	74 06                	je     10554b <cpuid+0x4b>
        *edxp = edx;
  105545:	8b 44 24 1c          	mov    0x1c(%esp),%eax
  105549:	89 10                	mov    %edx,(%eax)
}
  10554b:	8b 1c 24             	mov    (%esp),%ebx
  10554e:	83 c4 08             	add    $0x8,%esp
  105551:	c3                   	ret
  105552:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  105558:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10555f:	00 

00105560 <cpuid_subleaf>:
{
  105560:	83 ec 08             	sub    $0x8,%esp
  105563:	89 1c 24             	mov    %ebx,(%esp)
    asm volatile ("cpuid"
  105566:	8b 44 24 0c          	mov    0xc(%esp),%eax
  10556a:	8b 4c 24 10          	mov    0x10(%esp),%ecx
  10556e:	0f a2                	cpuid
    if (eaxp)
  105570:	83 7c 24 14 00       	cmpl   $0x0,0x14(%esp)
  105575:	74 0e                	je     105585 <cpuid_subleaf+0x25>
  105577:	89 74 24 04          	mov    %esi,0x4(%esp)
        *eaxp = eax;
  10557b:	8b 74 24 14          	mov    0x14(%esp),%esi
  10557f:	89 06                	mov    %eax,(%esi)
  105581:	8b 74 24 04          	mov    0x4(%esp),%esi
    if (ebxp)
  105585:	8b 44 24 18          	mov    0x18(%esp),%eax
  105589:	85 c0                	test   %eax,%eax
  10558b:	74 06                	je     105593 <cpuid_subleaf+0x33>
        *ebxp = ebx;
  10558d:	8b 44 24 18          	mov    0x18(%esp),%eax
  105591:	89 18                	mov    %ebx,(%eax)
    if (ecxp)
  105593:	8b 5c 24 1c          	mov    0x1c(%esp),%ebx
  105597:	85 db                	test   %ebx,%ebx
  105599:	74 06                	je     1055a1 <cpuid_subleaf+0x41>
        *ecxp = ecx;
  10559b:	8b 44 24 1c          	mov    0x1c(%esp),%eax
  10559f:	89 08                	mov    %ecx,(%eax)
    if (edxp)
  1055a1:	8b 44 24 20          	mov    0x20(%esp),%eax
  1055a5:	85 c0                	test   %eax,%eax
  1055a7:	74 06                	je     1055af <cpuid_subleaf+0x4f>
        *edxp = edx;
  1055a9:	8b 44 24 20          	mov    0x20(%esp),%eax
  1055ad:	89 10                	mov    %edx,(%eax)
}
  1055af:	8b 1c 24             	mov    (%esp),%ebx
  1055b2:	83 c4 08             	add    $0x8,%esp
  1055b5:	c3                   	ret
  1055b6:	66 90                	xchg   %ax,%ax
  1055b8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1055bf:	00 

001055c0 <rcr3>:
    __asm __volatile ("movl %%cr3,%0" : "=r" (val));
  1055c0:	0f 20 d8             	mov    %cr3,%eax
}
  1055c3:	c3                   	ret
  1055c4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  1055c8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1055cf:	00 

001055d0 <outl>:
    __asm __volatile ("outl %0,%w1" :: "a" (data), "d" (port));
  1055d0:	8b 54 24 04          	mov    0x4(%esp),%edx
  1055d4:	8b 44 24 08          	mov    0x8(%esp),%eax
  1055d8:	ef                   	out    %eax,(%dx)
}
  1055d9:	c3                   	ret
  1055da:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

001055e0 <inl>:
    __asm __volatile ("inl %w1,%0" : "=a" (data) : "d" (port));
  1055e0:	8b 54 24 04          	mov    0x4(%esp),%edx
  1055e4:	ed                   	in     (%dx),%eax
}
  1055e5:	c3                   	ret
  1055e6:	66 90                	xchg   %ax,%ax
  1055e8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1055ef:	00 

001055f0 <smp_wmb>:
}
  1055f0:	c3                   	ret
  1055f1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  1055f8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1055ff:	00 

00105600 <ltr>:
    __asm __volatile ("ltr %0" :: "r" (sel));
  105600:	0f b7 44 24 04       	movzwl 0x4(%esp),%eax
  105605:	0f 00 d8             	ltr    %eax
}
  105608:	c3                   	ret
  105609:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

00105610 <lcr0>:
    __asm __volatile ("movl %0,%%cr0" :: "r" (val));
  105610:	8b 44 24 04          	mov    0x4(%esp),%eax
  105614:	0f 22 c0             	mov    %eax,%cr0
}
  105617:	c3                   	ret
  105618:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10561f:	00 

00105620 <rcr0>:
    __asm __volatile ("movl %%cr0,%0" : "=r" (val));
  105620:	0f 20 c0             	mov    %cr0,%eax
}
  105623:	c3                   	ret
  105624:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  105628:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10562f:	00 

00105630 <rcr2>:
    __asm __volatile ("movl %%cr2,%0" : "=r" (val));
  105630:	0f 20 d0             	mov    %cr2,%eax
}
  105633:	c3                   	ret
  105634:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  105638:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10563f:	00 

00105640 <lcr3>:
    __asm __volatile ("movl %0,%%cr3" :: "r" (val));
  105640:	8b 44 24 04          	mov    0x4(%esp),%eax
  105644:	0f 22 d8             	mov    %eax,%cr3
}
  105647:	c3                   	ret
  105648:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10564f:	00 

00105650 <lcr4>:
    __asm __volatile ("movl %0,%%cr4" :: "r" (val));
  105650:	8b 44 24 04          	mov    0x4(%esp),%eax
  105654:	0f 22 e0             	mov    %eax,%cr4
}
  105657:	c3                   	ret
  105658:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10565f:	00 

00105660 <rcr4>:
    __asm __volatile ("movl %%cr4,%0" : "=r" (cr4));
  105660:	0f 20 e0             	mov    %cr4,%eax
    return cr4;
}
  105663:	c3                   	ret
  105664:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  105668:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10566f:	00 

00105670 <inb>:

gcc_inline uint8_t inb(int port)
{
    uint8_t data;
    __asm __volatile ("inb %w1,%0"
  105670:	8b 54 24 04          	mov    0x4(%esp),%edx
  105674:	ec                   	in     (%dx),%al
                      : "=a" (data)
                      : "d" (port));
    return data;
}
  105675:	c3                   	ret
  105676:	66 90                	xchg   %ax,%ax
  105678:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10567f:	00 

00105680 <insl>:

gcc_inline void insl(int port, void *addr, int cnt)
{
  105680:	57                   	push   %edi
    __asm __volatile ("cld\n\trepne\n\tinsl"
  105681:	8b 7c 24 0c          	mov    0xc(%esp),%edi
  105685:	8b 4c 24 10          	mov    0x10(%esp),%ecx
  105689:	8b 54 24 08          	mov    0x8(%esp),%edx
  10568d:	fc                   	cld
  10568e:	f2 6d                	repnz insl (%dx),%es:(%edi)
                      : "=D" (addr), "=c" (cnt)
                      : "d" (port), "0" (addr), "1" (cnt)
                      : "memory", "cc");
}
  105690:	5f                   	pop    %edi
  105691:	c3                   	ret
  105692:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  105698:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10569f:	00 

001056a0 <outb>:

gcc_inline void outb(int port, uint8_t data)
{
    __asm __volatile ("outb %0,%w1" :: "a" (data), "d" (port));
  1056a0:	8b 54 24 04          	mov    0x4(%esp),%edx
  1056a4:	0f b6 44 24 08       	movzbl 0x8(%esp),%eax
  1056a9:	ee                   	out    %al,(%dx)
}
  1056aa:	c3                   	ret
  1056ab:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

001056b0 <outsw>:

gcc_inline void outsw(int port, const void *addr, int cnt)
{
  1056b0:	56                   	push   %esi
    __asm __volatile ("cld\n\trepne\n\toutsw"
  1056b1:	8b 74 24 0c          	mov    0xc(%esp),%esi
  1056b5:	8b 4c 24 10          	mov    0x10(%esp),%ecx
  1056b9:	8b 54 24 08          	mov    0x8(%esp),%edx
  1056bd:	fc                   	cld
  1056be:	f2 66 6f             	repnz outsw %ds:(%esi),(%dx)
                      : "=S" (addr), "=c" (cnt)
                      : "d" (port), "0" (addr), "1" (cnt)
                      : "cc");
}
  1056c1:	5e                   	pop    %esi
  1056c2:	c3                   	ret
  1056c3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  1056c8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1056cf:	00 

001056d0 <outsl>:

gcc_inline void outsl(int port, const void *addr, int cnt)
{
  1056d0:	56                   	push   %esi
    __asm __volatile ("cld\n\trepne\n\toutsl"
  1056d1:	8b 74 24 0c          	mov    0xc(%esp),%esi
  1056d5:	8b 4c 24 10          	mov    0x10(%esp),%ecx
  1056d9:	8b 54 24 08          	mov    0x8(%esp),%edx
  1056dd:	fc                   	cld
  1056de:	f2 6f                	repnz outsl %ds:(%esi),(%dx)
                      : "=S" (addr), "=c" (cnt)
                      : "d" (port), "0" (addr), "1" (cnt)
                      : "cc");
}
  1056e0:	5e                   	pop    %esi
  1056e1:	c3                   	ret
  1056e2:	66 90                	xchg   %ax,%ax
  1056e4:	66 90                	xchg   %ax,%ax
  1056e6:	66 90                	xchg   %ax,%ax
  1056e8:	66 90                	xchg   %ax,%ax
  1056ea:	66 90                	xchg   %ax,%ax
  1056ec:	66 90                	xchg   %ax,%ax
  1056ee:	66 90                	xchg   %ax,%ax

001056f0 <mon_backtrace>:
int mon_backtrace(int argc, char **argv, struct Trapframe *tf)
{
    // TODO [Lab 1] (optional): print the chain of saved %ebp / return %eip
    // values on the kernel stack, starting from the current %ebp.
    return 0;
}
  1056f0:	31 c0                	xor    %eax,%eax
  1056f2:	c3                   	ret
  1056f3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  1056f8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1056ff:	00 

00105700 <mon_help>:
{
  105700:	83 ec 10             	sub    $0x10,%esp
  105703:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
  105707:	bb 60 ee 10 00       	mov    $0x10ee60,%ebx
        dprintf("%s - %s\n", commands[i].name, commands[i].desc);
  10570c:	8b 43 04             	mov    0x4(%ebx),%eax
    for (i = 0; i < NCOMMANDS; i++)
  10570f:	83 c3 0c             	add    $0xc,%ebx
        dprintf("%s - %s\n", commands[i].name, commands[i].desc);
  105712:	89 44 24 08          	mov    %eax,0x8(%esp)
  105716:	8b 43 f4             	mov    -0xc(%ebx),%eax
  105719:	c7 04 24 09 c7 10 00 	movl   $0x10c709,(%esp)
  105720:	89 44 24 04          	mov    %eax,0x4(%esp)
  105724:	e8 87 f3 ff ff       	call   104ab0 <dprintf>
    for (i = 0; i < NCOMMANDS; i++)
  105729:	81 fb 90 ee 10 00    	cmp    $0x10ee90,%ebx
  10572f:	75 db                	jne    10570c <mon_help+0xc>
}
  105731:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
  105735:	31 c0                	xor    %eax,%eax
  105737:	83 c4 10             	add    $0x10,%esp
  10573a:	c3                   	ret
  10573b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

00105740 <mon_kerninfo>:
{
  105740:	83 ec 08             	sub    $0x8,%esp
    dprintf("Special kernel symbols:\n");
  105743:	c7 04 24 12 c7 10 00 	movl   $0x10c712,(%esp)
  10574a:	e8 61 f3 ff ff       	call   104ab0 <dprintf>
    dprintf("  start  %08x\n", start);
  10574f:	b8 3c 66 10 00       	mov    $0x10663c,%eax
  105754:	89 44 24 04          	mov    %eax,0x4(%esp)
  105758:	c7 04 24 2b c7 10 00 	movl   $0x10c72b,(%esp)
  10575f:	e8 4c f3 ff ff       	call   104ab0 <dprintf>
    dprintf("  etext  %08x\n", etext);
  105764:	ba b6 c2 10 00       	mov    $0x10c2b6,%edx
  105769:	89 54 24 04          	mov    %edx,0x4(%esp)
  10576d:	c7 04 24 3a c7 10 00 	movl   $0x10c73a,(%esp)
  105774:	e8 37 f3 ff ff       	call   104ab0 <dprintf>
    dprintf("  edata  %08x\n", edata);
  105779:	b9 e2 09 15 00       	mov    $0x1509e2,%ecx
  10577e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  105782:	c7 04 24 49 c7 10 00 	movl   $0x10c749,(%esp)
  105789:	e8 22 f3 ff ff       	call   104ab0 <dprintf>
    dprintf("  end    %08x\n", end);
  10578e:	b8 b8 3f e2 00       	mov    $0xe23fb8,%eax
  105793:	89 44 24 04          	mov    %eax,0x4(%esp)
  105797:	c7 04 24 58 c7 10 00 	movl   $0x10c758,(%esp)
  10579e:	e8 0d f3 ff ff       	call   104ab0 <dprintf>
            ROUNDUP(end - start, 1024) / 1024);
  1057a3:	b8 b8 3f e2 00       	mov    $0xe23fb8,%eax
    dprintf("Kernel executable memory footprint: %dKB\n",
  1057a8:	c7 04 24 88 d6 10 00 	movl   $0x10d688,(%esp)
            ROUNDUP(end - start, 1024) / 1024);
  1057af:	2d 3d 62 10 00       	sub    $0x10623d,%eax
  1057b4:	89 c1                	mov    %eax,%ecx
  1057b6:	c1 f9 1f             	sar    $0x1f,%ecx
  1057b9:	c1 e9 16             	shr    $0x16,%ecx
  1057bc:	8d 14 08             	lea    (%eax,%ecx,1),%edx
  1057bf:	81 e2 ff 03 00 00    	and    $0x3ff,%edx
  1057c5:	29 ca                	sub    %ecx,%edx
  1057c7:	29 d0                	sub    %edx,%eax
    dprintf("Kernel executable memory footprint: %dKB\n",
  1057c9:	8d 90 ff 03 00 00    	lea    0x3ff(%eax),%edx
  1057cf:	0f 48 c2             	cmovs  %edx,%eax
  1057d2:	c1 f8 0a             	sar    $0xa,%eax
  1057d5:	89 44 24 04          	mov    %eax,0x4(%esp)
  1057d9:	e8 d2 f2 ff ff       	call   104ab0 <dprintf>
}
  1057de:	31 c0                	xor    %eax,%eax
  1057e0:	83 c4 08             	add    $0x8,%esp
  1057e3:	c3                   	ret
  1057e4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  1057e8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1057ef:	00 

001057f0 <mon_start_user>:

int mon_start_user(int argc, char **argv, struct Trapframe *tf)
{
  1057f0:	83 ec 14             	sub    $0x14,%esp
    unsigned int idle_pid;
    idle_pid = proc_create(_binary___obj_user_idle_idle_start, 10000);
  1057f3:	b8 10 27 00 00       	mov    $0x2710,%eax
  1057f8:	89 44 24 04          	mov    %eax,0x4(%esp)
  1057fc:	c7 04 24 72 43 11 00 	movl   $0x114372,(%esp)
{
  105803:	89 5c 24 10          	mov    %ebx,0x10(%esp)
    idle_pid = proc_create(_binary___obj_user_idle_idle_start, 10000);
  105807:	e8 f4 33 00 00       	call   108c00 <proc_create>
    KERN_DEBUG("process idle %d is created.\n", idle_pid);
  10580c:	ba 67 c7 10 00       	mov    $0x10c767,%edx
  105811:	b9 4c 00 00 00       	mov    $0x4c,%ecx
  105816:	89 54 24 08          	mov    %edx,0x8(%esp)
  10581a:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  10581e:	c7 04 24 84 c7 10 00 	movl   $0x10c784,(%esp)
  105825:	89 44 24 0c          	mov    %eax,0xc(%esp)
    idle_pid = proc_create(_binary___obj_user_idle_idle_start, 10000);
  105829:	89 c3                	mov    %eax,%ebx
    KERN_DEBUG("process idle %d is created.\n", idle_pid);
  10582b:	e8 b0 ef ff ff       	call   1047e0 <debug_normal>

    KERN_INFO("Start user-space ... \n");
  105830:	c7 04 24 97 c7 10 00 	movl   $0x10c797,(%esp)
  105837:	e8 64 ef ff ff       	call   1047a0 <debug_info>

    tqueue_remove(NUM_IDS, idle_pid);
  10583c:	89 5c 24 04          	mov    %ebx,0x4(%esp)
  105840:	c7 04 24 40 00 00 00 	movl   $0x40,(%esp)
  105847:	e8 74 2c 00 00       	call   1084c0 <tqueue_remove>
    tcb_set_state(idle_pid, TSTATE_RUN);
  10584c:	b8 01 00 00 00       	mov    $0x1,%eax
  105851:	89 44 24 04          	mov    %eax,0x4(%esp)
  105855:	89 1c 24             	mov    %ebx,(%esp)
  105858:	e8 c3 29 00 00       	call   108220 <tcb_set_state>
    set_curid(idle_pid);
  10585d:	89 1c 24             	mov    %ebx,(%esp)
  105860:	e8 ab 2f 00 00       	call   108810 <set_curid>
    kctx_switch(0, idle_pid);
  105865:	89 5c 24 04          	mov    %ebx,0x4(%esp)
  105869:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
  105870:	e8 8b 28 00 00       	call   108100 <kctx_switch>

    KERN_PANIC("mon_start_user() should never reach here.\n");
  105875:	b8 b4 d6 10 00       	mov    $0x10d6b4,%eax
  10587a:	89 44 24 08          	mov    %eax,0x8(%esp)
  10587e:	b8 55 00 00 00       	mov    $0x55,%eax
  105883:	89 44 24 04          	mov    %eax,0x4(%esp)
  105887:	c7 04 24 84 c7 10 00 	movl   $0x10c784,(%esp)
  10588e:	e8 9d ef ff ff       	call   104830 <debug_panic>
    return 0;
}
  105893:	8b 5c 24 10          	mov    0x10(%esp),%ebx
  105897:	31 c0                	xor    %eax,%eax
  105899:	83 c4 14             	add    $0x14,%esp
  10589c:	c3                   	ret
  10589d:	8d 76 00             	lea    0x0(%esi),%esi

001058a0 <monitor>:
    dprintf("Unknown command '%s'\n", argv[0]);
    return 0;
}

void monitor(struct Trapframe *tf)
{
  1058a0:	55                   	push   %ebp
  1058a1:	57                   	push   %edi
  1058a2:	56                   	push   %esi
  1058a3:	53                   	push   %ebx
  1058a4:	83 ec 4c             	sub    $0x4c,%esp
    char *buf;

    dprintf("\n****************************************\n\n");
  1058a7:	c7 04 24 e0 d6 10 00 	movl   $0x10d6e0,(%esp)
  1058ae:	8d 74 24 0c          	lea    0xc(%esp),%esi
  1058b2:	e8 f9 f1 ff ff       	call   104ab0 <dprintf>
    dprintf("Welcome to the mCertiKOS kernel monitor!\n");
  1058b7:	c7 04 24 0c d7 10 00 	movl   $0x10d70c,(%esp)
  1058be:	e8 ed f1 ff ff       	call   104ab0 <dprintf>
    dprintf("\n****************************************\n\n");
  1058c3:	c7 04 24 e0 d6 10 00 	movl   $0x10d6e0,(%esp)
  1058ca:	e8 e1 f1 ff ff       	call   104ab0 <dprintf>
    dprintf("Type 'help' for a list of commands.\n");
  1058cf:	c7 04 24 38 d7 10 00 	movl   $0x10d738,(%esp)
  1058d6:	e8 d5 f1 ff ff       	call   104ab0 <dprintf>
  1058db:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

    while (1) {
        buf = (char *) readline("$> ");
  1058e0:	c7 04 24 ae c7 10 00 	movl   $0x10c7ae,(%esp)
  1058e7:	e8 44 ac ff ff       	call   100530 <readline>
        if (buf != NULL)
  1058ec:	85 c0                	test   %eax,%eax
        buf = (char *) readline("$> ");
  1058ee:	89 c7                	mov    %eax,%edi
        if (buf != NULL)
  1058f0:	74 ee                	je     1058e0 <monitor+0x40>
    argv[argc] = 0;
  1058f2:	31 c9                	xor    %ecx,%ecx
    argc = 0;
  1058f4:	31 ed                	xor    %ebp,%ebp
    argv[argc] = 0;
  1058f6:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
        while (*buf && strchr(WHITESPACE, *buf))
  1058fa:	0f be 00             	movsbl (%eax),%eax
  1058fd:	8d 76 00             	lea    0x0(%esi),%esi
  105900:	84 c0                	test   %al,%al
  105902:	75 4c                	jne    105950 <monitor+0xb0>
    argv[argc] = 0;
  105904:	31 c0                	xor    %eax,%eax
    if (argc == 0)
  105906:	85 ed                	test   %ebp,%ebp
    argv[argc] = 0;
  105908:	89 44 ac 0c          	mov    %eax,0xc(%esp,%ebp,4)
    if (argc == 0)
  10590c:	74 d2                	je     1058e0 <monitor+0x40>
    for (i = 0; i < NCOMMANDS; i++) {
  10590e:	31 db                	xor    %ebx,%ebx
        if (strcmp(argv[0], commands[i].name) == 0)
  105910:	8d 3c 5b             	lea    (%ebx,%ebx,2),%edi
  105913:	c1 e7 02             	shl    $0x2,%edi
  105916:	8b 87 60 ee 10 00    	mov    0x10ee60(%edi),%eax
  10591c:	89 44 24 04          	mov    %eax,0x4(%esp)
  105920:	8b 44 24 0c          	mov    0xc(%esp),%eax
  105924:	89 04 24             	mov    %eax,(%esp)
  105927:	e8 74 ec ff ff       	call   1045a0 <strcmp>
  10592c:	85 c0                	test   %eax,%eax
  10592e:	0f 84 ad 00 00 00    	je     1059e1 <monitor+0x141>
    for (i = 0; i < NCOMMANDS; i++) {
  105934:	43                   	inc    %ebx
  105935:	83 fb 04             	cmp    $0x4,%ebx
  105938:	75 d6                	jne    105910 <monitor+0x70>
    dprintf("Unknown command '%s'\n", argv[0]);
  10593a:	c7 04 24 d4 c7 10 00 	movl   $0x10c7d4,(%esp)
  105941:	8b 44 24 0c          	mov    0xc(%esp),%eax
  105945:	89 44 24 04          	mov    %eax,0x4(%esp)
  105949:	e8 62 f1 ff ff       	call   104ab0 <dprintf>
    return 0;
  10594e:	eb 90                	jmp    1058e0 <monitor+0x40>
        while (*buf && strchr(WHITESPACE, *buf))
  105950:	89 44 24 04          	mov    %eax,0x4(%esp)
  105954:	c7 04 24 b2 c7 10 00 	movl   $0x10c7b2,(%esp)
  10595b:	e8 90 ec ff ff       	call   1045f0 <strchr>
  105960:	85 c0                	test   %eax,%eax
  105962:	74 0c                	je     105970 <monitor+0xd0>
            *buf++ = 0;
  105964:	c6 07 00             	movb   $0x0,(%edi)
        while (*buf && strchr(WHITESPACE, *buf))
  105967:	0f be 47 01          	movsbl 0x1(%edi),%eax
            *buf++ = 0;
  10596b:	47                   	inc    %edi
  10596c:	eb 92                	jmp    105900 <monitor+0x60>
  10596e:	66 90                	xchg   %ax,%ax
        if (*buf == 0)
  105970:	80 3f 00             	cmpb   $0x0,(%edi)
  105973:	74 8f                	je     105904 <monitor+0x64>
        if (argc == MAXARGS - 1) {
  105975:	83 fd 0f             	cmp    $0xf,%ebp
  105978:	74 4d                	je     1059c7 <monitor+0x127>
        argv[argc++] = buf;
  10597a:	89 7c ac 0c          	mov    %edi,0xc(%esp,%ebp,4)
  10597e:	8d 5d 01             	lea    0x1(%ebp),%ebx
        while (*buf && !strchr(WHITESPACE, *buf))
  105981:	0f be 07             	movsbl (%edi),%eax
  105984:	84 c0                	test   %al,%al
  105986:	75 11                	jne    105999 <monitor+0xf9>
  105988:	eb 36                	jmp    1059c0 <monitor+0x120>
  10598a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  105990:	0f be 47 01          	movsbl 0x1(%edi),%eax
            buf++;
  105994:	47                   	inc    %edi
        while (*buf && !strchr(WHITESPACE, *buf))
  105995:	84 c0                	test   %al,%al
  105997:	74 27                	je     1059c0 <monitor+0x120>
  105999:	89 44 24 04          	mov    %eax,0x4(%esp)
  10599d:	c7 04 24 b2 c7 10 00 	movl   $0x10c7b2,(%esp)
  1059a4:	e8 47 ec ff ff       	call   1045f0 <strchr>
  1059a9:	85 c0                	test   %eax,%eax
  1059ab:	74 e3                	je     105990 <monitor+0xf0>
        while (*buf && strchr(WHITESPACE, *buf))
  1059ad:	0f be 07             	movsbl (%edi),%eax
        argv[argc++] = buf;
  1059b0:	89 dd                	mov    %ebx,%ebp
  1059b2:	e9 49 ff ff ff       	jmp    105900 <monitor+0x60>
  1059b7:	90                   	nop
  1059b8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1059bf:	00 
  1059c0:	89 dd                	mov    %ebx,%ebp
  1059c2:	e9 3d ff ff ff       	jmp    105904 <monitor+0x64>
            dprintf("Too many arguments (max %d)\n", MAXARGS);
  1059c7:	c7 04 24 b7 c7 10 00 	movl   $0x10c7b7,(%esp)
  1059ce:	ba 10 00 00 00       	mov    $0x10,%edx
  1059d3:	89 54 24 04          	mov    %edx,0x4(%esp)
  1059d7:	e8 d4 f0 ff ff       	call   104ab0 <dprintf>
            return 0;
  1059dc:	e9 ff fe ff ff       	jmp    1058e0 <monitor+0x40>
            return commands[i].func(argc, argv, tf);
  1059e1:	89 74 24 04          	mov    %esi,0x4(%esp)
  1059e5:	8b 44 24 60          	mov    0x60(%esp),%eax
  1059e9:	89 2c 24             	mov    %ebp,(%esp)
  1059ec:	89 44 24 08          	mov    %eax,0x8(%esp)
  1059f0:	ff 97 68 ee 10 00    	call   *0x10ee68(%edi)
            if (runcmd(buf, tf) < 0)
  1059f6:	85 c0                	test   %eax,%eax
  1059f8:	0f 89 e2 fe ff ff    	jns    1058e0 <monitor+0x40>
                break;
    }
}
  1059fe:	83 c4 4c             	add    $0x4c,%esp
  105a01:	5b                   	pop    %ebx
  105a02:	5e                   	pop    %esi
  105a03:	5f                   	pop    %edi
  105a04:	5d                   	pop    %ebp
  105a05:	c3                   	ret
  105a06:	66 90                	xchg   %ax,%ax
  105a08:	66 90                	xchg   %ax,%ax
  105a0a:	66 90                	xchg   %ax,%ax
  105a0c:	66 90                	xchg   %ax,%ax
  105a0e:	66 90                	xchg   %ax,%ax

00105a10 <pt_copyin>:
                       unsigned int perm);
extern unsigned int get_ptbl_entry_by_va(unsigned int pid,
                                         unsigned int vaddr);

size_t pt_copyin(uint32_t pmap_id, uintptr_t uva, void *kva, size_t len)
{
  105a10:	83 ec 24             	sub    $0x24,%esp
  105a13:	89 6c 24 20          	mov    %ebp,0x20(%esp)
  105a17:	8b 6c 24 2c          	mov    0x2c(%esp),%ebp
  105a1b:	89 74 24 18          	mov    %esi,0x18(%esp)
  105a1f:	8b 74 24 30          	mov    0x30(%esp),%esi
  105a23:	89 7c 24 1c          	mov    %edi,0x1c(%esp)
  105a27:	8b 7c 24 34          	mov    0x34(%esp),%edi
    if (!(VM_USERLO <= uva && uva + len <= VM_USERHI))
  105a2b:	81 fd ff ff ff 3f    	cmp    $0x3fffffff,%ebp
  105a31:	0f 86 b1 00 00 00    	jbe    105ae8 <pt_copyin+0xd8>
  105a37:	8d 44 3d 00          	lea    0x0(%ebp,%edi,1),%eax
  105a3b:	3d 00 00 00 f0       	cmp    $0xf0000000,%eax
  105a40:	0f 87 a2 00 00 00    	ja     105ae8 <pt_copyin+0xd8>
        return 0;

    if ((uintptr_t) kva + len > VM_USERHI)
  105a46:	8d 04 3e             	lea    (%esi,%edi,1),%eax
  105a49:	3d 00 00 00 f0       	cmp    $0xf0000000,%eax
  105a4e:	0f 87 94 00 00 00    	ja     105ae8 <pt_copyin+0xd8>
        return 0;

    size_t copied = 0;

    while (len) {
  105a54:	85 ff                	test   %edi,%edi
  105a56:	0f 84 8c 00 00 00    	je     105ae8 <pt_copyin+0xd8>
  105a5c:	89 5c 24 14          	mov    %ebx,0x14(%esp)
            uva_pa = get_ptbl_entry_by_va(pmap_id, uva);
        }

        uva_pa = (uva_pa & 0xfffff000) + (uva % PAGESIZE);

        size_t size = (len < PAGESIZE - uva_pa % PAGESIZE) ?
  105a60:	31 d2                	xor    %edx,%edx
  105a62:	8b 5c 24 28          	mov    0x28(%esp),%ebx
  105a66:	89 54 24 10          	mov    %edx,0x10(%esp)
  105a6a:	eb 43                	jmp    105aaf <pt_copyin+0x9f>
  105a6c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        uva_pa = (uva_pa & 0xfffff000) + (uva % PAGESIZE);
  105a70:	89 e9                	mov    %ebp,%ecx
        size_t size = (len < PAGESIZE - uva_pa % PAGESIZE) ?
  105a72:	ba 00 10 00 00       	mov    $0x1000,%edx
            len : PAGESIZE - uva_pa % PAGESIZE;

        memcpy(kva, (void *) uva_pa, size);
  105a77:	89 34 24             	mov    %esi,(%esp)
        uva_pa = (uva_pa & 0xfffff000) + (uva % PAGESIZE);
  105a7a:	81 e1 ff 0f 00 00    	and    $0xfff,%ecx
  105a80:	25 00 f0 ff ff       	and    $0xfffff000,%eax
        size_t size = (len < PAGESIZE - uva_pa % PAGESIZE) ?
  105a85:	29 ca                	sub    %ecx,%edx
        uva_pa = (uva_pa & 0xfffff000) + (uva % PAGESIZE);
  105a87:	09 c8                	or     %ecx,%eax
        memcpy(kva, (void *) uva_pa, size);
  105a89:	89 44 24 04          	mov    %eax,0x4(%esp)
        size_t size = (len < PAGESIZE - uva_pa % PAGESIZE) ?
  105a8d:	39 fa                	cmp    %edi,%edx
  105a8f:	0f 47 d7             	cmova  %edi,%edx
        memcpy(kva, (void *) uva_pa, size);
  105a92:	89 54 24 08          	mov    %edx,0x8(%esp)
  105a96:	89 54 24 0c          	mov    %edx,0xc(%esp)
  105a9a:	e8 81 ea ff ff       	call   104520 <memcpy>

        len -= size;
        uva += size;
  105a9f:	8b 54 24 0c          	mov    0xc(%esp),%edx
        kva += size;
        copied += size;
  105aa3:	01 54 24 10          	add    %edx,0x10(%esp)
        uva += size;
  105aa7:	01 d5                	add    %edx,%ebp
        kva += size;
  105aa9:	01 d6                	add    %edx,%esi
    while (len) {
  105aab:	29 d7                	sub    %edx,%edi
  105aad:	74 51                	je     105b00 <pt_copyin+0xf0>
        uintptr_t uva_pa = get_ptbl_entry_by_va(pmap_id, uva);
  105aaf:	89 6c 24 04          	mov    %ebp,0x4(%esp)
  105ab3:	89 1c 24             	mov    %ebx,(%esp)
  105ab6:	e8 c5 1b 00 00       	call   107680 <get_ptbl_entry_by_va>
        if ((uva_pa & PTE_P) == 0) {
  105abb:	a8 01                	test   $0x1,%al
  105abd:	75 b1                	jne    105a70 <pt_copyin+0x60>
            alloc_page(pmap_id, uva, PTE_P | PTE_U | PTE_W);
  105abf:	89 6c 24 04          	mov    %ebp,0x4(%esp)
  105ac3:	b8 07 00 00 00       	mov    $0x7,%eax
  105ac8:	89 44 24 08          	mov    %eax,0x8(%esp)
  105acc:	89 1c 24             	mov    %ebx,(%esp)
  105acf:	e8 8c 24 00 00       	call   107f60 <alloc_page>
            uva_pa = get_ptbl_entry_by_va(pmap_id, uva);
  105ad4:	89 6c 24 04          	mov    %ebp,0x4(%esp)
  105ad8:	89 1c 24             	mov    %ebx,(%esp)
  105adb:	e8 a0 1b 00 00       	call   107680 <get_ptbl_entry_by_va>
  105ae0:	eb 8e                	jmp    105a70 <pt_copyin+0x60>
  105ae2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
        return 0;
  105ae8:	31 d2                	xor    %edx,%edx
    }

    return copied;
}
  105aea:	8b 74 24 18          	mov    0x18(%esp),%esi
  105aee:	89 d0                	mov    %edx,%eax
  105af0:	8b 7c 24 1c          	mov    0x1c(%esp),%edi
  105af4:	8b 6c 24 20          	mov    0x20(%esp),%ebp
  105af8:	83 c4 24             	add    $0x24,%esp
  105afb:	c3                   	ret
  105afc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  105b00:	8b 54 24 10          	mov    0x10(%esp),%edx
  105b04:	8b 5c 24 14          	mov    0x14(%esp),%ebx
  105b08:	eb e0                	jmp    105aea <pt_copyin+0xda>
  105b0a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

00105b10 <pt_copyout>:

size_t pt_copyout(void *kva, uint32_t pmap_id, uintptr_t uva, size_t len)
{
  105b10:	83 ec 24             	sub    $0x24,%esp
  105b13:	89 6c 24 20          	mov    %ebp,0x20(%esp)
  105b17:	8b 6c 24 30          	mov    0x30(%esp),%ebp
  105b1b:	89 74 24 18          	mov    %esi,0x18(%esp)
  105b1f:	8b 74 24 28          	mov    0x28(%esp),%esi
  105b23:	89 7c 24 1c          	mov    %edi,0x1c(%esp)
  105b27:	8b 7c 24 34          	mov    0x34(%esp),%edi
    if (!(VM_USERLO <= uva && uva + len <= VM_USERHI))
  105b2b:	81 fd ff ff ff 3f    	cmp    $0x3fffffff,%ebp
  105b31:	0f 86 b1 00 00 00    	jbe    105be8 <pt_copyout+0xd8>
  105b37:	8d 44 3d 00          	lea    0x0(%ebp,%edi,1),%eax
  105b3b:	3d 00 00 00 f0       	cmp    $0xf0000000,%eax
  105b40:	0f 87 a2 00 00 00    	ja     105be8 <pt_copyout+0xd8>
        return 0;

    if ((uintptr_t) kva + len > VM_USERHI)
  105b46:	8d 04 3e             	lea    (%esi,%edi,1),%eax
  105b49:	3d 00 00 00 f0       	cmp    $0xf0000000,%eax
  105b4e:	0f 87 94 00 00 00    	ja     105be8 <pt_copyout+0xd8>
        return 0;

    size_t copied = 0;

    while (len) {
  105b54:	85 ff                	test   %edi,%edi
  105b56:	0f 84 8c 00 00 00    	je     105be8 <pt_copyout+0xd8>
  105b5c:	89 5c 24 14          	mov    %ebx,0x14(%esp)
            uva_pa = get_ptbl_entry_by_va(pmap_id, uva);
        }

        uva_pa = (uva_pa & 0xfffff000) + (uva % PAGESIZE);

        size_t size = (len < PAGESIZE - uva_pa % PAGESIZE) ?
  105b60:	31 d2                	xor    %edx,%edx
  105b62:	8b 5c 24 2c          	mov    0x2c(%esp),%ebx
  105b66:	89 54 24 10          	mov    %edx,0x10(%esp)
  105b6a:	eb 43                	jmp    105baf <pt_copyout+0x9f>
  105b6c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        uva_pa = (uva_pa & 0xfffff000) + (uva % PAGESIZE);
  105b70:	89 e9                	mov    %ebp,%ecx
        size_t size = (len < PAGESIZE - uva_pa % PAGESIZE) ?
  105b72:	ba 00 10 00 00       	mov    $0x1000,%edx
            len : PAGESIZE - uva_pa % PAGESIZE;

        memcpy((void *) uva_pa, kva, size);
  105b77:	89 74 24 04          	mov    %esi,0x4(%esp)
        uva_pa = (uva_pa & 0xfffff000) + (uva % PAGESIZE);
  105b7b:	81 e1 ff 0f 00 00    	and    $0xfff,%ecx
  105b81:	25 00 f0 ff ff       	and    $0xfffff000,%eax
        size_t size = (len < PAGESIZE - uva_pa % PAGESIZE) ?
  105b86:	29 ca                	sub    %ecx,%edx
        uva_pa = (uva_pa & 0xfffff000) + (uva % PAGESIZE);
  105b88:	09 c8                	or     %ecx,%eax
        memcpy((void *) uva_pa, kva, size);
  105b8a:	89 04 24             	mov    %eax,(%esp)
        size_t size = (len < PAGESIZE - uva_pa % PAGESIZE) ?
  105b8d:	39 fa                	cmp    %edi,%edx
  105b8f:	0f 47 d7             	cmova  %edi,%edx
        memcpy((void *) uva_pa, kva, size);
  105b92:	89 54 24 08          	mov    %edx,0x8(%esp)
  105b96:	89 54 24 0c          	mov    %edx,0xc(%esp)
  105b9a:	e8 81 e9 ff ff       	call   104520 <memcpy>

        len -= size;
        uva += size;
  105b9f:	8b 54 24 0c          	mov    0xc(%esp),%edx
        kva += size;
        copied += size;
  105ba3:	01 54 24 10          	add    %edx,0x10(%esp)
        uva += size;
  105ba7:	01 d5                	add    %edx,%ebp
        kva += size;
  105ba9:	01 d6                	add    %edx,%esi
    while (len) {
  105bab:	29 d7                	sub    %edx,%edi
  105bad:	74 51                	je     105c00 <pt_copyout+0xf0>
        uintptr_t uva_pa = get_ptbl_entry_by_va(pmap_id, uva);
  105baf:	89 6c 24 04          	mov    %ebp,0x4(%esp)
  105bb3:	89 1c 24             	mov    %ebx,(%esp)
  105bb6:	e8 c5 1a 00 00       	call   107680 <get_ptbl_entry_by_va>
        if ((uva_pa & PTE_P) == 0) {
  105bbb:	a8 01                	test   $0x1,%al
  105bbd:	75 b1                	jne    105b70 <pt_copyout+0x60>
            alloc_page(pmap_id, uva, PTE_P | PTE_U | PTE_W);
  105bbf:	89 6c 24 04          	mov    %ebp,0x4(%esp)
  105bc3:	b8 07 00 00 00       	mov    $0x7,%eax
  105bc8:	89 44 24 08          	mov    %eax,0x8(%esp)
  105bcc:	89 1c 24             	mov    %ebx,(%esp)
  105bcf:	e8 8c 23 00 00       	call   107f60 <alloc_page>
            uva_pa = get_ptbl_entry_by_va(pmap_id, uva);
  105bd4:	89 6c 24 04          	mov    %ebp,0x4(%esp)
  105bd8:	89 1c 24             	mov    %ebx,(%esp)
  105bdb:	e8 a0 1a 00 00       	call   107680 <get_ptbl_entry_by_va>
  105be0:	eb 8e                	jmp    105b70 <pt_copyout+0x60>
  105be2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
        return 0;
  105be8:	31 d2                	xor    %edx,%edx
    }

    return copied;
}
  105bea:	8b 74 24 18          	mov    0x18(%esp),%esi
  105bee:	89 d0                	mov    %edx,%eax
  105bf0:	8b 7c 24 1c          	mov    0x1c(%esp),%edi
  105bf4:	8b 6c 24 20          	mov    0x20(%esp),%ebp
  105bf8:	83 c4 24             	add    $0x24,%esp
  105bfb:	c3                   	ret
  105bfc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  105c00:	8b 54 24 10          	mov    0x10(%esp),%edx
  105c04:	8b 5c 24 14          	mov    0x14(%esp),%ebx
  105c08:	eb e0                	jmp    105bea <pt_copyout+0xda>
  105c0a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

00105c10 <pt_memset>:

size_t pt_memset(uint32_t pmap_id, uintptr_t va, char c, size_t len)
{
  105c10:	83 ec 24             	sub    $0x24,%esp
  105c13:	89 5c 24 14          	mov    %ebx,0x14(%esp)
  105c17:	8b 5c 24 34          	mov    0x34(%esp),%ebx
  105c1b:	89 74 24 18          	mov    %esi,0x18(%esp)
  105c1f:	8b 74 24 2c          	mov    0x2c(%esp),%esi
  105c23:	89 7c 24 1c          	mov    %edi,0x1c(%esp)
  105c27:	8b 7c 24 28          	mov    0x28(%esp),%edi
    size_t set = 0;

    while (len) {
  105c2b:	85 db                	test   %ebx,%ebx
  105c2d:	0f 84 ad 00 00 00    	je     105ce0 <pt_memset+0xd0>
  105c33:	89 6c 24 20          	mov    %ebp,0x20(%esp)
        pa = (pa & 0xfffff000) + (va % PAGESIZE);

        size_t size = (len < PAGESIZE - pa % PAGESIZE) ?
            len : PAGESIZE - pa % PAGESIZE;

        memset((void *) pa, c, size);
  105c37:	0f be 44 24 30       	movsbl 0x30(%esp),%eax
    size_t set = 0;
  105c3c:	31 c9                	xor    %ecx,%ecx
  105c3e:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
        memset((void *) pa, c, size);
  105c42:	89 44 24 10          	mov    %eax,0x10(%esp)
  105c46:	eb 43                	jmp    105c8b <pt_memset+0x7b>
  105c48:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  105c4f:	00 
        pa = (pa & 0xfffff000) + (va % PAGESIZE);
  105c50:	89 f1                	mov    %esi,%ecx
  105c52:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  105c57:	81 e1 ff 0f 00 00    	and    $0xfff,%ecx
        size_t size = (len < PAGESIZE - pa % PAGESIZE) ?
  105c5d:	ba 00 10 00 00       	mov    $0x1000,%edx
        pa = (pa & 0xfffff000) + (va % PAGESIZE);
  105c62:	09 c8                	or     %ecx,%eax
        size_t size = (len < PAGESIZE - pa % PAGESIZE) ?
  105c64:	29 ca                	sub    %ecx,%edx
        memset((void *) pa, c, size);
  105c66:	8b 4c 24 10          	mov    0x10(%esp),%ecx
  105c6a:	89 04 24             	mov    %eax,(%esp)
        size_t size = (len < PAGESIZE - pa % PAGESIZE) ?
  105c6d:	39 da                	cmp    %ebx,%edx
  105c6f:	0f 47 d3             	cmova  %ebx,%edx
        memset((void *) pa, c, size);
  105c72:	89 54 24 08          	mov    %edx,0x8(%esp)
        size_t size = (len < PAGESIZE - pa % PAGESIZE) ?
  105c76:	89 d5                	mov    %edx,%ebp
        memset((void *) pa, c, size);
  105c78:	89 4c 24 04          	mov    %ecx,0x4(%esp)

        len -= size;
        va += size;
  105c7c:	01 ee                	add    %ebp,%esi
        memset((void *) pa, c, size);
  105c7e:	e8 bd e7 ff ff       	call   104440 <memset>
        set += size;
  105c83:	01 6c 24 0c          	add    %ebp,0xc(%esp)
    while (len) {
  105c87:	29 eb                	sub    %ebp,%ebx
  105c89:	74 35                	je     105cc0 <pt_memset+0xb0>
        uintptr_t pa = get_ptbl_entry_by_va(pmap_id, va);
  105c8b:	89 74 24 04          	mov    %esi,0x4(%esp)
  105c8f:	89 3c 24             	mov    %edi,(%esp)
  105c92:	e8 e9 19 00 00       	call   107680 <get_ptbl_entry_by_va>
        if ((pa & PTE_P) == 0) {
  105c97:	a8 01                	test   $0x1,%al
  105c99:	75 b5                	jne    105c50 <pt_memset+0x40>
            alloc_page(pmap_id, va, PTE_P | PTE_U | PTE_W);
  105c9b:	89 74 24 04          	mov    %esi,0x4(%esp)
  105c9f:	ba 07 00 00 00       	mov    $0x7,%edx
  105ca4:	89 54 24 08          	mov    %edx,0x8(%esp)
  105ca8:	89 3c 24             	mov    %edi,(%esp)
  105cab:	e8 b0 22 00 00       	call   107f60 <alloc_page>
            pa = get_ptbl_entry_by_va(pmap_id, va);
  105cb0:	89 74 24 04          	mov    %esi,0x4(%esp)
  105cb4:	89 3c 24             	mov    %edi,(%esp)
  105cb7:	e8 c4 19 00 00       	call   107680 <get_ptbl_entry_by_va>
  105cbc:	eb 92                	jmp    105c50 <pt_memset+0x40>
  105cbe:	66 90                	xchg   %ax,%ax
  105cc0:	8b 6c 24 20          	mov    0x20(%esp),%ebp
    }

    return set;
}
  105cc4:	8b 44 24 0c          	mov    0xc(%esp),%eax
  105cc8:	8b 5c 24 14          	mov    0x14(%esp),%ebx
  105ccc:	8b 74 24 18          	mov    0x18(%esp),%esi
  105cd0:	8b 7c 24 1c          	mov    0x1c(%esp),%edi
  105cd4:	83 c4 24             	add    $0x24,%esp
  105cd7:	c3                   	ret
  105cd8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  105cdf:	00 
    size_t set = 0;
  105ce0:	31 c0                	xor    %eax,%eax
  105ce2:	89 44 24 0c          	mov    %eax,0xc(%esp)
    return set;
  105ce6:	eb dc                	jmp    105cc4 <pt_memset+0xb4>
  105ce8:	66 90                	xchg   %ax,%ax
  105cea:	66 90                	xchg   %ax,%ax
  105cec:	66 90                	xchg   %ax,%ax
  105cee:	66 90                	xchg   %ax,%ax

00105cf0 <elf_load>:

/*
 * Load elf execution file exe to the virtual address space pmap.
 */
void elf_load(void *exe_ptr, int pid)
{
  105cf0:	83 ec 30             	sub    $0x30,%esp
  105cf3:	89 6c 24 2c          	mov    %ebp,0x2c(%esp)
    char *strtab __attribute__((unused));
    uintptr_t exe = (uintptr_t) exe_ptr;

    eh = (elfhdr *) exe;

    KERN_ASSERT(eh->e_magic == ELF_MAGIC);
  105cf7:	8b 44 24 34          	mov    0x34(%esp),%eax
{
  105cfb:	89 74 24 24          	mov    %esi,0x24(%esp)
  105cff:	8b 6c 24 38          	mov    0x38(%esp),%ebp
    KERN_ASSERT(eh->e_magic == ELF_MAGIC);
  105d03:	81 38 7f 45 4c 46    	cmpl   $0x464c457f,(%eax)
  105d09:	74 27                	je     105d32 <elf_load+0x42>
  105d0b:	c7 04 24 43 c8 10 00 	movl   $0x10c843,(%esp)
  105d12:	b8 2a c8 10 00       	mov    $0x10c82a,%eax
  105d17:	89 44 24 0c          	mov    %eax,0xc(%esp)
  105d1b:	b8 6c c3 10 00       	mov    $0x10c36c,%eax
  105d20:	89 44 24 08          	mov    %eax,0x8(%esp)
  105d24:	b8 1e 00 00 00       	mov    $0x1e,%eax
  105d29:	89 44 24 04          	mov    %eax,0x4(%esp)
  105d2d:	e8 fe ea ff ff       	call   104830 <debug_panic>
    KERN_ASSERT(eh->e_shstrndx != ELF_SHN_UNDEF);
  105d32:	8b 44 24 34          	mov    0x34(%esp),%eax
  105d36:	0f b7 40 32          	movzwl 0x32(%eax),%eax
  105d3a:	85 c0                	test   %eax,%eax
  105d3c:	0f 84 16 02 00 00    	je     105f58 <elf_load+0x268>

    sh = (sechdr *) ((uintptr_t) eh + eh->e_shoff);
    esh = sh + eh->e_shnum;

    strtab = (char *) (exe + sh[eh->e_shstrndx].sh_offset);
    KERN_ASSERT(sh[eh->e_shstrndx].sh_type == ELF_SHT_STRTAB);
  105d42:	8b 74 24 34          	mov    0x34(%esp),%esi
  105d46:	8d 04 80             	lea    (%eax,%eax,4),%eax
  105d49:	8b 4e 20             	mov    0x20(%esi),%ecx
  105d4c:	8d 04 c6             	lea    (%esi,%eax,8),%eax
  105d4f:	01 c8                	add    %ecx,%eax
  105d51:	83 78 04 03          	cmpl   $0x3,0x4(%eax)
  105d55:	74 27                	je     105d7e <elf_load+0x8e>
  105d57:	c7 04 24 43 c8 10 00 	movl   $0x10c843,(%esp)
  105d5e:	b8 f4 d7 10 00       	mov    $0x10d7f4,%eax
  105d63:	ba 25 00 00 00       	mov    $0x25,%edx
  105d68:	89 44 24 0c          	mov    %eax,0xc(%esp)
  105d6c:	b8 6c c3 10 00       	mov    $0x10c36c,%eax
  105d71:	89 44 24 08          	mov    %eax,0x8(%esp)
  105d75:	89 54 24 04          	mov    %edx,0x4(%esp)
  105d79:	e8 b2 ea ff ff       	call   104830 <debug_panic>

    ph = (proghdr *) ((uintptr_t) eh + eh->e_phoff);
  105d7e:	8b 44 24 34          	mov    0x34(%esp),%eax
  105d82:	8b 48 1c             	mov    0x1c(%eax),%ecx
  105d85:	01 c1                	add    %eax,%ecx
    eph = ph + eh->e_phnum;
  105d87:	0f b7 40 2c          	movzwl 0x2c(%eax),%eax
  105d8b:	c1 e0 05             	shl    $0x5,%eax
  105d8e:	01 c8                	add    %ecx,%eax

    for (; ph < eph; ph++) {
  105d90:	39 c1                	cmp    %eax,%ecx
  105d92:	0f 83 b0 01 00 00    	jae    105f48 <elf_load+0x258>
  105d98:	89 5c 24 20          	mov    %ebx,0x20(%esp)
  105d9c:	89 c2                	mov    %eax,%edx
  105d9e:	89 7c 24 28          	mov    %edi,0x28(%esp)
  105da2:	eb 17                	jmp    105dbb <elf_load+0xcb>
  105da4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  105da8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  105daf:	00 
  105db0:	83 c1 20             	add    $0x20,%ecx
  105db3:	39 d1                	cmp    %edx,%ecx
  105db5:	0f 83 85 01 00 00    	jae    105f40 <elf_load+0x250>
        uintptr_t fa;
        uint32_t va, zva, eva, perm;

        if (ph->p_type != ELF_PROG_LOAD)
  105dbb:	83 39 01             	cmpl   $0x1,(%ecx)
  105dbe:	75 f0                	jne    105db0 <elf_load+0xc0>
  105dc0:	89 54 24 1c          	mov    %edx,0x1c(%esp)
            continue;

        fa = (uintptr_t) eh + rounddown(ph->p_offset, PAGESIZE);
  105dc4:	b8 00 10 00 00       	mov    $0x1000,%eax
  105dc9:	89 44 24 04          	mov    %eax,0x4(%esp)
  105dcd:	89 4c 24 10          	mov    %ecx,0x10(%esp)
  105dd1:	8b 41 04             	mov    0x4(%ecx),%eax
  105dd4:	89 04 24             	mov    %eax,(%esp)
  105dd7:	e8 c4 f5 ff ff       	call   1053a0 <rounddown>
        va = rounddown(ph->p_va, PAGESIZE);
  105ddc:	8b 4c 24 10          	mov    0x10(%esp),%ecx
  105de0:	ba 00 10 00 00       	mov    $0x1000,%edx
  105de5:	89 54 24 04          	mov    %edx,0x4(%esp)
        fa = (uintptr_t) eh + rounddown(ph->p_offset, PAGESIZE);
  105de9:	89 c6                	mov    %eax,%esi
        va = rounddown(ph->p_va, PAGESIZE);
  105deb:	8b 41 08             	mov    0x8(%ecx),%eax
  105dee:	89 04 24             	mov    %eax,(%esp)
  105df1:	e8 aa f5 ff ff       	call   1053a0 <rounddown>
        zva = ph->p_va + ph->p_filesz;
  105df6:	8b 4c 24 10          	mov    0x10(%esp),%ecx
        eva = roundup(ph->p_va + ph->p_memsz, PAGESIZE);
  105dfa:	89 4c 24 14          	mov    %ecx,0x14(%esp)
        zva = ph->p_va + ph->p_filesz;
  105dfe:	8b 79 08             	mov    0x8(%ecx),%edi
        va = rounddown(ph->p_va, PAGESIZE);
  105e01:	89 c3                	mov    %eax,%ebx
        zva = ph->p_va + ph->p_filesz;
  105e03:	8b 41 10             	mov    0x10(%ecx),%eax
  105e06:	89 44 24 18          	mov    %eax,0x18(%esp)
        eva = roundup(ph->p_va + ph->p_memsz, PAGESIZE);
  105e0a:	b8 00 10 00 00       	mov    $0x1000,%eax
  105e0f:	89 44 24 04          	mov    %eax,0x4(%esp)
  105e13:	8b 41 14             	mov    0x14(%ecx),%eax
  105e16:	01 f8                	add    %edi,%eax
  105e18:	89 04 24             	mov    %eax,(%esp)
  105e1b:	e8 a0 f5 ff ff       	call   1053c0 <roundup>

        perm = PTE_U | PTE_P;
        if (ph->p_flags & ELF_PROG_FLAG_WRITE)
  105e20:	8b 4c 24 14          	mov    0x14(%esp),%ecx
        eva = roundup(ph->p_va + ph->p_memsz, PAGESIZE);
  105e24:	89 44 24 10          	mov    %eax,0x10(%esp)
        if (ph->p_flags & ELF_PROG_FLAG_WRITE)
  105e28:	8b 41 18             	mov    0x18(%ecx),%eax
  105e2b:	83 e0 02             	and    $0x2,%eax
        perm = PTE_U | PTE_P;
  105e2e:	83 f8 01             	cmp    $0x1,%eax
        fa = (uintptr_t) eh + rounddown(ph->p_offset, PAGESIZE);
  105e31:	8b 44 24 34          	mov    0x34(%esp),%eax
        perm = PTE_U | PTE_P;
  105e35:	19 d2                	sbb    %edx,%edx
  105e37:	83 e2 fe             	and    $0xfffffffe,%edx
  105e3a:	83 c2 07             	add    $0x7,%edx
  105e3d:	89 54 24 14          	mov    %edx,0x14(%esp)
        fa = (uintptr_t) eh + rounddown(ph->p_offset, PAGESIZE);
  105e41:	01 c6                	add    %eax,%esi
        zva = ph->p_va + ph->p_filesz;
  105e43:	8b 44 24 18          	mov    0x18(%esp),%eax
            perm |= PTE_W;

        for (; va < eva; va += PAGESIZE, fa += PAGESIZE) {
  105e47:	8b 54 24 1c          	mov    0x1c(%esp),%edx
        zva = ph->p_va + ph->p_filesz;
  105e4b:	01 c7                	add    %eax,%edi
        for (; va < eva; va += PAGESIZE, fa += PAGESIZE) {
  105e4d:	3b 5c 24 10          	cmp    0x10(%esp),%ebx
  105e51:	0f 83 59 ff ff ff    	jae    105db0 <elf_load+0xc0>
  105e57:	89 4c 24 18          	mov    %ecx,0x18(%esp)
  105e5b:	eb 43                	jmp    105ea0 <elf_load+0x1b0>
  105e5d:	8d 76 00             	lea    0x0(%esi),%esi
            alloc_page(pid, va, perm);

            if (va < rounddown(zva, PAGESIZE)) {
                /* copy a complete page */
                pt_copyout((void *) fa, pid, va, PAGESIZE);
            } else if (va < zva && ph->p_filesz) {
  105e60:	39 fb                	cmp    %edi,%ebx
  105e62:	73 0b                	jae    105e6f <elf_load+0x17f>
  105e64:	8b 44 24 18          	mov    0x18(%esp),%eax
  105e68:	8b 40 10             	mov    0x10(%eax),%eax
  105e6b:	85 c0                	test   %eax,%eax
  105e6d:	75 79                	jne    105ee8 <elf_load+0x1f8>
                /* copy a partial page */
                pt_memset(pid, va, 0, PAGESIZE);
                pt_copyout((void *) fa, pid, va, zva - va);
            } else {
                /* zero a page */
                pt_memset(pid, va, 0, PAGESIZE);
  105e6f:	89 5c 24 04          	mov    %ebx,0x4(%esp)
  105e73:	b8 00 10 00 00       	mov    $0x1000,%eax
  105e78:	31 d2                	xor    %edx,%edx
  105e7a:	89 44 24 0c          	mov    %eax,0xc(%esp)
  105e7e:	89 54 24 08          	mov    %edx,0x8(%esp)
  105e82:	89 2c 24             	mov    %ebp,(%esp)
  105e85:	e8 86 fd ff ff       	call   105c10 <pt_memset>
        for (; va < eva; va += PAGESIZE, fa += PAGESIZE) {
  105e8a:	81 c3 00 10 00 00    	add    $0x1000,%ebx
  105e90:	81 c6 00 10 00 00    	add    $0x1000,%esi
  105e96:	3b 5c 24 10          	cmp    0x10(%esp),%ebx
  105e9a:	0f 83 80 00 00 00    	jae    105f20 <elf_load+0x230>
            alloc_page(pid, va, perm);
  105ea0:	89 5c 24 04          	mov    %ebx,0x4(%esp)
  105ea4:	8b 44 24 14          	mov    0x14(%esp),%eax
  105ea8:	89 2c 24             	mov    %ebp,(%esp)
  105eab:	89 44 24 08          	mov    %eax,0x8(%esp)
  105eaf:	e8 ac 20 00 00       	call   107f60 <alloc_page>
            if (va < rounddown(zva, PAGESIZE)) {
  105eb4:	b8 00 10 00 00       	mov    $0x1000,%eax
  105eb9:	89 44 24 04          	mov    %eax,0x4(%esp)
  105ebd:	89 3c 24             	mov    %edi,(%esp)
  105ec0:	e8 db f4 ff ff       	call   1053a0 <rounddown>
  105ec5:	39 c3                	cmp    %eax,%ebx
  105ec7:	73 97                	jae    105e60 <elf_load+0x170>
                pt_copyout((void *) fa, pid, va, PAGESIZE);
  105ec9:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  105ecd:	b8 00 10 00 00       	mov    $0x1000,%eax
  105ed2:	89 44 24 0c          	mov    %eax,0xc(%esp)
  105ed6:	89 6c 24 04          	mov    %ebp,0x4(%esp)
  105eda:	89 34 24             	mov    %esi,(%esp)
  105edd:	e8 2e fc ff ff       	call   105b10 <pt_copyout>
  105ee2:	eb a6                	jmp    105e8a <elf_load+0x19a>
  105ee4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
                pt_memset(pid, va, 0, PAGESIZE);
  105ee8:	89 5c 24 04          	mov    %ebx,0x4(%esp)
  105eec:	b9 00 10 00 00       	mov    $0x1000,%ecx
  105ef1:	31 c0                	xor    %eax,%eax
  105ef3:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  105ef7:	89 44 24 08          	mov    %eax,0x8(%esp)
  105efb:	89 2c 24             	mov    %ebp,(%esp)
  105efe:	e8 0d fd ff ff       	call   105c10 <pt_memset>
                pt_copyout((void *) fa, pid, va, zva - va);
  105f03:	89 f8                	mov    %edi,%eax
  105f05:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  105f09:	29 d8                	sub    %ebx,%eax
  105f0b:	89 44 24 0c          	mov    %eax,0xc(%esp)
  105f0f:	89 6c 24 04          	mov    %ebp,0x4(%esp)
  105f13:	89 34 24             	mov    %esi,(%esp)
  105f16:	e8 f5 fb ff ff       	call   105b10 <pt_copyout>
  105f1b:	e9 6a ff ff ff       	jmp    105e8a <elf_load+0x19a>
  105f20:	8b 4c 24 18          	mov    0x18(%esp),%ecx
    for (; ph < eph; ph++) {
  105f24:	8b 54 24 1c          	mov    0x1c(%esp),%edx
  105f28:	83 c1 20             	add    $0x20,%ecx
  105f2b:	39 d1                	cmp    %edx,%ecx
  105f2d:	0f 82 88 fe ff ff    	jb     105dbb <elf_load+0xcb>
  105f33:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  105f38:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  105f3f:	00 
  105f40:	8b 5c 24 20          	mov    0x20(%esp),%ebx
  105f44:	8b 7c 24 28          	mov    0x28(%esp),%edi
            }
        }
    }
}
  105f48:	8b 74 24 24          	mov    0x24(%esp),%esi
  105f4c:	8b 6c 24 2c          	mov    0x2c(%esp),%ebp
  105f50:	83 c4 30             	add    $0x30,%esp
  105f53:	c3                   	ret
  105f54:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    KERN_ASSERT(eh->e_shstrndx != ELF_SHN_UNDEF);
  105f58:	c7 04 24 43 c8 10 00 	movl   $0x10c843,(%esp)
  105f5f:	b8 6c c3 10 00       	mov    $0x10c36c,%eax
  105f64:	be d4 d7 10 00       	mov    $0x10d7d4,%esi
  105f69:	89 44 24 08          	mov    %eax,0x8(%esp)
  105f6d:	b8 1f 00 00 00       	mov    $0x1f,%eax
  105f72:	89 44 24 04          	mov    %eax,0x4(%esp)
  105f76:	89 74 24 0c          	mov    %esi,0xc(%esp)
  105f7a:	e8 b1 e8 ff ff       	call   104830 <debug_panic>
    strtab = (char *) (exe + sh[eh->e_shstrndx].sh_offset);
  105f7f:	8b 44 24 34          	mov    0x34(%esp),%eax
  105f83:	0f b7 40 32          	movzwl 0x32(%eax),%eax
  105f87:	e9 b6 fd ff ff       	jmp    105d42 <elf_load+0x52>
  105f8c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

00105f90 <elf_entry>:

uintptr_t elf_entry(void *exe_ptr)
{
  105f90:	83 ec 10             	sub    $0x10,%esp
  105f93:	8b 44 24 14          	mov    0x14(%esp),%eax
    uintptr_t exe = (uintptr_t) exe_ptr;
    elfhdr *eh = (elfhdr *) exe;
    KERN_ASSERT(eh->e_magic == ELF_MAGIC);
  105f97:	81 38 7f 45 4c 46    	cmpl   $0x464c457f,(%eax)
  105f9d:	74 2b                	je     105fca <elf_entry+0x3a>
  105f9f:	b8 2a c8 10 00       	mov    $0x10c82a,%eax
  105fa4:	ba 6c c3 10 00       	mov    $0x10c36c,%edx
  105fa9:	89 44 24 0c          	mov    %eax,0xc(%esp)
  105fad:	b9 50 00 00 00       	mov    $0x50,%ecx
  105fb2:	89 54 24 08          	mov    %edx,0x8(%esp)
  105fb6:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  105fba:	c7 04 24 43 c8 10 00 	movl   $0x10c843,(%esp)
  105fc1:	e8 6a e8 ff ff       	call   104830 <debug_panic>
  105fc6:	8b 44 24 14          	mov    0x14(%esp),%eax
    return (uintptr_t) eh->e_entry;
  105fca:	8b 40 18             	mov    0x18(%eax),%eax
}
  105fcd:	83 c4 10             	add    $0x10,%esp
  105fd0:	c3                   	ret
  105fd1:	66 90                	xchg   %ax,%ax
  105fd3:	66 90                	xchg   %ax,%ax
  105fd5:	66 90                	xchg   %ax,%ax
  105fd7:	66 90                	xchg   %ax,%ax
  105fd9:	66 90                	xchg   %ax,%ax
  105fdb:	66 90                	xchg   %ax,%ax
  105fdd:	66 90                	xchg   %ax,%ax
  105fdf:	90                   	nop

00105fe0 <get_kstack_pointer>:
struct kstack bsp_kstack[NUM_CPUS];
struct kstack proc_kstack[NUM_IDS];

uintptr_t *get_kstack_pointer(void)
{
    return (uintptr_t *) ROUNDDOWN(read_esp(), KSTACK_SIZE);
  105fe0:	e8 fb f3 ff ff       	call   1053e0 <read_esp>
  105fe5:	25 00 f0 ff ff       	and    $0xfffff000,%eax
}
  105fea:	c3                   	ret
  105feb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

00105ff0 <get_kstack_cpu_idx>:
    return (uintptr_t *) ROUNDDOWN(read_esp(), KSTACK_SIZE);
  105ff0:	e8 eb f3 ff ff       	call   1053e0 <read_esp>
  105ff5:	25 00 f0 ff ff       	and    $0xfffff000,%eax

int get_kstack_cpu_idx(void)
{
    struct kstack *ks = (struct kstack *) get_kstack_pointer();
    return ks->cpu_idx;
  105ffa:	8b 80 1c 01 00 00    	mov    0x11c(%eax),%eax
}
  106000:	c3                   	ret
  106001:	66 90                	xchg   %ax,%ax
  106003:	66 90                	xchg   %ax,%ax
  106005:	66 90                	xchg   %ax,%ax
  106007:	66 90                	xchg   %ax,%ax
  106009:	66 90                	xchg   %ax,%ax
  10600b:	66 90                	xchg   %ax,%ax
  10600d:	66 90                	xchg   %ax,%ax
  10600f:	90                   	nop

00106010 <spinlock_init>:
#include "spinlock.h"

extern volatile uint64_t tsc_per_ms;

void gcc_inline spinlock_init(spinlock_t *lk)
{
  106010:	8b 44 24 04          	mov    0x4(%esp),%eax
    lk->lock_holder = NUM_CPUS + 1;
  106014:	c7 00 09 00 00 00    	movl   $0x9,(%eax)
    lk->lock = 0;
  10601a:	c7 40 04 00 00 00 00 	movl   $0x0,0x4(%eax)
}
  106021:	c3                   	ret
  106022:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  106028:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10602f:	00 

00106030 <spinlock_holding>:

bool gcc_inline spinlock_holding(spinlock_t *lk)
{
  106030:	83 ec 14             	sub    $0x14,%esp
    if (!lk->lock)
  106033:	8b 54 24 18          	mov    0x18(%esp),%edx
  106037:	8b 42 04             	mov    0x4(%edx),%eax
  10603a:	85 c0                	test   %eax,%eax
  10603c:	75 0a                	jne    106048 <spinlock_holding+0x18>
  10603e:	31 c0                	xor    %eax,%eax
        return FALSE;

    struct kstack *kstack = (struct kstack *) ROUNDDOWN(read_esp(), KSTACK_SIZE);
    KERN_ASSERT(kstack->magic == KSTACK_MAGIC);
    return lk->lock_holder == kstack->cpu_idx;
}
  106040:	83 c4 14             	add    $0x14,%esp
  106043:	c3                   	ret
  106044:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    struct kstack *kstack = (struct kstack *) ROUNDDOWN(read_esp(), KSTACK_SIZE);
  106048:	e8 93 f3 ff ff       	call   1053e0 <read_esp>
  10604d:	25 00 f0 ff ff       	and    $0xfffff000,%eax
    KERN_ASSERT(kstack->magic == KSTACK_MAGIC);
  106052:	81 b8 20 01 00 00 32 	cmpl   $0x98765432,0x120(%eax)
  106059:	54 76 98 
  10605c:	74 2f                	je     10608d <spinlock_holding+0x5d>
  10605e:	89 44 24 10          	mov    %eax,0x10(%esp)
  106062:	ba 6c c3 10 00       	mov    $0x10c36c,%edx
  106067:	b8 52 c8 10 00       	mov    $0x10c852,%eax
  10606c:	89 44 24 0c          	mov    %eax,0xc(%esp)
  106070:	b9 16 00 00 00       	mov    $0x16,%ecx
  106075:	89 54 24 08          	mov    %edx,0x8(%esp)
  106079:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  10607d:	c7 04 24 70 c8 10 00 	movl   $0x10c870,(%esp)
  106084:	e8 a7 e7 ff ff       	call   104830 <debug_panic>
  106089:	8b 44 24 10          	mov    0x10(%esp),%eax
    return lk->lock_holder == kstack->cpu_idx;
  10608d:	8b 4c 24 18          	mov    0x18(%esp),%ecx
  106091:	8b 80 1c 01 00 00    	mov    0x11c(%eax),%eax
  106097:	39 01                	cmp    %eax,(%ecx)
  106099:	0f 94 c0             	sete   %al
}
  10609c:	83 c4 14             	add    $0x14,%esp
  10609f:	c3                   	ret

001060a0 <spinlock_acquire>:

    return spinlock_try_acquire_A(lk);
}
#else   /* DEBUG_LOCKHOLDING */
void gcc_inline spinlock_acquire(spinlock_t *lk)
{
  1060a0:	56                   	push   %esi
  1060a1:	53                   	push   %ebx
  1060a2:	83 ec 10             	sub    $0x10,%esp
  1060a5:	8b 74 24 1c          	mov    0x1c(%esp),%esi
    while (xchg(&lk->lock, 1) != 0)
  1060a9:	8d 5e 04             	lea    0x4(%esi),%ebx
  1060ac:	eb 07                	jmp    1060b5 <spinlock_acquire+0x15>
  1060ae:	66 90                	xchg   %ax,%ax
        pause();
  1060b0:	e8 ab f3 ff ff       	call   105460 <pause>
    while (xchg(&lk->lock, 1) != 0)
  1060b5:	89 1c 24             	mov    %ebx,(%esp)
  1060b8:	b8 01 00 00 00       	mov    $0x1,%eax
  1060bd:	89 44 24 04          	mov    %eax,0x4(%esp)
  1060c1:	e8 aa f3 ff ff       	call   105470 <xchg>
  1060c6:	85 c0                	test   %eax,%eax
  1060c8:	75 e6                	jne    1060b0 <spinlock_acquire+0x10>
    struct kstack *kstack = (struct kstack *) ROUNDDOWN(read_esp(), KSTACK_SIZE);
  1060ca:	e8 11 f3 ff ff       	call   1053e0 <read_esp>
  1060cf:	25 00 f0 ff ff       	and    $0xfffff000,%eax
    KERN_ASSERT(kstack->magic == KSTACK_MAGIC);
  1060d4:	81 b8 20 01 00 00 32 	cmpl   $0x98765432,0x120(%eax)
  1060db:	54 76 98 
    struct kstack *kstack = (struct kstack *) ROUNDDOWN(read_esp(), KSTACK_SIZE);
  1060de:	89 c3                	mov    %eax,%ebx
    KERN_ASSERT(kstack->magic == KSTACK_MAGIC);
  1060e0:	74 27                	je     106109 <spinlock_acquire+0x69>
  1060e2:	b8 52 c8 10 00       	mov    $0x10c852,%eax
  1060e7:	ba 6c c3 10 00       	mov    $0x10c36c,%edx
  1060ec:	89 44 24 0c          	mov    %eax,0xc(%esp)
  1060f0:	b9 2f 00 00 00       	mov    $0x2f,%ecx
  1060f5:	89 54 24 08          	mov    %edx,0x8(%esp)
  1060f9:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  1060fd:	c7 04 24 70 c8 10 00 	movl   $0x10c870,(%esp)
  106104:	e8 27 e7 ff ff       	call   104830 <debug_panic>
    lk->lock_holder = kstack->cpu_idx;
  106109:	8b 83 1c 01 00 00    	mov    0x11c(%ebx),%eax
  10610f:	89 06                	mov    %eax,(%esi)
    spinlock_acquire_A(lk);
}
  106111:	83 c4 10             	add    $0x10,%esp
  106114:	5b                   	pop    %ebx
  106115:	5e                   	pop    %esi
  106116:	c3                   	ret
  106117:	90                   	nop
  106118:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10611f:	00 

00106120 <spinlock_release>:

void gcc_inline spinlock_release(spinlock_t *lk)
{
  106120:	83 ec 08             	sub    $0x8,%esp
    xchg(&lk->lock, 0);
  106123:	31 d2                	xor    %edx,%edx
{
  106125:	8b 44 24 0c          	mov    0xc(%esp),%eax
    lk->lock_holder = NUM_CPUS + 1;
  106129:	c7 00 09 00 00 00    	movl   $0x9,(%eax)
    xchg(&lk->lock, 0);
  10612f:	83 c0 04             	add    $0x4,%eax
  106132:	89 54 24 04          	mov    %edx,0x4(%esp)
  106136:	89 04 24             	mov    %eax,(%esp)
  106139:	e8 32 f3 ff ff       	call   105470 <xchg>
    spinlock_release_A(lk);
}
  10613e:	83 c4 08             	add    $0x8,%esp
  106141:	c3                   	ret
  106142:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  106148:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10614f:	00 

00106150 <spinlock_try_acquire>:

int gcc_inline spinlock_try_acquire(spinlock_t *lk)
{
  106150:	83 ec 18             	sub    $0x18,%esp
    uint32_t old_val = xchg(&lk->lock, 1);
  106153:	b8 01 00 00 00       	mov    $0x1,%eax
  106158:	89 44 24 04          	mov    %eax,0x4(%esp)
  10615c:	8b 44 24 1c          	mov    0x1c(%esp),%eax
  106160:	83 c0 04             	add    $0x4,%eax
  106163:	89 04 24             	mov    %eax,(%esp)
  106166:	e8 05 f3 ff ff       	call   105470 <xchg>
    if (old_val == 0) {
  10616b:	85 c0                	test   %eax,%eax
    uint32_t old_val = xchg(&lk->lock, 1);
  10616d:	89 c2                	mov    %eax,%edx
    if (old_val == 0) {
  10616f:	74 0f                	je     106180 <spinlock_try_acquire+0x30>
    return spinlock_try_acquire_A(lk);
}
  106171:	89 d0                	mov    %edx,%eax
  106173:	83 c4 18             	add    $0x18,%esp
  106176:	c3                   	ret
  106177:	90                   	nop
  106178:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10617f:	00 
  106180:	89 44 24 10          	mov    %eax,0x10(%esp)
        struct kstack *kstack = (struct kstack *) ROUNDDOWN(read_esp(), KSTACK_SIZE);
  106184:	e8 57 f2 ff ff       	call   1053e0 <read_esp>
        KERN_ASSERT(kstack->magic == KSTACK_MAGIC);
  106189:	8b 54 24 10          	mov    0x10(%esp),%edx
        struct kstack *kstack = (struct kstack *) ROUNDDOWN(read_esp(), KSTACK_SIZE);
  10618d:	25 00 f0 ff ff       	and    $0xfffff000,%eax
        KERN_ASSERT(kstack->magic == KSTACK_MAGIC);
  106192:	81 b8 20 01 00 00 32 	cmpl   $0x98765432,0x120(%eax)
  106199:	54 76 98 
  10619c:	75 12                	jne    1061b0 <spinlock_try_acquire+0x60>
        lk->lock_holder = kstack->cpu_idx;
  10619e:	8b 80 1c 01 00 00    	mov    0x11c(%eax),%eax
  1061a4:	8b 4c 24 1c          	mov    0x1c(%esp),%ecx
  1061a8:	89 01                	mov    %eax,(%ecx)
}
  1061aa:	89 d0                	mov    %edx,%eax
  1061ac:	83 c4 18             	add    $0x18,%esp
  1061af:	c3                   	ret
  1061b0:	89 54 24 14          	mov    %edx,0x14(%esp)
        KERN_ASSERT(kstack->magic == KSTACK_MAGIC);
  1061b4:	b9 39 00 00 00       	mov    $0x39,%ecx
  1061b9:	ba 6c c3 10 00       	mov    $0x10c36c,%edx
  1061be:	89 44 24 10          	mov    %eax,0x10(%esp)
  1061c2:	b8 52 c8 10 00       	mov    $0x10c852,%eax
  1061c7:	89 44 24 0c          	mov    %eax,0xc(%esp)
  1061cb:	89 54 24 08          	mov    %edx,0x8(%esp)
  1061cf:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  1061d3:	c7 04 24 70 c8 10 00 	movl   $0x10c870,(%esp)
  1061da:	e8 51 e6 ff ff       	call   104830 <debug_panic>
  1061df:	8b 44 24 10          	mov    0x10(%esp),%eax
        lk->lock_holder = kstack->cpu_idx;
  1061e3:	8b 4c 24 1c          	mov    0x1c(%esp),%ecx
        KERN_ASSERT(kstack->magic == KSTACK_MAGIC);
  1061e7:	8b 54 24 14          	mov    0x14(%esp),%edx
        lk->lock_holder = kstack->cpu_idx;
  1061eb:	8b 80 1c 01 00 00    	mov    0x11c(%eax),%eax
  1061f1:	89 01                	mov    %eax,(%ecx)
  1061f3:	eb b5                	jmp    1061aa <spinlock_try_acquire+0x5a>
  1061f5:	66 90                	xchg   %ax,%ax
  1061f7:	66 90                	xchg   %ax,%ax
  1061f9:	66 90                	xchg   %ax,%ax
  1061fb:	66 90                	xchg   %ax,%ax
  1061fd:	66 90                	xchg   %ax,%ax
  1061ff:	90                   	nop

00106200 <reentrantlock_init>:
#include "reentrant_lock.h"

#define UNLOCKED    0xFFFFFFFF

void reentrantlock_init(reentrantlock *lk)
{
  106200:	8b 44 24 04          	mov    0x4(%esp),%eax
    lk->lock = UNLOCKED;
  106204:	c7 00 ff ff ff ff    	movl   $0xffffffff,(%eax)
    lk->count = 0u;
  10620a:	c7 40 04 00 00 00 00 	movl   $0x0,0x4(%eax)
}
  106211:	c3                   	ret
  106212:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  106218:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10621f:	00 

00106220 <reentrantlock_holding>:

bool reentrantlock_holding(reentrantlock *lk)
{
    if (lk->count > 0u)
  106220:	8b 44 24 04          	mov    0x4(%esp),%eax
  106224:	8b 40 04             	mov    0x4(%eax),%eax
  106227:	85 c0                	test   %eax,%eax
  106229:	0f 95 c0             	setne  %al
        return TRUE;
    else
        return FALSE;
}
  10622c:	c3                   	ret
  10622d:	8d 76 00             	lea    0x0(%esi),%esi

00106230 <reentrantlock_acquire>:

void reentrantlock_acquire(reentrantlock *lk)
{
  106230:	56                   	push   %esi
  106231:	53                   	push   %ebx
  106232:	83 ec 0c             	sub    $0xc,%esp
  106235:	8b 74 24 18          	mov    0x18(%esp),%esi
    uint32_t cpuid = get_kstack_cpu_idx();
  106239:	e8 b2 fd ff ff       	call   105ff0 <get_kstack_cpu_idx>
  10623e:	89 c3                	mov    %eax,%ebx
    uint32_t lv;

    do {
        lv = cmpxchg(&lk->lock, UNLOCKED, cpuid);
  106240:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  106244:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  106249:	89 44 24 04          	mov    %eax,0x4(%esp)
  10624d:	89 34 24             	mov    %esi,(%esp)
  106250:	e8 2b f2 ff ff       	call   105480 <cmpxchg>
    } while (lv != cpuid && lv != UNLOCKED);
  106255:	39 c3                	cmp    %eax,%ebx
  106257:	74 03                	je     10625c <reentrantlock_acquire+0x2c>
  106259:	40                   	inc    %eax
  10625a:	75 e4                	jne    106240 <reentrantlock_acquire+0x10>
    lk->count++;
  10625c:	ff 46 04             	incl   0x4(%esi)
}
  10625f:	83 c4 0c             	add    $0xc,%esp
  106262:	5b                   	pop    %ebx
  106263:	5e                   	pop    %esi
  106264:	c3                   	ret
  106265:	8d 76 00             	lea    0x0(%esi),%esi
  106268:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10626f:	00 

00106270 <reentrantlock_try_acquire>:

int reentrantlock_try_acquire(reentrantlock *lk)
{
  106270:	83 ec 14             	sub    $0x14,%esp
  106273:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
  106277:	8b 5c 24 18          	mov    0x18(%esp),%ebx
  10627b:	89 74 24 10          	mov    %esi,0x10(%esp)
    uint32_t cpuid = get_kstack_cpu_idx();
  10627f:	e8 6c fd ff ff       	call   105ff0 <get_kstack_cpu_idx>
    uint32_t lv;

    lv = cmpxchg(&lk->lock, UNLOCKED, cpuid);
  106284:	89 1c 24             	mov    %ebx,(%esp)
  106287:	89 44 24 08          	mov    %eax,0x8(%esp)
    uint32_t cpuid = get_kstack_cpu_idx();
  10628b:	89 c6                	mov    %eax,%esi
    lv = cmpxchg(&lk->lock, UNLOCKED, cpuid);
  10628d:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  106292:	89 44 24 04          	mov    %eax,0x4(%esp)
  106296:	e8 e5 f1 ff ff       	call   105480 <cmpxchg>

    if (lv == cpuid || lv == UNLOCKED) {
  10629b:	39 c6                	cmp    %eax,%esi
  10629d:	74 19                	je     1062b8 <reentrantlock_try_acquire+0x48>
        lk->count++;
        return 1;
    } else
        return 0;
  10629f:	31 d2                	xor    %edx,%edx
    if (lv == cpuid || lv == UNLOCKED) {
  1062a1:	40                   	inc    %eax
  1062a2:	74 14                	je     1062b8 <reentrantlock_try_acquire+0x48>
}
  1062a4:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
  1062a8:	89 d0                	mov    %edx,%eax
  1062aa:	8b 74 24 10          	mov    0x10(%esp),%esi
  1062ae:	83 c4 14             	add    $0x14,%esp
  1062b1:	c3                   	ret
  1062b2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
        return 1;
  1062b8:	ba 01 00 00 00       	mov    $0x1,%edx
}
  1062bd:	8b 74 24 10          	mov    0x10(%esp),%esi
        lk->count++;
  1062c1:	ff 43 04             	incl   0x4(%ebx)
}
  1062c4:	89 d0                	mov    %edx,%eax
  1062c6:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
  1062ca:	83 c4 14             	add    $0x14,%esp
  1062cd:	c3                   	ret
  1062ce:	66 90                	xchg   %ax,%ax

001062d0 <reentrantlock_release>:

void reentrantlock_release(reentrantlock *lk)
{
  1062d0:	83 ec 08             	sub    $0x8,%esp
  1062d3:	8b 44 24 0c          	mov    0xc(%esp),%eax
    lk->count--;
  1062d7:	ff 48 04             	decl   0x4(%eax)
    if (lk->count == 0u) {
  1062da:	8b 48 04             	mov    0x4(%eax),%ecx
  1062dd:	85 c9                	test   %ecx,%ecx
  1062df:	74 07                	je     1062e8 <reentrantlock_release+0x18>
        xchg(&lk->lock, UNLOCKED);
    }
}
  1062e1:	83 c4 08             	add    $0x8,%esp
  1062e4:	c3                   	ret
  1062e5:	8d 76 00             	lea    0x0(%esi),%esi
        xchg(&lk->lock, UNLOCKED);
  1062e8:	89 04 24             	mov    %eax,(%esp)
  1062eb:	ba ff ff ff ff       	mov    $0xffffffff,%edx
  1062f0:	89 54 24 04          	mov    %edx,0x4(%esp)
  1062f4:	e8 77 f1 ff ff       	call   105470 <xchg>
}
  1062f9:	83 c4 08             	add    $0x8,%esp
  1062fc:	c3                   	ret
  1062fd:	66 90                	xchg   %ax,%ax
  1062ff:	90                   	nop

00106300 <pcpu_set_zero>:

extern int get_kstack_cpu_idx(void);

void pcpu_set_zero()
{
    memzero(pcpu, sizeof(struct pcpu) * NUM_CPUS);
  106300:	68 80 02 00 00       	push   $0x280
  106305:	68 00 b0 19 00       	push   $0x19b000
  10630a:	e8 21 e3 ff ff       	call   104630 <memzero>
}
  10630f:	58                   	pop    %eax
  106310:	5a                   	pop    %edx
  106311:	c3                   	ret
  106312:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  106318:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10631f:	00 

00106320 <pcpu_fields_init>:

void pcpu_fields_init(int cpu_idx)
{
  106320:	8b 54 24 04          	mov    0x4(%esp),%edx
    pcpu[cpu_idx].inited = TRUE;
  106324:	8d 04 92             	lea    (%edx,%edx,4),%eax
  106327:	c1 e0 04             	shl    $0x4,%eax
  10632a:	c6 80 00 b0 19 00 01 	movb   $0x1,0x19b000(%eax)
    pcpu[cpu_idx].cpu_idx = cpu_idx;
  106331:	89 90 4c b0 19 00    	mov    %edx,0x19b04c(%eax)
}
  106337:	c3                   	ret
  106338:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10633f:	00 

00106340 <pcpu_cur>:

struct pcpu *pcpu_cur(void)
{
    int cpu_idx = get_kstack_cpu_idx();
  106340:	e8 ab fc ff ff       	call   105ff0 <get_kstack_cpu_idx>
    return &pcpu[cpu_idx];
  106345:	8d 04 80             	lea    (%eax,%eax,4),%eax
  106348:	c1 e0 04             	shl    $0x4,%eax
  10634b:	05 00 b0 19 00       	add    $0x19b000,%eax
}
  106350:	c3                   	ret
  106351:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  106358:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10635f:	00 

00106360 <get_pcpu_idx>:
    int cpu_idx = get_kstack_cpu_idx();
  106360:	e8 8b fc ff ff       	call   105ff0 <get_kstack_cpu_idx>

int get_pcpu_idx(void)
{
    return pcpu_cur()->cpu_idx;
  106365:	8d 04 80             	lea    (%eax,%eax,4),%eax
  106368:	c1 e0 04             	shl    $0x4,%eax
  10636b:	8b 80 4c b0 19 00    	mov    0x19b04c(%eax),%eax
}
  106371:	c3                   	ret
  106372:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  106378:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10637f:	00 

00106380 <set_pcpu_idx>:

void set_pcpu_idx(int index, int cpu_idx)
{
  106380:	8b 44 24 04          	mov    0x4(%esp),%eax
    pcpu[index].cpu_idx = cpu_idx;
  106384:	8b 54 24 08          	mov    0x8(%esp),%edx
  106388:	8d 04 80             	lea    (%eax,%eax,4),%eax
  10638b:	c1 e0 04             	shl    $0x4,%eax
  10638e:	89 90 4c b0 19 00    	mov    %edx,0x19b04c(%eax)
}
  106394:	c3                   	ret
  106395:	8d 76 00             	lea    0x0(%esi),%esi
  106398:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10639f:	00 

001063a0 <get_pcpu_kstack_pointer>:

uintptr_t *get_pcpu_kstack_pointer(int cpu_idx)
{
  1063a0:	8b 44 24 04          	mov    0x4(%esp),%eax
    return pcpu[cpu_idx].kstack;
  1063a4:	8d 04 80             	lea    (%eax,%eax,4),%eax
  1063a7:	c1 e0 04             	shl    $0x4,%eax
  1063aa:	8b 80 04 b0 19 00    	mov    0x19b004(%eax),%eax
}
  1063b0:	c3                   	ret
  1063b1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  1063b8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1063bf:	00 

001063c0 <set_pcpu_kstack_pointer>:

void set_pcpu_kstack_pointer(int cpu_idx, uintptr_t *ks)
{
  1063c0:	8b 44 24 04          	mov    0x4(%esp),%eax
    pcpu[cpu_idx].kstack = ks;
  1063c4:	8b 54 24 08          	mov    0x8(%esp),%edx
  1063c8:	8d 04 80             	lea    (%eax,%eax,4),%eax
  1063cb:	c1 e0 04             	shl    $0x4,%eax
  1063ce:	89 90 04 b0 19 00    	mov    %edx,0x19b004(%eax)
}
  1063d4:	c3                   	ret
  1063d5:	8d 76 00             	lea    0x0(%esi),%esi
  1063d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1063df:	00 

001063e0 <get_pcpu_boot_info>:

volatile bool get_pcpu_boot_info(int cpu_idx)
{
  1063e0:	8b 44 24 04          	mov    0x4(%esp),%eax
    return pcpu[cpu_idx].booted;
  1063e4:	8d 04 80             	lea    (%eax,%eax,4),%eax
  1063e7:	c1 e0 04             	shl    $0x4,%eax
  1063ea:	0f b6 80 01 b0 19 00 	movzbl 0x19b001(%eax),%eax
}
  1063f1:	c3                   	ret
  1063f2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  1063f8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1063ff:	00 

00106400 <set_pcpu_boot_info>:

void set_pcpu_boot_info(int cpu_idx, volatile bool boot_info)
{
  106400:	8b 44 24 04          	mov    0x4(%esp),%eax
    pcpu[cpu_idx].booted = boot_info;
  106404:	0f b6 54 24 08       	movzbl 0x8(%esp),%edx
  106409:	8d 04 80             	lea    (%eax,%eax,4),%eax
  10640c:	c1 e0 04             	shl    $0x4,%eax
  10640f:	88 90 01 b0 19 00    	mov    %dl,0x19b001(%eax)
}
  106415:	c3                   	ret
  106416:	66 90                	xchg   %ax,%ax
  106418:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10641f:	00 

00106420 <get_pcpu_cpu_vendor>:

cpu_vendor get_pcpu_cpu_vendor(int cpu_idx)
{
  106420:	8b 44 24 04          	mov    0x4(%esp),%eax
    return pcpu[cpu_idx].arch_info.cpu_vendor;
  106424:	8d 04 80             	lea    (%eax,%eax,4),%eax
  106427:	c1 e0 04             	shl    $0x4,%eax
  10642a:	8b 80 28 b0 19 00    	mov    0x19b028(%eax),%eax
}
  106430:	c3                   	ret
  106431:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  106438:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10643f:	00 

00106440 <get_pcpu_arch_info_pointer>:

uintptr_t *get_pcpu_arch_info_pointer(int cpu_idx)
{
  106440:	8b 44 24 04          	mov    0x4(%esp),%eax
    return (uintptr_t *) &pcpu[cpu_idx].arch_info;
  106444:	8d 04 80             	lea    (%eax,%eax,4),%eax
  106447:	c1 e0 04             	shl    $0x4,%eax
  10644a:	05 08 b0 19 00       	add    $0x19b008,%eax
}
  10644f:	c3                   	ret

00106450 <get_pcpu_inited_info>:

bool get_pcpu_inited_info(int cpu_idx)
{
  106450:	8b 44 24 04          	mov    0x4(%esp),%eax
    return pcpu[cpu_idx].inited;
  106454:	8d 04 80             	lea    (%eax,%eax,4),%eax
  106457:	c1 e0 04             	shl    $0x4,%eax
  10645a:	0f b6 80 00 b0 19 00 	movzbl 0x19b000(%eax),%eax
}
  106461:	c3                   	ret
  106462:	66 90                	xchg   %ax,%ax
  106464:	66 90                	xchg   %ax,%ax
  106466:	66 90                	xchg   %ax,%ax
  106468:	66 90                	xchg   %ax,%ax
  10646a:	66 90                	xchg   %ax,%ax
  10646c:	66 90                	xchg   %ax,%ax
  10646e:	66 90                	xchg   %ax,%ax

00106470 <pcpu_init>:
#include "import.h"

static bool pcpu_inited = FALSE;

void pcpu_init(void)
{
  106470:	83 ec 0c             	sub    $0xc,%esp
  106473:	89 74 24 04          	mov    %esi,0x4(%esp)
  106477:	89 7c 24 08          	mov    %edi,0x8(%esp)
    struct kstack *ks = (struct kstack *) ROUNDDOWN(read_esp(), KSTACK_SIZE);
  10647b:	e8 60 ef ff ff       	call   1053e0 <read_esp>
  106480:	25 00 f0 ff ff       	and    $0xfffff000,%eax
    int cpu_idx = ks->cpu_idx;
  106485:	8b b0 1c 01 00 00    	mov    0x11c(%eax),%esi
    struct kstack *ks = (struct kstack *) ROUNDDOWN(read_esp(), KSTACK_SIZE);
  10648b:	89 c7                	mov    %eax,%edi
    int i;

    if (cpu_idx == 0) {
  10648d:	85 f6                	test   %esi,%esi
  10648f:	75 38                	jne    1064c9 <pcpu_init+0x59>
        if (pcpu_inited == TRUE)
  106491:	80 3d 80 b2 19 00 01 	cmpb   $0x1,0x19b280
  106498:	74 56                	je     1064f0 <pcpu_init+0x80>
  10649a:	89 1c 24             	mov    %ebx,(%esp)
        pcpu_set_zero();

        /* Probe SMP. */
        pcpu_mp_init();

        for (i = 0; i < NUM_CPUS; i++) {
  10649d:	31 db                	xor    %ebx,%ebx
        pcpu_set_zero();
  10649f:	e8 5c fe ff ff       	call   106300 <pcpu_set_zero>
        pcpu_mp_init();
  1064a4:	e8 57 c9 ff ff       	call   102e00 <pcpu_mp_init>
        for (i = 0; i < NUM_CPUS; i++) {
  1064a9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
            pcpu_fields_init(i);
  1064b0:	53                   	push   %ebx
        for (i = 0; i < NUM_CPUS; i++) {
  1064b1:	83 c3 01             	add    $0x1,%ebx
            pcpu_fields_init(i);
  1064b4:	e8 67 fe ff ff       	call   106320 <pcpu_fields_init>
        for (i = 0; i < NUM_CPUS; i++) {
  1064b9:	58                   	pop    %eax
  1064ba:	83 fb 08             	cmp    $0x8,%ebx
  1064bd:	75 f1                	jne    1064b0 <pcpu_init+0x40>
        }

        pcpu_inited = TRUE;
  1064bf:	c6 05 80 b2 19 00 01 	movb   $0x1,0x19b280
  1064c6:	8b 1c 24             	mov    (%esp),%ebx
    }

    set_pcpu_idx(cpu_idx, cpu_idx);
  1064c9:	56                   	push   %esi
  1064ca:	56                   	push   %esi
  1064cb:	e8 b0 fe ff ff       	call   106380 <set_pcpu_idx>
    set_pcpu_kstack_pointer(cpu_idx, (uintptr_t *) ks);
  1064d0:	57                   	push   %edi
  1064d1:	56                   	push   %esi
  1064d2:	e8 e9 fe ff ff       	call   1063c0 <set_pcpu_kstack_pointer>
    set_pcpu_boot_info(cpu_idx, TRUE);
  1064d7:	6a 01                	push   $0x1
  1064d9:	56                   	push   %esi
  1064da:	e8 21 ff ff ff       	call   106400 <set_pcpu_boot_info>
    pcpu_init_cpu();
}
  1064df:	8b 74 24 1c          	mov    0x1c(%esp),%esi
  1064e3:	8b 7c 24 20          	mov    0x20(%esp),%edi
  1064e7:	83 c4 24             	add    $0x24,%esp
    pcpu_init_cpu();
  1064ea:	e9 31 d1 ff ff       	jmp    103620 <pcpu_init_cpu>
  1064ef:	90                   	nop
}
  1064f0:	8b 74 24 04          	mov    0x4(%esp),%esi
  1064f4:	8b 7c 24 08          	mov    0x8(%esp),%edi
  1064f8:	83 c4 0c             	add    $0xc,%esp
  1064fb:	c3                   	ret
  1064fc:	66 90                	xchg   %ax,%ax
  1064fe:	66 90                	xchg   %ax,%ax

00106500 <run_test>:
extern bool test_BBuffer(void);

static int tests_run, tests_passed;

static void run_test(const char *layer, bool (*test)(void))
{
  106500:	53                   	push   %ebx
  106501:	89 d3                	mov    %edx,%ebx
    dprintf("Testing the %s layer...\n", layer);
  106503:	50                   	push   %eax
  106504:	68 84 c8 10 00       	push   $0x10c884
  106509:	e8 a2 e5 ff ff       	call   104ab0 <dprintf>
    tests_run++;
  10650e:	83 05 88 b2 19 00 01 	addl   $0x1,0x19b288
    if (test() == 0) {
  106515:	ff d3                	call   *%ebx
  106517:	5b                   	pop    %ebx
  106518:	5a                   	pop    %edx
  106519:	84 c0                	test   %al,%al
  10651b:	75 23                	jne    106540 <run_test+0x40>
        tests_passed++;
        dprintf("All tests passed.\n");
  10651d:	68 9d c8 10 00       	push   $0x10c89d
        tests_passed++;
  106522:	83 05 84 b2 19 00 01 	addl   $0x1,0x19b284
        dprintf("All tests passed.\n");
  106529:	e8 82 e5 ff ff       	call   104ab0 <dprintf>
  10652e:	59                   	pop    %ecx
    } else {
        dprintf("Test failed.\n");
    }
    dprintf("\n");
  10652f:	68 f4 c8 10 00       	push   $0x10c8f4
  106534:	e8 77 e5 ff ff       	call   104ab0 <dprintf>
}
  106539:	58                   	pop    %eax
  10653a:	5b                   	pop    %ebx
  10653b:	c3                   	ret
  10653c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        dprintf("Test failed.\n");
  106540:	68 b0 c8 10 00       	push   $0x10c8b0
  106545:	e8 66 e5 ff ff       	call   104ab0 <dprintf>
  10654a:	5a                   	pop    %edx
    dprintf("\n");
  10654b:	68 f4 c8 10 00       	push   $0x10c8f4
  106550:	e8 5b e5 ff ff       	call   104ab0 <dprintf>
}
  106555:	58                   	pop    %eax
  106556:	5b                   	pop    %ebx
  106557:	c3                   	ret
  106558:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10655f:	00 

00106560 <kern_init>:
    pmem_init(mbi_addr);
#elif LAB == 2
    container_init(mbi_addr);
#elif LAB == 3
#ifdef TEST
    pdir_init_kern(mbi_addr);
  106560:	ff 74 24 04          	push   0x4(%esp)
  106564:	e8 07 17 00 00       	call   107c70 <pdir_init_kern>
#endif
#else
    thread_init(mbi_addr);
#endif

    KERN_DEBUG("Kernel initialized.\n");
  106569:	68 be c8 10 00       	push   $0x10c8be
  10656e:	68 90 00 00 00       	push   $0x90
  106573:	68 d3 c8 10 00       	push   $0x10c8d3
  106578:	e8 63 e2 ff ff       	call   1047e0 <debug_normal>
    KERN_DEBUG("In kernel main.\n\n");
  10657d:	68 e4 c8 10 00       	push   $0x10c8e4
  106582:	6a 76                	push   $0x76
  106584:	68 d3 c8 10 00       	push   $0x10c8d3
  106589:	e8 52 e2 ff ff       	call   1047e0 <debug_normal>
    run_test("MPTOp", test_MPTOp);
  10658e:	ba 60 79 10 00       	mov    $0x107960,%edx
  106593:	b8 f6 c8 10 00       	mov    $0x10c8f6,%eax
    tests_run = tests_passed = 0;
  106598:	c7 05 84 b2 19 00 00 	movl   $0x0,0x19b284
  10659f:	00 00 00 
  1065a2:	c7 05 88 b2 19 00 00 	movl   $0x0,0x19b288
  1065a9:	00 00 00 
    run_test("MPTOp", test_MPTOp);
  1065ac:	e8 4f ff ff ff       	call   106500 <run_test>
    run_test("MPTComm", test_MPTComm);
  1065b1:	ba 50 7c 10 00       	mov    $0x107c50,%edx
  1065b6:	b8 fc c8 10 00       	mov    $0x10c8fc,%eax
  1065bb:	e8 40 ff ff ff       	call   106500 <run_test>
    run_test("MPTKern", test_MPTKern);
  1065c0:	ba 10 7f 10 00       	mov    $0x107f10,%edx
  1065c5:	b8 04 c9 10 00       	mov    $0x10c904,%eax
  1065ca:	e8 31 ff ff ff       	call   106500 <run_test>
    run_test("MPTNew", test_MPTNew);
  1065cf:	ba b0 80 10 00       	mov    $0x1080b0,%edx
  1065d4:	b8 0c c9 10 00       	mov    $0x10c90c,%eax
  1065d9:	e8 22 ff ff ff       	call   106500 <run_test>
    dprintf("==================================================\n");
  1065de:	68 24 d8 10 00       	push   $0x10d824
  1065e3:	e8 c8 e4 ff ff       	call   104ab0 <dprintf>
    dprintf("LAB %d RESULT: %d / %d test groups passed.\n", LAB, tests_passed, tests_run);
  1065e8:	83 c4 20             	add    $0x20,%esp
  1065eb:	ff 35 88 b2 19 00    	push   0x19b288
  1065f1:	ff 35 84 b2 19 00    	push   0x19b284
  1065f7:	6a 03                	push   $0x3
  1065f9:	68 58 d8 10 00       	push   $0x10d858
  1065fe:	e8 ad e4 ff ff       	call   104ab0 <dprintf>
    dprintf("==================================================\n");
  106603:	68 24 d8 10 00       	push   $0x10d824
  106608:	e8 a3 e4 ff ff       	call   104ab0 <dprintf>
    dprintf("\nTest complete. Please Use Ctrl-a x to exit qemu.");
  10660d:	83 c4 14             	add    $0x14,%esp
  106610:	c7 44 24 04 84 d8 10 	movl   $0x10d884,0x4(%esp)
  106617:	00 
  106618:	e9 93 e4 ff ff       	jmp    104ab0 <dprintf>
  10661d:	8d 76 00             	lea    0x0(%esi),%esi

00106620 <kern_init_ap>:

    kern_main();
}

void kern_init_ap(void (*f)(void))
{
  106620:	53                   	push   %ebx
  106621:	8b 5c 24 08          	mov    0x8(%esp),%ebx
    devinit_ap();
  106625:	e8 66 a4 ff ff       	call   100a90 <devinit_ap>
    f();
  10662a:	89 d8                	mov    %ebx,%eax
}
  10662c:	5b                   	pop    %ebx
    f();
  10662d:	ff e0                	jmp    *%eax
  10662f:	90                   	nop
  106630:	02 b0 ad 1b 03 00    	add    0x31bad(%eax),%dh
  106636:	00 00                	add    %al,(%eax)
  106638:	fb                   	sti
  106639:	4f                   	dec    %edi
  10663a:	52                   	push   %edx
  10663b:	e4                   	.byte 0xe4

0010663c <start>:
	.long CHECKSUM

	/* this is the entry of the kernel */
	.globl start
start:
	cli
  10663c:	fa                   	cli

	/* check whether the bootloader provide multiboot information */
	cmpl	$MULTIBOOT_BOOTLOADER_MAGIC, %eax
  10663d:	3d 02 b0 ad 2b       	cmp    $0x2badb002,%eax
	jne	spin
  106642:	75 27                	jne    10666b <spin>
	movl	%ebx, multiboot_ptr
  106644:	89 1d 6c 66 10 00    	mov    %ebx,0x10666c

	/* tell BIOS to warmboot next time */
	movw	$0x1234, 0x472
  10664a:	66 c7 05 72 04 00 00 	movw   $0x1234,0x472
  106651:	34 12 

	/* clear EFLAGS */
	pushl	$0x2
  106653:	6a 02                	push   $0x2
	popfl
  106655:	9d                   	popf

	/* prepare the kernel stack */
	movl	$0x0, %ebp
  106656:	bd 00 00 00 00       	mov    $0x0,%ebp
	movl	$(bsp_kstack + 4096), %esp
  10665b:	bc 00 40 19 00       	mov    $0x194000,%esp

	/* jump to the C code */
	push	multiboot_ptr
  106660:	ff 35 6c 66 10 00    	push   0x10666c
	call	kern_init
  106666:	e8 f5 fe ff ff       	call   106560 <kern_init>

0010666b <spin>:

	/* should not be here */
spin:
	hlt
  10666b:	f4                   	hlt

0010666c <multiboot_ptr>:
  10666c:	00 00                	add    %al,(%eax)
	...

00106670 <mem_spinlock_init>:
 * with the page size being 4KB.
 */
static struct ATStruct AT[1 << 20];

void mem_spinlock_init(void) {
    spinlock_init(&mem_lk);
  106670:	68 a4 b2 99 00       	push   $0x99b2a4
  106675:	e8 96 f9 ff ff       	call   106010 <spinlock_init>
}
  10667a:	58                   	pop    %eax
  10667b:	c3                   	ret
  10667c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

00106680 <mem_lock>:

void mem_lock(void) {
    spinlock_acquire(&mem_lk);
  106680:	68 a4 b2 99 00       	push   $0x99b2a4
  106685:	e8 16 fa ff ff       	call   1060a0 <spinlock_acquire>
}
  10668a:	58                   	pop    %eax
  10668b:	c3                   	ret
  10668c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

00106690 <mem_unlock>:

void mem_unlock(void) {
    spinlock_release(&mem_lk);
  106690:	68 a4 b2 99 00       	push   $0x99b2a4
  106695:	e8 86 fa ff ff       	call   106120 <spinlock_release>
}
  10669a:	58                   	pop    %eax
  10669b:	c3                   	ret
  10669c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

001066a0 <get_nps>:

// The getter function for NUM_PAGES.
unsigned int get_nps(void)
{
    return NUM_PAGES;
}
  1066a0:	a1 a0 b2 99 00       	mov    0x99b2a0,%eax
  1066a5:	c3                   	ret
  1066a6:	66 90                	xchg   %ax,%ax
  1066a8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1066af:	00 

001066b0 <set_nps>:

// The setter function for NUM_PAGES.
void set_nps(unsigned int nps)
{
    NUM_PAGES = nps;
  1066b0:	8b 44 24 04          	mov    0x4(%esp),%eax
  1066b4:	a3 a0 b2 99 00       	mov    %eax,0x99b2a0
}
  1066b9:	c3                   	ret
  1066ba:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

001066c0 <at_is_norm>:
 * If the page with the given index has the normal permission,
 * then returns 1, otherwise returns 0.
 */
unsigned int at_is_norm(unsigned int page_index)
{
    if (AT[page_index].perm > 1)
  1066c0:	8b 44 24 04          	mov    0x4(%esp),%eax
  1066c4:	83 3c c5 a0 b2 19 00 	cmpl   $0x1,0x19b2a0(,%eax,8)
  1066cb:	01 
  1066cc:	0f 97 c0             	seta   %al
  1066cf:	0f b6 c0             	movzbl %al,%eax
        return 1;
    return 0;
}
  1066d2:	c3                   	ret
  1066d3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  1066d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1066df:	00 

001066e0 <at_set_perm>:
 * The setter function for the physical page permission.
 * Sets the permission of the page with given index.
 * It also marks the page as unallocated.
 */
void at_set_perm(unsigned int page_index, unsigned int perm)
{
  1066e0:	8b 44 24 04          	mov    0x4(%esp),%eax
    AT[page_index].perm = perm;
  1066e4:	8b 54 24 08          	mov    0x8(%esp),%edx
    AT[page_index].allocated = 0;
  1066e8:	c7 04 c5 a4 b2 19 00 	movl   $0x0,0x19b2a4(,%eax,8)
  1066ef:	00 00 00 00 
    AT[page_index].perm = perm;
  1066f3:	89 14 c5 a0 b2 19 00 	mov    %edx,0x19b2a0(,%eax,8)
}
  1066fa:	c3                   	ret
  1066fb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

00106700 <at_is_allocated>:
 * The getter function for the physical page allocation flag.
 * Returns 0 if the page is not allocated, otherwise returns 1.
 */
unsigned int at_is_allocated(unsigned int page_index)
{
    if (AT[page_index].allocated > 0)  return 1;
  106700:	8b 44 24 04          	mov    0x4(%esp),%eax
  106704:	8b 04 c5 a4 b2 19 00 	mov    0x19b2a4(,%eax,8),%eax
  10670b:	85 c0                	test   %eax,%eax
  10670d:	0f 95 c0             	setne  %al
  106710:	0f b6 c0             	movzbl %al,%eax
    return 0;
}
  106713:	c3                   	ret
  106714:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  106718:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10671f:	00 

00106720 <at_set_allocated>:
 * The setter function for the physical page allocation flag.
 * Set the flag of the page with given index to the given value.
 */
void at_set_allocated(unsigned int page_index, unsigned int allocated)
{
    AT[page_index].allocated = allocated;
  106720:	8b 44 24 04          	mov    0x4(%esp),%eax
  106724:	8b 54 24 08          	mov    0x8(%esp),%edx
  106728:	89 14 c5 a4 b2 19 00 	mov    %edx,0x19b2a4(,%eax,8)
  10672f:	c3                   	ret

00106730 <MATIntro_test1>:
#include <lib/debug.h>
#include "export.h"

int MATIntro_test1()
{
  106730:	55                   	push   %ebp
  106731:	57                   	push   %edi
  106732:	56                   	push   %esi
  106733:	53                   	push   %ebx
    int rn10[] = { 1, 3, 5, 6, 78, 3576, 32, 8, 0, 100 };
    int i;
    int nps = get_nps();
    for (i = 0; i < 10; i++) {
  106734:	31 db                	xor    %ebx,%ebx
{
  106736:	83 ec 28             	sub    $0x28,%esp
    int rn10[] = { 1, 3, 5, 6, 78, 3576, 32, 8, 0, 100 };
  106739:	c7 04 24 01 00 00 00 	movl   $0x1,(%esp)
  106740:	89 e7                	mov    %esp,%edi
  106742:	c7 44 24 04 03 00 00 	movl   $0x3,0x4(%esp)
  106749:	00 
  10674a:	c7 44 24 08 05 00 00 	movl   $0x5,0x8(%esp)
  106751:	00 
  106752:	c7 44 24 0c 06 00 00 	movl   $0x6,0xc(%esp)
  106759:	00 
  10675a:	c7 44 24 10 4e 00 00 	movl   $0x4e,0x10(%esp)
  106761:	00 
  106762:	c7 44 24 14 f8 0d 00 	movl   $0xdf8,0x14(%esp)
  106769:	00 
  10676a:	c7 44 24 18 20 00 00 	movl   $0x20,0x18(%esp)
  106771:	00 
  106772:	c7 44 24 1c 08 00 00 	movl   $0x8,0x1c(%esp)
  106779:	00 
  10677a:	c7 44 24 20 00 00 00 	movl   $0x0,0x20(%esp)
  106781:	00 
  106782:	c7 44 24 24 64 00 00 	movl   $0x64,0x24(%esp)
  106789:	00 
    int nps = get_nps();
  10678a:	e8 11 ff ff ff       	call   1066a0 <get_nps>
  10678f:	89 c5                	mov    %eax,%ebp
    for (i = 0; i < 10; i++) {
  106791:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  106798:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10679f:	00 
        set_nps(rn10[i]);
  1067a0:	8b 34 9f             	mov    (%edi,%ebx,4),%esi
  1067a3:	56                   	push   %esi
  1067a4:	e8 07 ff ff ff       	call   1066b0 <set_nps>
        if (get_nps() != rn10[i]) {
  1067a9:	e8 f2 fe ff ff       	call   1066a0 <get_nps>
  1067ae:	59                   	pop    %ecx
  1067af:	39 c6                	cmp    %eax,%esi
  1067b1:	75 2d                	jne    1067e0 <MATIntro_test1+0xb0>
    for (i = 0; i < 10; i++) {
  1067b3:	83 c3 01             	add    $0x1,%ebx
  1067b6:	83 fb 0a             	cmp    $0xa,%ebx
  1067b9:	75 e5                	jne    1067a0 <MATIntro_test1+0x70>
            dprintf("test 1.1 failed (i = %d): (%d != %d)\n", i, get_nps(), rn10[i]);
            set_nps(nps);
            return 1;
        }
    }
    set_nps(nps);
  1067bb:	55                   	push   %ebp
  1067bc:	e8 ef fe ff ff       	call   1066b0 <set_nps>
    dprintf("test 1 passed.\n");
  1067c1:	68 13 c9 10 00       	push   $0x10c913
  1067c6:	e8 e5 e2 ff ff       	call   104ab0 <dprintf>
    return 0;
  1067cb:	58                   	pop    %eax
  1067cc:	5a                   	pop    %edx
  1067cd:	31 c0                	xor    %eax,%eax
}
  1067cf:	83 c4 28             	add    $0x28,%esp
  1067d2:	5b                   	pop    %ebx
  1067d3:	5e                   	pop    %esi
  1067d4:	5f                   	pop    %edi
  1067d5:	5d                   	pop    %ebp
  1067d6:	c3                   	ret
  1067d7:	90                   	nop
  1067d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1067df:	00 
            dprintf("test 1.1 failed (i = %d): (%d != %d)\n", i, get_nps(), rn10[i]);
  1067e0:	e8 bb fe ff ff       	call   1066a0 <get_nps>
  1067e5:	56                   	push   %esi
  1067e6:	50                   	push   %eax
  1067e7:	53                   	push   %ebx
  1067e8:	68 b8 d8 10 00       	push   $0x10d8b8
  1067ed:	e8 be e2 ff ff       	call   104ab0 <dprintf>
            set_nps(nps);
  1067f2:	55                   	push   %ebp
  1067f3:	e8 b8 fe ff ff       	call   1066b0 <set_nps>
            return 1;
  1067f8:	83 c4 14             	add    $0x14,%esp
  1067fb:	b8 01 00 00 00       	mov    $0x1,%eax
}
  106800:	83 c4 28             	add    $0x28,%esp
  106803:	5b                   	pop    %ebx
  106804:	5e                   	pop    %esi
  106805:	5f                   	pop    %edi
  106806:	5d                   	pop    %ebp
  106807:	c3                   	ret
  106808:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10680f:	00 

00106810 <MATIntro_test2>:

int MATIntro_test2()
{
  106810:	53                   	push   %ebx
    at_set_perm(0, 0);
  106811:	6a 00                	push   $0x0
  106813:	6a 00                	push   $0x0
  106815:	e8 c6 fe ff ff       	call   1066e0 <at_set_perm>
    if (at_is_norm(0) != 0 || at_is_allocated(0) != 0) {
  10681a:	6a 00                	push   $0x0
  10681c:	e8 9f fe ff ff       	call   1066c0 <at_is_norm>
  106821:	83 c4 0c             	add    $0xc,%esp
  106824:	85 c0                	test   %eax,%eax
  106826:	75 0c                	jne    106834 <MATIntro_test2+0x24>
  106828:	6a 00                	push   $0x0
  10682a:	e8 d1 fe ff ff       	call   106700 <at_is_allocated>
  10682f:	5a                   	pop    %edx
  106830:	85 c0                	test   %eax,%eax
  106832:	74 34                	je     106868 <MATIntro_test2+0x58>
        dprintf("test 2.1 failed: (%d != 0 || %d != 0)\n", at_is_norm(0), at_is_allocated(0));
  106834:	6a 00                	push   $0x0
  106836:	e8 c5 fe ff ff       	call   106700 <at_is_allocated>
  10683b:	6a 00                	push   $0x0
  10683d:	89 c3                	mov    %eax,%ebx
  10683f:	e8 7c fe ff ff       	call   1066c0 <at_is_norm>
  106844:	53                   	push   %ebx
  106845:	50                   	push   %eax
  106846:	68 e0 d8 10 00       	push   $0x10d8e0
  10684b:	e8 60 e2 ff ff       	call   104ab0 <dprintf>
        at_set_perm(0, 0);
  106850:	6a 00                	push   $0x0
  106852:	6a 00                	push   $0x0
  106854:	e8 87 fe ff ff       	call   1066e0 <at_set_perm>
        return 1;
  106859:	83 c4 1c             	add    $0x1c,%esp
  10685c:	b8 01 00 00 00       	mov    $0x1,%eax
        return 1;
    }
    at_set_perm(0, 0);
    dprintf("test 2 passed.\n");
    return 0;
}
  106861:	5b                   	pop    %ebx
  106862:	c3                   	ret
  106863:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    at_set_perm(0, 1);
  106868:	6a 01                	push   $0x1
  10686a:	6a 00                	push   $0x0
  10686c:	e8 6f fe ff ff       	call   1066e0 <at_set_perm>
    if (at_is_norm(0) != 0 || at_is_allocated(0) != 0) {
  106871:	6a 00                	push   $0x0
  106873:	e8 48 fe ff ff       	call   1066c0 <at_is_norm>
  106878:	83 c4 0c             	add    $0xc,%esp
  10687b:	85 c0                	test   %eax,%eax
  10687d:	75 0c                	jne    10688b <MATIntro_test2+0x7b>
  10687f:	6a 00                	push   $0x0
  106881:	e8 7a fe ff ff       	call   106700 <at_is_allocated>
  106886:	5b                   	pop    %ebx
  106887:	85 c0                	test   %eax,%eax
  106889:	74 1d                	je     1068a8 <MATIntro_test2+0x98>
        dprintf("test 2.2 failed: (%d != 0 || %d != 0)\n", at_is_norm(0), at_is_allocated(0));
  10688b:	6a 00                	push   $0x0
  10688d:	e8 6e fe ff ff       	call   106700 <at_is_allocated>
  106892:	6a 00                	push   $0x0
  106894:	89 c3                	mov    %eax,%ebx
  106896:	e8 25 fe ff ff       	call   1066c0 <at_is_norm>
  10689b:	53                   	push   %ebx
  10689c:	50                   	push   %eax
  10689d:	68 08 d9 10 00       	push   $0x10d908
  1068a2:	eb a7                	jmp    10684b <MATIntro_test2+0x3b>
  1068a4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    at_set_perm(0, 2);
  1068a8:	6a 02                	push   $0x2
  1068aa:	6a 00                	push   $0x0
  1068ac:	e8 2f fe ff ff       	call   1066e0 <at_set_perm>
    if (at_is_norm(0) != 1 || at_is_allocated(0) != 0) {
  1068b1:	6a 00                	push   $0x0
  1068b3:	e8 08 fe ff ff       	call   1066c0 <at_is_norm>
  1068b8:	83 c4 0c             	add    $0xc,%esp
  1068bb:	83 f8 01             	cmp    $0x1,%eax
  1068be:	75 0c                	jne    1068cc <MATIntro_test2+0xbc>
  1068c0:	6a 00                	push   $0x0
  1068c2:	e8 39 fe ff ff       	call   106700 <at_is_allocated>
  1068c7:	59                   	pop    %ecx
  1068c8:	85 c0                	test   %eax,%eax
  1068ca:	74 24                	je     1068f0 <MATIntro_test2+0xe0>
        dprintf("test 2.3 failed: (%d != 1 || %d != 0)\n", at_is_norm(0), at_is_allocated(0));
  1068cc:	6a 00                	push   $0x0
  1068ce:	e8 2d fe ff ff       	call   106700 <at_is_allocated>
  1068d3:	6a 00                	push   $0x0
  1068d5:	89 c3                	mov    %eax,%ebx
  1068d7:	e8 e4 fd ff ff       	call   1066c0 <at_is_norm>
  1068dc:	53                   	push   %ebx
  1068dd:	50                   	push   %eax
  1068de:	68 30 d9 10 00       	push   $0x10d930
  1068e3:	e9 63 ff ff ff       	jmp    10684b <MATIntro_test2+0x3b>
  1068e8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1068ef:	00 
    at_set_perm(0, 100);
  1068f0:	6a 64                	push   $0x64
  1068f2:	6a 00                	push   $0x0
  1068f4:	e8 e7 fd ff ff       	call   1066e0 <at_set_perm>
    if (at_is_norm(0) != 1 || at_is_allocated(0) != 0) {
  1068f9:	6a 00                	push   $0x0
  1068fb:	e8 c0 fd ff ff       	call   1066c0 <at_is_norm>
  106900:	83 c4 0c             	add    $0xc,%esp
  106903:	83 f8 01             	cmp    $0x1,%eax
  106906:	75 28                	jne    106930 <MATIntro_test2+0x120>
  106908:	6a 00                	push   $0x0
  10690a:	e8 f1 fd ff ff       	call   106700 <at_is_allocated>
  10690f:	5a                   	pop    %edx
  106910:	85 c0                	test   %eax,%eax
  106912:	75 1c                	jne    106930 <MATIntro_test2+0x120>
    at_set_perm(0, 0);
  106914:	6a 00                	push   $0x0
  106916:	6a 00                	push   $0x0
  106918:	e8 c3 fd ff ff       	call   1066e0 <at_set_perm>
    dprintf("test 2 passed.\n");
  10691d:	68 23 c9 10 00       	push   $0x10c923
  106922:	e8 89 e1 ff ff       	call   104ab0 <dprintf>
    return 0;
  106927:	83 c4 0c             	add    $0xc,%esp
  10692a:	31 c0                	xor    %eax,%eax
}
  10692c:	5b                   	pop    %ebx
  10692d:	c3                   	ret
  10692e:	66 90                	xchg   %ax,%ax
        dprintf("test 2.4 failed: (%d != 1 || %d != 0)\n", at_is_norm(0), at_is_allocated(0));
  106930:	6a 00                	push   $0x0
  106932:	e8 c9 fd ff ff       	call   106700 <at_is_allocated>
  106937:	6a 00                	push   $0x0
  106939:	89 c3                	mov    %eax,%ebx
  10693b:	e8 80 fd ff ff       	call   1066c0 <at_is_norm>
  106940:	53                   	push   %ebx
  106941:	50                   	push   %eax
  106942:	68 58 d9 10 00       	push   $0x10d958
  106947:	e9 ff fe ff ff       	jmp    10684b <MATIntro_test2+0x3b>
  10694c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

00106950 <MATIntro_test3>:

int MATIntro_test3()
{
    at_set_allocated(1, 0);
  106950:	6a 00                	push   $0x0
  106952:	6a 01                	push   $0x1
  106954:	e8 c7 fd ff ff       	call   106720 <at_set_allocated>
    if (at_is_allocated(1) != 0) {
  106959:	6a 01                	push   $0x1
  10695b:	e8 a0 fd ff ff       	call   106700 <at_is_allocated>
  106960:	83 c4 0c             	add    $0xc,%esp
  106963:	85 c0                	test   %eax,%eax
  106965:	0f 85 95 00 00 00    	jne    106a00 <MATIntro_test3+0xb0>
        dprintf("test 3.1 failed: (%d != 0)\n", at_is_allocated(1));
        at_set_allocated(1, 0);
        return 1;
    }
    at_set_allocated(1, 1);
  10696b:	6a 01                	push   $0x1
  10696d:	6a 01                	push   $0x1
  10696f:	e8 ac fd ff ff       	call   106720 <at_set_allocated>
    if (at_is_allocated(1) != 1) {
  106974:	6a 01                	push   $0x1
  106976:	e8 85 fd ff ff       	call   106700 <at_is_allocated>
  10697b:	83 c4 0c             	add    $0xc,%esp
  10697e:	83 f8 01             	cmp    $0x1,%eax
  106981:	74 2d                	je     1069b0 <MATIntro_test3+0x60>
        dprintf("test 3.2 failed: (%d != 1)\n", at_is_allocated(1));
  106983:	6a 01                	push   $0x1
  106985:	e8 76 fd ff ff       	call   106700 <at_is_allocated>
  10698a:	50                   	push   %eax
  10698b:	68 4f c9 10 00       	push   $0x10c94f
        dprintf("test 3.1 failed: (%d != 0)\n", at_is_allocated(1));
  106990:	e8 1b e1 ff ff       	call   104ab0 <dprintf>
        at_set_allocated(1, 0);
  106995:	6a 00                	push   $0x0
  106997:	6a 01                	push   $0x1
  106999:	e8 82 fd ff ff       	call   106720 <at_set_allocated>
        return 1;
  10699e:	83 c4 14             	add    $0x14,%esp
  1069a1:	b8 01 00 00 00       	mov    $0x1,%eax
  1069a6:	c3                   	ret
  1069a7:	90                   	nop
  1069a8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1069af:	00 
        at_set_allocated(1, 0);
        return 1;
    }
    at_set_allocated(1, 100);
  1069b0:	6a 64                	push   $0x64
  1069b2:	6a 01                	push   $0x1
  1069b4:	e8 67 fd ff ff       	call   106720 <at_set_allocated>
    if (at_is_allocated(1) != 1) {
  1069b9:	6a 01                	push   $0x1
  1069bb:	e8 40 fd ff ff       	call   106700 <at_is_allocated>
  1069c0:	83 c4 0c             	add    $0xc,%esp
  1069c3:	83 f8 01             	cmp    $0x1,%eax
  1069c6:	74 18                	je     1069e0 <MATIntro_test3+0x90>
        dprintf("test 3.3 failed: (%d != 1)\n", at_is_allocated(1));
  1069c8:	6a 01                	push   $0x1
  1069ca:	e8 31 fd ff ff       	call   106700 <at_is_allocated>
  1069cf:	50                   	push   %eax
  1069d0:	68 6b c9 10 00       	push   $0x10c96b
  1069d5:	eb b9                	jmp    106990 <MATIntro_test3+0x40>
  1069d7:	90                   	nop
  1069d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1069df:	00 
        at_set_allocated(1, 0);
        return 1;
    }
    at_set_allocated(1, 0);
  1069e0:	6a 00                	push   $0x0
  1069e2:	6a 01                	push   $0x1
  1069e4:	e8 37 fd ff ff       	call   106720 <at_set_allocated>
    dprintf("test 3 passed.\n");
  1069e9:	68 87 c9 10 00       	push   $0x10c987
  1069ee:	e8 bd e0 ff ff       	call   104ab0 <dprintf>
    return 0;
  1069f3:	83 c4 0c             	add    $0xc,%esp
  1069f6:	31 c0                	xor    %eax,%eax
}
  1069f8:	c3                   	ret
  1069f9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        dprintf("test 3.1 failed: (%d != 0)\n", at_is_allocated(1));
  106a00:	6a 01                	push   $0x1
  106a02:	e8 f9 fc ff ff       	call   106700 <at_is_allocated>
  106a07:	50                   	push   %eax
  106a08:	68 33 c9 10 00       	push   $0x10c933
  106a0d:	eb 81                	jmp    106990 <MATIntro_test3+0x40>
  106a0f:	90                   	nop

00106a10 <MATIntro_test_own>:
int MATIntro_test_own()
{
    // TODO [Lab 1] (optional)
    // dprintf("own test passed.\n");
    return 0;
}
  106a10:	31 c0                	xor    %eax,%eax
  106a12:	c3                   	ret
  106a13:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  106a18:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  106a1f:	00 

00106a20 <test_MATIntro>:

int test_MATIntro()
{
  106a20:	53                   	push   %ebx
    return MATIntro_test1() + MATIntro_test2() + MATIntro_test3() + MATIntro_test_own();
  106a21:	e8 0a fd ff ff       	call   106730 <MATIntro_test1>
  106a26:	89 c3                	mov    %eax,%ebx
  106a28:	e8 e3 fd ff ff       	call   106810 <MATIntro_test2>
  106a2d:	01 c3                	add    %eax,%ebx
  106a2f:	e8 1c ff ff ff       	call   106950 <MATIntro_test3>
  106a34:	01 d8                	add    %ebx,%eax
}
  106a36:	5b                   	pop    %ebx
  106a37:	c3                   	ret
  106a38:	66 90                	xchg   %ax,%ax
  106a3a:	66 90                	xchg   %ax,%ax
  106a3c:	66 90                	xchg   %ax,%ax
  106a3e:	66 90                	xchg   %ax,%ax

00106a40 <pmem_init>:
 *    based on the information available in the physical memory map table.
 *    Review import.h in the current directory for the list of available
 *    getter and setter functions.
 */
void pmem_init(unsigned int mbi_addr)
{
  106a40:	83 ec 20             	sub    $0x20,%esp
    // TODO [Lab 1]: Define your local variables here.
    nps = 0;

    // Calls the lower layer initialization primitive.
    // The parameter mbi_addr should not be used in the further code.
    devinit(mbi_addr);
  106a43:	ff 74 24 24          	push   0x24(%esp)
  106a47:	e8 84 9f ff ff       	call   1009d0 <devinit>
    mem_spinlock_init();
  106a4c:	e8 1f fc ff ff       	call   106670 <mem_spinlock_init>

    unsigned int size = get_size(); //it gives number of memory ranges
  106a51:	e8 da a4 ff ff       	call   100f30 <get_size>
     *       divided by the page size.
     */
    // TODO [Lab 1]
    //It walks through every row of the BIOS memory map one by one. It calculates the end address of each row (start + length) and keeps track of the highest number it sees.
    //This loop is necessary because the kernel needs to know exactly how much physical memory the machine has.
    for(unsigned int i = 0; i < size; i++){
  106a56:	5a                   	pop    %edx
  106a57:	85 c0                	test   %eax,%eax
  106a59:	0f 84 18 01 00 00    	je     106b77 <pmem_init+0x137>
  106a5f:	89 5c 24 10          	mov    %ebx,0x10(%esp)
  106a63:	89 74 24 14          	mov    %esi,0x14(%esp)
  106a67:	31 f6                	xor    %esi,%esi
  106a69:	89 7c 24 18          	mov    %edi,0x18(%esp)
    nps = 0;
  106a6d:	31 ff                	xor    %edi,%edi
  106a6f:	89 6c 24 1c          	mov    %ebp,0x1c(%esp)
  106a73:	89 c5                	mov    %eax,%ebp
  106a75:	8d 76 00             	lea    0x0(%esi),%esi
  106a78:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  106a7f:	00 
        unsigned int end = get_mms(i) + get_mml(i);
  106a80:	56                   	push   %esi
  106a81:	e8 ba a4 ff ff       	call   100f40 <get_mms>
  106a86:	56                   	push   %esi
  106a87:	89 c3                	mov    %eax,%ebx
  106a89:	e8 02 a5 ff ff       	call   100f90 <get_mml>
  106a8e:	01 d8                	add    %ebx,%eax
    for(unsigned int i = 0; i < size; i++){
  106a90:	5b                   	pop    %ebx

        if(end > nps)  nps = end;
  106a91:	39 c7                	cmp    %eax,%edi
  106a93:	0f 42 f8             	cmovb  %eax,%edi
    for(unsigned int i = 0; i < size; i++){
  106a96:	83 c6 01             	add    $0x1,%esi
  106a99:	58                   	pop    %eax
  106a9a:	39 f5                	cmp    %esi,%ebp
  106a9c:	75 e2                	jne    106a80 <pmem_init+0x40>
    }

    nps /= PAGESIZE;
  106a9e:	c1 ef 0c             	shr    $0xc,%edi
  106aa1:	89 3c 24             	mov    %edi,(%esp)

    set_nps(nps);  // Setting the value computed above to NUM_PAGES.
  106aa4:	57                   	push   %edi
  106aa5:	e8 06 fc ff ff       	call   1066b0 <set_nps>
     *    not aligned by pages, so it may be possible that for some pages, only some of
     *    the addresses are in a usable range. Currently, we do not utilize partial pages,
     *    so in that case, you should consider those pages as unavailable.
     */
    // TODO [Lab 1]
    for(unsigned int i = 0; i < nps; i++){//Go through every page. For each page, check every memory row. Once we figure out if the page is usable or not based on those rows, we set the permission for that page
  106aaa:	59                   	pop    %ecx
  106aab:	85 ff                	test   %edi,%edi
  106aad:	0f 84 94 00 00 00    	je     106b47 <pmem_init+0x107>
  106ab3:	31 ed                	xor    %ebp,%ebp
  106ab5:	eb 18                	jmp    106acf <pmem_init+0x8f>
  106ab7:	90                   	nop
  106ab8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  106abf:	00 
        if(i < VM_USERLO_PI || i >= VM_USERHI_PI)   at_set_perm(i, 1);
  106ac0:	6a 01                	push   $0x1
  106ac2:	52                   	push   %edx
  106ac3:	e8 18 fc ff ff       	call   1066e0 <at_set_perm>
  106ac8:	58                   	pop    %eax
  106ac9:	5a                   	pop    %edx
    for(unsigned int i = 0; i < nps; i++){//Go through every page. For each page, check every memory row. Once we figure out if the page is usable or not based on those rows, we set the permission for that page
  106aca:	3b 2c 24             	cmp    (%esp),%ebp
  106acd:	74 78                	je     106b47 <pmem_init+0x107>
        if(i < VM_USERLO_PI || i >= VM_USERHI_PI)   at_set_perm(i, 1);
  106acf:	89 ea                	mov    %ebp,%edx
    for(unsigned int i = 0; i < nps; i++){//Go through every page. For each page, check every memory row. Once we figure out if the page is usable or not based on those rows, we set the permission for that page
  106ad1:	83 c5 01             	add    $0x1,%ebp
        if(i < VM_USERLO_PI || i >= VM_USERHI_PI)   at_set_perm(i, 1);
  106ad4:	8d 82 00 00 fc ff    	lea    -0x40000(%edx),%eax
  106ada:	3d ff ff 0a 00       	cmp    $0xaffff,%eax
  106adf:	77 df                	ja     106ac0 <pmem_init+0x80>
  106ae1:	89 e8                	mov    %ebp,%eax
  106ae3:	89 d7                	mov    %edx,%edi
  106ae5:	89 6c 24 08          	mov    %ebp,0x8(%esp)
        else{
            unsigned int usable = 0;
            
            for(unsigned int j = 0 ; j < size; j++){ //For our current page i, we now have to check the BIOS memory map to see if there is actual RAM there. We use j to loop through every row of the BIOS memory map.
  106ae9:	31 db                	xor    %ebx,%ebx
  106aeb:	c1 e0 0c             	shl    $0xc,%eax
  106aee:	89 54 24 0c          	mov    %edx,0xc(%esp)
  106af2:	c1 e7 0c             	shl    $0xc,%edi
  106af5:	89 44 24 04          	mov    %eax,0x4(%esp)
  106af9:	eb 0e                	jmp    106b09 <pmem_init+0xc9>
  106afb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  106b00:	8d 53 01             	lea    0x1(%ebx),%edx
  106b03:	39 d6                	cmp    %edx,%esi
  106b05:	74 59                	je     106b60 <pmem_init+0x120>
  106b07:	89 d3                	mov    %edx,%ebx
                if (is_usable(j)){    
  106b09:	53                   	push   %ebx
  106b0a:	e8 d1 a4 ff ff       	call   100fe0 <is_usable>
  106b0f:	5d                   	pop    %ebp
  106b10:	85 c0                	test   %eax,%eax
  106b12:	74 ec                	je     106b00 <pmem_init+0xc0>
                    unsigned int start = get_mms(j);
  106b14:	53                   	push   %ebx
  106b15:	e8 26 a4 ff ff       	call   100f40 <get_mms>
                    unsigned int end = get_mml(j) + start;
  106b1a:	53                   	push   %ebx
                    unsigned int start = get_mms(j);
  106b1b:	89 c5                	mov    %eax,%ebp
                    unsigned int end = get_mml(j) + start;
  106b1d:	e8 6e a4 ff ff       	call   100f90 <get_mml>

                    if(start <= i * PAGESIZE && (i+1) * PAGESIZE <= end){
  106b22:	5a                   	pop    %edx
  106b23:	59                   	pop    %ecx
  106b24:	39 ef                	cmp    %ebp,%edi
  106b26:	72 d8                	jb     106b00 <pmem_init+0xc0>
                    unsigned int end = get_mml(j) + start;
  106b28:	01 e8                	add    %ebp,%eax
                    if(start <= i * PAGESIZE && (i+1) * PAGESIZE <= end){
  106b2a:	3b 44 24 04          	cmp    0x4(%esp),%eax
  106b2e:	72 d0                	jb     106b00 <pmem_init+0xc0>
                        break;
                    }
                }
            }

            if(usable)  at_set_perm(i, 2);
  106b30:	8b 54 24 0c          	mov    0xc(%esp),%edx
  106b34:	8b 6c 24 08          	mov    0x8(%esp),%ebp
  106b38:	6a 02                	push   $0x2
  106b3a:	52                   	push   %edx
  106b3b:	e8 a0 fb ff ff       	call   1066e0 <at_set_perm>
  106b40:	58                   	pop    %eax
  106b41:	5a                   	pop    %edx
    for(unsigned int i = 0; i < nps; i++){//Go through every page. For each page, check every memory row. Once we figure out if the page is usable or not based on those rows, we set the permission for that page
  106b42:	3b 2c 24             	cmp    (%esp),%ebp
  106b45:	75 88                	jne    106acf <pmem_init+0x8f>
  106b47:	8b 5c 24 10          	mov    0x10(%esp),%ebx
  106b4b:	8b 74 24 14          	mov    0x14(%esp),%esi
  106b4f:	8b 7c 24 18          	mov    0x18(%esp),%edi
  106b53:	8b 6c 24 1c          	mov    0x1c(%esp),%ebp
            else        at_set_perm(i, 0);
        }
    }
}
  106b57:	83 c4 20             	add    $0x20,%esp
  106b5a:	c3                   	ret
  106b5b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  106b60:	8b 54 24 0c          	mov    0xc(%esp),%edx
            else        at_set_perm(i, 0);
  106b64:	8b 6c 24 08          	mov    0x8(%esp),%ebp
  106b68:	6a 00                	push   $0x0
  106b6a:	52                   	push   %edx
  106b6b:	e8 70 fb ff ff       	call   1066e0 <at_set_perm>
  106b70:	59                   	pop    %ecx
  106b71:	5b                   	pop    %ebx
  106b72:	e9 53 ff ff ff       	jmp    106aca <pmem_init+0x8a>
    set_nps(nps);  // Setting the value computed above to NUM_PAGES.
  106b77:	c7 44 24 24 00 00 00 	movl   $0x0,0x24(%esp)
  106b7e:	00 
}
  106b7f:	83 c4 20             	add    $0x20,%esp
    set_nps(nps);  // Setting the value computed above to NUM_PAGES.
  106b82:	e9 29 fb ff ff       	jmp    1066b0 <set_nps>
  106b87:	66 90                	xchg   %ax,%ax
  106b89:	66 90                	xchg   %ax,%ax
  106b8b:	66 90                	xchg   %ax,%ax
  106b8d:	66 90                	xchg   %ax,%ax
  106b8f:	90                   	nop

00106b90 <MATInit_test1>:
#define VM_USERHI    0xF0000000
#define VM_USERLO_PI (VM_USERLO / PAGESIZE)
#define VM_USERHI_PI (VM_USERHI / PAGESIZE)

int MATInit_test1()
{
  106b90:	83 ec 08             	sub    $0x8,%esp
  106b93:	89 74 24 04          	mov    %esi,0x4(%esp)
    int i;
    int nps = get_nps();
  106b97:	e8 04 fb ff ff       	call   1066a0 <get_nps>
  106b9c:	89 c6                	mov    %eax,%esi
    if (nps <= 1000) {
  106b9e:	3d e8 03 00 00       	cmp    $0x3e8,%eax
  106ba3:	0f 8e 8f 00 00 00    	jle    106c38 <MATInit_test1+0xa8>
  106ba9:	89 1c 24             	mov    %ebx,(%esp)
  106bac:	31 db                	xor    %ebx,%ebx
  106bae:	eb 07                	jmp    106bb7 <MATInit_test1+0x27>
        dprintf("test 1.1 failed: (%d <= 1000)\n", nps);
        return 1;
    }
    for (i = 0; i < nps; i++) {
  106bb0:	83 c3 01             	add    $0x1,%ebx
  106bb3:	39 de                	cmp    %ebx,%esi
  106bb5:	74 41                	je     106bf8 <MATInit_test1+0x68>
        if (at_is_allocated(i) != 0) {
  106bb7:	53                   	push   %ebx
  106bb8:	e8 43 fb ff ff       	call   106700 <at_is_allocated>
  106bbd:	59                   	pop    %ecx
  106bbe:	85 c0                	test   %eax,%eax
  106bc0:	75 4e                	jne    106c10 <MATInit_test1+0x80>
            dprintf("test 1.2 failed (i = %d): (%d != 0)\n", i, at_is_allocated(i));
            return 1;
        }
        if ((i < VM_USERLO_PI || VM_USERHI_PI <= i)
  106bc2:	8d 83 00 00 fc ff    	lea    -0x40000(%ebx),%eax
  106bc8:	3d ff ff 0a 00       	cmp    $0xaffff,%eax
  106bcd:	76 e1                	jbe    106bb0 <MATInit_test1+0x20>
            && at_is_norm(i) != 0) {
  106bcf:	53                   	push   %ebx
  106bd0:	e8 eb fa ff ff       	call   1066c0 <at_is_norm>
  106bd5:	5a                   	pop    %edx
  106bd6:	85 c0                	test   %eax,%eax
  106bd8:	74 d6                	je     106bb0 <MATInit_test1+0x20>
            dprintf("test 1.3 failed (i = %d): (%d != 0)\n", i, at_is_norm(i));
  106bda:	53                   	push   %ebx
  106bdb:	e8 e0 fa ff ff       	call   1066c0 <at_is_norm>
  106be0:	50                   	push   %eax
  106be1:	53                   	push   %ebx
  106be2:	68 c8 d9 10 00       	push   $0x10d9c8
  106be7:	e8 c4 de ff ff       	call   104ab0 <dprintf>
            return 1;
  106bec:	83 c4 10             	add    $0x10,%esp
  106bef:	8b 1c 24             	mov    (%esp),%ebx
  106bf2:	eb 34                	jmp    106c28 <MATInit_test1+0x98>
  106bf4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        }
    }
    dprintf("test 1 passed.\n");
  106bf8:	68 13 c9 10 00       	push   $0x10c913
  106bfd:	e8 ae de ff ff       	call   104ab0 <dprintf>
    return 0;
  106c02:	58                   	pop    %eax
  106c03:	31 c0                	xor    %eax,%eax
  106c05:	8b 1c 24             	mov    (%esp),%ebx
}
  106c08:	8b 74 24 04          	mov    0x4(%esp),%esi
  106c0c:	83 c4 08             	add    $0x8,%esp
  106c0f:	c3                   	ret
            dprintf("test 1.2 failed (i = %d): (%d != 0)\n", i, at_is_allocated(i));
  106c10:	53                   	push   %ebx
  106c11:	e8 ea fa ff ff       	call   106700 <at_is_allocated>
  106c16:	50                   	push   %eax
  106c17:	53                   	push   %ebx
  106c18:	68 a0 d9 10 00       	push   $0x10d9a0
  106c1d:	e8 8e de ff ff       	call   104ab0 <dprintf>
            return 1;
  106c22:	83 c4 10             	add    $0x10,%esp
  106c25:	8b 1c 24             	mov    (%esp),%ebx
}
  106c28:	8b 74 24 04          	mov    0x4(%esp),%esi
        return 1;
  106c2c:	b8 01 00 00 00       	mov    $0x1,%eax
}
  106c31:	83 c4 08             	add    $0x8,%esp
  106c34:	c3                   	ret
  106c35:	8d 76 00             	lea    0x0(%esi),%esi
        dprintf("test 1.1 failed: (%d <= 1000)\n", nps);
  106c38:	50                   	push   %eax
  106c39:	68 80 d9 10 00       	push   $0x10d980
  106c3e:	e8 6d de ff ff       	call   104ab0 <dprintf>
        return 1;
  106c43:	5e                   	pop    %esi
  106c44:	58                   	pop    %eax
  106c45:	eb e1                	jmp    106c28 <MATInit_test1+0x98>
  106c47:	90                   	nop
  106c48:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  106c4f:	00 

00106c50 <MATInit_test_own>:
int MATInit_test_own()
{
    // TODO [Lab 1] (optional)
    // dprintf("own test passed.\n");
    return 0;
}
  106c50:	31 c0                	xor    %eax,%eax
  106c52:	c3                   	ret
  106c53:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  106c58:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  106c5f:	00 

00106c60 <test_MATInit>:

int test_MATInit()
{
    return MATInit_test1() + MATInit_test_own();
  106c60:	e9 2b ff ff ff       	jmp    106b90 <MATInit_test1>
  106c65:	66 90                	xchg   %ax,%ax
  106c67:	66 90                	xchg   %ax,%ax
  106c69:	66 90                	xchg   %ax,%ax
  106c6b:	66 90                	xchg   %ax,%ax
  106c6d:	66 90                	xchg   %ax,%ax
  106c6f:	90                   	nop

00106c70 <palloc>:
 * Note: palloc may run on several CPUs at the same time (lab 6), so the
 * allocation table is protected by mem_lock() / mem_unlock(). Keep your code
 * between the two calls and do not return in between.
 */
unsigned int palloc()
{
  106c70:	56                   	push   %esi
  106c71:	53                   	push   %ebx
    unsigned int palloc_free_index = 0;
    static unsigned int last_index = VM_USERLO_PI;

    mem_lock();
  106c72:	e8 09 fa ff ff       	call   106680 <mem_lock>

    // TODO [Lab 1]
    unsigned int start = last_index;
  106c77:	8b 35 0c 43 11 00    	mov    0x11430c,%esi
    unsigned int i = start;
  106c7d:	89 f3                	mov    %esi,%ebx
  106c7f:	eb 24                	jmp    106ca5 <palloc+0x35>
  106c81:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
                last_index = VM_USERLO_PI;

            break;
        }

        i++;
  106c88:	83 c3 01             	add    $0x1,%ebx

        if(last_index >= VM_USERHI_PI)
  106c8b:	81 3d 0c 43 11 00 ff 	cmpl   $0xeffff,0x11430c
  106c92:	ff 0e 00 
  106c95:	76 0a                	jbe    106ca1 <palloc+0x31>
            last_index = VM_USERLO_PI;
  106c97:	c7 05 0c 43 11 00 00 	movl   $0x40000,0x11430c
  106c9e:	00 04 00 
    } while (i != start);
  106ca1:	39 de                	cmp    %ebx,%esi
  106ca3:	74 3f                	je     106ce4 <palloc+0x74>
        if(at_is_norm(i) && !at_is_allocated(i)){
  106ca5:	53                   	push   %ebx
  106ca6:	e8 15 fa ff ff       	call   1066c0 <at_is_norm>
  106cab:	59                   	pop    %ecx
  106cac:	85 c0                	test   %eax,%eax
  106cae:	74 d8                	je     106c88 <palloc+0x18>
  106cb0:	53                   	push   %ebx
  106cb1:	e8 4a fa ff ff       	call   106700 <at_is_allocated>
  106cb6:	5a                   	pop    %edx
  106cb7:	85 c0                	test   %eax,%eax
  106cb9:	75 cd                	jne    106c88 <palloc+0x18>
            at_set_allocated(i, 1);
  106cbb:	6a 01                	push   $0x1
  106cbd:	53                   	push   %ebx
  106cbe:	e8 5d fa ff ff       	call   106720 <at_set_allocated>
            last_index = i + 1;
  106cc3:	8d 43 01             	lea    0x1(%ebx),%eax
            if(last_index >= VM_USERHI_PI)
  106cc6:	5a                   	pop    %edx
                last_index = VM_USERLO_PI;
  106cc7:	ba 00 00 04 00       	mov    $0x40000,%edx
  106ccc:	3d 00 00 0f 00       	cmp    $0xf0000,%eax
            if(last_index >= VM_USERHI_PI)
  106cd1:	59                   	pop    %ecx
                last_index = VM_USERLO_PI;
  106cd2:	0f 43 c2             	cmovae %edx,%eax
  106cd5:	a3 0c 43 11 00       	mov    %eax,0x11430c

    mem_unlock();
  106cda:	e8 b1 f9 ff ff       	call   106690 <mem_unlock>

    return palloc_free_index;
}
  106cdf:	89 d8                	mov    %ebx,%eax
  106ce1:	5b                   	pop    %ebx
  106ce2:	5e                   	pop    %esi
  106ce3:	c3                   	ret
    mem_unlock();
  106ce4:	e8 a7 f9 ff ff       	call   106690 <mem_unlock>
    unsigned int palloc_free_index = 0;
  106ce9:	31 db                	xor    %ebx,%ebx
}
  106ceb:	89 d8                	mov    %ebx,%eax
  106ced:	5b                   	pop    %ebx
  106cee:	5e                   	pop    %esi
  106cef:	c3                   	ret

00106cf0 <pfree>:
 * in the allocation table.
 *
 * Hint: Simple.
 */
void pfree(unsigned int pfree_index)
{
  106cf0:	53                   	push   %ebx
  106cf1:	8b 5c 24 08          	mov    0x8(%esp),%ebx
    mem_lock();
  106cf5:	e8 86 f9 ff ff       	call   106680 <mem_lock>
    // TODO [Lab 1]
    at_set_allocated(pfree_index, 0);
  106cfa:	6a 00                	push   $0x0
  106cfc:	53                   	push   %ebx
  106cfd:	e8 1e fa ff ff       	call   106720 <at_set_allocated>
    mem_unlock();
  106d02:	58                   	pop    %eax
  106d03:	5a                   	pop    %edx
}
  106d04:	5b                   	pop    %ebx
    mem_unlock();
  106d05:	e9 86 f9 ff ff       	jmp    106690 <mem_unlock>
  106d0a:	66 90                	xchg   %ax,%ax
  106d0c:	66 90                	xchg   %ax,%ax
  106d0e:	66 90                	xchg   %ax,%ax

00106d10 <MATOp_test1>:
#define VM_USERHI    0xF0000000
#define VM_USERLO_PI (VM_USERLO / PAGESIZE)
#define VM_USERHI_PI (VM_USERHI / PAGESIZE)

int MATOp_test1()
{
  106d10:	53                   	push   %ebx
    int page_index = palloc();
  106d11:	e8 5a ff ff ff       	call   106c70 <palloc>
  106d16:	89 c3                	mov    %eax,%ebx
    if (page_index < VM_USERLO_PI || VM_USERHI_PI <= page_index) {
  106d18:	2d 00 00 04 00       	sub    $0x40000,%eax
  106d1d:	3d ff ff 0a 00       	cmp    $0xaffff,%eax
  106d22:	77 64                	ja     106d88 <MATOp_test1+0x78>
        dprintf("test 1.1 failed: (%d < VM_USERLO_PI || VM_USERHI_PI <= %d)\n", page_index, page_index);
        pfree(page_index);
        return 1;
    }
    if (at_is_norm(page_index) != 1) {
  106d24:	53                   	push   %ebx
  106d25:	e8 96 f9 ff ff       	call   1066c0 <at_is_norm>
  106d2a:	59                   	pop    %ecx
  106d2b:	83 f8 01             	cmp    $0x1,%eax
  106d2e:	74 28                	je     106d58 <MATOp_test1+0x48>
        dprintf("test 1.2 failed: (%d != 1)\n", at_is_norm(page_index));
  106d30:	53                   	push   %ebx
  106d31:	e8 8a f9 ff ff       	call   1066c0 <at_is_norm>
  106d36:	50                   	push   %eax
  106d37:	68 97 c9 10 00       	push   $0x10c997
  106d3c:	e8 6f dd ff ff       	call   104ab0 <dprintf>
        pfree(page_index);
  106d41:	53                   	push   %ebx
  106d42:	e8 a9 ff ff ff       	call   106cf0 <pfree>
        return 1;
  106d47:	83 c4 10             	add    $0x10,%esp
        return 1;
  106d4a:	b8 01 00 00 00       	mov    $0x1,%eax
        dprintf("test 1.4 failed: (%d != 0)\n", at_is_allocated(page_index));
        return 1;
    }
    dprintf("test 1 passed.\n");
    return 0;
}
  106d4f:	5b                   	pop    %ebx
  106d50:	c3                   	ret
  106d51:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    if (at_is_allocated(page_index) != 1) {
  106d58:	53                   	push   %ebx
  106d59:	e8 a2 f9 ff ff       	call   106700 <at_is_allocated>
  106d5e:	5a                   	pop    %edx
  106d5f:	83 f8 01             	cmp    $0x1,%eax
  106d62:	75 3c                	jne    106da0 <MATOp_test1+0x90>
    pfree(page_index);
  106d64:	53                   	push   %ebx
  106d65:	e8 86 ff ff ff       	call   106cf0 <pfree>
    if (at_is_allocated(page_index) != 0) {
  106d6a:	53                   	push   %ebx
  106d6b:	e8 90 f9 ff ff       	call   106700 <at_is_allocated>
  106d70:	5a                   	pop    %edx
  106d71:	59                   	pop    %ecx
  106d72:	85 c0                	test   %eax,%eax
  106d74:	75 4a                	jne    106dc0 <MATOp_test1+0xb0>
    dprintf("test 1 passed.\n");
  106d76:	68 13 c9 10 00       	push   $0x10c913
  106d7b:	e8 30 dd ff ff       	call   104ab0 <dprintf>
    return 0;
  106d80:	58                   	pop    %eax
  106d81:	31 c0                	xor    %eax,%eax
}
  106d83:	5b                   	pop    %ebx
  106d84:	c3                   	ret
  106d85:	8d 76 00             	lea    0x0(%esi),%esi
        dprintf("test 1.1 failed: (%d < VM_USERLO_PI || VM_USERHI_PI <= %d)\n", page_index, page_index);
  106d88:	53                   	push   %ebx
  106d89:	53                   	push   %ebx
  106d8a:	68 f0 d9 10 00       	push   $0x10d9f0
  106d8f:	e8 1c dd ff ff       	call   104ab0 <dprintf>
        pfree(page_index);
  106d94:	53                   	push   %ebx
  106d95:	e8 56 ff ff ff       	call   106cf0 <pfree>
        return 1;
  106d9a:	83 c4 10             	add    $0x10,%esp
  106d9d:	eb ab                	jmp    106d4a <MATOp_test1+0x3a>
  106d9f:	90                   	nop
        dprintf("test 1.3 failed: (%d != 1)\n", at_is_allocated(page_index));
  106da0:	53                   	push   %ebx
  106da1:	e8 5a f9 ff ff       	call   106700 <at_is_allocated>
  106da6:	50                   	push   %eax
  106da7:	68 b3 c9 10 00       	push   $0x10c9b3
  106dac:	e8 ff dc ff ff       	call   104ab0 <dprintf>
        pfree(page_index);
  106db1:	53                   	push   %ebx
  106db2:	e8 39 ff ff ff       	call   106cf0 <pfree>
        return 1;
  106db7:	83 c4 10             	add    $0x10,%esp
  106dba:	eb 8e                	jmp    106d4a <MATOp_test1+0x3a>
  106dbc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        dprintf("test 1.4 failed: (%d != 0)\n", at_is_allocated(page_index));
  106dc0:	53                   	push   %ebx
  106dc1:	e8 3a f9 ff ff       	call   106700 <at_is_allocated>
  106dc6:	50                   	push   %eax
  106dc7:	68 cf c9 10 00       	push   $0x10c9cf
  106dcc:	e8 df dc ff ff       	call   104ab0 <dprintf>
        return 1;
  106dd1:	83 c4 0c             	add    $0xc,%esp
  106dd4:	e9 71 ff ff ff       	jmp    106d4a <MATOp_test1+0x3a>
  106dd9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

00106de0 <MATOp_test_own>:
int MATOp_test_own()
{
    // TODO [Lab 1] (optional)
    // dprintf("own test passed.\n");
    return 0;
}
  106de0:	31 c0                	xor    %eax,%eax
  106de2:	c3                   	ret
  106de3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  106de8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  106def:	00 

00106df0 <test_MATOp>:

int test_MATOp()
{
    return MATOp_test1() + MATOp_test_own();
  106df0:	e9 1b ff ff ff       	jmp    106d10 <MATOp_test1>
  106df5:	66 90                	xchg   %ax,%ax
  106df7:	66 90                	xchg   %ax,%ax
  106df9:	66 90                	xchg   %ax,%ax
  106dfb:	66 90                	xchg   %ax,%ax
  106dfd:	66 90                	xchg   %ax,%ax
  106dff:	90                   	nop

00106e00 <container_init>:
/**
 * Initializes the container data for the root process (the one with index 0).
 * The root process is the one that gets spawned first by the kernel.
 */
void container_init(unsigned int mbi_addr)
{
  106e00:	83 ec 0c             	sub    $0xc,%esp
  106e03:	89 1c 24             	mov    %ebx,(%esp)
  106e06:	89 7c 24 08          	mov    %edi,0x8(%esp)
    unsigned int real_quota;
    unsigned int idx;
    unsigned int nps;
    // TODO [Lab 2]: define your local variables here.

    pmem_init(mbi_addr);
  106e0a:	ff 74 24 10          	push   0x10(%esp)
  106e0e:	e8 2d fc ff ff       	call   106a40 <pmem_init>
    /**
     * TODO [Lab 2]: Compute the available quota and store it into the variable real_quota.
     * It should be the number of the unallocated pages with the normal permission
     * in the physical memory allocation table.
     */
    nps = get_nps();
  106e13:	e8 88 f8 ff ff       	call   1066a0 <get_nps>
    for(idx = 0; idx < nps; idx++){
  106e18:	5b                   	pop    %ebx
  106e19:	85 c0                	test   %eax,%eax
  106e1b:	0f 84 ac 00 00 00    	je     106ecd <container_init+0xcd>
  106e21:	89 74 24 04          	mov    %esi,0x4(%esp)
  106e25:	31 db                	xor    %ebx,%ebx
  106e27:	89 c6                	mov    %eax,%esi
    real_quota = 0;
  106e29:	31 ff                	xor    %edi,%edi
  106e2b:	eb 0a                	jmp    106e37 <container_init+0x37>
  106e2d:	8d 76 00             	lea    0x0(%esi),%esi
    for(idx = 0; idx < nps; idx++){
  106e30:	83 c3 01             	add    $0x1,%ebx
  106e33:	39 de                	cmp    %ebx,%esi
  106e35:	74 1f                	je     106e56 <container_init+0x56>
        if(at_is_norm(idx) && !at_is_allocated(idx))
  106e37:	53                   	push   %ebx
  106e38:	e8 83 f8 ff ff       	call   1066c0 <at_is_norm>
  106e3d:	59                   	pop    %ecx
  106e3e:	85 c0                	test   %eax,%eax
  106e40:	74 ee                	je     106e30 <container_init+0x30>
  106e42:	53                   	push   %ebx
  106e43:	e8 b8 f8 ff ff       	call   106700 <at_is_allocated>
  106e48:	5a                   	pop    %edx
            real_quota++;
  106e49:	83 f8 01             	cmp    $0x1,%eax
  106e4c:	83 d7 00             	adc    $0x0,%edi
    for(idx = 0; idx < nps; idx++){
  106e4f:	83 c3 01             	add    $0x1,%ebx
  106e52:	39 de                	cmp    %ebx,%esi
  106e54:	75 e1                	jne    106e37 <container_init+0x37>
  106e56:	8b 74 24 04          	mov    0x4(%esp),%esi
    }

    KERN_DEBUG("\nreal quota: %d\n\n", real_quota);

    CONTAINER[0].quota = real_quota;
  106e5a:	89 fb                	mov    %edi,%ebx
    KERN_DEBUG("\nreal quota: %d\n\n", real_quota);
  106e5c:	57                   	push   %edi
  106e5d:	68 eb c9 10 00       	push   $0x10c9eb
  106e62:	6a 2c                	push   $0x2c
  106e64:	68 2c da 10 00       	push   $0x10da2c
  106e69:	e8 72 d9 ff ff       	call   1047e0 <debug_normal>
    CONTAINER[0].quota = real_quota;
  106e6e:	89 1d c0 b4 99 00    	mov    %ebx,0x99b4c0
    CONTAINER[0].usage = 0;
  106e74:	83 c4 10             	add    $0x10,%esp
  106e77:	bb c0 b2 99 00       	mov    $0x99b2c0,%ebx
  106e7c:	c7 05 c4 b4 99 00 00 	movl   $0x0,0x99b4c4
  106e83:	00 00 00 
    CONTAINER[0].parent = 0;
  106e86:	c7 05 c8 b4 99 00 00 	movl   $0x0,0x99b4c8
  106e8d:	00 00 00 
    CONTAINER[0].nchildren = 0;
  106e90:	c7 05 cc b4 99 00 00 	movl   $0x0,0x99b4cc
  106e97:	00 00 00 
    CONTAINER[0].used = 1;
  106e9a:	c7 05 d0 b4 99 00 01 	movl   $0x1,0x99b4d0
  106ea1:	00 00 00 

    for (idx = 0; idx < NUM_IDS; idx++) {
  106ea4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  106ea8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  106eaf:	00 
        spinlock_init(&container_lks[idx]);
  106eb0:	53                   	push   %ebx
    for (idx = 0; idx < NUM_IDS; idx++) {
  106eb1:	83 c3 08             	add    $0x8,%ebx
        spinlock_init(&container_lks[idx]);
  106eb4:	e8 57 f1 ff ff       	call   106010 <spinlock_init>
    for (idx = 0; idx < NUM_IDS; idx++) {
  106eb9:	58                   	pop    %eax
  106eba:	81 fb c0 b4 99 00    	cmp    $0x99b4c0,%ebx
  106ec0:	75 ee                	jne    106eb0 <container_init+0xb0>
    }
}
  106ec2:	8b 1c 24             	mov    (%esp),%ebx
  106ec5:	8b 7c 24 08          	mov    0x8(%esp),%edi
  106ec9:	83 c4 0c             	add    $0xc,%esp
  106ecc:	c3                   	ret
    real_quota = 0;
  106ecd:	31 ff                	xor    %edi,%edi
    for(idx = 0; idx < nps; idx++){
  106ecf:	31 db                	xor    %ebx,%ebx
  106ed1:	eb 89                	jmp    106e5c <container_init+0x5c>
  106ed3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  106ed8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  106edf:	00 

00106ee0 <container_get_parent>:

// Get the id of parent process of process # [id].
unsigned int container_get_parent(unsigned int id)
{
  106ee0:	8b 44 24 04          	mov    0x4(%esp),%eax
    // TODO [Lab 2]
    return CONTAINER[id].parent;
  106ee4:	8d 04 80             	lea    (%eax,%eax,4),%eax
  106ee7:	8b 04 85 c8 b4 99 00 	mov    0x99b4c8(,%eax,4),%eax
}
  106eee:	c3                   	ret
  106eef:	90                   	nop

00106ef0 <container_get_nchildren>:

// Get the number of children of process # [id].
unsigned int container_get_nchildren(unsigned int id)
{
  106ef0:	8b 44 24 04          	mov    0x4(%esp),%eax
    // TODO [Lab 2]
    return CONTAINER[id].nchildren;
  106ef4:	8d 04 80             	lea    (%eax,%eax,4),%eax
  106ef7:	8b 04 85 cc b4 99 00 	mov    0x99b4cc(,%eax,4),%eax
}
  106efe:	c3                   	ret
  106eff:	90                   	nop

00106f00 <container_get_quota>:

// Get the maximum memory quota of process # [id].
unsigned int container_get_quota(unsigned int id)
{
  106f00:	8b 44 24 04          	mov    0x4(%esp),%eax
    // TODO [Lab 2]
    return CONTAINER[id].quota;
  106f04:	8d 04 80             	lea    (%eax,%eax,4),%eax
  106f07:	8b 04 85 c0 b4 99 00 	mov    0x99b4c0(,%eax,4),%eax
}
  106f0e:	c3                   	ret
  106f0f:	90                   	nop

00106f10 <container_get_usage>:

// Get the current memory usage of process # [id].
unsigned int container_get_usage(unsigned int id)
{
  106f10:	8b 44 24 04          	mov    0x4(%esp),%eax
    // TODO [Lab 2]
    return CONTAINER[id].usage;
  106f14:	8d 04 80             	lea    (%eax,%eax,4),%eax
  106f17:	8b 04 85 c4 b4 99 00 	mov    0x99b4c4(,%eax,4),%eax
}
  106f1e:	c3                   	ret
  106f1f:	90                   	nop

00106f20 <container_can_consume>:

// Determines whether the process # [id] can consume an extra
// [n] pages of memory. If so, returns 1, otherwise, returns 0.
unsigned int container_can_consume(unsigned int id, unsigned int n)
{
  106f20:	8b 44 24 04          	mov    0x4(%esp),%eax
    // TODO [Lab 2]
    if(CONTAINER[id].usage + n <= CONTAINER[id].quota)
  106f24:	8d 04 80             	lea    (%eax,%eax,4),%eax
  106f27:	c1 e0 02             	shl    $0x2,%eax
  106f2a:	8b 90 c4 b4 99 00    	mov    0x99b4c4(%eax),%edx
  106f30:	03 54 24 08          	add    0x8(%esp),%edx
  106f34:	39 90 c0 b4 99 00    	cmp    %edx,0x99b4c0(%eax)
  106f3a:	0f 93 c0             	setae  %al
  106f3d:	0f b6 c0             	movzbl %al,%eax
        return 1;
    return 0;
}
  106f40:	c3                   	ret
  106f41:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  106f48:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  106f4f:	00 

00106f50 <container_split>:
 * You can assume it is safe to allocate [quota] pages
 * (the check is already done outside before calling this function).
 * Returns the container index for the new child process.
 */
unsigned int container_split(unsigned int id, unsigned int quota)
{
  106f50:	83 ec 10             	sub    $0x10,%esp
  106f53:	89 5c 24 04          	mov    %ebx,0x4(%esp)
  106f57:	8b 5c 24 14          	mov    0x14(%esp),%ebx
  106f5b:	89 74 24 08          	mov    %esi,0x8(%esp)
    unsigned int child, nc;

    spinlock_acquire(&container_lks[id]);
  106f5f:	8d 34 dd c0 b2 99 00 	lea    0x99b2c0(,%ebx,8),%esi
  106f66:	56                   	push   %esi
  106f67:	e8 34 f1 ff ff       	call   1060a0 <spinlock_acquire>

    nc = CONTAINER[id].nchildren;
  106f6c:	8d 14 9b             	lea    (%ebx,%ebx,4),%edx
    child = id * MAX_CHILDREN + 1 + nc;  // container index for the child process
  106f6f:	8d 44 5b 01          	lea    0x1(%ebx,%ebx,2),%eax

    if (NUM_IDS <= child) {
  106f73:	59                   	pop    %ecx
    nc = CONTAINER[id].nchildren;
  106f74:	8d 14 95 c0 b4 99 00 	lea    0x99b4c0(,%edx,4),%edx
    child = id * MAX_CHILDREN + 1 + nc;  // container index for the child process
  106f7b:	03 42 0c             	add    0xc(%edx),%eax
    if (NUM_IDS <= child) {
  106f7e:	83 f8 3f             	cmp    $0x3f,%eax
  106f81:	77 65                	ja     106fe8 <container_split+0x98>
  106f83:	89 7c 24 0c          	mov    %edi,0xc(%esp)
    }

    /**
     * TODO [Lab 2]: Update the container structure of both parent and child process appropriately.
     */
    CONTAINER[child].quota = quota;
  106f87:	8d 3c 80             	lea    (%eax,%eax,4),%edi
  106f8a:	89 04 24             	mov    %eax,(%esp)
  106f8d:	8b 44 24 18          	mov    0x18(%esp),%eax
    CONTAINER[child].usage = 0;
  106f91:	c7 04 bd c4 b4 99 00 	movl   $0x0,0x99b4c4(,%edi,4)
  106f98:	00 00 00 00 
    CONTAINER[child].parent = id;
    CONTAINER[child].nchildren = 0;
  106f9c:	c7 04 bd cc b4 99 00 	movl   $0x0,0x99b4cc(,%edi,4)
  106fa3:	00 00 00 00 
    CONTAINER[child].used = 1;

    //gives a quota to a new child
    CONTAINER[id].usage += quota;   //parent reserves these pages
  106fa7:	01 42 04             	add    %eax,0x4(%edx)
    CONTAINER[id].nchildren++;      //next child gets the next index
  106faa:	83 42 0c 01          	addl   $0x1,0xc(%edx)
    CONTAINER[child].quota = quota;
  106fae:	89 04 bd c0 b4 99 00 	mov    %eax,0x99b4c0(,%edi,4)
    CONTAINER[child].parent = id;
  106fb5:	89 1c bd c8 b4 99 00 	mov    %ebx,0x99b4c8(,%edi,4)
    CONTAINER[child].used = 1;
  106fbc:	c7 04 bd d0 b4 99 00 	movl   $0x1,0x99b4d0(,%edi,4)
  106fc3:	01 00 00 00 
    //without this, the parent could give away a process to another child that was given to another child and it would overwrite that child process

    spinlock_release(&container_lks[id]);
  106fc7:	56                   	push   %esi
  106fc8:	e8 53 f1 ff ff       	call   106120 <spinlock_release>

    return child;
  106fcd:	58                   	pop    %eax
  106fce:	8b 04 24             	mov    (%esp),%eax
  106fd1:	8b 7c 24 0c          	mov    0xc(%esp),%edi
}
  106fd5:	8b 5c 24 04          	mov    0x4(%esp),%ebx
  106fd9:	8b 74 24 08          	mov    0x8(%esp),%esi
  106fdd:	83 c4 10             	add    $0x10,%esp
  106fe0:	c3                   	ret
  106fe1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        spinlock_release(&container_lks[id]);
  106fe8:	56                   	push   %esi
  106fe9:	e8 32 f1 ff ff       	call   106120 <spinlock_release>
        return NUM_IDS;
  106fee:	5a                   	pop    %edx
  106fef:	b8 40 00 00 00       	mov    $0x40,%eax
}
  106ff4:	8b 5c 24 04          	mov    0x4(%esp),%ebx
  106ff8:	8b 74 24 08          	mov    0x8(%esp),%esi
  106ffc:	83 c4 10             	add    $0x10,%esp
  106fff:	c3                   	ret

00107000 <container_alloc>:
 *
 * Note: the container of process # [id] is protected by container_lks[id]
 * (lab 6); keep your code between the acquire and the release.
 */
unsigned int container_alloc(unsigned int id)
{
  107000:	56                   	push   %esi
  107001:	53                   	push   %ebx
  107002:	83 ec 04             	sub    $0x4,%esp
  107005:	8b 5c 24 10          	mov    0x10(%esp),%ebx
    unsigned int page_index = 0;

    spinlock_acquire(&container_lks[id]);
  107009:	8d 34 dd c0 b2 99 00 	lea    0x99b2c0(,%ebx,8),%esi
  107010:	56                   	push   %esi
  107011:	e8 8a f0 ff ff       	call   1060a0 <spinlock_acquire>
    if(CONTAINER[id].usage + n <= CONTAINER[id].quota)
  107016:	8d 14 9b             	lea    (%ebx,%ebx,4),%edx
    unsigned int page_index = 0;
  107019:	31 db                	xor    %ebx,%ebx
    if(CONTAINER[id].usage + n <= CONTAINER[id].quota)
  10701b:	c1 e2 02             	shl    $0x2,%edx
  10701e:	8b 82 c4 b4 99 00    	mov    0x99b4c4(%edx),%eax
  107024:	8d 48 01             	lea    0x1(%eax),%ecx
  107027:	58                   	pop    %eax
  107028:	39 8a c0 b4 99 00    	cmp    %ecx,0x99b4c0(%edx)
  10702e:	73 10                	jae    107040 <container_alloc+0x40>

        if(page_index != 0)
            CONTAINER[id].usage++;
    }

    spinlock_release(&container_lks[id]);
  107030:	56                   	push   %esi
  107031:	e8 ea f0 ff ff       	call   106120 <spinlock_release>

    return page_index;
}
  107036:	83 c4 08             	add    $0x8,%esp
  107039:	89 d8                	mov    %ebx,%eax
  10703b:	5b                   	pop    %ebx
  10703c:	5e                   	pop    %esi
  10703d:	c3                   	ret
  10703e:	66 90                	xchg   %ax,%ax
  107040:	89 14 24             	mov    %edx,(%esp)
        page_index = palloc();
  107043:	e8 28 fc ff ff       	call   106c70 <palloc>
  107048:	89 c3                	mov    %eax,%ebx
        if(page_index != 0)
  10704a:	85 c0                	test   %eax,%eax
  10704c:	74 e2                	je     107030 <container_alloc+0x30>
            CONTAINER[id].usage++;
  10704e:	8b 14 24             	mov    (%esp),%edx
  107051:	83 82 c4 b4 99 00 01 	addl   $0x1,0x99b4c4(%edx)
    spinlock_release(&container_lks[id]);
  107058:	56                   	push   %esi
  107059:	e8 c2 f0 ff ff       	call   106120 <spinlock_release>
}
  10705e:	83 c4 08             	add    $0x8,%esp
  107061:	89 d8                	mov    %ebx,%eax
  107063:	5b                   	pop    %ebx
  107064:	5e                   	pop    %esi
  107065:	c3                   	ret
  107066:	66 90                	xchg   %ax,%ax
  107068:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10706f:	00 

00107070 <container_free>:

// Frees the physical page and reduces the usage by 1.
void container_free(unsigned int id, unsigned int page_index)
{
  107070:	57                   	push   %edi
  107071:	56                   	push   %esi
  107072:	53                   	push   %ebx
  107073:	8b 74 24 10          	mov    0x10(%esp),%esi
  107077:	8b 7c 24 14          	mov    0x14(%esp),%edi
    spinlock_acquire(&container_lks[id]);
  10707b:	8d 1c f5 c0 b2 99 00 	lea    0x99b2c0(,%esi,8),%ebx
  107082:	53                   	push   %ebx
  107083:	e8 18 f0 ff ff       	call   1060a0 <spinlock_acquire>

    // TODO [Lab 2]
    if(at_is_allocated(page_index)){
  107088:	57                   	push   %edi
  107089:	e8 72 f6 ff ff       	call   106700 <at_is_allocated>
  10708e:	5a                   	pop    %edx
  10708f:	59                   	pop    %ecx
  107090:	85 c0                	test   %eax,%eax
  107092:	75 0c                	jne    1070a0 <container_free+0x30>

        if(CONTAINER[id].usage > 0)
            CONTAINER[id].usage--;
    }

    spinlock_release(&container_lks[id]);
  107094:	89 5c 24 10          	mov    %ebx,0x10(%esp)
}
  107098:	5b                   	pop    %ebx
  107099:	5e                   	pop    %esi
  10709a:	5f                   	pop    %edi
    spinlock_release(&container_lks[id]);
  10709b:	e9 80 f0 ff ff       	jmp    106120 <spinlock_release>
        pfree(page_index);
  1070a0:	57                   	push   %edi
  1070a1:	e8 4a fc ff ff       	call   106cf0 <pfree>
        if(CONTAINER[id].usage > 0)
  1070a6:	8d 04 b6             	lea    (%esi,%esi,4),%eax
  1070a9:	59                   	pop    %ecx
  1070aa:	8d 14 85 c0 b4 99 00 	lea    0x99b4c0(,%eax,4),%edx
  1070b1:	8b 42 04             	mov    0x4(%edx),%eax
  1070b4:	85 c0                	test   %eax,%eax
  1070b6:	7e dc                	jle    107094 <container_free+0x24>
            CONTAINER[id].usage--;
  1070b8:	83 e8 01             	sub    $0x1,%eax
  1070bb:	89 42 04             	mov    %eax,0x4(%edx)
    spinlock_release(&container_lks[id]);
  1070be:	89 5c 24 10          	mov    %ebx,0x10(%esp)
}
  1070c2:	5b                   	pop    %ebx
  1070c3:	5e                   	pop    %esi
  1070c4:	5f                   	pop    %edi
    spinlock_release(&container_lks[id]);
  1070c5:	e9 56 f0 ff ff       	jmp    106120 <spinlock_release>
  1070ca:	66 90                	xchg   %ax,%ax
  1070cc:	66 90                	xchg   %ax,%ax
  1070ce:	66 90                	xchg   %ax,%ax

001070d0 <MContainer_test1>:
#include <lib/debug.h>
#include "export.h"

int MContainer_test1()
{
    if (container_get_quota(0) <= 10000) {
  1070d0:	6a 00                	push   $0x0
  1070d2:	e8 29 fe ff ff       	call   106f00 <container_get_quota>
  1070d7:	5a                   	pop    %edx
  1070d8:	3d 10 27 00 00       	cmp    $0x2710,%eax
  1070dd:	76 61                	jbe    107140 <MContainer_test1+0x70>
        dprintf("test 1.1 failed: (%d <= 10000)\n", container_get_quota(0));
        return 1;
    }
    if (container_can_consume(0, 10000) != 1) {
  1070df:	68 10 27 00 00       	push   $0x2710
  1070e4:	6a 00                	push   $0x0
  1070e6:	e8 35 fe ff ff       	call   106f20 <container_can_consume>
  1070eb:	5a                   	pop    %edx
  1070ec:	59                   	pop    %ecx
  1070ed:	83 f8 01             	cmp    $0x1,%eax
  1070f0:	74 26                	je     107118 <MContainer_test1+0x48>
        dprintf("test 1.2 failed: (%d != 1)\n", container_can_consume(0, 10000));
  1070f2:	68 10 27 00 00       	push   $0x2710
  1070f7:	6a 00                	push   $0x0
  1070f9:	e8 22 fe ff ff       	call   106f20 <container_can_consume>
  1070fe:	50                   	push   %eax
  1070ff:	68 97 c9 10 00       	push   $0x10c997
  107104:	e8 a7 d9 ff ff       	call   104ab0 <dprintf>
        return 1;
  107109:	83 c4 10             	add    $0x10,%esp
        return 1;
  10710c:	b8 01 00 00 00       	mov    $0x1,%eax
  107111:	c3                   	ret
  107112:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    }
    if (container_can_consume(0, 10000000) != 0) {
  107118:	68 80 96 98 00       	push   $0x989680
  10711d:	6a 00                	push   $0x0
  10711f:	e8 fc fd ff ff       	call   106f20 <container_can_consume>
  107124:	5a                   	pop    %edx
  107125:	59                   	pop    %ecx
  107126:	85 c0                	test   %eax,%eax
  107128:	75 36                	jne    107160 <MContainer_test1+0x90>
        dprintf("test 1.3 failed: (%d != 0)\n", container_can_consume(0, 10000000));
        return 1;
    }
    dprintf("test 1 passed.\n");
  10712a:	68 13 c9 10 00       	push   $0x10c913
  10712f:	e8 7c d9 ff ff       	call   104ab0 <dprintf>
    return 0;
  107134:	58                   	pop    %eax
  107135:	31 c0                	xor    %eax,%eax
}
  107137:	c3                   	ret
  107138:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10713f:	00 
        dprintf("test 1.1 failed: (%d <= 10000)\n", container_get_quota(0));
  107140:	6a 00                	push   $0x0
  107142:	e8 b9 fd ff ff       	call   106f00 <container_get_quota>
  107147:	50                   	push   %eax
  107148:	68 50 da 10 00       	push   $0x10da50
  10714d:	e8 5e d9 ff ff       	call   104ab0 <dprintf>
        return 1;
  107152:	83 c4 0c             	add    $0xc,%esp
  107155:	b8 01 00 00 00       	mov    $0x1,%eax
  10715a:	c3                   	ret
  10715b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
        dprintf("test 1.3 failed: (%d != 0)\n", container_can_consume(0, 10000000));
  107160:	68 80 96 98 00       	push   $0x989680
  107165:	6a 00                	push   $0x0
  107167:	e8 b4 fd ff ff       	call   106f20 <container_can_consume>
  10716c:	50                   	push   %eax
  10716d:	68 fd c9 10 00       	push   $0x10c9fd
  107172:	e8 39 d9 ff ff       	call   104ab0 <dprintf>
        return 1;
  107177:	83 c4 10             	add    $0x10,%esp
        return 1;
  10717a:	b8 01 00 00 00       	mov    $0x1,%eax
  10717f:	c3                   	ret

00107180 <MContainer_test2>:

int MContainer_test2()
{
  107180:	83 ec 20             	sub    $0x20,%esp
  107183:	89 5c 24 10          	mov    %ebx,0x10(%esp)
  107187:	89 74 24 14          	mov    %esi,0x14(%esp)
  10718b:	89 7c 24 18          	mov    %edi,0x18(%esp)
    unsigned int old_usage = container_get_usage(0);
  10718f:	6a 00                	push   $0x0
  107191:	e8 7a fd ff ff       	call   106f10 <container_get_usage>
    unsigned int old_nchildren = container_get_nchildren(0);
  107196:	6a 00                	push   $0x0
    unsigned int chid = container_split(0, 100);
    if (container_get_quota(chid) != 100
        || container_get_parent(chid) != 0
        || container_get_usage(chid) != 0
        || container_get_nchildren(chid) != 0
        || container_get_usage(0) != old_usage + 100
  107198:	8d 78 64             	lea    0x64(%eax),%edi
    unsigned int old_nchildren = container_get_nchildren(0);
  10719b:	e8 50 fd ff ff       	call   106ef0 <container_get_nchildren>
    unsigned int chid = container_split(0, 100);
  1071a0:	6a 64                	push   $0x64
  1071a2:	6a 00                	push   $0x0
    unsigned int old_nchildren = container_get_nchildren(0);
  1071a4:	89 c6                	mov    %eax,%esi
    unsigned int chid = container_split(0, 100);
  1071a6:	e8 a5 fd ff ff       	call   106f50 <container_split>
    if (container_get_quota(chid) != 100
  1071ab:	50                   	push   %eax
    unsigned int chid = container_split(0, 100);
  1071ac:	89 c3                	mov    %eax,%ebx
    if (container_get_quota(chid) != 100
  1071ae:	e8 4d fd ff ff       	call   106f00 <container_get_quota>
        || container_get_nchildren(0) != old_nchildren + 1) {
  1071b3:	8d 56 01             	lea    0x1(%esi),%edx
        || container_get_usage(0) != old_usage + 100
  1071b6:	89 7c 24 18          	mov    %edi,0x18(%esp)
        || container_get_nchildren(0) != old_nchildren + 1) {
  1071ba:	89 54 24 14          	mov    %edx,0x14(%esp)
    if (container_get_quota(chid) != 100
  1071be:	83 c4 14             	add    $0x14,%esp
  1071c1:	83 f8 64             	cmp    $0x64,%eax
  1071c4:	75 0b                	jne    1071d1 <MContainer_test2+0x51>
        || container_get_parent(chid) != 0
  1071c6:	53                   	push   %ebx
  1071c7:	e8 14 fd ff ff       	call   106ee0 <container_get_parent>
  1071cc:	5a                   	pop    %edx
  1071cd:	85 c0                	test   %eax,%eax
  1071cf:	74 77                	je     107248 <MContainer_test2+0xc8>
  1071d1:	89 6c 24 1c          	mov    %ebp,0x1c(%esp)
        dprintf("test 2.1 failed:\n"
  1071d5:	6a 00                	push   $0x0
  1071d7:	e8 14 fd ff ff       	call   106ef0 <container_get_nchildren>
  1071dc:	89 44 24 10          	mov    %eax,0x10(%esp)
  1071e0:	6a 00                	push   $0x0
  1071e2:	e8 29 fd ff ff       	call   106f10 <container_get_usage>
  1071e7:	89 44 24 10          	mov    %eax,0x10(%esp)
  1071eb:	53                   	push   %ebx
  1071ec:	e8 ff fc ff ff       	call   106ef0 <container_get_nchildren>
  1071f1:	53                   	push   %ebx
  1071f2:	89 c5                	mov    %eax,%ebp
  1071f4:	e8 17 fd ff ff       	call   106f10 <container_get_usage>
  1071f9:	53                   	push   %ebx
  1071fa:	89 c7                	mov    %eax,%edi
  1071fc:	e8 df fc ff ff       	call   106ee0 <container_get_parent>
  107201:	53                   	push   %ebx
  107202:	89 c6                	mov    %eax,%esi
  107204:	e8 f7 fc ff ff       	call   106f00 <container_get_quota>
  107209:	ff 74 24 18          	push   0x18(%esp)
  10720d:	8b 4c 24 28          	mov    0x28(%esp),%ecx
  107211:	51                   	push   %ecx
  107212:	ff 74 24 24          	push   0x24(%esp)
  107216:	8b 54 24 2c          	mov    0x2c(%esp),%edx
  10721a:	52                   	push   %edx
  10721b:	55                   	push   %ebp
  10721c:	57                   	push   %edi
  10721d:	56                   	push   %esi
  10721e:	50                   	push   %eax
  10721f:	68 70 da 10 00       	push   $0x10da70
  107224:	e8 87 d8 ff ff       	call   104ab0 <dprintf>
                container_get_parent(chid),
                container_get_usage(chid),
                container_get_nchildren(chid),
                container_get_usage(0), old_usage + 100,
                container_get_nchildren(0), old_nchildren + 1);
        return 1;
  107229:	83 c4 3c             	add    $0x3c,%esp
  10722c:	8b 6c 24 1c          	mov    0x1c(%esp),%ebp
  107230:	b8 01 00 00 00       	mov    $0x1,%eax
        dprintf("test 2.2 failed: (%d != 1)\n", container_get_usage(chid));
        return 1;
    }
    dprintf("test 2 passed.\n");
    return 0;
}
  107235:	8b 5c 24 10          	mov    0x10(%esp),%ebx
  107239:	8b 74 24 14          	mov    0x14(%esp),%esi
  10723d:	8b 7c 24 18          	mov    0x18(%esp),%edi
  107241:	83 c4 20             	add    $0x20,%esp
  107244:	c3                   	ret
  107245:	8d 76 00             	lea    0x0(%esi),%esi
        || container_get_usage(chid) != 0
  107248:	53                   	push   %ebx
  107249:	e8 c2 fc ff ff       	call   106f10 <container_get_usage>
  10724e:	5e                   	pop    %esi
  10724f:	85 c0                	test   %eax,%eax
  107251:	0f 85 7a ff ff ff    	jne    1071d1 <MContainer_test2+0x51>
        || container_get_nchildren(chid) != 0
  107257:	53                   	push   %ebx
  107258:	e8 93 fc ff ff       	call   106ef0 <container_get_nchildren>
  10725d:	59                   	pop    %ecx
  10725e:	85 c0                	test   %eax,%eax
  107260:	0f 85 6b ff ff ff    	jne    1071d1 <MContainer_test2+0x51>
        || container_get_usage(0) != old_usage + 100
  107266:	6a 00                	push   $0x0
  107268:	e8 a3 fc ff ff       	call   106f10 <container_get_usage>
  10726d:	5a                   	pop    %edx
  10726e:	39 f8                	cmp    %edi,%eax
  107270:	0f 85 5b ff ff ff    	jne    1071d1 <MContainer_test2+0x51>
        || container_get_nchildren(0) != old_nchildren + 1) {
  107276:	6a 00                	push   $0x0
  107278:	e8 73 fc ff ff       	call   106ef0 <container_get_nchildren>
  10727d:	5e                   	pop    %esi
  10727e:	3b 04 24             	cmp    (%esp),%eax
  107281:	0f 85 4a ff ff ff    	jne    1071d1 <MContainer_test2+0x51>
    container_alloc(chid);
  107287:	53                   	push   %ebx
  107288:	e8 73 fd ff ff       	call   107000 <container_alloc>
    if (container_get_usage(chid) != 1) {
  10728d:	53                   	push   %ebx
  10728e:	e8 7d fc ff ff       	call   106f10 <container_get_usage>
  107293:	5a                   	pop    %edx
  107294:	59                   	pop    %ecx
  107295:	83 f8 01             	cmp    $0x1,%eax
  107298:	74 16                	je     1072b0 <MContainer_test2+0x130>
        dprintf("test 2.2 failed: (%d != 1)\n", container_get_usage(chid));
  10729a:	53                   	push   %ebx
  10729b:	e8 70 fc ff ff       	call   106f10 <container_get_usage>
  1072a0:	50                   	push   %eax
  1072a1:	68 19 ca 10 00       	push   $0x10ca19
  1072a6:	e8 05 d8 ff ff       	call   104ab0 <dprintf>
        return 1;
  1072ab:	83 c4 0c             	add    $0xc,%esp
  1072ae:	eb 80                	jmp    107230 <MContainer_test2+0xb0>
    dprintf("test 2 passed.\n");
  1072b0:	68 23 c9 10 00       	push   $0x10c923
  1072b5:	e8 f6 d7 ff ff       	call   104ab0 <dprintf>
    return 0;
  1072ba:	58                   	pop    %eax
  1072bb:	31 c0                	xor    %eax,%eax
  1072bd:	e9 73 ff ff ff       	jmp    107235 <MContainer_test2+0xb5>
  1072c2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  1072c8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1072cf:	00 

001072d0 <MContainer_test_own>:
int MContainer_test_own()
{
    // TODO [Lab 2] (optional)
    // dprintf("own test passed.\n");
    return 0;
}
  1072d0:	31 c0                	xor    %eax,%eax
  1072d2:	c3                   	ret
  1072d3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  1072d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1072df:	00 

001072e0 <test_MContainer>:

int test_MContainer()
{
  1072e0:	53                   	push   %ebx
    return MContainer_test1() + MContainer_test2() + MContainer_test_own();
  1072e1:	e8 ea fd ff ff       	call   1070d0 <MContainer_test1>
  1072e6:	89 c3                	mov    %eax,%ebx
  1072e8:	e8 93 fe ff ff       	call   107180 <MContainer_test2>
  1072ed:	01 d8                	add    %ebx,%eax
}
  1072ef:	5b                   	pop    %ebx
  1072f0:	c3                   	ret
  1072f1:	66 90                	xchg   %ax,%ax
  1072f3:	66 90                	xchg   %ax,%ax
  1072f5:	66 90                	xchg   %ax,%ax
  1072f7:	66 90                	xchg   %ax,%ax
  1072f9:	66 90                	xchg   %ax,%ax
  1072fb:	66 90                	xchg   %ax,%ax
  1072fd:	66 90                	xchg   %ax,%ax
  1072ff:	90                   	nop

00107300 <set_pdir_base>:

// Sets the CR3 register with the start address of the page structure for process # [index].
void set_pdir_base(unsigned int index)
{
    // TODO [Lab 2]
    set_cr3(PDirPool[index]);
  107300:	8b 44 24 04          	mov    0x4(%esp),%eax
  107304:	c1 e0 0c             	shl    $0xc,%eax
  107307:	05 00 c0 d9 00       	add    $0xd9c000,%eax
  10730c:	89 44 24 04          	mov    %eax,0x4(%esp)
  107310:	e9 1b 9d ff ff       	jmp    101030 <set_cr3>
  107315:	8d 76 00             	lea    0x0(%esi),%esi
  107318:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10731f:	00 

00107320 <get_pdir_entry>:
// This can be used to test whether the page directory entry is mapped.
unsigned int get_pdir_entry(unsigned int proc_index, unsigned int pde_index)
{
    // TODO [Lab 2]

    return (unsigned int)PDirPool[proc_index][pde_index];
  107320:	8b 44 24 04          	mov    0x4(%esp),%eax
  107324:	c1 e0 0a             	shl    $0xa,%eax
  107327:	03 44 24 08          	add    0x8(%esp),%eax
  10732b:	8b 04 85 00 c0 d9 00 	mov    0xd9c000(,%eax,4),%eax
}
  107332:	c3                   	ret
  107333:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  107338:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10733f:	00 

00107340 <set_pdir_entry>:
// You should also set the permissions PTE_P, PTE_W, and PTE_U.
void set_pdir_entry(unsigned int proc_index, unsigned int pde_index,
                    unsigned int page_index)
{
    // TODO [Lab 2]
    unsigned int entry = (page_index << 12) | PT_PERM_PTU;
  107340:	8b 54 24 0c          	mov    0xc(%esp),%edx
    PDirPool[proc_index][pde_index] = (unsigned int*)entry;
  107344:	8b 44 24 04          	mov    0x4(%esp),%eax
    unsigned int entry = (page_index << 12) | PT_PERM_PTU;
  107348:	c1 e2 0c             	shl    $0xc,%edx
    PDirPool[proc_index][pde_index] = (unsigned int*)entry;
  10734b:	c1 e0 0a             	shl    $0xa,%eax
  10734e:	03 44 24 08          	add    0x8(%esp),%eax
    unsigned int entry = (page_index << 12) | PT_PERM_PTU;
  107352:	83 ca 07             	or     $0x7,%edx
  107355:	89 14 85 00 c0 d9 00 	mov    %edx,0xd9c000(,%eax,4)
}
  10735c:	c3                   	ret
  10735d:	8d 76 00             	lea    0x0(%esi),%esi

00107360 <set_pdir_entry_identity>:
// This will be used to map a page directory entry to an identity page table.
void set_pdir_entry_identity(unsigned int proc_index, unsigned int pde_index)
{
    // TODO [Lab 2]
    unsigned int entry = (unsigned int) IDPTbl[pde_index] | PT_PERM_PTU;
    PDirPool[proc_index][pde_index] = (unsigned int *) entry;
  107360:	8b 54 24 04          	mov    0x4(%esp),%edx
{
  107364:	8b 44 24 08          	mov    0x8(%esp),%eax
    PDirPool[proc_index][pde_index] = (unsigned int *) entry;
  107368:	c1 e2 0a             	shl    $0xa,%edx
  10736b:	01 c2                	add    %eax,%edx
    unsigned int entry = (unsigned int) IDPTbl[pde_index] | PT_PERM_PTU;
  10736d:	c1 e0 0c             	shl    $0xc,%eax
  107370:	05 00 c0 99 00       	add    $0x99c000,%eax
  107375:	83 c8 07             	or     $0x7,%eax
  107378:	89 04 95 00 c0 d9 00 	mov    %eax,0xd9c000(,%edx,4)
}
  10737f:	c3                   	ret

00107380 <rmv_pdir_entry>:
// Removes the specified page directory entry (sets the page directory entry to 0).
// Don't forget to cast the value to (unsigned int *).
void rmv_pdir_entry(unsigned int proc_index, unsigned int pde_index)
{
    // TODO [Lab 2]
    PDirPool[proc_index][pde_index] = (unsigned int *) 0;
  107380:	8b 44 24 04          	mov    0x4(%esp),%eax
  107384:	c1 e0 0a             	shl    $0xa,%eax
  107387:	03 44 24 08          	add    0x8(%esp),%eax
  10738b:	c7 04 85 00 c0 d9 00 	movl   $0x0,0xd9c000(,%eax,4)
  107392:	00 00 00 00 
}
  107396:	c3                   	ret
  107397:	90                   	nop
  107398:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10739f:	00 

001073a0 <get_ptbl_entry>:
    return (unsigned int)PDirPool[proc_index][pde_index];
  1073a0:	8b 44 24 04          	mov    0x4(%esp),%eax
unsigned int get_ptbl_entry(unsigned int proc_index, unsigned int pde_index,
                            unsigned int pte_index)
{
    // TODO [Lab 2]
    unsigned int *ptbl = (unsigned int *)(get_pdir_entry(proc_index, pde_index) & 0xFFFFF000);
    return ptbl[pte_index];
  1073a4:	8b 54 24 0c          	mov    0xc(%esp),%edx
    return (unsigned int)PDirPool[proc_index][pde_index];
  1073a8:	c1 e0 0a             	shl    $0xa,%eax
  1073ab:	03 44 24 08          	add    0x8(%esp),%eax
    unsigned int *ptbl = (unsigned int *)(get_pdir_entry(proc_index, pde_index) & 0xFFFFF000);
  1073af:	8b 04 85 00 c0 d9 00 	mov    0xd9c000(,%eax,4),%eax
  1073b6:	25 00 f0 ff ff       	and    $0xfffff000,%eax
    return ptbl[pte_index];
  1073bb:	8b 04 90             	mov    (%eax,%edx,4),%eax
}
  1073be:	c3                   	ret
  1073bf:	90                   	nop

001073c0 <set_ptbl_entry>:
    return (unsigned int)PDirPool[proc_index][pde_index];
  1073c0:	8b 44 24 04          	mov    0x4(%esp),%eax
                    unsigned int pte_index, unsigned int page_index,
                    unsigned int perm)
{
    // TODO [Lab 2]
    unsigned int *ptbl = (unsigned int *)(get_pdir_entry(proc_index, pde_index) & 0xFFFFF000);
    ptbl[pte_index] = (page_index << 12) | perm;
  1073c4:	8b 4c 24 0c          	mov    0xc(%esp),%ecx
    return (unsigned int)PDirPool[proc_index][pde_index];
  1073c8:	c1 e0 0a             	shl    $0xa,%eax
  1073cb:	03 44 24 08          	add    0x8(%esp),%eax
    unsigned int *ptbl = (unsigned int *)(get_pdir_entry(proc_index, pde_index) & 0xFFFFF000);
  1073cf:	8b 14 85 00 c0 d9 00 	mov    0xd9c000(,%eax,4),%edx
    ptbl[pte_index] = (page_index << 12) | perm;
  1073d6:	8b 44 24 10          	mov    0x10(%esp),%eax
    unsigned int *ptbl = (unsigned int *)(get_pdir_entry(proc_index, pde_index) & 0xFFFFF000);
  1073da:	81 e2 00 f0 ff ff    	and    $0xfffff000,%edx
    ptbl[pte_index] = (page_index << 12) | perm;
  1073e0:	c1 e0 0c             	shl    $0xc,%eax
  1073e3:	0b 44 24 14          	or     0x14(%esp),%eax
  1073e7:	89 04 8a             	mov    %eax,(%edx,%ecx,4)
}
  1073ea:	c3                   	ret
  1073eb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

001073f0 <set_ptbl_entry_identity>:

// Sets up the specified page table entry in IDPTbl as the identity map.
// You should also set the given permission.
void set_ptbl_entry_identity(unsigned int pde_index, unsigned int pte_index,
                             unsigned int perm)
{
  1073f0:	8b 54 24 04          	mov    0x4(%esp),%edx
  1073f4:	8b 44 24 08          	mov    0x8(%esp),%eax
    // TODO [Lab 2]
    IDPTbl[pde_index][pte_index] = (pde_index << 22) | (pte_index << 12) | perm;
  1073f8:	89 d1                	mov    %edx,%ecx
  1073fa:	c1 e2 16             	shl    $0x16,%edx
  1073fd:	c1 e1 0a             	shl    $0xa,%ecx
  107400:	01 c1                	add    %eax,%ecx
  107402:	c1 e0 0c             	shl    $0xc,%eax
  107405:	0b 44 24 0c          	or     0xc(%esp),%eax
  107409:	09 d0                	or     %edx,%eax
  10740b:	89 04 8d 00 c0 99 00 	mov    %eax,0x99c000(,%ecx,4)
}
  107412:	c3                   	ret
  107413:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  107418:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10741f:	00 

00107420 <rmv_ptbl_entry>:
    return (unsigned int)PDirPool[proc_index][pde_index];
  107420:	8b 44 24 04          	mov    0x4(%esp),%eax
void rmv_ptbl_entry(unsigned int proc_index, unsigned int pde_index,
                    unsigned int pte_index)
{
    // TODO [Lab 2]
    unsigned int *ptbl = (unsigned int *)(get_pdir_entry(proc_index, pde_index) & 0xFFFFF000);
    ptbl[pte_index] = 0;
  107424:	8b 54 24 0c          	mov    0xc(%esp),%edx
    return (unsigned int)PDirPool[proc_index][pde_index];
  107428:	c1 e0 0a             	shl    $0xa,%eax
  10742b:	03 44 24 08          	add    0x8(%esp),%eax
    unsigned int *ptbl = (unsigned int *)(get_pdir_entry(proc_index, pde_index) & 0xFFFFF000);
  10742f:	8b 04 85 00 c0 d9 00 	mov    0xd9c000(,%eax,4),%eax
  107436:	25 00 f0 ff ff       	and    $0xfffff000,%eax
    ptbl[pte_index] = 0;
  10743b:	c7 04 90 00 00 00 00 	movl   $0x0,(%eax,%edx,4)
}
  107442:	c3                   	ret
  107443:	66 90                	xchg   %ax,%ax
  107445:	66 90                	xchg   %ax,%ax
  107447:	66 90                	xchg   %ax,%ax
  107449:	66 90                	xchg   %ax,%ax
  10744b:	66 90                	xchg   %ax,%ax
  10744d:	66 90                	xchg   %ax,%ax
  10744f:	90                   	nop

00107450 <MPTIntro_test1>:

extern char *PDirPool[NUM_IDS][1024];
extern unsigned int IDPTbl[1024][1024];

int MPTIntro_test1()
{
  107450:	83 ec 04             	sub    $0x4,%esp
    set_pdir_base(0);
  107453:	6a 00                	push   $0x0
  107455:	e8 a6 fe ff ff       	call   107300 <set_pdir_base>
    if ((unsigned int) PDirPool[0] != rcr3()) {
  10745a:	e8 61 e1 ff ff       	call   1055c0 <rcr3>
  10745f:	5a                   	pop    %edx
  107460:	3d 00 c0 d9 00       	cmp    $0xd9c000,%eax
  107465:	74 29                	je     107490 <MPTIntro_test1+0x40>
        dprintf("test 1.1 failed: (%d != %d)\n",
  107467:	e8 54 e1 ff ff       	call   1055c0 <rcr3>
  10746c:	50                   	push   %eax
  10746d:	68 00 c0 d9 00       	push   $0xd9c000
  107472:	68 35 ca 10 00       	push   $0x10ca35
  107477:	e8 34 d6 ff ff       	call   104ab0 <dprintf>
                (unsigned int) PDirPool[0], rcr3());
        return 1;
  10747c:	83 c4 0c             	add    $0xc,%esp
  10747f:	b8 01 00 00 00       	mov    $0x1,%eax
                get_pdir_entry(1, 1), get_pdir_entry(1, 2));
        return 1;
    }
    dprintf("test 1 passed.\n");
    return 0;
}
  107484:	83 c4 04             	add    $0x4,%esp
  107487:	c3                   	ret
  107488:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10748f:	00 
    set_pdir_entry_identity(1, 1);
  107490:	6a 01                	push   $0x1
  107492:	6a 01                	push   $0x1
  107494:	e8 c7 fe ff ff       	call   107360 <set_pdir_entry_identity>
    set_pdir_entry(1, 2, 100);
  107499:	6a 64                	push   $0x64
  10749b:	6a 02                	push   $0x2
  10749d:	6a 01                	push   $0x1
  10749f:	e8 9c fe ff ff       	call   107340 <set_pdir_entry>
    if (get_pdir_entry(1, 1) != (unsigned int) IDPTbl[1] + 7) {
  1074a4:	6a 01                	push   $0x1
  1074a6:	6a 01                	push   $0x1
  1074a8:	e8 73 fe ff ff       	call   107320 <get_pdir_entry>
  1074ad:	83 c4 1c             	add    $0x1c,%esp
  1074b0:	3d 07 d0 99 00       	cmp    $0x99d007,%eax
  1074b5:	74 21                	je     1074d8 <MPTIntro_test1+0x88>
        dprintf("test 1.2 failed: (%d != %d)\n",
  1074b7:	6a 01                	push   $0x1
  1074b9:	6a 01                	push   $0x1
  1074bb:	e8 60 fe ff ff       	call   107320 <get_pdir_entry>
  1074c0:	68 07 d0 99 00       	push   $0x99d007
  1074c5:	50                   	push   %eax
  1074c6:	68 52 ca 10 00       	push   $0x10ca52
  1074cb:	e8 e0 d5 ff ff       	call   104ab0 <dprintf>
        return 1;
  1074d0:	83 c4 14             	add    $0x14,%esp
  1074d3:	eb aa                	jmp    10747f <MPTIntro_test1+0x2f>
  1074d5:	8d 76 00             	lea    0x0(%esi),%esi
    if (get_pdir_entry(1, 2) != 409607) {
  1074d8:	6a 02                	push   $0x2
  1074da:	6a 01                	push   $0x1
  1074dc:	e8 3f fe ff ff       	call   107320 <get_pdir_entry>
  1074e1:	5a                   	pop    %edx
  1074e2:	59                   	pop    %ecx
  1074e3:	3d 07 40 06 00       	cmp    $0x64007,%eax
  1074e8:	75 66                	jne    107550 <MPTIntro_test1+0x100>
    rmv_pdir_entry(1, 1);
  1074ea:	6a 01                	push   $0x1
  1074ec:	6a 01                	push   $0x1
  1074ee:	e8 8d fe ff ff       	call   107380 <rmv_pdir_entry>
    rmv_pdir_entry(1, 2);
  1074f3:	6a 02                	push   $0x2
  1074f5:	6a 01                	push   $0x1
  1074f7:	e8 84 fe ff ff       	call   107380 <rmv_pdir_entry>
    if (get_pdir_entry(1, 1) != 0 || get_pdir_entry(1, 2) != 0) {
  1074fc:	6a 01                	push   $0x1
  1074fe:	6a 01                	push   $0x1
  107500:	e8 1b fe ff ff       	call   107320 <get_pdir_entry>
  107505:	83 c4 18             	add    $0x18,%esp
  107508:	85 c0                	test   %eax,%eax
  10750a:	75 0f                	jne    10751b <MPTIntro_test1+0xcb>
  10750c:	6a 02                	push   $0x2
  10750e:	6a 01                	push   $0x1
  107510:	e8 0b fe ff ff       	call   107320 <get_pdir_entry>
  107515:	5a                   	pop    %edx
  107516:	59                   	pop    %ecx
  107517:	85 c0                	test   %eax,%eax
  107519:	74 55                	je     107570 <MPTIntro_test1+0x120>
        dprintf("test 1.4 failed: (%d != 0 || %d != 0)\n",
  10751b:	6a 02                	push   $0x2
  10751d:	6a 01                	push   $0x1
  10751f:	e8 fc fd ff ff       	call   107320 <get_pdir_entry>
  107524:	89 44 24 08          	mov    %eax,0x8(%esp)
  107528:	6a 01                	push   $0x1
  10752a:	6a 01                	push   $0x1
  10752c:	e8 ef fd ff ff       	call   107320 <get_pdir_entry>
  107531:	8b 54 24 10          	mov    0x10(%esp),%edx
  107535:	52                   	push   %edx
  107536:	50                   	push   %eax
  107537:	68 ec da 10 00       	push   $0x10daec
  10753c:	e8 6f d5 ff ff       	call   104ab0 <dprintf>
        return 1;
  107541:	83 c4 1c             	add    $0x1c,%esp
  107544:	e9 36 ff ff ff       	jmp    10747f <MPTIntro_test1+0x2f>
  107549:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        dprintf("test 1.3 failed: (%d != 409607)\n", get_pdir_entry(1, 2));
  107550:	6a 02                	push   $0x2
  107552:	6a 01                	push   $0x1
  107554:	e8 c7 fd ff ff       	call   107320 <get_pdir_entry>
  107559:	50                   	push   %eax
  10755a:	68 c8 da 10 00       	push   $0x10dac8
  10755f:	e8 4c d5 ff ff       	call   104ab0 <dprintf>
        return 1;
  107564:	83 c4 10             	add    $0x10,%esp
  107567:	e9 13 ff ff ff       	jmp    10747f <MPTIntro_test1+0x2f>
  10756c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    dprintf("test 1 passed.\n");
  107570:	68 13 c9 10 00       	push   $0x10c913
  107575:	e8 36 d5 ff ff       	call   104ab0 <dprintf>
    return 0;
  10757a:	58                   	pop    %eax
  10757b:	31 c0                	xor    %eax,%eax
  10757d:	e9 02 ff ff ff       	jmp    107484 <MPTIntro_test1+0x34>
  107582:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  107588:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10758f:	00 

00107590 <MPTIntro_test2>:

int MPTIntro_test2()
{
    set_pdir_entry(1, 1, 10000);
  107590:	68 10 27 00 00       	push   $0x2710
  107595:	6a 01                	push   $0x1
  107597:	6a 01                	push   $0x1
  107599:	e8 a2 fd ff ff       	call   107340 <set_pdir_entry>
    set_ptbl_entry(1, 1, 1, 10000, 259);
  10759e:	68 03 01 00 00       	push   $0x103
  1075a3:	68 10 27 00 00       	push   $0x2710
  1075a8:	6a 01                	push   $0x1
  1075aa:	6a 01                	push   $0x1
  1075ac:	6a 01                	push   $0x1
  1075ae:	e8 0d fe ff ff       	call   1073c0 <set_ptbl_entry>
    if (get_ptbl_entry(1, 1, 1) != 40960259) {
  1075b3:	83 c4 20             	add    $0x20,%esp
  1075b6:	6a 01                	push   $0x1
  1075b8:	6a 01                	push   $0x1
  1075ba:	6a 01                	push   $0x1
  1075bc:	e8 df fd ff ff       	call   1073a0 <get_ptbl_entry>
  1075c1:	83 c4 0c             	add    $0xc,%esp
  1075c4:	3d 03 01 71 02       	cmp    $0x2710103,%eax
  1075c9:	74 25                	je     1075f0 <MPTIntro_test2+0x60>
        dprintf("test 2.1 failed: (%d != 40960259)\n", get_ptbl_entry(1, 1, 1));
  1075cb:	6a 01                	push   $0x1
  1075cd:	6a 01                	push   $0x1
  1075cf:	6a 01                	push   $0x1
  1075d1:	e8 ca fd ff ff       	call   1073a0 <get_ptbl_entry>
  1075d6:	50                   	push   %eax
  1075d7:	68 14 db 10 00       	push   $0x10db14
  1075dc:	e8 cf d4 ff ff       	call   104ab0 <dprintf>
        return 1;
  1075e1:	83 c4 14             	add    $0x14,%esp
  1075e4:	b8 01 00 00 00       	mov    $0x1,%eax
  1075e9:	c3                   	ret
  1075ea:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    }
    rmv_ptbl_entry(1, 1, 1);
  1075f0:	6a 01                	push   $0x1
  1075f2:	6a 01                	push   $0x1
  1075f4:	6a 01                	push   $0x1
  1075f6:	e8 25 fe ff ff       	call   107420 <rmv_ptbl_entry>
    if (get_ptbl_entry(1, 1, 1) != 0) {
  1075fb:	6a 01                	push   $0x1
  1075fd:	6a 01                	push   $0x1
  1075ff:	6a 01                	push   $0x1
  107601:	e8 9a fd ff ff       	call   1073a0 <get_ptbl_entry>
  107606:	83 c4 18             	add    $0x18,%esp
  107609:	85 c0                	test   %eax,%eax
  10760b:	75 23                	jne    107630 <MPTIntro_test2+0xa0>
        dprintf("test 2.2 failed: (%d != 0)\n", get_ptbl_entry(1, 1, 1));
        return 1;
    }
    rmv_pdir_entry(1, 1);
  10760d:	6a 01                	push   $0x1
  10760f:	6a 01                	push   $0x1
  107611:	e8 6a fd ff ff       	call   107380 <rmv_pdir_entry>
    dprintf("test 2 passed.\n");
  107616:	68 23 c9 10 00       	push   $0x10c923
  10761b:	e8 90 d4 ff ff       	call   104ab0 <dprintf>
    return 0;
  107620:	83 c4 0c             	add    $0xc,%esp
  107623:	31 c0                	xor    %eax,%eax
}
  107625:	c3                   	ret
  107626:	66 90                	xchg   %ax,%ax
  107628:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10762f:	00 
        dprintf("test 2.2 failed: (%d != 0)\n", get_ptbl_entry(1, 1, 1));
  107630:	6a 01                	push   $0x1
  107632:	6a 01                	push   $0x1
  107634:	6a 01                	push   $0x1
  107636:	e8 65 fd ff ff       	call   1073a0 <get_ptbl_entry>
  10763b:	50                   	push   %eax
  10763c:	68 6f ca 10 00       	push   $0x10ca6f
  107641:	e8 6a d4 ff ff       	call   104ab0 <dprintf>
        return 1;
  107646:	83 c4 14             	add    $0x14,%esp
        return 1;
  107649:	b8 01 00 00 00       	mov    $0x1,%eax
  10764e:	c3                   	ret
  10764f:	90                   	nop

00107650 <MPTIntro_test_own>:
int MPTIntro_test_own()
{
    // TODO [Lab 2] (optional)
    // dprintf("own test passed.\n");
    return 0;
}
  107650:	31 c0                	xor    %eax,%eax
  107652:	c3                   	ret
  107653:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  107658:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10765f:	00 

00107660 <test_MPTIntro>:

int test_MPTIntro()
{
  107660:	53                   	push   %ebx
    return MPTIntro_test1() + MPTIntro_test2() + MPTIntro_test_own();
  107661:	e8 ea fd ff ff       	call   107450 <MPTIntro_test1>
  107666:	89 c3                	mov    %eax,%ebx
  107668:	e8 23 ff ff ff       	call   107590 <MPTIntro_test2>
  10766d:	01 d8                	add    %ebx,%eax
}
  10766f:	5b                   	pop    %ebx
  107670:	c3                   	ret
  107671:	66 90                	xchg   %ax,%ax
  107673:	66 90                	xchg   %ax,%ax
  107675:	66 90                	xchg   %ax,%ax
  107677:	66 90                	xchg   %ax,%ax
  107679:	66 90                	xchg   %ax,%ax
  10767b:	66 90                	xchg   %ax,%ax
  10767d:	66 90                	xchg   %ax,%ax
  10767f:	90                   	nop

00107680 <get_ptbl_entry_by_va>:
 * Returns the page table entry corresponding to the virtual address,
 * according to the page structure of process # [proc_index].
 * Returns 0 if the mapping does not exist.
 */
unsigned int get_ptbl_entry_by_va(unsigned int proc_index, unsigned int vaddr)
{
  107680:	53                   	push   %ebx
    // TODO [Lab 3]
    unsigned int pde_index = vaddr / PDIRSIZE;
  107681:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
  107685:	c1 eb 16             	shr    $0x16,%ebx
    unsigned int pte_index = (vaddr % PDIRSIZE) / PAGESIZE;
    if (get_pdir_entry(proc_index, pde_index) == 0)
  107688:	53                   	push   %ebx
  107689:	ff 74 24 0c          	push   0xc(%esp)
  10768d:	e8 8e fc ff ff       	call   107320 <get_pdir_entry>
  107692:	5a                   	pop    %edx
  107693:	59                   	pop    %ecx
  107694:	85 c0                	test   %eax,%eax
  107696:	75 08                	jne    1076a0 <get_ptbl_entry_by_va+0x20>
        return 0;
    return get_ptbl_entry(proc_index, pde_index, pte_index);
}
  107698:	5b                   	pop    %ebx
  107699:	c3                   	ret
  10769a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    unsigned int pte_index = (vaddr % PDIRSIZE) / PAGESIZE;
  1076a0:	8b 44 24 0c          	mov    0xc(%esp),%eax
  1076a4:	c1 e8 0c             	shr    $0xc,%eax
  1076a7:	25 ff 03 00 00       	and    $0x3ff,%eax
    return get_ptbl_entry(proc_index, pde_index, pte_index);
  1076ac:	50                   	push   %eax
  1076ad:	53                   	push   %ebx
  1076ae:	ff 74 24 10          	push   0x10(%esp)
  1076b2:	e8 e9 fc ff ff       	call   1073a0 <get_ptbl_entry>
  1076b7:	83 c4 0c             	add    $0xc,%esp
}
  1076ba:	5b                   	pop    %ebx
  1076bb:	c3                   	ret
  1076bc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

001076c0 <get_pdir_entry_by_va>:
// Returns the page directory entry corresponding to the given virtual address.
unsigned int get_pdir_entry_by_va(unsigned int proc_index, unsigned int vaddr)
{
    // TODO [Lab 3]
    unsigned int pde_index = vaddr / PDIRSIZE;
    return get_pdir_entry(proc_index, pde_index);
  1076c0:	c1 6c 24 08 16       	shrl   $0x16,0x8(%esp)
  1076c5:	e9 56 fc ff ff       	jmp    107320 <get_pdir_entry>
  1076ca:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

001076d0 <rmv_ptbl_entry_by_va>:
}

// Removes the page table entry for the given virtual address.
void rmv_ptbl_entry_by_va(unsigned int proc_index, unsigned int vaddr)
{
  1076d0:	53                   	push   %ebx
    // TODO [Lab 3]
    unsigned int pde_index = vaddr / PDIRSIZE;
  1076d1:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
  1076d5:	c1 eb 16             	shr    $0x16,%ebx
    unsigned int pte_index = (vaddr % PDIRSIZE) / PAGESIZE;
    if (get_pdir_entry(proc_index, pde_index) != 0)
  1076d8:	53                   	push   %ebx
  1076d9:	ff 74 24 0c          	push   0xc(%esp)
  1076dd:	e8 3e fc ff ff       	call   107320 <get_pdir_entry>
  1076e2:	5a                   	pop    %edx
  1076e3:	59                   	pop    %ecx
  1076e4:	85 c0                	test   %eax,%eax
  1076e6:	75 08                	jne    1076f0 <rmv_ptbl_entry_by_va+0x20>
        rmv_ptbl_entry(proc_index, pde_index, pte_index);
}
  1076e8:	5b                   	pop    %ebx
  1076e9:	c3                   	ret
  1076ea:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    unsigned int pte_index = (vaddr % PDIRSIZE) / PAGESIZE;
  1076f0:	8b 44 24 0c          	mov    0xc(%esp),%eax
  1076f4:	c1 e8 0c             	shr    $0xc,%eax
  1076f7:	25 ff 03 00 00       	and    $0x3ff,%eax
        rmv_ptbl_entry(proc_index, pde_index, pte_index);
  1076fc:	50                   	push   %eax
  1076fd:	53                   	push   %ebx
  1076fe:	ff 74 24 10          	push   0x10(%esp)
  107702:	e8 19 fd ff ff       	call   107420 <rmv_ptbl_entry>
  107707:	83 c4 0c             	add    $0xc,%esp
}
  10770a:	5b                   	pop    %ebx
  10770b:	c3                   	ret
  10770c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

00107710 <rmv_pdir_entry_by_va>:
// Removes the page directory entry for the given virtual address.
void rmv_pdir_entry_by_va(unsigned int proc_index, unsigned int vaddr)
{
    // TODO [Lab 3]
    unsigned int pde_index = vaddr / PDIRSIZE;
    rmv_pdir_entry(proc_index, pde_index);
  107710:	c1 6c 24 08 16       	shrl   $0x16,0x8(%esp)
  107715:	e9 66 fc ff ff       	jmp    107380 <rmv_pdir_entry>
  10771a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

00107720 <set_ptbl_entry_by_va>:

// Maps the virtual address [vaddr] to the physical page # [page_index] with permission [perm].
// You do not need to worry about the page directory entry. just map the page table entry.
void set_ptbl_entry_by_va(unsigned int proc_index, unsigned int vaddr,
                          unsigned int page_index, unsigned int perm)
{
  107720:	8b 44 24 08          	mov    0x8(%esp),%eax
    // TODO [Lab 3]
    unsigned int pde_index = vaddr / PDIRSIZE;
    unsigned int pte_index = (vaddr % PDIRSIZE) / PAGESIZE;
    set_ptbl_entry(proc_index, pde_index, pte_index, page_index, perm);
  107724:	ff 74 24 10          	push   0x10(%esp)
  107728:	ff 74 24 10          	push   0x10(%esp)
    unsigned int pte_index = (vaddr % PDIRSIZE) / PAGESIZE;
  10772c:	89 c2                	mov    %eax,%edx
    unsigned int pde_index = vaddr / PDIRSIZE;
  10772e:	c1 e8 16             	shr    $0x16,%eax
    unsigned int pte_index = (vaddr % PDIRSIZE) / PAGESIZE;
  107731:	c1 ea 0c             	shr    $0xc,%edx
  107734:	81 e2 ff 03 00 00    	and    $0x3ff,%edx
    set_ptbl_entry(proc_index, pde_index, pte_index, page_index, perm);
  10773a:	52                   	push   %edx
  10773b:	50                   	push   %eax
  10773c:	ff 74 24 14          	push   0x14(%esp)
  107740:	e8 7b fc ff ff       	call   1073c0 <set_ptbl_entry>
}
  107745:	83 c4 14             	add    $0x14,%esp
  107748:	c3                   	ret
  107749:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

00107750 <set_pdir_entry_by_va>:
void set_pdir_entry_by_va(unsigned int proc_index, unsigned int vaddr,
                          unsigned int page_index)
{
    // TODO [Lab 3]
    unsigned int pde_index = vaddr / PDIRSIZE;
    set_pdir_entry(proc_index, pde_index, page_index);
  107750:	c1 6c 24 08 16       	shrl   $0x16,0x8(%esp)
  107755:	e9 e6 fb ff ff       	jmp    107340 <set_pdir_entry>
  10775a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

00107760 <idptbl_init>:

// Initializes the identity page table.
// The permission for the kernel memory should be PTE_P, PTE_W, and PTE_G,
// While the permission for the rest should be PTE_P and PTE_W.
void idptbl_init(unsigned int mbi_addr)
{
  107760:	57                   	push   %edi
    unsigned int i, j, perm;

    container_init(mbi_addr);

    // TODO [Lab 3]
    for (i = 0; i < 1024; i++) {
  107761:	31 ff                	xor    %edi,%edi
{
  107763:	56                   	push   %esi
  107764:	53                   	push   %ebx
    container_init(mbi_addr);
  107765:	ff 74 24 10          	push   0x10(%esp)
  107769:	e8 92 f6 ff ff       	call   106e00 <container_init>
  10776e:	58                   	pop    %eax
        if (i < VM_USERLO_PDE || i >= VM_USERHI_PDE)
  10776f:	8d 87 00 ff ff ff    	lea    -0x100(%edi),%eax
            perm = PTE_P | PTE_W | PTE_G;   // kernel part
  107775:	3d c0 02 00 00       	cmp    $0x2c0,%eax
  10777a:	19 f6                	sbb    %esi,%esi
        else
            perm = PTE_P | PTE_W;           // user part
        for (j = 0; j < 1024; j++)
  10777c:	31 db                	xor    %ebx,%ebx
            perm = PTE_P | PTE_W | PTE_G;   // kernel part
  10777e:	81 e6 00 ff ff ff    	and    $0xffffff00,%esi
  107784:	81 c6 03 01 00 00    	add    $0x103,%esi
        for (j = 0; j < 1024; j++)
  10778a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
            set_ptbl_entry_identity(i, j, perm);
  107790:	56                   	push   %esi
  107791:	53                   	push   %ebx
        for (j = 0; j < 1024; j++)
  107792:	83 c3 01             	add    $0x1,%ebx
            set_ptbl_entry_identity(i, j, perm);
  107795:	57                   	push   %edi
  107796:	e8 55 fc ff ff       	call   1073f0 <set_ptbl_entry_identity>
        for (j = 0; j < 1024; j++)
  10779b:	83 c4 0c             	add    $0xc,%esp
  10779e:	81 fb 00 04 00 00    	cmp    $0x400,%ebx
  1077a4:	75 ea                	jne    107790 <idptbl_init+0x30>
    for (i = 0; i < 1024; i++) {
  1077a6:	83 c7 01             	add    $0x1,%edi
  1077a9:	81 ff 00 04 00 00    	cmp    $0x400,%edi
  1077af:	75 be                	jne    10776f <idptbl_init+0xf>
    }
}
  1077b1:	5b                   	pop    %ebx
  1077b2:	5e                   	pop    %esi
  1077b3:	5f                   	pop    %edi
  1077b4:	c3                   	ret
  1077b5:	66 90                	xchg   %ax,%ax
  1077b7:	66 90                	xchg   %ax,%ax
  1077b9:	66 90                	xchg   %ax,%ax
  1077bb:	66 90                	xchg   %ax,%ax
  1077bd:	66 90                	xchg   %ax,%ax
  1077bf:	90                   	nop

001077c0 <MPTOp_test1.part.0>:
    unsigned int vaddr = 4096 * 1024 * 300;
    if (get_ptbl_entry_by_va(10, vaddr) != 0) {
        dprintf("test 1.1 failed: (%d != 0)\n", get_ptbl_entry_by_va(10, vaddr));
        return 1;
    }
    if (get_pdir_entry_by_va(10, vaddr) != 0) {
  1077c0:	68 00 00 00 4b       	push   $0x4b000000
  1077c5:	6a 0a                	push   $0xa
  1077c7:	e8 f4 fe ff ff       	call   1076c0 <get_pdir_entry_by_va>
  1077cc:	5a                   	pop    %edx
  1077cd:	59                   	pop    %ecx
  1077ce:	85 c0                	test   %eax,%eax
  1077d0:	0f 85 ba 00 00 00    	jne    107890 <MPTOp_test1.part.0+0xd0>
        dprintf("test 1.2 failed: (%d != 0)\n", get_pdir_entry_by_va(10, vaddr));
        return 1;
    }
    set_pdir_entry_by_va(10, vaddr, 100);
  1077d6:	6a 64                	push   $0x64
  1077d8:	68 00 00 00 4b       	push   $0x4b000000
  1077dd:	6a 0a                	push   $0xa
  1077df:	e8 6c ff ff ff       	call   107750 <set_pdir_entry_by_va>
    set_ptbl_entry_by_va(10, vaddr, 100, 259);
  1077e4:	68 03 01 00 00       	push   $0x103
  1077e9:	6a 64                	push   $0x64
  1077eb:	68 00 00 00 4b       	push   $0x4b000000
  1077f0:	6a 0a                	push   $0xa
  1077f2:	e8 29 ff ff ff       	call   107720 <set_ptbl_entry_by_va>
    if (get_ptbl_entry_by_va(10, vaddr) == 0) {
  1077f7:	68 00 00 00 4b       	push   $0x4b000000
  1077fc:	6a 0a                	push   $0xa
  1077fe:	e8 7d fe ff ff       	call   107680 <get_ptbl_entry_by_va>
  107803:	83 c4 24             	add    $0x24,%esp
  107806:	85 c0                	test   %eax,%eax
  107808:	74 66                	je     107870 <MPTOp_test1.part.0+0xb0>
        dprintf("test 1.3 failed: (%d == 0)\n", get_ptbl_entry_by_va(10, vaddr));
        return 1;
    }
    if (get_pdir_entry_by_va(10, vaddr) == 0) {
  10780a:	68 00 00 00 4b       	push   $0x4b000000
  10780f:	6a 0a                	push   $0xa
  107811:	e8 aa fe ff ff       	call   1076c0 <get_pdir_entry_by_va>
  107816:	5a                   	pop    %edx
  107817:	59                   	pop    %ecx
  107818:	85 c0                	test   %eax,%eax
  10781a:	0f 84 b0 00 00 00    	je     1078d0 <MPTOp_test1.part.0+0x110>
        dprintf("test 1.4 failed: (%d == 0)\n", get_pdir_entry_by_va(10, vaddr));
        return 1;
    }
    rmv_ptbl_entry_by_va(10, vaddr);
  107820:	68 00 00 00 4b       	push   $0x4b000000
  107825:	6a 0a                	push   $0xa
  107827:	e8 a4 fe ff ff       	call   1076d0 <rmv_ptbl_entry_by_va>
    rmv_pdir_entry_by_va(10, vaddr);
  10782c:	68 00 00 00 4b       	push   $0x4b000000
  107831:	6a 0a                	push   $0xa
  107833:	e8 d8 fe ff ff       	call   107710 <rmv_pdir_entry_by_va>
    if (get_ptbl_entry_by_va(10, vaddr) != 0) {
  107838:	68 00 00 00 4b       	push   $0x4b000000
  10783d:	6a 0a                	push   $0xa
  10783f:	e8 3c fe ff ff       	call   107680 <get_ptbl_entry_by_va>
  107844:	83 c4 18             	add    $0x18,%esp
  107847:	85 c0                	test   %eax,%eax
  107849:	75 65                	jne    1078b0 <MPTOp_test1.part.0+0xf0>
        dprintf("test 1.5 failed: (%d != 0)\n", get_ptbl_entry_by_va(10, vaddr));
        return 1;
    }
    if (get_pdir_entry_by_va(10, vaddr) != 0) {
  10784b:	68 00 00 00 4b       	push   $0x4b000000
  107850:	6a 0a                	push   $0xa
  107852:	e8 69 fe ff ff       	call   1076c0 <get_pdir_entry_by_va>
  107857:	5a                   	pop    %edx
  107858:	59                   	pop    %ecx
  107859:	85 c0                	test   %eax,%eax
  10785b:	0f 85 8f 00 00 00    	jne    1078f0 <MPTOp_test1.part.0+0x130>
        dprintf("test 1.6 failed: (%d != 0)\n", get_pdir_entry_by_va(10, vaddr));
        return 1;
    }
    dprintf("test 1 passed.\n");
  107861:	68 13 c9 10 00       	push   $0x10c913
  107866:	e8 45 d2 ff ff       	call   104ab0 <dprintf>
    return 0;
  10786b:	58                   	pop    %eax
  10786c:	31 c0                	xor    %eax,%eax
}
  10786e:	c3                   	ret
  10786f:	90                   	nop
        dprintf("test 1.3 failed: (%d == 0)\n", get_ptbl_entry_by_va(10, vaddr));
  107870:	68 00 00 00 4b       	push   $0x4b000000
  107875:	6a 0a                	push   $0xa
  107877:	e8 04 fe ff ff       	call   107680 <get_ptbl_entry_by_va>
  10787c:	50                   	push   %eax
  10787d:	68 a7 ca 10 00       	push   $0x10caa7
  107882:	e8 29 d2 ff ff       	call   104ab0 <dprintf>
        return 1;
  107887:	83 c4 10             	add    $0x10,%esp
        return 1;
  10788a:	b8 01 00 00 00       	mov    $0x1,%eax
  10788f:	c3                   	ret
        dprintf("test 1.2 failed: (%d != 0)\n", get_pdir_entry_by_va(10, vaddr));
  107890:	68 00 00 00 4b       	push   $0x4b000000
  107895:	6a 0a                	push   $0xa
  107897:	e8 24 fe ff ff       	call   1076c0 <get_pdir_entry_by_va>
  10789c:	50                   	push   %eax
  10789d:	68 8b ca 10 00       	push   $0x10ca8b
  1078a2:	e8 09 d2 ff ff       	call   104ab0 <dprintf>
        return 1;
  1078a7:	83 c4 10             	add    $0x10,%esp
        return 1;
  1078aa:	b8 01 00 00 00       	mov    $0x1,%eax
  1078af:	c3                   	ret
        dprintf("test 1.5 failed: (%d != 0)\n", get_ptbl_entry_by_va(10, vaddr));
  1078b0:	68 00 00 00 4b       	push   $0x4b000000
  1078b5:	6a 0a                	push   $0xa
  1078b7:	e8 c4 fd ff ff       	call   107680 <get_ptbl_entry_by_va>
  1078bc:	50                   	push   %eax
  1078bd:	68 df ca 10 00       	push   $0x10cadf
  1078c2:	e8 e9 d1 ff ff       	call   104ab0 <dprintf>
        return 1;
  1078c7:	83 c4 10             	add    $0x10,%esp
  1078ca:	eb be                	jmp    10788a <MPTOp_test1.part.0+0xca>
  1078cc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        dprintf("test 1.4 failed: (%d == 0)\n", get_pdir_entry_by_va(10, vaddr));
  1078d0:	68 00 00 00 4b       	push   $0x4b000000
  1078d5:	6a 0a                	push   $0xa
  1078d7:	e8 e4 fd ff ff       	call   1076c0 <get_pdir_entry_by_va>
  1078dc:	50                   	push   %eax
  1078dd:	68 c3 ca 10 00       	push   $0x10cac3
  1078e2:	e8 c9 d1 ff ff       	call   104ab0 <dprintf>
        return 1;
  1078e7:	83 c4 10             	add    $0x10,%esp
        return 1;
  1078ea:	b8 01 00 00 00       	mov    $0x1,%eax
  1078ef:	c3                   	ret
        dprintf("test 1.6 failed: (%d != 0)\n", get_pdir_entry_by_va(10, vaddr));
  1078f0:	68 00 00 00 4b       	push   $0x4b000000
  1078f5:	6a 0a                	push   $0xa
  1078f7:	e8 c4 fd ff ff       	call   1076c0 <get_pdir_entry_by_va>
  1078fc:	50                   	push   %eax
  1078fd:	68 fb ca 10 00       	push   $0x10cafb
  107902:	e8 a9 d1 ff ff       	call   104ab0 <dprintf>
        return 1;
  107907:	83 c4 10             	add    $0x10,%esp
  10790a:	e9 7b ff ff ff       	jmp    10788a <MPTOp_test1.part.0+0xca>
  10790f:	90                   	nop

00107910 <MPTOp_test1>:
    if (get_ptbl_entry_by_va(10, vaddr) != 0) {
  107910:	68 00 00 00 4b       	push   $0x4b000000
  107915:	6a 0a                	push   $0xa
  107917:	e8 64 fd ff ff       	call   107680 <get_ptbl_entry_by_va>
  10791c:	5a                   	pop    %edx
  10791d:	59                   	pop    %ecx
  10791e:	85 c0                	test   %eax,%eax
  107920:	75 0e                	jne    107930 <MPTOp_test1+0x20>
    if (get_pdir_entry_by_va(10, vaddr) != 0) {
  107922:	e9 99 fe ff ff       	jmp    1077c0 <MPTOp_test1.part.0>
  107927:	90                   	nop
  107928:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10792f:	00 
        dprintf("test 1.1 failed: (%d != 0)\n", get_ptbl_entry_by_va(10, vaddr));
  107930:	68 00 00 00 4b       	push   $0x4b000000
  107935:	6a 0a                	push   $0xa
  107937:	e8 44 fd ff ff       	call   107680 <get_ptbl_entry_by_va>
  10793c:	50                   	push   %eax
  10793d:	68 17 cb 10 00       	push   $0x10cb17
  107942:	e8 69 d1 ff ff       	call   104ab0 <dprintf>
        return 1;
  107947:	83 c4 10             	add    $0x10,%esp
}
  10794a:	b8 01 00 00 00       	mov    $0x1,%eax
  10794f:	c3                   	ret

00107950 <MPTOp_test_own>:
int MPTOp_test_own()
{
    // TODO [Lab 3] (optional)
    // dprintf("own test passed.\n");
    return 0;
}
  107950:	31 c0                	xor    %eax,%eax
  107952:	c3                   	ret
  107953:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  107958:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10795f:	00 

00107960 <test_MPTOp>:
    if (get_ptbl_entry_by_va(10, vaddr) != 0) {
  107960:	68 00 00 00 4b       	push   $0x4b000000
  107965:	6a 0a                	push   $0xa
  107967:	e8 14 fd ff ff       	call   107680 <get_ptbl_entry_by_va>
  10796c:	5a                   	pop    %edx
  10796d:	59                   	pop    %ecx
  10796e:	85 c0                	test   %eax,%eax
  107970:	75 0e                	jne    107980 <test_MPTOp+0x20>
    if (get_pdir_entry_by_va(10, vaddr) != 0) {
  107972:	e9 49 fe ff ff       	jmp    1077c0 <MPTOp_test1.part.0>
  107977:	90                   	nop
  107978:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10797f:	00 
        dprintf("test 1.1 failed: (%d != 0)\n", get_ptbl_entry_by_va(10, vaddr));
  107980:	68 00 00 00 4b       	push   $0x4b000000
  107985:	6a 0a                	push   $0xa
  107987:	e8 f4 fc ff ff       	call   107680 <get_ptbl_entry_by_va>
  10798c:	50                   	push   %eax
  10798d:	68 17 cb 10 00       	push   $0x10cb17
  107992:	e8 19 d1 ff ff       	call   104ab0 <dprintf>
        return 1;
  107997:	83 c4 10             	add    $0x10,%esp

int test_MPTOp()
{
    return MPTOp_test1() + MPTOp_test_own();
}
  10799a:	b8 01 00 00 00       	mov    $0x1,%eax
  10799f:	c3                   	ret

001079a0 <pdir_init>:
 * For each process from id 0 to NUM_IDS - 1,
 * set up the page directory entries so that the kernel portion of the map is
 * the identity map, and the rest of the page directories are unmapped.
 */
void pdir_init(unsigned int mbi_addr)
{
  1079a0:	56                   	push   %esi
    unsigned int i, j;

    idptbl_init(mbi_addr);

    // TODO [Lab 3]
    for (i = 0; i < NUM_IDS; i++) {
  1079a1:	31 f6                	xor    %esi,%esi
{
  1079a3:	53                   	push   %ebx
    idptbl_init(mbi_addr);
  1079a4:	ff 74 24 0c          	push   0xc(%esp)
  1079a8:	e8 b3 fd ff ff       	call   107760 <idptbl_init>
  1079ad:	58                   	pop    %eax
        for (j = 0; j < 1024; j++) {
  1079ae:	31 db                	xor    %ebx,%ebx
  1079b0:	eb 12                	jmp    1079c4 <pdir_init+0x24>
  1079b2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
            if (j < VM_USERLO_PDE || j >= VM_USERHI_PDE)
                set_pdir_entry_identity(i, j);
            else
                rmv_pdir_entry(i, j);
  1079b8:	53                   	push   %ebx
        for (j = 0; j < 1024; j++) {
  1079b9:	83 c3 01             	add    $0x1,%ebx
                rmv_pdir_entry(i, j);
  1079bc:	56                   	push   %esi
  1079bd:	e8 be f9 ff ff       	call   107380 <rmv_pdir_entry>
        for (j = 0; j < 1024; j++) {
  1079c2:	58                   	pop    %eax
  1079c3:	5a                   	pop    %edx
            if (j < VM_USERLO_PDE || j >= VM_USERHI_PDE)
  1079c4:	8d 83 00 ff ff ff    	lea    -0x100(%ebx),%eax
  1079ca:	3d bf 02 00 00       	cmp    $0x2bf,%eax
  1079cf:	76 e7                	jbe    1079b8 <pdir_init+0x18>
                set_pdir_entry_identity(i, j);
  1079d1:	53                   	push   %ebx
        for (j = 0; j < 1024; j++) {
  1079d2:	83 c3 01             	add    $0x1,%ebx
                set_pdir_entry_identity(i, j);
  1079d5:	56                   	push   %esi
  1079d6:	e8 85 f9 ff ff       	call   107360 <set_pdir_entry_identity>
        for (j = 0; j < 1024; j++) {
  1079db:	59                   	pop    %ecx
  1079dc:	58                   	pop    %eax
  1079dd:	81 fb 00 04 00 00    	cmp    $0x400,%ebx
  1079e3:	75 df                	jne    1079c4 <pdir_init+0x24>
    for (i = 0; i < NUM_IDS; i++) {
  1079e5:	83 c6 01             	add    $0x1,%esi
  1079e8:	83 fe 40             	cmp    $0x40,%esi
  1079eb:	75 c1                	jne    1079ae <pdir_init+0xe>
        }
    }
}
  1079ed:	5b                   	pop    %ebx
  1079ee:	5e                   	pop    %esi
  1079ef:	c3                   	ret

001079f0 <alloc_ptbl>:
 * and clears (set to 0) all page table entries for this newly mapped page table.
 * It returns the page index of the newly allocated physical page.
 * In the case when there's no physical page available, it returns 0.
 */
unsigned int alloc_ptbl(unsigned int proc_index, unsigned int vaddr)
{
  1079f0:	83 ec 10             	sub    $0x10,%esp
  1079f3:	89 74 24 04          	mov    %esi,0x4(%esp)
  1079f7:	8b 74 24 14          	mov    0x14(%esp),%esi
  1079fb:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
    unsigned int page_index;
    unsigned int i;
    unsigned int pde_index = vaddr / PDIRSIZE;
    
    // Allocate a physical page for the page table
    page_index = container_alloc(proc_index);
  1079ff:	56                   	push   %esi
  107a00:	e8 fb f5 ff ff       	call   107000 <container_alloc>
    if (page_index == 0) {
  107a05:	5a                   	pop    %edx
    page_index = container_alloc(proc_index);
  107a06:	89 c5                	mov    %eax,%ebp
    if (page_index == 0) {
  107a08:	85 c0                	test   %eax,%eax
  107a0a:	75 0e                	jne    107a1a <alloc_ptbl+0x2a>
    for (i = 0; i < 1024; i++) {
        rmv_ptbl_entry(proc_index, pde_index, i);
    }
    
    return page_index;
}
  107a0c:	89 e8                	mov    %ebp,%eax
  107a0e:	8b 74 24 04          	mov    0x4(%esp),%esi
  107a12:	8b 6c 24 0c          	mov    0xc(%esp),%ebp
  107a16:	83 c4 10             	add    $0x10,%esp
  107a19:	c3                   	ret
  107a1a:	89 1c 24             	mov    %ebx,(%esp)
    for (i = 0; i < 1024; i++) {
  107a1d:	31 db                	xor    %ebx,%ebx
  107a1f:	89 7c 24 08          	mov    %edi,0x8(%esp)
    unsigned int pde_index = vaddr / PDIRSIZE;
  107a23:	8b 7c 24 18          	mov    0x18(%esp),%edi
    set_pdir_entry_by_va(proc_index, vaddr, page_index);
  107a27:	50                   	push   %eax
  107a28:	ff 74 24 1c          	push   0x1c(%esp)
    unsigned int pde_index = vaddr / PDIRSIZE;
  107a2c:	c1 ef 16             	shr    $0x16,%edi
    set_pdir_entry_by_va(proc_index, vaddr, page_index);
  107a2f:	56                   	push   %esi
  107a30:	e8 1b fd ff ff       	call   107750 <set_pdir_entry_by_va>
  107a35:	83 c4 0c             	add    $0xc,%esp
  107a38:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  107a3f:	00 
        rmv_ptbl_entry(proc_index, pde_index, i);
  107a40:	53                   	push   %ebx
    for (i = 0; i < 1024; i++) {
  107a41:	83 c3 01             	add    $0x1,%ebx
        rmv_ptbl_entry(proc_index, pde_index, i);
  107a44:	57                   	push   %edi
  107a45:	56                   	push   %esi
  107a46:	e8 d5 f9 ff ff       	call   107420 <rmv_ptbl_entry>
    for (i = 0; i < 1024; i++) {
  107a4b:	83 c4 0c             	add    $0xc,%esp
  107a4e:	81 fb 00 04 00 00    	cmp    $0x400,%ebx
  107a54:	75 ea                	jne    107a40 <alloc_ptbl+0x50>
}
  107a56:	89 e8                	mov    %ebp,%eax
  107a58:	8b 1c 24             	mov    (%esp),%ebx
  107a5b:	8b 7c 24 08          	mov    0x8(%esp),%edi
  107a5f:	8b 74 24 04          	mov    0x4(%esp),%esi
  107a63:	8b 6c 24 0c          	mov    0xc(%esp),%ebp
  107a67:	83 c4 10             	add    $0x10,%esp
  107a6a:	c3                   	ret
  107a6b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

00107a70 <free_ptbl>:

// Reverse operation of alloc_ptbl.
// Removes corresponding the page directory entry,
// and frees the page for the page table entries (with container_free).
void free_ptbl(unsigned int proc_index, unsigned int vaddr)
{
  107a70:	56                   	push   %esi
  107a71:	53                   	push   %ebx
  107a72:	83 ec 04             	sub    $0x4,%esp
  107a75:	8b 5c 24 10          	mov    0x10(%esp),%ebx
  107a79:	8b 74 24 14          	mov    0x14(%esp),%esi
    // TODO [Lab 3]
    unsigned int pde = get_pdir_entry_by_va(proc_index, vaddr);
  107a7d:	56                   	push   %esi
  107a7e:	53                   	push   %ebx
  107a7f:	e8 3c fc ff ff       	call   1076c0 <get_pdir_entry_by_va>
    if (pde != 0) {
  107a84:	5a                   	pop    %edx
  107a85:	59                   	pop    %ecx
  107a86:	85 c0                	test   %eax,%eax
  107a88:	75 06                	jne    107a90 <free_ptbl+0x20>
        rmv_pdir_entry_by_va(proc_index, vaddr);
        container_free(proc_index, pde >> 12);
    }
}
  107a8a:	83 c4 04             	add    $0x4,%esp
  107a8d:	5b                   	pop    %ebx
  107a8e:	5e                   	pop    %esi
  107a8f:	c3                   	ret
  107a90:	89 04 24             	mov    %eax,(%esp)
        rmv_pdir_entry_by_va(proc_index, vaddr);
  107a93:	56                   	push   %esi
  107a94:	53                   	push   %ebx
  107a95:	e8 76 fc ff ff       	call   107710 <rmv_pdir_entry_by_va>
        container_free(proc_index, pde >> 12);
  107a9a:	8b 44 24 08          	mov    0x8(%esp),%eax
  107a9e:	89 5c 24 18          	mov    %ebx,0x18(%esp)
  107aa2:	c1 e8 0c             	shr    $0xc,%eax
  107aa5:	89 44 24 1c          	mov    %eax,0x1c(%esp)
}
  107aa9:	83 c4 0c             	add    $0xc,%esp
  107aac:	5b                   	pop    %ebx
  107aad:	5e                   	pop    %esi
        container_free(proc_index, pde >> 12);
  107aae:	e9 bd f5 ff ff       	jmp    107070 <container_free>
  107ab3:	66 90                	xchg   %ax,%ax
  107ab5:	66 90                	xchg   %ax,%ax
  107ab7:	66 90                	xchg   %ax,%ax
  107ab9:	66 90                	xchg   %ax,%ax
  107abb:	66 90                	xchg   %ax,%ax
  107abd:	66 90                	xchg   %ax,%ax
  107abf:	90                   	nop

00107ac0 <MPTComm_test1>:
#include <pmm/MContainer/export.h>
#include <vmm/MPTOp/export.h>
#include "export.h"

int MPTComm_test1()
{
  107ac0:	53                   	push   %ebx
  107ac1:	b9 03 01 00 00       	mov    $0x103,%ecx
    unsigned int i;
    for (i = 0; i < 1024; i++) {
  107ac6:	31 d2                	xor    %edx,%edx
{
  107ac8:	83 ec 08             	sub    $0x8,%esp
  107acb:	eb 1c                	jmp    107ae9 <MPTComm_test1+0x29>
  107acd:	8d 76 00             	lea    0x0(%esi),%esi
  107ad0:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  107ad7:	00 
  107ad8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  107adf:	00 
    for (i = 0; i < 1024; i++) {
  107ae0:	83 c2 01             	add    $0x1,%edx
  107ae3:	81 c1 00 00 40 00    	add    $0x400000,%ecx
        if (i < 256 || i >= 960) {
  107ae9:	8d 82 00 ff ff ff    	lea    -0x100(%edx),%eax
  107aef:	3d bf 02 00 00       	cmp    $0x2bf,%eax
  107af4:	76 ea                	jbe    107ae0 <MPTComm_test1+0x20>
  107af6:	89 d0                	mov    %edx,%eax
  107af8:	89 4c 24 04          	mov    %ecx,0x4(%esp)
            if (get_ptbl_entry_by_va(10, i * 4096 * 1024) !=
  107afc:	c1 e0 16             	shl    $0x16,%eax
  107aff:	89 14 24             	mov    %edx,(%esp)
  107b02:	50                   	push   %eax
  107b03:	89 c3                	mov    %eax,%ebx
  107b05:	6a 0a                	push   $0xa
  107b07:	e8 74 fb ff ff       	call   107680 <get_ptbl_entry_by_va>
  107b0c:	5a                   	pop    %edx
  107b0d:	59                   	pop    %ecx
  107b0e:	8b 4c 24 04          	mov    0x4(%esp),%ecx
  107b12:	8b 14 24             	mov    (%esp),%edx
  107b15:	39 c8                	cmp    %ecx,%eax
  107b17:	75 29                	jne    107b42 <MPTComm_test1+0x82>
    for (i = 0; i < 1024; i++) {
  107b19:	83 c2 01             	add    $0x1,%edx
  107b1c:	81 fa 00 04 00 00    	cmp    $0x400,%edx
  107b22:	74 0c                	je     107b30 <MPTComm_test1+0x70>
  107b24:	81 c1 00 00 40 00    	add    $0x400000,%ecx
  107b2a:	eb bd                	jmp    107ae9 <MPTComm_test1+0x29>
  107b2c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
                        i * 4096 * 1024 + 259);
                return 1;
            }
        }
    }
    dprintf("test 1 passed.\n");
  107b30:	68 13 c9 10 00       	push   $0x10c913
  107b35:	e8 76 cf ff ff       	call   104ab0 <dprintf>
    return 0;
  107b3a:	58                   	pop    %eax
  107b3b:	31 c0                	xor    %eax,%eax
}
  107b3d:	83 c4 08             	add    $0x8,%esp
  107b40:	5b                   	pop    %ebx
  107b41:	c3                   	ret
                dprintf("test 1.1 failed (i = %d): (%d != %d)\n",
  107b42:	53                   	push   %ebx
  107b43:	6a 0a                	push   $0xa
  107b45:	e8 36 fb ff ff       	call   107680 <get_ptbl_entry_by_va>
  107b4a:	8b 4c 24 0c          	mov    0xc(%esp),%ecx
  107b4e:	51                   	push   %ecx
  107b4f:	50                   	push   %eax
  107b50:	8b 54 24 10          	mov    0x10(%esp),%edx
  107b54:	52                   	push   %edx
  107b55:	68 b8 d8 10 00       	push   $0x10d8b8
  107b5a:	e8 51 cf ff ff       	call   104ab0 <dprintf>
                return 1;
  107b5f:	83 c4 18             	add    $0x18,%esp
  107b62:	b8 01 00 00 00       	mov    $0x1,%eax
  107b67:	eb d4                	jmp    107b3d <MPTComm_test1+0x7d>
  107b69:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

00107b70 <MPTComm_test2>:

int MPTComm_test2()
{
    unsigned int vaddr = 300 * 4096 * 1024;
    container_split(0, 100);
  107b70:	6a 64                	push   $0x64
  107b72:	6a 00                	push   $0x0
  107b74:	e8 d7 f3 ff ff       	call   106f50 <container_split>
    alloc_ptbl(1, vaddr);
  107b79:	68 00 00 00 4b       	push   $0x4b000000
  107b7e:	6a 01                	push   $0x1
  107b80:	e8 6b fe ff ff       	call   1079f0 <alloc_ptbl>
    if (get_pdir_entry_by_va(1, vaddr) == 0) {
  107b85:	68 00 00 00 4b       	push   $0x4b000000
  107b8a:	6a 01                	push   $0x1
  107b8c:	e8 2f fb ff ff       	call   1076c0 <get_pdir_entry_by_va>
  107b91:	83 c4 18             	add    $0x18,%esp
  107b94:	85 c0                	test   %eax,%eax
  107b96:	74 68                	je     107c00 <MPTComm_test2+0x90>
        dprintf("test 2.1 failed: (%d == 0)\n", get_pdir_entry_by_va(1, vaddr));
        return 1;
    }
    if (get_ptbl_entry_by_va(1, vaddr) != 0) {
  107b98:	68 00 00 00 4b       	push   $0x4b000000
  107b9d:	6a 01                	push   $0x1
  107b9f:	e8 dc fa ff ff       	call   107680 <get_ptbl_entry_by_va>
  107ba4:	5a                   	pop    %edx
  107ba5:	59                   	pop    %ecx
  107ba6:	85 c0                	test   %eax,%eax
  107ba8:	75 36                	jne    107be0 <MPTComm_test2+0x70>
        dprintf("test 2.2 failed: (%d != 0)\n", get_ptbl_entry_by_va(1, vaddr));
        return 1;
    }
    free_ptbl(1, vaddr);
  107baa:	68 00 00 00 4b       	push   $0x4b000000
  107baf:	6a 01                	push   $0x1
  107bb1:	e8 ba fe ff ff       	call   107a70 <free_ptbl>
    if (get_pdir_entry_by_va(1, vaddr) != 0) {
  107bb6:	68 00 00 00 4b       	push   $0x4b000000
  107bbb:	6a 01                	push   $0x1
  107bbd:	e8 fe fa ff ff       	call   1076c0 <get_pdir_entry_by_va>
  107bc2:	83 c4 10             	add    $0x10,%esp
  107bc5:	85 c0                	test   %eax,%eax
  107bc7:	75 57                	jne    107c20 <MPTComm_test2+0xb0>
        dprintf("test 2.3 failed: (%d != 0)\n", get_pdir_entry_by_va(1, vaddr));
        return 1;
    }
    dprintf("test 2 passed.\n");
  107bc9:	68 23 c9 10 00       	push   $0x10c923
  107bce:	e8 dd ce ff ff       	call   104ab0 <dprintf>
    return 0;
  107bd3:	58                   	pop    %eax
  107bd4:	31 c0                	xor    %eax,%eax
}
  107bd6:	c3                   	ret
  107bd7:	90                   	nop
  107bd8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  107bdf:	00 
        dprintf("test 2.2 failed: (%d != 0)\n", get_ptbl_entry_by_va(1, vaddr));
  107be0:	68 00 00 00 4b       	push   $0x4b000000
  107be5:	6a 01                	push   $0x1
  107be7:	e8 94 fa ff ff       	call   107680 <get_ptbl_entry_by_va>
  107bec:	50                   	push   %eax
  107bed:	68 6f ca 10 00       	push   $0x10ca6f
  107bf2:	e8 b9 ce ff ff       	call   104ab0 <dprintf>
        return 1;
  107bf7:	83 c4 10             	add    $0x10,%esp
        return 1;
  107bfa:	b8 01 00 00 00       	mov    $0x1,%eax
  107bff:	c3                   	ret
        dprintf("test 2.1 failed: (%d == 0)\n", get_pdir_entry_by_va(1, vaddr));
  107c00:	68 00 00 00 4b       	push   $0x4b000000
  107c05:	6a 01                	push   $0x1
  107c07:	e8 b4 fa ff ff       	call   1076c0 <get_pdir_entry_by_va>
  107c0c:	50                   	push   %eax
  107c0d:	68 33 cb 10 00       	push   $0x10cb33
  107c12:	e8 99 ce ff ff       	call   104ab0 <dprintf>
        return 1;
  107c17:	83 c4 10             	add    $0x10,%esp
  107c1a:	b8 01 00 00 00       	mov    $0x1,%eax
  107c1f:	c3                   	ret
        dprintf("test 2.3 failed: (%d != 0)\n", get_pdir_entry_by_va(1, vaddr));
  107c20:	68 00 00 00 4b       	push   $0x4b000000
  107c25:	6a 01                	push   $0x1
  107c27:	e8 94 fa ff ff       	call   1076c0 <get_pdir_entry_by_va>
  107c2c:	50                   	push   %eax
  107c2d:	68 4f cb 10 00       	push   $0x10cb4f
  107c32:	e8 79 ce ff ff       	call   104ab0 <dprintf>
        return 1;
  107c37:	83 c4 10             	add    $0x10,%esp
        return 1;
  107c3a:	b8 01 00 00 00       	mov    $0x1,%eax
  107c3f:	c3                   	ret

00107c40 <MPTComm_test_own>:
int MPTComm_test_own()
{
    // TODO [Lab 3] (optional)
    // dprintf("own test passed.\n");
    return 0;
}
  107c40:	31 c0                	xor    %eax,%eax
  107c42:	c3                   	ret
  107c43:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  107c48:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  107c4f:	00 

00107c50 <test_MPTComm>:

int test_MPTComm()
{
  107c50:	53                   	push   %ebx
    return MPTComm_test1() + MPTComm_test2() + MPTComm_test_own();
  107c51:	e8 6a fe ff ff       	call   107ac0 <MPTComm_test1>
  107c56:	89 c3                	mov    %eax,%ebx
  107c58:	e8 13 ff ff ff       	call   107b70 <MPTComm_test2>
  107c5d:	01 d8                	add    %ebx,%eax
}
  107c5f:	5b                   	pop    %ebx
  107c60:	c3                   	ret
  107c61:	66 90                	xchg   %ax,%ax
  107c63:	66 90                	xchg   %ax,%ax
  107c65:	66 90                	xchg   %ax,%ax
  107c67:	66 90                	xchg   %ax,%ax
  107c69:	66 90                	xchg   %ax,%ax
  107c6b:	66 90                	xchg   %ax,%ax
  107c6d:	66 90                	xchg   %ax,%ax
  107c6f:	90                   	nop

00107c70 <pdir_init_kern>:
/**
 * Sets the entire page map for process 0 as the identity map.
 * Note that part of the task is already completed by pdir_init.
 */
void pdir_init_kern(unsigned int mbi_addr)
{
  107c70:	53                   	push   %ebx
    unsigned int i, j;

    pdir_init(mbi_addr);

    // TODO [Lab 3]
    for (i = VM_USERLO_PDE; i < VM_USERHI_PDE; i++)
  107c71:	bb 00 01 00 00       	mov    $0x100,%ebx
    pdir_init(mbi_addr);
  107c76:	ff 74 24 08          	push   0x8(%esp)
  107c7a:	e8 21 fd ff ff       	call   1079a0 <pdir_init>
  107c7f:	59                   	pop    %ecx
        set_pdir_entry_identity(0, i);
  107c80:	53                   	push   %ebx
    for (i = VM_USERLO_PDE; i < VM_USERHI_PDE; i++)
  107c81:	83 c3 01             	add    $0x1,%ebx
        set_pdir_entry_identity(0, i);
  107c84:	6a 00                	push   $0x0
  107c86:	e8 d5 f6 ff ff       	call   107360 <set_pdir_entry_identity>
    for (i = VM_USERLO_PDE; i < VM_USERHI_PDE; i++)
  107c8b:	58                   	pop    %eax
  107c8c:	5a                   	pop    %edx
  107c8d:	81 fb c0 03 00 00    	cmp    $0x3c0,%ebx
  107c93:	75 eb                	jne    107c80 <pdir_init_kern+0x10>
}
  107c95:	5b                   	pop    %ebx
  107c96:	c3                   	ret
  107c97:	90                   	nop
  107c98:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  107c9f:	00 

00107ca0 <map_page>:
 * otherwise, it returns the physical page index registered in the page directory,
 * (the return value of get_pdir_entry_by_va or alloc_ptbl).
 */
unsigned int map_page(unsigned int proc_index, unsigned int vaddr,
                      unsigned int page_index, unsigned int perm)
{
  107ca0:	56                   	push   %esi
  107ca1:	53                   	push   %ebx
  107ca2:	83 ec 04             	sub    $0x4,%esp
  107ca5:	8b 5c 24 10          	mov    0x10(%esp),%ebx
  107ca9:	8b 74 24 14          	mov    0x14(%esp),%esi
    // TODO [Lab 3]
    unsigned int pdi = get_pdir_entry_by_va(proc_index, vaddr);
  107cad:	56                   	push   %esi
  107cae:	53                   	push   %ebx
  107caf:	e8 0c fa ff ff       	call   1076c0 <get_pdir_entry_by_va>
    if (pdi == 0) {
  107cb4:	5a                   	pop    %edx
  107cb5:	59                   	pop    %ecx
  107cb6:	85 c0                	test   %eax,%eax
  107cb8:	75 1e                	jne    107cd8 <map_page+0x38>
        unsigned int pt = alloc_ptbl(proc_index, vaddr);
  107cba:	56                   	push   %esi
  107cbb:	53                   	push   %ebx
  107cbc:	e8 2f fd ff ff       	call   1079f0 <alloc_ptbl>
        if (pt == 0)
  107cc1:	5a                   	pop    %edx
  107cc2:	59                   	pop    %ecx
  107cc3:	85 c0                	test   %eax,%eax
  107cc5:	75 39                	jne    107d00 <map_page+0x60>
        set_ptbl_entry_by_va(proc_index, vaddr, page_index, perm);
        return pt;
    }
    set_ptbl_entry_by_va(proc_index, vaddr, page_index, perm);
    return pdi >> 12;
}
  107cc7:	83 c4 04             	add    $0x4,%esp
            return MagicNumber;
  107cca:	b8 01 00 10 00       	mov    $0x100001,%eax
}
  107ccf:	5b                   	pop    %ebx
  107cd0:	5e                   	pop    %esi
  107cd1:	c3                   	ret
  107cd2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  107cd8:	89 04 24             	mov    %eax,(%esp)
    set_ptbl_entry_by_va(proc_index, vaddr, page_index, perm);
  107cdb:	ff 74 24 1c          	push   0x1c(%esp)
  107cdf:	ff 74 24 1c          	push   0x1c(%esp)
  107ce3:	56                   	push   %esi
  107ce4:	53                   	push   %ebx
  107ce5:	e8 36 fa ff ff       	call   107720 <set_ptbl_entry_by_va>
    return pdi >> 12;
  107cea:	8b 44 24 10          	mov    0x10(%esp),%eax
  107cee:	83 c4 10             	add    $0x10,%esp
}
  107cf1:	83 c4 04             	add    $0x4,%esp
    return pdi >> 12;
  107cf4:	c1 e8 0c             	shr    $0xc,%eax
}
  107cf7:	5b                   	pop    %ebx
  107cf8:	5e                   	pop    %esi
  107cf9:	c3                   	ret
  107cfa:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
        set_ptbl_entry_by_va(proc_index, vaddr, page_index, perm);
  107d00:	ff 74 24 1c          	push   0x1c(%esp)
  107d04:	ff 74 24 1c          	push   0x1c(%esp)
  107d08:	56                   	push   %esi
  107d09:	53                   	push   %ebx
  107d0a:	89 44 24 10          	mov    %eax,0x10(%esp)
  107d0e:	e8 0d fa ff ff       	call   107720 <set_ptbl_entry_by_va>
        return pt;
  107d13:	83 c4 10             	add    $0x10,%esp
  107d16:	8b 04 24             	mov    (%esp),%eax
}
  107d19:	83 c4 04             	add    $0x4,%esp
  107d1c:	5b                   	pop    %ebx
  107d1d:	5e                   	pop    %esi
  107d1e:	c3                   	ret
  107d1f:	90                   	nop

00107d20 <unmap_page>:
 * Nothing should be done if the mapping no longer exists.
 * You do not need to unmap the page table from the page directory.
 * It should return the corresponding page table entry.
 */
unsigned int unmap_page(unsigned int proc_index, unsigned int vaddr)
{
  107d20:	83 ec 04             	sub    $0x4,%esp
    // TODO [Lab 3]
    unsigned int pte = get_ptbl_entry_by_va(proc_index, vaddr);
  107d23:	ff 74 24 0c          	push   0xc(%esp)
  107d27:	ff 74 24 0c          	push   0xc(%esp)
  107d2b:	e8 50 f9 ff ff       	call   107680 <get_ptbl_entry_by_va>
    
    // If the mapping exists, remove it
    if (pte != 0) {
  107d30:	59                   	pop    %ecx
  107d31:	5a                   	pop    %edx
  107d32:	85 c0                	test   %eax,%eax
  107d34:	75 0a                	jne    107d40 <unmap_page+0x20>
        rmv_ptbl_entry_by_va(proc_index, vaddr);
    }
    
    return pte;
}
  107d36:	83 c4 04             	add    $0x4,%esp
  107d39:	c3                   	ret
  107d3a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  107d40:	89 04 24             	mov    %eax,(%esp)
        rmv_ptbl_entry_by_va(proc_index, vaddr);
  107d43:	ff 74 24 0c          	push   0xc(%esp)
  107d47:	ff 74 24 0c          	push   0xc(%esp)
  107d4b:	e8 80 f9 ff ff       	call   1076d0 <rmv_ptbl_entry_by_va>
  107d50:	58                   	pop    %eax
  107d51:	5a                   	pop    %edx
  107d52:	8b 04 24             	mov    (%esp),%eax
}
  107d55:	83 c4 04             	add    $0x4,%esp
  107d58:	c3                   	ret
  107d59:	66 90                	xchg   %ax,%ax
  107d5b:	66 90                	xchg   %ax,%ax
  107d5d:	66 90                	xchg   %ax,%ax
  107d5f:	90                   	nop

00107d60 <MPTKern_test1>:
#include "export.h"

int MPTKern_test1()
{
    unsigned int vaddr = 4096 * 1024 * 300;
    container_split(0, 100);
  107d60:	6a 64                	push   $0x64
  107d62:	6a 00                	push   $0x0
  107d64:	e8 e7 f1 ff ff       	call   106f50 <container_split>
    if (get_ptbl_entry_by_va(1, vaddr) != 0) {
  107d69:	68 00 00 00 4b       	push   $0x4b000000
  107d6e:	6a 01                	push   $0x1
  107d70:	e8 0b f9 ff ff       	call   107680 <get_ptbl_entry_by_va>
  107d75:	83 c4 10             	add    $0x10,%esp
  107d78:	85 c0                	test   %eax,%eax
  107d7a:	0f 85 a0 00 00 00    	jne    107e20 <MPTKern_test1+0xc0>
        dprintf("test 1.1 failed: (%d != 0)\n", get_ptbl_entry_by_va(1, vaddr));
        return 1;
    }
    if (get_pdir_entry_by_va(1, vaddr) != 0) {
  107d80:	68 00 00 00 4b       	push   $0x4b000000
  107d85:	6a 01                	push   $0x1
  107d87:	e8 34 f9 ff ff       	call   1076c0 <get_pdir_entry_by_va>
  107d8c:	5a                   	pop    %edx
  107d8d:	59                   	pop    %ecx
  107d8e:	85 c0                	test   %eax,%eax
  107d90:	75 6e                	jne    107e00 <MPTKern_test1+0xa0>
        dprintf("test 1.2 failed: (%d != 0)\n", get_pdir_entry_by_va(1, vaddr));
        return 1;
    }
    map_page(1, vaddr, 100, 7);
  107d92:	6a 07                	push   $0x7
  107d94:	6a 64                	push   $0x64
  107d96:	68 00 00 00 4b       	push   $0x4b000000
  107d9b:	6a 01                	push   $0x1
  107d9d:	e8 fe fe ff ff       	call   107ca0 <map_page>
    if (get_ptbl_entry_by_va(1, vaddr) == 0) {
  107da2:	68 00 00 00 4b       	push   $0x4b000000
  107da7:	6a 01                	push   $0x1
  107da9:	e8 d2 f8 ff ff       	call   107680 <get_ptbl_entry_by_va>
  107dae:	83 c4 18             	add    $0x18,%esp
  107db1:	85 c0                	test   %eax,%eax
  107db3:	0f 84 a7 00 00 00    	je     107e60 <MPTKern_test1+0x100>
        dprintf("test 1.3 failed: (%d == 0)\n", get_ptbl_entry_by_va(1, vaddr));
        return 1;
    }
    if (get_pdir_entry_by_va(1, vaddr) == 0) {
  107db9:	68 00 00 00 4b       	push   $0x4b000000
  107dbe:	6a 01                	push   $0x1
  107dc0:	e8 fb f8 ff ff       	call   1076c0 <get_pdir_entry_by_va>
  107dc5:	5a                   	pop    %edx
  107dc6:	59                   	pop    %ecx
  107dc7:	85 c0                	test   %eax,%eax
  107dc9:	74 75                	je     107e40 <MPTKern_test1+0xe0>
        dprintf("test 1.4 failed: (%d == 0)\n", get_pdir_entry_by_va(1, vaddr));
        return 1;
    }
    unmap_page(1, vaddr);
  107dcb:	68 00 00 00 4b       	push   $0x4b000000
  107dd0:	6a 01                	push   $0x1
  107dd2:	e8 49 ff ff ff       	call   107d20 <unmap_page>
    if (get_ptbl_entry_by_va(1, vaddr) != 0) {
  107dd7:	68 00 00 00 4b       	push   $0x4b000000
  107ddc:	6a 01                	push   $0x1
  107dde:	e8 9d f8 ff ff       	call   107680 <get_ptbl_entry_by_va>
  107de3:	83 c4 10             	add    $0x10,%esp
  107de6:	85 c0                	test   %eax,%eax
  107de8:	0f 85 92 00 00 00    	jne    107e80 <MPTKern_test1+0x120>
        dprintf("test 1.5 failed: (%d != 0)\n", get_ptbl_entry_by_va(1, vaddr));
        return 1;
    }
    dprintf("test 1 passed.\n");
  107dee:	68 13 c9 10 00       	push   $0x10c913
  107df3:	e8 b8 cc ff ff       	call   104ab0 <dprintf>
    return 0;
  107df8:	58                   	pop    %eax
  107df9:	31 c0                	xor    %eax,%eax
}
  107dfb:	c3                   	ret
  107dfc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        dprintf("test 1.2 failed: (%d != 0)\n", get_pdir_entry_by_va(1, vaddr));
  107e00:	68 00 00 00 4b       	push   $0x4b000000
  107e05:	6a 01                	push   $0x1
  107e07:	e8 b4 f8 ff ff       	call   1076c0 <get_pdir_entry_by_va>
  107e0c:	50                   	push   %eax
  107e0d:	68 8b ca 10 00       	push   $0x10ca8b
  107e12:	e8 99 cc ff ff       	call   104ab0 <dprintf>
        return 1;
  107e17:	83 c4 10             	add    $0x10,%esp
        return 1;
  107e1a:	b8 01 00 00 00       	mov    $0x1,%eax
  107e1f:	c3                   	ret
        dprintf("test 1.1 failed: (%d != 0)\n", get_ptbl_entry_by_va(1, vaddr));
  107e20:	68 00 00 00 4b       	push   $0x4b000000
  107e25:	6a 01                	push   $0x1
  107e27:	e8 54 f8 ff ff       	call   107680 <get_ptbl_entry_by_va>
  107e2c:	50                   	push   %eax
  107e2d:	68 17 cb 10 00       	push   $0x10cb17
  107e32:	e8 79 cc ff ff       	call   104ab0 <dprintf>
        return 1;
  107e37:	83 c4 10             	add    $0x10,%esp
  107e3a:	b8 01 00 00 00       	mov    $0x1,%eax
  107e3f:	c3                   	ret
        dprintf("test 1.4 failed: (%d == 0)\n", get_pdir_entry_by_va(1, vaddr));
  107e40:	68 00 00 00 4b       	push   $0x4b000000
  107e45:	6a 01                	push   $0x1
  107e47:	e8 74 f8 ff ff       	call   1076c0 <get_pdir_entry_by_va>
  107e4c:	50                   	push   %eax
  107e4d:	68 c3 ca 10 00       	push   $0x10cac3
  107e52:	e8 59 cc ff ff       	call   104ab0 <dprintf>
        return 1;
  107e57:	83 c4 10             	add    $0x10,%esp
  107e5a:	eb be                	jmp    107e1a <MPTKern_test1+0xba>
  107e5c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        dprintf("test 1.3 failed: (%d == 0)\n", get_ptbl_entry_by_va(1, vaddr));
  107e60:	68 00 00 00 4b       	push   $0x4b000000
  107e65:	6a 01                	push   $0x1
  107e67:	e8 14 f8 ff ff       	call   107680 <get_ptbl_entry_by_va>
  107e6c:	50                   	push   %eax
  107e6d:	68 a7 ca 10 00       	push   $0x10caa7
  107e72:	e8 39 cc ff ff       	call   104ab0 <dprintf>
        return 1;
  107e77:	83 c4 10             	add    $0x10,%esp
        return 1;
  107e7a:	b8 01 00 00 00       	mov    $0x1,%eax
  107e7f:	c3                   	ret
        dprintf("test 1.5 failed: (%d != 0)\n", get_ptbl_entry_by_va(1, vaddr));
  107e80:	68 00 00 00 4b       	push   $0x4b000000
  107e85:	6a 01                	push   $0x1
  107e87:	e8 f4 f7 ff ff       	call   107680 <get_ptbl_entry_by_va>
  107e8c:	50                   	push   %eax
  107e8d:	68 df ca 10 00       	push   $0x10cadf
  107e92:	e8 19 cc ff ff       	call   104ab0 <dprintf>
        return 1;
  107e97:	83 c4 10             	add    $0x10,%esp
  107e9a:	e9 7b ff ff ff       	jmp    107e1a <MPTKern_test1+0xba>
  107e9f:	90                   	nop

00107ea0 <MPTKern_test2>:

int MPTKern_test2()
{
  107ea0:	56                   	push   %esi
  107ea1:	53                   	push   %ebx
  107ea2:	bb 03 00 00 40       	mov    $0x40000003,%ebx
  107ea7:	eb 15                	jmp    107ebe <MPTKern_test2+0x1e>
  107ea9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    unsigned int i;
    for (i = 256; i < 960; i++) {
  107eb0:	81 c3 00 00 40 00    	add    $0x400000,%ebx
  107eb6:	81 fb 03 00 00 f0    	cmp    $0xf0000003,%ebx
  107ebc:	74 32                	je     107ef0 <MPTKern_test2+0x50>
        if (get_ptbl_entry_by_va(0, i * 4096 * 1024L) !=
  107ebe:	8d 73 fd             	lea    -0x3(%ebx),%esi
  107ec1:	56                   	push   %esi
  107ec2:	6a 00                	push   $0x0
  107ec4:	e8 b7 f7 ff ff       	call   107680 <get_ptbl_entry_by_va>
  107ec9:	5a                   	pop    %edx
  107eca:	59                   	pop    %ecx
  107ecb:	39 d8                	cmp    %ebx,%eax
  107ecd:	74 e1                	je     107eb0 <MPTKern_test2+0x10>
            i * 4096 * 1024L + 3) {
            dprintf("test 2.1 failed (i = %d): (%d != %d)\n",
  107ecf:	56                   	push   %esi
  107ed0:	6a 00                	push   $0x0
  107ed2:	e8 a9 f7 ff ff       	call   107680 <get_ptbl_entry_by_va>
  107ed7:	53                   	push   %ebx
  107ed8:	50                   	push   %eax
  107ed9:	68 38 db 10 00       	push   $0x10db38
  107ede:	e8 cd cb ff ff       	call   104ab0 <dprintf>
                    get_ptbl_entry_by_va(0, i * 4096 * 1024L),
                    i * 4096 * 1024L + 3);
            return 1;
  107ee3:	83 c4 14             	add    $0x14,%esp
  107ee6:	b8 01 00 00 00       	mov    $0x1,%eax
        }
    }
    dprintf("test 2 passed.\n");
    return 0;
}
  107eeb:	5b                   	pop    %ebx
  107eec:	5e                   	pop    %esi
  107eed:	c3                   	ret
  107eee:	66 90                	xchg   %ax,%ax
    dprintf("test 2 passed.\n");
  107ef0:	68 23 c9 10 00       	push   $0x10c923
  107ef5:	e8 b6 cb ff ff       	call   104ab0 <dprintf>
    return 0;
  107efa:	58                   	pop    %eax
  107efb:	31 c0                	xor    %eax,%eax
}
  107efd:	5b                   	pop    %ebx
  107efe:	5e                   	pop    %esi
  107eff:	c3                   	ret

00107f00 <MPTKern_test_own>:
int MPTKern_test_own()
{
    // TODO [Lab 3] (optional)
    // dprintf("own test passed.\n");
    return 0;
}
  107f00:	31 c0                	xor    %eax,%eax
  107f02:	c3                   	ret
  107f03:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  107f08:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  107f0f:	00 

00107f10 <test_MPTKern>:

int test_MPTKern()
{
  107f10:	53                   	push   %ebx
    return MPTKern_test1() + MPTKern_test2() + MPTKern_test_own();
  107f11:	e8 4a fe ff ff       	call   107d60 <MPTKern_test1>
  107f16:	89 c3                	mov    %eax,%ebx
  107f18:	e8 83 ff ff ff       	call   107ea0 <MPTKern_test2>
  107f1d:	01 d8                	add    %ebx,%eax
}
  107f1f:	5b                   	pop    %ebx
  107f20:	c3                   	ret
  107f21:	66 90                	xchg   %ax,%ax
  107f23:	66 90                	xchg   %ax,%ax
  107f25:	66 90                	xchg   %ax,%ax
  107f27:	66 90                	xchg   %ax,%ax
  107f29:	66 90                	xchg   %ax,%ax
  107f2b:	66 90                	xchg   %ax,%ax
  107f2d:	66 90                	xchg   %ax,%ax
  107f2f:	90                   	nop

00107f30 <paging_init>:
 * Initializes the page structures, moves to the kernel page structure (0),
 * and turns on the paging.
 */
void paging_init(unsigned int mbi_addr)
{
    pdir_init_kern(mbi_addr);
  107f30:	ff 74 24 04          	push   0x4(%esp)
  107f34:	e8 37 fd ff ff       	call   107c70 <pdir_init_kern>
    set_pdir_base(0);
  107f39:	6a 00                	push   $0x0
  107f3b:	e8 c0 f3 ff ff       	call   107300 <set_pdir_base>
    enable_paging();
  107f40:	58                   	pop    %eax
  107f41:	5a                   	pop    %edx
  107f42:	e9 f9 90 ff ff       	jmp    101040 <enable_paging>
  107f47:	90                   	nop
  107f48:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  107f4f:	00 

00107f50 <paging_init_ap>:
}

void paging_init_ap(void)
{
    set_pdir_base(0);
  107f50:	6a 00                	push   $0x0
  107f52:	e8 a9 f3 ff ff       	call   107300 <set_pdir_base>
    enable_paging();
  107f57:	58                   	pop    %eax
  107f58:	e9 e3 90 ff ff       	jmp    101040 <enable_paging>
  107f5d:	66 90                	xchg   %ax,%ax
  107f5f:	90                   	nop

00107f60 <alloc_page>:
                        unsigned int perm)
{
    // TODO [Lab 3]
    unsigned int page_index;
    
    page_index = container_alloc(proc_index);
  107f60:	ff 74 24 04          	push   0x4(%esp)
  107f64:	e8 97 f0 ff ff       	call   107000 <container_alloc>
    if (page_index == 0) {
  107f69:	5a                   	pop    %edx
        return MagicNumber;
  107f6a:	ba 01 00 10 00       	mov    $0x100001,%edx
    if (page_index == 0) {
  107f6f:	85 c0                	test   %eax,%eax
  107f71:	74 17                	je     107f8a <alloc_page+0x2a>
    }

    return map_page(proc_index, vaddr, page_index, perm);
  107f73:	ff 74 24 0c          	push   0xc(%esp)
  107f77:	50                   	push   %eax
  107f78:	ff 74 24 10          	push   0x10(%esp)
  107f7c:	ff 74 24 10          	push   0x10(%esp)
  107f80:	e8 1b fd ff ff       	call   107ca0 <map_page>
  107f85:	83 c4 10             	add    $0x10,%esp
  107f88:	89 c2                	mov    %eax,%edx
}
  107f8a:	89 d0                	mov    %edx,%eax
  107f8c:	c3                   	ret
  107f8d:	8d 76 00             	lea    0x0(%esi),%esi

00107f90 <alloc_mem_quota>:
 * Designate some memory quota for the next child process.
 */
unsigned int alloc_mem_quota(unsigned int id, unsigned int quota)
{
    unsigned int child;
    child = container_split(id, quota);
  107f90:	e9 bb ef ff ff       	jmp    106f50 <container_split>
  107f95:	66 90                	xchg   %ax,%ax
  107f97:	66 90                	xchg   %ax,%ax
  107f99:	66 90                	xchg   %ax,%ax
  107f9b:	66 90                	xchg   %ax,%ax
  107f9d:	66 90                	xchg   %ax,%ax
  107f9f:	90                   	nop

00107fa0 <MPTNew_test1>:
#include "export.h"

int MPTNew_test1()
{
    unsigned int vaddr = 4096 * 1024 * 400;
    container_split(0, 100);
  107fa0:	6a 64                	push   $0x64
  107fa2:	6a 00                	push   $0x0
  107fa4:	e8 a7 ef ff ff       	call   106f50 <container_split>
    if (get_ptbl_entry_by_va(1, vaddr) != 0) {
  107fa9:	68 00 00 00 64       	push   $0x64000000
  107fae:	6a 01                	push   $0x1
  107fb0:	e8 cb f6 ff ff       	call   107680 <get_ptbl_entry_by_va>
  107fb5:	83 c4 10             	add    $0x10,%esp
  107fb8:	85 c0                	test   %eax,%eax
  107fba:	0f 85 80 00 00 00    	jne    108040 <MPTNew_test1+0xa0>
        dprintf("test 1.1 failed: (%d != 0)\n", get_ptbl_entry_by_va(1, vaddr));
        return 1;
    }
    if (get_pdir_entry_by_va(1, vaddr) != 0) {
  107fc0:	68 00 00 00 64       	push   $0x64000000
  107fc5:	6a 01                	push   $0x1
  107fc7:	e8 f4 f6 ff ff       	call   1076c0 <get_pdir_entry_by_va>
  107fcc:	5a                   	pop    %edx
  107fcd:	59                   	pop    %ecx
  107fce:	85 c0                	test   %eax,%eax
  107fd0:	75 4e                	jne    108020 <MPTNew_test1+0x80>
        dprintf("test 1.2 failed: (%d != 0)\n", get_pdir_entry_by_va(1, vaddr));
        return 1;
    }
    alloc_page(1, vaddr, 7);
  107fd2:	6a 07                	push   $0x7
  107fd4:	68 00 00 00 64       	push   $0x64000000
  107fd9:	6a 01                	push   $0x1
  107fdb:	e8 80 ff ff ff       	call   107f60 <alloc_page>
    if (get_ptbl_entry_by_va(1, vaddr) == 0) {
  107fe0:	68 00 00 00 64       	push   $0x64000000
  107fe5:	6a 01                	push   $0x1
  107fe7:	e8 94 f6 ff ff       	call   107680 <get_ptbl_entry_by_va>
  107fec:	83 c4 14             	add    $0x14,%esp
  107fef:	85 c0                	test   %eax,%eax
  107ff1:	0f 84 89 00 00 00    	je     108080 <MPTNew_test1+0xe0>
        dprintf("test 1.3 failed: (%d == 0)\n", get_ptbl_entry_by_va(1, vaddr));
        return 1;
    }
    if (get_pdir_entry_by_va(1, vaddr) == 0) {
  107ff7:	68 00 00 00 64       	push   $0x64000000
  107ffc:	6a 01                	push   $0x1
  107ffe:	e8 bd f6 ff ff       	call   1076c0 <get_pdir_entry_by_va>
  108003:	5a                   	pop    %edx
  108004:	59                   	pop    %ecx
  108005:	85 c0                	test   %eax,%eax
  108007:	74 57                	je     108060 <MPTNew_test1+0xc0>
        dprintf("test 1.4 failed: (%d == 0)\n", get_pdir_entry_by_va(1, vaddr));
        return 1;
    }
    dprintf("test 1 passed.\n");
  108009:	68 13 c9 10 00       	push   $0x10c913
  10800e:	e8 9d ca ff ff       	call   104ab0 <dprintf>
    return 0;
  108013:	58                   	pop    %eax
  108014:	31 c0                	xor    %eax,%eax
}
  108016:	c3                   	ret
  108017:	90                   	nop
  108018:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10801f:	00 
        dprintf("test 1.2 failed: (%d != 0)\n", get_pdir_entry_by_va(1, vaddr));
  108020:	68 00 00 00 64       	push   $0x64000000
  108025:	6a 01                	push   $0x1
  108027:	e8 94 f6 ff ff       	call   1076c0 <get_pdir_entry_by_va>
  10802c:	50                   	push   %eax
  10802d:	68 8b ca 10 00       	push   $0x10ca8b
  108032:	e8 79 ca ff ff       	call   104ab0 <dprintf>
        return 1;
  108037:	83 c4 10             	add    $0x10,%esp
        return 1;
  10803a:	b8 01 00 00 00       	mov    $0x1,%eax
  10803f:	c3                   	ret
        dprintf("test 1.1 failed: (%d != 0)\n", get_ptbl_entry_by_va(1, vaddr));
  108040:	68 00 00 00 64       	push   $0x64000000
  108045:	6a 01                	push   $0x1
  108047:	e8 34 f6 ff ff       	call   107680 <get_ptbl_entry_by_va>
  10804c:	50                   	push   %eax
  10804d:	68 17 cb 10 00       	push   $0x10cb17
  108052:	e8 59 ca ff ff       	call   104ab0 <dprintf>
        return 1;
  108057:	83 c4 10             	add    $0x10,%esp
  10805a:	b8 01 00 00 00       	mov    $0x1,%eax
  10805f:	c3                   	ret
        dprintf("test 1.4 failed: (%d == 0)\n", get_pdir_entry_by_va(1, vaddr));
  108060:	68 00 00 00 64       	push   $0x64000000
  108065:	6a 01                	push   $0x1
  108067:	e8 54 f6 ff ff       	call   1076c0 <get_pdir_entry_by_va>
  10806c:	50                   	push   %eax
  10806d:	68 c3 ca 10 00       	push   $0x10cac3
  108072:	e8 39 ca ff ff       	call   104ab0 <dprintf>
        return 1;
  108077:	83 c4 10             	add    $0x10,%esp
  10807a:	eb be                	jmp    10803a <MPTNew_test1+0x9a>
  10807c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        dprintf("test 1.3 failed: (%d == 0)\n", get_ptbl_entry_by_va(1, vaddr));
  108080:	68 00 00 00 64       	push   $0x64000000
  108085:	6a 01                	push   $0x1
  108087:	e8 f4 f5 ff ff       	call   107680 <get_ptbl_entry_by_va>
  10808c:	50                   	push   %eax
  10808d:	68 a7 ca 10 00       	push   $0x10caa7
  108092:	e8 19 ca ff ff       	call   104ab0 <dprintf>
        return 1;
  108097:	83 c4 10             	add    $0x10,%esp
        return 1;
  10809a:	b8 01 00 00 00       	mov    $0x1,%eax
  10809f:	c3                   	ret

001080a0 <MPTNew_test_own>:
int MPTNew_test_own()
{
    // TODO [Lab 3] (optional)
    // dprintf("own test passed.\n");
    return 0;
}
  1080a0:	31 c0                	xor    %eax,%eax
  1080a2:	c3                   	ret
  1080a3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  1080a8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1080af:	00 

001080b0 <test_MPTNew>:

int test_MPTNew()
{
    return MPTNew_test1() + MPTNew_test_own();
  1080b0:	e9 eb fe ff ff       	jmp    107fa0 <MPTNew_test1>
  1080b5:	66 90                	xchg   %ax,%ax
  1080b7:	66 90                	xchg   %ax,%ax
  1080b9:	66 90                	xchg   %ax,%ax
  1080bb:	66 90                	xchg   %ax,%ax
  1080bd:	66 90                	xchg   %ax,%ax
  1080bf:	90                   	nop

001080c0 <kctx_set_esp>:

// Memory to save the NUM_IDS kernel thread states.
struct kctx kctx_pool[NUM_IDS];

void kctx_set_esp(unsigned int pid, void *esp)
{
  1080c0:	8b 44 24 04          	mov    0x4(%esp),%eax
    kctx_pool[pid].esp = esp;
  1080c4:	8b 54 24 08          	mov    0x8(%esp),%edx
  1080c8:	8d 04 40             	lea    (%eax,%eax,2),%eax
  1080cb:	89 14 c5 00 c0 dd 00 	mov    %edx,0xddc000(,%eax,8)
}
  1080d2:	c3                   	ret
  1080d3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  1080d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1080df:	00 

001080e0 <kctx_set_eip>:

void kctx_set_eip(unsigned int pid, void *eip)
{
  1080e0:	8b 44 24 04          	mov    0x4(%esp),%eax
    kctx_pool[pid].eip = eip;
  1080e4:	8b 54 24 08          	mov    0x8(%esp),%edx
  1080e8:	8d 04 40             	lea    (%eax,%eax,2),%eax
  1080eb:	89 14 c5 14 c0 dd 00 	mov    %edx,0xddc014(,%eax,8)
}
  1080f2:	c3                   	ret
  1080f3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  1080f8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1080ff:	00 

00108100 <kctx_switch>:
/**
 * Saves the states for thread # [from_pid] and restores the states
 * for thread # [to_pid].
 */
void kctx_switch(unsigned int from_pid, unsigned int to_pid)
{
  108100:	8b 44 24 04          	mov    0x4(%esp),%eax
  108104:	8b 54 24 08          	mov    0x8(%esp),%edx
    cswitch(&kctx_pool[from_pid], &kctx_pool[to_pid]);
  108108:	8d 04 40             	lea    (%eax,%eax,2),%eax
  10810b:	8d 14 52             	lea    (%edx,%edx,2),%edx
  10810e:	8d 14 d5 00 c0 dd 00 	lea    0xddc000(,%edx,8),%edx
  108115:	8d 04 c5 00 c0 dd 00 	lea    0xddc000(,%eax,8),%eax
  10811c:	89 54 24 08          	mov    %edx,0x8(%esp)
  108120:	89 44 24 04          	mov    %eax,0x4(%esp)
  108124:	e9 00 00 00 00       	jmp    108129 <cswitch>

00108129 <cswitch>:
/*
 * void cswitch(struct kctx *from, struct kctx *to);
 */
	.globl cswitch
cswitch:
	movl	4(%esp), %eax	/* %eax <- from */
  108129:	8b 44 24 04          	mov    0x4(%esp),%eax
	movl	8(%esp), %edx	/* %edx <- to */
  10812d:	8b 54 24 08          	mov    0x8(%esp),%edx

	/* save the old kernel context */
	movl	0(%esp), %ecx
  108131:	8b 0c 24             	mov    (%esp),%ecx
	movl	%ecx, 20(%eax)
  108134:	89 48 14             	mov    %ecx,0x14(%eax)
	movl	%ebp, 16(%eax)
  108137:	89 68 10             	mov    %ebp,0x10(%eax)
	movl	%ebx, 12(%eax)
  10813a:	89 58 0c             	mov    %ebx,0xc(%eax)
	movl	%esi, 8(%eax)
  10813d:	89 70 08             	mov    %esi,0x8(%eax)
	movl	%edi, 4(%eax)
  108140:	89 78 04             	mov    %edi,0x4(%eax)
	movl	%esp, 0(%eax)
  108143:	89 20                	mov    %esp,(%eax)

	/* load the new kernel context */
	movl	0(%edx), %esp
  108145:	8b 22                	mov    (%edx),%esp
	movl	4(%edx), %edi
  108147:	8b 7a 04             	mov    0x4(%edx),%edi
	movl	8(%edx), %esi
  10814a:	8b 72 08             	mov    0x8(%edx),%esi
	movl	12(%edx), %ebx
  10814d:	8b 5a 0c             	mov    0xc(%edx),%ebx
	movl	16(%edx), %ebp
  108150:	8b 6a 10             	mov    0x10(%edx),%ebp
	movl	20(%edx), %ecx
  108153:	8b 4a 14             	mov    0x14(%edx),%ecx
	movl	%ecx, 0(%esp)
  108156:	89 0c 24             	mov    %ecx,(%esp)

	xor	%eax, %eax
  108159:	31 c0                	xor    %eax,%eax
	ret
  10815b:	c3                   	ret
  10815c:	66 90                	xchg   %ax,%ax
  10815e:	66 90                	xchg   %ax,%ax

00108160 <kctx_new>:
 */
unsigned int kctx_new(void *entry, unsigned int id, unsigned int quota)
{
    // TODO [Lab 4]
    return 0;
}
  108160:	31 c0                	xor    %eax,%eax
  108162:	c3                   	ret
  108163:	66 90                	xchg   %ax,%ax
  108165:	66 90                	xchg   %ax,%ax
  108167:	66 90                	xchg   %ax,%ax
  108169:	66 90                	xchg   %ax,%ax
  10816b:	66 90                	xchg   %ax,%ax
  10816d:	66 90                	xchg   %ax,%ax
  10816f:	90                   	nop

00108170 <PKCtxNew_test1>:
    void *eip;
} kctx;
extern kctx kctx_pool[NUM_IDS];

int PKCtxNew_test1()
{
  108170:	53                   	push   %ebx
    void *dummy_addr = (void *) 0;
    unsigned int chid = kctx_new(dummy_addr, 0, 1000);
  108171:	68 e8 03 00 00       	push   $0x3e8
  108176:	6a 00                	push   $0x0
  108178:	6a 00                	push   $0x0
  10817a:	e8 e1 ff ff ff       	call   108160 <kctx_new>
    if (container_get_quota(chid) != 1000) {
  10817f:	50                   	push   %eax
    unsigned int chid = kctx_new(dummy_addr, 0, 1000);
  108180:	89 c3                	mov    %eax,%ebx
    if (container_get_quota(chid) != 1000) {
  108182:	e8 79 ed ff ff       	call   106f00 <container_get_quota>
  108187:	83 c4 10             	add    $0x10,%esp
  10818a:	3d e8 03 00 00       	cmp    $0x3e8,%eax
  10818f:	75 3f                	jne    1081d0 <PKCtxNew_test1+0x60>
        dprintf("test 1.1 failed: (%d != 1000)\n", container_get_quota(chid));
        return 1;
    }
    if (kctx_pool[chid].eip != dummy_addr) {
  108191:	8d 04 5b             	lea    (%ebx,%ebx,2),%eax
  108194:	8b 04 c5 14 c0 dd 00 	mov    0xddc014(,%eax,8),%eax
  10819b:	85 c0                	test   %eax,%eax
  10819d:	74 21                	je     1081c0 <PKCtxNew_test1+0x50>
        dprintf("test 1.2 failed: (%d != %d)\n", kctx_pool[chid].eip, dummy_addr);
  10819f:	6a 00                	push   $0x0
  1081a1:	50                   	push   %eax
  1081a2:	68 52 ca 10 00       	push   $0x10ca52
  1081a7:	e8 04 c9 ff ff       	call   104ab0 <dprintf>
        return 1;
  1081ac:	83 c4 0c             	add    $0xc,%esp
        return 1;
  1081af:	b8 01 00 00 00       	mov    $0x1,%eax
    }
    dprintf("test 1 passed.\n");
    return 0;
}
  1081b4:	5b                   	pop    %ebx
  1081b5:	c3                   	ret
  1081b6:	66 90                	xchg   %ax,%ax
  1081b8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1081bf:	00 
    dprintf("test 1 passed.\n");
  1081c0:	68 13 c9 10 00       	push   $0x10c913
  1081c5:	e8 e6 c8 ff ff       	call   104ab0 <dprintf>
    return 0;
  1081ca:	58                   	pop    %eax
  1081cb:	31 c0                	xor    %eax,%eax
}
  1081cd:	5b                   	pop    %ebx
  1081ce:	c3                   	ret
  1081cf:	90                   	nop
        dprintf("test 1.1 failed: (%d != 1000)\n", container_get_quota(chid));
  1081d0:	53                   	push   %ebx
  1081d1:	e8 2a ed ff ff       	call   106f00 <container_get_quota>
  1081d6:	50                   	push   %eax
  1081d7:	68 60 db 10 00       	push   $0x10db60
  1081dc:	e8 cf c8 ff ff       	call   104ab0 <dprintf>
        return 1;
  1081e1:	83 c4 0c             	add    $0xc,%esp
  1081e4:	eb c9                	jmp    1081af <PKCtxNew_test1+0x3f>
  1081e6:	66 90                	xchg   %ax,%ax
  1081e8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1081ef:	00 

001081f0 <PKCtxNew_test_own>:
int PKCtxNew_test_own()
{
    // TODO [Lab 4] (optional)
    // dprintf("own test passed.\n");
    return 0;
}
  1081f0:	31 c0                	xor    %eax,%eax
  1081f2:	c3                   	ret
  1081f3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  1081f8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1081ff:	00 

00108200 <test_PKCtxNew>:

int test_PKCtxNew()
{
    return PKCtxNew_test1() + PKCtxNew_test_own();
  108200:	e9 6b ff ff ff       	jmp    108170 <PKCtxNew_test1>
  108205:	66 90                	xchg   %ax,%ax
  108207:	66 90                	xchg   %ax,%ax
  108209:	66 90                	xchg   %ax,%ax
  10820b:	66 90                	xchg   %ax,%ax
  10820d:	66 90                	xchg   %ax,%ax
  10820f:	90                   	nop

00108210 <tcb_get_state>:

struct TCB TCBPool[NUM_IDS];

unsigned int tcb_get_state(unsigned int pid)
{
    return TCBPool[pid].state;
  108210:	6b 44 24 04 58       	imul   $0x58,0x4(%esp),%eax
  108215:	8b 80 00 c6 dd 00    	mov    0xddc600(%eax),%eax
}
  10821b:	c3                   	ret
  10821c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

00108220 <tcb_set_state>:

void tcb_set_state(unsigned int pid, unsigned int state)
{
    TCBPool[pid].state = state;
  108220:	6b 44 24 04 58       	imul   $0x58,0x4(%esp),%eax
  108225:	8b 54 24 08          	mov    0x8(%esp),%edx
  108229:	89 90 00 c6 dd 00    	mov    %edx,0xddc600(%eax)
}
  10822f:	c3                   	ret

00108230 <tcb_get_cpu>:

unsigned int tcb_get_cpu(unsigned int pid)
{
    return TCBPool[pid].cpuid;
  108230:	6b 44 24 04 58       	imul   $0x58,0x4(%esp),%eax
  108235:	8b 80 04 c6 dd 00    	mov    0xddc604(%eax),%eax
}
  10823b:	c3                   	ret
  10823c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

00108240 <tcb_set_cpu>:

void tcb_set_cpu(unsigned int pid, unsigned int cpu)
{
    TCBPool[pid].cpuid = cpu;
  108240:	6b 44 24 04 58       	imul   $0x58,0x4(%esp),%eax
  108245:	8b 54 24 08          	mov    0x8(%esp),%edx
  108249:	89 90 04 c6 dd 00    	mov    %edx,0xddc604(%eax)
}
  10824f:	c3                   	ret

00108250 <tcb_get_prev>:

unsigned int tcb_get_prev(unsigned int pid)
{
    return TCBPool[pid].prev;
  108250:	6b 44 24 04 58       	imul   $0x58,0x4(%esp),%eax
  108255:	8b 80 08 c6 dd 00    	mov    0xddc608(%eax),%eax
}
  10825b:	c3                   	ret
  10825c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

00108260 <tcb_set_prev>:

void tcb_set_prev(unsigned int pid, unsigned int prev_pid)
{
    TCBPool[pid].prev = prev_pid;
  108260:	6b 44 24 04 58       	imul   $0x58,0x4(%esp),%eax
  108265:	8b 54 24 08          	mov    0x8(%esp),%edx
  108269:	89 90 08 c6 dd 00    	mov    %edx,0xddc608(%eax)
}
  10826f:	c3                   	ret

00108270 <tcb_get_next>:

unsigned int tcb_get_next(unsigned int pid)
{
    return TCBPool[pid].next;
  108270:	6b 44 24 04 58       	imul   $0x58,0x4(%esp),%eax
  108275:	8b 80 0c c6 dd 00    	mov    0xddc60c(%eax),%eax
}
  10827b:	c3                   	ret
  10827c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

00108280 <tcb_set_next>:

void tcb_set_next(unsigned int pid, unsigned int next_pid)
{
    TCBPool[pid].next = next_pid;
  108280:	6b 44 24 04 58       	imul   $0x58,0x4(%esp),%eax
  108285:	8b 54 24 08          	mov    0x8(%esp),%edx
  108289:	89 90 0c c6 dd 00    	mov    %edx,0xddc60c(%eax)
}
  10828f:	c3                   	ret

00108290 <tcb_init_at_id>:

void tcb_init_at_id(unsigned int pid)
{
  108290:	53                   	push   %ebx
    TCBPool[pid].state = TSTATE_DEAD;
  108291:	6b 5c 24 08 58       	imul   $0x58,0x8(%esp),%ebx
  108296:	c7 83 00 c6 dd 00 03 	movl   $0x3,0xddc600(%ebx)
  10829d:	00 00 00 
    TCBPool[pid].cpuid = NUM_CPUS;
    TCBPool[pid].prev = NUM_IDS;
    TCBPool[pid].next = NUM_IDS;
    TCBPool[pid].channel = 0;
    memzero(TCBPool[pid].openfiles, sizeof *TCBPool[pid].openfiles);
  1082a0:	8d 83 14 c6 dd 00    	lea    0xddc614(%ebx),%eax
    TCBPool[pid].cpuid = NUM_CPUS;
  1082a6:	c7 83 04 c6 dd 00 08 	movl   $0x8,0xddc604(%ebx)
  1082ad:	00 00 00 
    TCBPool[pid].prev = NUM_IDS;
  1082b0:	c7 83 08 c6 dd 00 40 	movl   $0x40,0xddc608(%ebx)
  1082b7:	00 00 00 
    TCBPool[pid].next = NUM_IDS;
  1082ba:	c7 83 0c c6 dd 00 40 	movl   $0x40,0xddc60c(%ebx)
  1082c1:	00 00 00 
    TCBPool[pid].channel = 0;
  1082c4:	c7 83 10 c6 dd 00 00 	movl   $0x0,0xddc610(%ebx)
  1082cb:	00 00 00 
    memzero(TCBPool[pid].openfiles, sizeof *TCBPool[pid].openfiles);
  1082ce:	6a 04                	push   $0x4
  1082d0:	50                   	push   %eax
  1082d1:	e8 5a c3 ff ff       	call   104630 <memzero>
    TCBPool[pid].cwd = namei("/");
  1082d6:	68 6b cb 10 00       	push   $0x10cb6b
  1082db:	e8 50 2f 00 00       	call   10b230 <namei>
}
  1082e0:	83 c4 0c             	add    $0xc,%esp
    TCBPool[pid].cwd = namei("/");
  1082e3:	89 83 54 c6 dd 00    	mov    %eax,0xddc654(%ebx)
}
  1082e9:	5b                   	pop    %ebx
  1082ea:	c3                   	ret
  1082eb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

001082f0 <tcb_get_chan>:

void *tcb_get_chan(unsigned int pid)
{
    return TCBPool[pid].channel;
  1082f0:	6b 44 24 04 58       	imul   $0x58,0x4(%esp),%eax
  1082f5:	8b 80 10 c6 dd 00    	mov    0xddc610(%eax),%eax
}
  1082fb:	c3                   	ret
  1082fc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

00108300 <tcb_set_chan>:

void tcb_set_chan(unsigned int pid, void *chan)
{
    TCBPool[pid].channel = chan;
  108300:	6b 44 24 04 58       	imul   $0x58,0x4(%esp),%eax
  108305:	8b 54 24 08          	mov    0x8(%esp),%edx
  108309:	89 90 10 c6 dd 00    	mov    %edx,0xddc610(%eax)
}
  10830f:	c3                   	ret

00108310 <tcb_get_openfiles>:

struct file **tcb_get_openfiles(unsigned int pid)
{
    return TCBPool[pid].openfiles;
  108310:	6b 44 24 04 58       	imul   $0x58,0x4(%esp),%eax
  108315:	05 14 c6 dd 00       	add    $0xddc614,%eax
}
  10831a:	c3                   	ret
  10831b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

00108320 <tcb_set_openfiles>:

void tcb_set_openfiles(unsigned int pid, int fd, struct file *f)
{
    TCBPool[pid].openfiles[fd] = f;
  108320:	8b 54 24 0c          	mov    0xc(%esp),%edx
  108324:	6b 44 24 04 16       	imul   $0x16,0x4(%esp),%eax
  108329:	03 44 24 08          	add    0x8(%esp),%eax
  10832d:	89 14 85 14 c6 dd 00 	mov    %edx,0xddc614(,%eax,4)
}
  108334:	c3                   	ret
  108335:	8d 76 00             	lea    0x0(%esi),%esi
  108338:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10833f:	00 

00108340 <tcb_get_cwd>:

struct inode *tcb_get_cwd(unsigned int pid)
{
    return TCBPool[pid].cwd;
  108340:	6b 44 24 04 58       	imul   $0x58,0x4(%esp),%eax
  108345:	8b 80 54 c6 dd 00    	mov    0xddc654(%eax),%eax
}
  10834b:	c3                   	ret
  10834c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

00108350 <tcb_set_cwd>:

void tcb_set_cwd(unsigned int pid, struct inode *d)
{
    TCBPool[pid].cwd = d;
  108350:	6b 44 24 04 58       	imul   $0x58,0x4(%esp),%eax
  108355:	8b 54 24 08          	mov    0x8(%esp),%edx
  108359:	89 90 54 c6 dd 00    	mov    %edx,0xddc654(%eax)
}
  10835f:	c3                   	ret

00108360 <tcb_init>:
 */
void tcb_init(unsigned int mbi_addr)
{
    // TODO [Lab 4]: define your local variables here.

    paging_init(mbi_addr);
  108360:	e9 cb fb ff ff       	jmp    107f30 <paging_init>
  108365:	66 90                	xchg   %ax,%ax
  108367:	66 90                	xchg   %ax,%ax
  108369:	66 90                	xchg   %ax,%ax
  10836b:	66 90                	xchg   %ax,%ax
  10836d:	66 90                	xchg   %ax,%ax
  10836f:	90                   	nop

00108370 <PTCBInit_test1>:
#include <lib/thread.h>
#include <thread/PTCBIntro/export.h>
#include "export.h"

int PTCBInit_test1()
{
  108370:	83 ec 0c             	sub    $0xc,%esp
  108373:	89 1c 24             	mov    %ebx,(%esp)
    unsigned int i;
    for (i = 1; i < NUM_IDS; i++) {
  108376:	bb 01 00 00 00       	mov    $0x1,%ebx
  10837b:	eb 23                	jmp    1083a0 <PTCBInit_test1+0x30>
  10837d:	8d 76 00             	lea    0x0(%esi),%esi
        if (tcb_get_state(i) != TSTATE_DEAD || tcb_get_prev(i) != NUM_IDS
  108380:	53                   	push   %ebx
  108381:	e8 ca fe ff ff       	call   108250 <tcb_get_prev>
  108386:	59                   	pop    %ecx
  108387:	83 f8 40             	cmp    $0x40,%eax
  10838a:	75 20                	jne    1083ac <PTCBInit_test1+0x3c>
            || tcb_get_next(i) != NUM_IDS) {
  10838c:	53                   	push   %ebx
  10838d:	e8 de fe ff ff       	call   108270 <tcb_get_next>
  108392:	5a                   	pop    %edx
  108393:	83 f8 40             	cmp    $0x40,%eax
  108396:	75 14                	jne    1083ac <PTCBInit_test1+0x3c>
    for (i = 1; i < NUM_IDS; i++) {
  108398:	83 c3 01             	add    $0x1,%ebx
  10839b:	83 fb 40             	cmp    $0x40,%ebx
  10839e:	74 58                	je     1083f8 <PTCBInit_test1+0x88>
        if (tcb_get_state(i) != TSTATE_DEAD || tcb_get_prev(i) != NUM_IDS
  1083a0:	53                   	push   %ebx
  1083a1:	e8 6a fe ff ff       	call   108210 <tcb_get_state>
  1083a6:	5a                   	pop    %edx
  1083a7:	83 f8 03             	cmp    $0x3,%eax
  1083aa:	74 d4                	je     108380 <PTCBInit_test1+0x10>
  1083ac:	89 74 24 04          	mov    %esi,0x4(%esp)
  1083b0:	89 7c 24 08          	mov    %edi,0x8(%esp)
            dprintf("test 1.1 failed (i = %d): "
  1083b4:	53                   	push   %ebx
  1083b5:	e8 b6 fe ff ff       	call   108270 <tcb_get_next>
  1083ba:	53                   	push   %ebx
  1083bb:	89 c7                	mov    %eax,%edi
  1083bd:	e8 8e fe ff ff       	call   108250 <tcb_get_prev>
  1083c2:	53                   	push   %ebx
  1083c3:	89 c6                	mov    %eax,%esi
  1083c5:	e8 46 fe ff ff       	call   108210 <tcb_get_state>
  1083ca:	6a 40                	push   $0x40
  1083cc:	57                   	push   %edi
  1083cd:	6a 40                	push   $0x40
  1083cf:	56                   	push   %esi
  1083d0:	6a 03                	push   $0x3
  1083d2:	50                   	push   %eax
  1083d3:	53                   	push   %ebx
  1083d4:	68 80 db 10 00       	push   $0x10db80
  1083d9:	e8 d2 c6 ff ff       	call   104ab0 <dprintf>
                    "(%d != %d || %d != %d || %d != %d)\n",
                    i, tcb_get_state(i), TSTATE_DEAD,
                    tcb_get_prev(i), NUM_IDS,
                    tcb_get_next(i), NUM_IDS);
            return 1;
  1083de:	83 c4 2c             	add    $0x2c,%esp
  1083e1:	b8 01 00 00 00       	mov    $0x1,%eax
        }
    }
    dprintf("test 1 passed.\n");
    return 0;
}
  1083e6:	8b 1c 24             	mov    (%esp),%ebx
            return 1;
  1083e9:	8b 74 24 04          	mov    0x4(%esp),%esi
  1083ed:	8b 7c 24 08          	mov    0x8(%esp),%edi
}
  1083f1:	83 c4 0c             	add    $0xc,%esp
  1083f4:	c3                   	ret
  1083f5:	8d 76 00             	lea    0x0(%esi),%esi
    dprintf("test 1 passed.\n");
  1083f8:	68 13 c9 10 00       	push   $0x10c913
  1083fd:	e8 ae c6 ff ff       	call   104ab0 <dprintf>
    return 0;
  108402:	58                   	pop    %eax
  108403:	31 c0                	xor    %eax,%eax
}
  108405:	8b 1c 24             	mov    (%esp),%ebx
  108408:	83 c4 0c             	add    $0xc,%esp
  10840b:	c3                   	ret
  10840c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

00108410 <PTCBInit_test_own>:
int PTCBInit_test_own()
{
    // TODO [Lab 4] (optional)
    // dprintf("own test passed.\n");
    return 0;
}
  108410:	31 c0                	xor    %eax,%eax
  108412:	c3                   	ret
  108413:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  108418:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10841f:	00 

00108420 <test_PTCBInit>:

int test_PTCBInit()
{
    return PTCBInit_test1() + PTCBInit_test_own();
  108420:	e9 4b ff ff ff       	jmp    108370 <PTCBInit_test1>
  108425:	66 90                	xchg   %ax,%ax
  108427:	66 90                	xchg   %ax,%ax
  108429:	66 90                	xchg   %ax,%ax
  10842b:	66 90                	xchg   %ax,%ax
  10842d:	66 90                	xchg   %ax,%ax
  10842f:	90                   	nop

00108430 <tqueue_get_head>:
 */
struct TQueue TQueuePool[NUM_IDS + NUM_CPUS];

unsigned int tqueue_get_head(unsigned int chid)
{
    return TQueuePool[chid].head;
  108430:	8b 44 24 04          	mov    0x4(%esp),%eax
  108434:	8b 04 c5 60 dc dd 00 	mov    0xdddc60(,%eax,8),%eax
}
  10843b:	c3                   	ret
  10843c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

00108440 <tqueue_set_head>:

void tqueue_set_head(unsigned int chid, unsigned int head)
{
    TQueuePool[chid].head = head;
  108440:	8b 44 24 04          	mov    0x4(%esp),%eax
  108444:	8b 54 24 08          	mov    0x8(%esp),%edx
  108448:	89 14 c5 60 dc dd 00 	mov    %edx,0xdddc60(,%eax,8)
}
  10844f:	c3                   	ret

00108450 <tqueue_get_tail>:

unsigned int tqueue_get_tail(unsigned int chid)
{
    return TQueuePool[chid].tail;
  108450:	8b 44 24 04          	mov    0x4(%esp),%eax
  108454:	8b 04 c5 64 dc dd 00 	mov    0xdddc64(,%eax,8),%eax
}
  10845b:	c3                   	ret
  10845c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

00108460 <tqueue_set_tail>:

void tqueue_set_tail(unsigned int chid, unsigned int tail)
{
    TQueuePool[chid].tail = tail;
  108460:	8b 44 24 04          	mov    0x4(%esp),%eax
  108464:	8b 54 24 08          	mov    0x8(%esp),%edx
  108468:	89 14 c5 64 dc dd 00 	mov    %edx,0xdddc64(,%eax,8)
}
  10846f:	c3                   	ret

00108470 <tqueue_init_at_id>:

void tqueue_init_at_id(unsigned int chid)
{
  108470:	8b 44 24 04          	mov    0x4(%esp),%eax
    TQueuePool[chid].head = NUM_IDS;
  108474:	c7 04 c5 60 dc dd 00 	movl   $0x40,0xdddc60(,%eax,8)
  10847b:	40 00 00 00 
    TQueuePool[chid].tail = NUM_IDS;
  10847f:	c7 04 c5 64 dc dd 00 	movl   $0x40,0xdddc64(,%eax,8)
  108486:	40 00 00 00 
}
  10848a:	c3                   	ret
  10848b:	66 90                	xchg   %ax,%ax
  10848d:	66 90                	xchg   %ax,%ax
  10848f:	90                   	nop

00108490 <tqueue_init>:
 */
void tqueue_init(unsigned int mbi_addr)
{
    // TODO [Lab 4]: define your local variables here.

    tcb_init(mbi_addr);
  108490:	e9 cb fe ff ff       	jmp    108360 <tcb_init>
  108495:	8d 76 00             	lea    0x0(%esi),%esi
  108498:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10849f:	00 

001084a0 <tqueue_enqueue>:
 * Hint: there are multiple cases in this function.
 */
void tqueue_enqueue(unsigned int chid, unsigned int pid)
{
    // TODO [Lab 4]
}
  1084a0:	c3                   	ret
  1084a1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  1084a8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1084af:	00 

001084b0 <tqueue_dequeue>:
 */
unsigned int tqueue_dequeue(unsigned int chid)
{
    // TODO [Lab 4]
    return 0;
}
  1084b0:	31 c0                	xor    %eax,%eax
  1084b2:	c3                   	ret
  1084b3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  1084b8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1084bf:	00 

001084c0 <tqueue_remove>:

/**
 * Removes the TCB #pid from the queue #chid.
 * Hint: there are many cases in this function.
 */
void tqueue_remove(unsigned int chid, unsigned int pid)
  1084c0:	c3                   	ret
  1084c1:	66 90                	xchg   %ax,%ax
  1084c3:	66 90                	xchg   %ax,%ax
  1084c5:	66 90                	xchg   %ax,%ax
  1084c7:	66 90                	xchg   %ax,%ax
  1084c9:	66 90                	xchg   %ax,%ax
  1084cb:	66 90                	xchg   %ax,%ax
  1084cd:	66 90                	xchg   %ax,%ax
  1084cf:	90                   	nop

001084d0 <PTQueueInit_test1>:
#include <thread/PTCBIntro/export.h>
#include <thread/PTQueueIntro/export.h>
#include "export.h"

int PTQueueInit_test1()
{
  1084d0:	83 ec 08             	sub    $0x8,%esp
  1084d3:	89 1c 24             	mov    %ebx,(%esp)
    unsigned int i;
    for (i = 0; i < NUM_IDS; i++) {
  1084d6:	31 db                	xor    %ebx,%ebx
  1084d8:	eb 1a                	jmp    1084f4 <PTQueueInit_test1+0x24>
  1084da:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
        if (tqueue_get_head(i) != NUM_IDS || tqueue_get_tail(i) != NUM_IDS) {
  1084e0:	53                   	push   %ebx
  1084e1:	e8 6a ff ff ff       	call   108450 <tqueue_get_tail>
  1084e6:	5a                   	pop    %edx
  1084e7:	83 f8 40             	cmp    $0x40,%eax
  1084ea:	75 14                	jne    108500 <PTQueueInit_test1+0x30>
    for (i = 0; i < NUM_IDS; i++) {
  1084ec:	83 c3 01             	add    $0x1,%ebx
  1084ef:	83 fb 40             	cmp    $0x40,%ebx
  1084f2:	74 4c                	je     108540 <PTQueueInit_test1+0x70>
        if (tqueue_get_head(i) != NUM_IDS || tqueue_get_tail(i) != NUM_IDS) {
  1084f4:	53                   	push   %ebx
  1084f5:	e8 36 ff ff ff       	call   108430 <tqueue_get_head>
  1084fa:	59                   	pop    %ecx
  1084fb:	83 f8 40             	cmp    $0x40,%eax
  1084fe:	74 e0                	je     1084e0 <PTQueueInit_test1+0x10>
  108500:	89 74 24 04          	mov    %esi,0x4(%esp)
            dprintf("test 1.1 failed (i = %d): "
  108504:	53                   	push   %ebx
  108505:	e8 46 ff ff ff       	call   108450 <tqueue_get_tail>
  10850a:	53                   	push   %ebx
  10850b:	89 c6                	mov    %eax,%esi
  10850d:	e8 1e ff ff ff       	call   108430 <tqueue_get_head>
  108512:	6a 40                	push   $0x40
  108514:	56                   	push   %esi
  108515:	6a 40                	push   $0x40
  108517:	50                   	push   %eax
  108518:	53                   	push   %ebx
  108519:	68 c0 db 10 00       	push   $0x10dbc0
  10851e:	e8 8d c5 ff ff       	call   104ab0 <dprintf>
                    "(%d != %d || %d != %d)\n",
                    i, tqueue_get_head(i), NUM_IDS,
                    tqueue_get_tail(i), NUM_IDS);
            return 1;
  108523:	83 c4 20             	add    $0x20,%esp
  108526:	b8 01 00 00 00       	mov    $0x1,%eax
        }
    }
    dprintf("test 1 passed.\n");
    return 0;
}
  10852b:	8b 1c 24             	mov    (%esp),%ebx
            return 1;
  10852e:	8b 74 24 04          	mov    0x4(%esp),%esi
}
  108532:	83 c4 08             	add    $0x8,%esp
  108535:	c3                   	ret
  108536:	66 90                	xchg   %ax,%ax
  108538:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10853f:	00 
    dprintf("test 1 passed.\n");
  108540:	68 13 c9 10 00       	push   $0x10c913
  108545:	e8 66 c5 ff ff       	call   104ab0 <dprintf>
    return 0;
  10854a:	58                   	pop    %eax
  10854b:	31 c0                	xor    %eax,%eax
}
  10854d:	8b 1c 24             	mov    (%esp),%ebx
  108550:	83 c4 08             	add    $0x8,%esp
  108553:	c3                   	ret
  108554:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  108558:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10855f:	00 

00108560 <PTQueueInit_test2>:

int PTQueueInit_test2()
{
  108560:	83 ec 10             	sub    $0x10,%esp
  108563:	89 5c 24 08          	mov    %ebx,0x8(%esp)
    unsigned int pid;
    tqueue_enqueue(0, 2);
  108567:	6a 02                	push   $0x2
  108569:	6a 00                	push   $0x0
  10856b:	e8 30 ff ff ff       	call   1084a0 <tqueue_enqueue>
    tqueue_enqueue(0, 3);
  108570:	6a 03                	push   $0x3
  108572:	6a 00                	push   $0x0
  108574:	e8 27 ff ff ff       	call   1084a0 <tqueue_enqueue>
    tqueue_enqueue(0, 4);
  108579:	6a 04                	push   $0x4
  10857b:	6a 00                	push   $0x0
  10857d:	e8 1e ff ff ff       	call   1084a0 <tqueue_enqueue>
    if (tcb_get_prev(2) != NUM_IDS || tcb_get_next(2) != 3) {
  108582:	6a 02                	push   $0x2
  108584:	e8 c7 fc ff ff       	call   108250 <tcb_get_prev>
  108589:	83 c4 1c             	add    $0x1c,%esp
  10858c:	83 f8 40             	cmp    $0x40,%eax
  10858f:	75 0d                	jne    10859e <PTQueueInit_test2+0x3e>
  108591:	6a 02                	push   $0x2
  108593:	e8 d8 fc ff ff       	call   108270 <tcb_get_next>
  108598:	5a                   	pop    %edx
  108599:	83 f8 03             	cmp    $0x3,%eax
  10859c:	74 32                	je     1085d0 <PTQueueInit_test2+0x70>
        dprintf("test 2.1 failed: (%d != %d || %d != 3)\n",
  10859e:	6a 02                	push   $0x2
  1085a0:	e8 cb fc ff ff       	call   108270 <tcb_get_next>
  1085a5:	6a 02                	push   $0x2
  1085a7:	89 c3                	mov    %eax,%ebx
  1085a9:	e8 a2 fc ff ff       	call   108250 <tcb_get_prev>
  1085ae:	53                   	push   %ebx
  1085af:	6a 40                	push   $0x40
  1085b1:	50                   	push   %eax
  1085b2:	68 f4 db 10 00       	push   $0x10dbf4
  1085b7:	e8 f4 c4 ff ff       	call   104ab0 <dprintf>
                tcb_get_prev(2), NUM_IDS, tcb_get_next(2));
        return 1;
  1085bc:	83 c4 18             	add    $0x18,%esp
  1085bf:	b8 01 00 00 00       	mov    $0x1,%eax
                tqueue_get_head(0), tqueue_get_tail(0));
        return 1;
    }
    dprintf("test 2 passed.\n");
    return 0;
}
  1085c4:	8b 5c 24 08          	mov    0x8(%esp),%ebx
  1085c8:	83 c4 10             	add    $0x10,%esp
  1085cb:	c3                   	ret
  1085cc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    if (tcb_get_prev(3) != 2 || tcb_get_next(3) != 4) {
  1085d0:	6a 03                	push   $0x3
  1085d2:	e8 79 fc ff ff       	call   108250 <tcb_get_prev>
  1085d7:	5b                   	pop    %ebx
  1085d8:	83 f8 02             	cmp    $0x2,%eax
  1085db:	75 0d                	jne    1085ea <PTQueueInit_test2+0x8a>
  1085dd:	6a 03                	push   $0x3
  1085df:	e8 8c fc ff ff       	call   108270 <tcb_get_next>
  1085e4:	59                   	pop    %ecx
  1085e5:	83 f8 04             	cmp    $0x4,%eax
  1085e8:	74 26                	je     108610 <PTQueueInit_test2+0xb0>
        dprintf("test 2.2 failed: (%d != 2 || %d != 4)\n",
  1085ea:	6a 03                	push   $0x3
  1085ec:	e8 7f fc ff ff       	call   108270 <tcb_get_next>
  1085f1:	6a 03                	push   $0x3
  1085f3:	89 c3                	mov    %eax,%ebx
  1085f5:	e8 56 fc ff ff       	call   108250 <tcb_get_prev>
  1085fa:	53                   	push   %ebx
  1085fb:	50                   	push   %eax
  1085fc:	68 1c dc 10 00       	push   $0x10dc1c
  108601:	e8 aa c4 ff ff       	call   104ab0 <dprintf>
        return 1;
  108606:	83 c4 14             	add    $0x14,%esp
  108609:	eb b4                	jmp    1085bf <PTQueueInit_test2+0x5f>
  10860b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    if (tcb_get_prev(4) != 3 || tcb_get_next(4) != NUM_IDS) {
  108610:	6a 04                	push   $0x4
  108612:	e8 39 fc ff ff       	call   108250 <tcb_get_prev>
  108617:	5a                   	pop    %edx
  108618:	83 f8 03             	cmp    $0x3,%eax
  10861b:	75 0d                	jne    10862a <PTQueueInit_test2+0xca>
  10861d:	6a 04                	push   $0x4
  10861f:	e8 4c fc ff ff       	call   108270 <tcb_get_next>
  108624:	5b                   	pop    %ebx
  108625:	83 f8 40             	cmp    $0x40,%eax
  108628:	74 26                	je     108650 <PTQueueInit_test2+0xf0>
        dprintf("test 2.3 failed: (%d != 3 || %d != %d)\n",
  10862a:	6a 04                	push   $0x4
  10862c:	e8 3f fc ff ff       	call   108270 <tcb_get_next>
  108631:	6a 04                	push   $0x4
  108633:	89 c3                	mov    %eax,%ebx
  108635:	e8 16 fc ff ff       	call   108250 <tcb_get_prev>
  10863a:	6a 40                	push   $0x40
  10863c:	53                   	push   %ebx
  10863d:	50                   	push   %eax
  10863e:	68 44 dc 10 00       	push   $0x10dc44
  108643:	e8 68 c4 ff ff       	call   104ab0 <dprintf>
        return 1;
  108648:	83 c4 18             	add    $0x18,%esp
  10864b:	e9 6f ff ff ff       	jmp    1085bf <PTQueueInit_test2+0x5f>
    tqueue_remove(0, 3);
  108650:	6a 03                	push   $0x3
  108652:	6a 00                	push   $0x0
  108654:	e8 67 fe ff ff       	call   1084c0 <tqueue_remove>
    if (tcb_get_prev(2) != NUM_IDS || tcb_get_next(2) != 4) {
  108659:	6a 02                	push   $0x2
  10865b:	e8 f0 fb ff ff       	call   108250 <tcb_get_prev>
  108660:	83 c4 0c             	add    $0xc,%esp
  108663:	83 f8 40             	cmp    $0x40,%eax
  108666:	75 0d                	jne    108675 <PTQueueInit_test2+0x115>
  108668:	6a 02                	push   $0x2
  10866a:	e8 01 fc ff ff       	call   108270 <tcb_get_next>
  10866f:	59                   	pop    %ecx
  108670:	83 f8 04             	cmp    $0x4,%eax
  108673:	74 26                	je     10869b <PTQueueInit_test2+0x13b>
        dprintf("test 2.4 failed: (%d != %d || %d != 4)\n",
  108675:	6a 02                	push   $0x2
  108677:	e8 f4 fb ff ff       	call   108270 <tcb_get_next>
  10867c:	6a 02                	push   $0x2
  10867e:	89 c3                	mov    %eax,%ebx
  108680:	e8 cb fb ff ff       	call   108250 <tcb_get_prev>
  108685:	53                   	push   %ebx
  108686:	6a 40                	push   $0x40
  108688:	50                   	push   %eax
  108689:	68 6c dc 10 00       	push   $0x10dc6c
  10868e:	e8 1d c4 ff ff       	call   104ab0 <dprintf>
        return 1;
  108693:	83 c4 18             	add    $0x18,%esp
  108696:	e9 24 ff ff ff       	jmp    1085bf <PTQueueInit_test2+0x5f>
    if (tcb_get_prev(3) != NUM_IDS || tcb_get_next(3) != NUM_IDS) {
  10869b:	6a 03                	push   $0x3
  10869d:	e8 ae fb ff ff       	call   108250 <tcb_get_prev>
  1086a2:	5a                   	pop    %edx
  1086a3:	83 f8 40             	cmp    $0x40,%eax
  1086a6:	75 0d                	jne    1086b5 <PTQueueInit_test2+0x155>
  1086a8:	6a 03                	push   $0x3
  1086aa:	e8 c1 fb ff ff       	call   108270 <tcb_get_next>
  1086af:	5b                   	pop    %ebx
  1086b0:	83 f8 40             	cmp    $0x40,%eax
  1086b3:	74 28                	je     1086dd <PTQueueInit_test2+0x17d>
        dprintf("test 2.5 failed: (%d != %d || %d != %d)\n",
  1086b5:	6a 03                	push   $0x3
  1086b7:	e8 b4 fb ff ff       	call   108270 <tcb_get_next>
  1086bc:	6a 03                	push   $0x3
  1086be:	89 c3                	mov    %eax,%ebx
  1086c0:	e8 8b fb ff ff       	call   108250 <tcb_get_prev>
  1086c5:	6a 40                	push   $0x40
  1086c7:	53                   	push   %ebx
  1086c8:	6a 40                	push   $0x40
  1086ca:	50                   	push   %eax
  1086cb:	68 94 dc 10 00       	push   $0x10dc94
  1086d0:	e8 db c3 ff ff       	call   104ab0 <dprintf>
        return 1;
  1086d5:	83 c4 1c             	add    $0x1c,%esp
  1086d8:	e9 e2 fe ff ff       	jmp    1085bf <PTQueueInit_test2+0x5f>
    if (tcb_get_prev(4) != 2 || tcb_get_next(4) != NUM_IDS) {
  1086dd:	6a 04                	push   $0x4
  1086df:	e8 6c fb ff ff       	call   108250 <tcb_get_prev>
  1086e4:	59                   	pop    %ecx
  1086e5:	83 f8 02             	cmp    $0x2,%eax
  1086e8:	75 0d                	jne    1086f7 <PTQueueInit_test2+0x197>
  1086ea:	6a 04                	push   $0x4
  1086ec:	e8 7f fb ff ff       	call   108270 <tcb_get_next>
  1086f1:	5a                   	pop    %edx
  1086f2:	83 f8 40             	cmp    $0x40,%eax
  1086f5:	74 26                	je     10871d <PTQueueInit_test2+0x1bd>
        dprintf("test 2.6 failed: (%d != 2 || %d != %d)\n",
  1086f7:	6a 04                	push   $0x4
  1086f9:	e8 72 fb ff ff       	call   108270 <tcb_get_next>
  1086fe:	6a 04                	push   $0x4
  108700:	89 c3                	mov    %eax,%ebx
  108702:	e8 49 fb ff ff       	call   108250 <tcb_get_prev>
  108707:	6a 40                	push   $0x40
  108709:	53                   	push   %ebx
  10870a:	50                   	push   %eax
  10870b:	68 c0 dc 10 00       	push   $0x10dcc0
  108710:	e8 9b c3 ff ff       	call   104ab0 <dprintf>
        return 1;
  108715:	83 c4 18             	add    $0x18,%esp
  108718:	e9 a2 fe ff ff       	jmp    1085bf <PTQueueInit_test2+0x5f>
    pid = tqueue_dequeue(0);
  10871d:	6a 00                	push   $0x0
  10871f:	e8 8c fd ff ff       	call   1084b0 <tqueue_dequeue>
  108724:	89 c3                	mov    %eax,%ebx
    if (pid != 2 || tcb_get_prev(pid) != NUM_IDS
  108726:	58                   	pop    %eax
  108727:	83 fb 02             	cmp    $0x2,%ebx
  10872a:	75 0d                	jne    108739 <PTQueueInit_test2+0x1d9>
  10872c:	6a 02                	push   $0x2
  10872e:	e8 1d fb ff ff       	call   108250 <tcb_get_prev>
  108733:	59                   	pop    %ecx
  108734:	83 f8 40             	cmp    $0x40,%eax
  108737:	74 4f                	je     108788 <PTQueueInit_test2+0x228>
  108739:	89 74 24 0c          	mov    %esi,0xc(%esp)
        dprintf("test 2.7 failed:\n"
  10873d:	6a 00                	push   $0x0
  10873f:	e8 0c fd ff ff       	call   108450 <tqueue_get_tail>
  108744:	6a 00                	push   $0x0
  108746:	89 c6                	mov    %eax,%esi
  108748:	e8 e3 fc ff ff       	call   108430 <tqueue_get_head>
  10874d:	89 44 24 0c          	mov    %eax,0xc(%esp)
  108751:	53                   	push   %ebx
  108752:	e8 19 fb ff ff       	call   108270 <tcb_get_next>
  108757:	89 44 24 0c          	mov    %eax,0xc(%esp)
  10875b:	53                   	push   %ebx
  10875c:	e8 ef fa ff ff       	call   108250 <tcb_get_prev>
  108761:	56                   	push   %esi
  108762:	8b 4c 24 18          	mov    0x18(%esp),%ecx
  108766:	51                   	push   %ecx
  108767:	6a 40                	push   $0x40
  108769:	8b 54 24 1c          	mov    0x1c(%esp),%edx
  10876d:	52                   	push   %edx
  10876e:	6a 40                	push   $0x40
  108770:	50                   	push   %eax
  108771:	53                   	push   %ebx
  108772:	68 e8 dc 10 00       	push   $0x10dce8
  108777:	e8 34 c3 ff ff       	call   104ab0 <dprintf>
        return 1;
  10877c:	83 c4 30             	add    $0x30,%esp
  10877f:	8b 74 24 0c          	mov    0xc(%esp),%esi
  108783:	e9 37 fe ff ff       	jmp    1085bf <PTQueueInit_test2+0x5f>
        || tcb_get_next(pid) != NUM_IDS || tqueue_get_head(0) != 4
  108788:	6a 02                	push   $0x2
  10878a:	e8 e1 fa ff ff       	call   108270 <tcb_get_next>
  10878f:	5a                   	pop    %edx
  108790:	83 f8 40             	cmp    $0x40,%eax
  108793:	75 a4                	jne    108739 <PTQueueInit_test2+0x1d9>
  108795:	6a 00                	push   $0x0
  108797:	e8 94 fc ff ff       	call   108430 <tqueue_get_head>
  10879c:	59                   	pop    %ecx
  10879d:	83 f8 04             	cmp    $0x4,%eax
  1087a0:	75 97                	jne    108739 <PTQueueInit_test2+0x1d9>
        || tqueue_get_tail(0) != 4) {
  1087a2:	6a 00                	push   $0x0
  1087a4:	e8 a7 fc ff ff       	call   108450 <tqueue_get_tail>
  1087a9:	5a                   	pop    %edx
  1087aa:	83 f8 04             	cmp    $0x4,%eax
  1087ad:	75 8a                	jne    108739 <PTQueueInit_test2+0x1d9>
    dprintf("test 2 passed.\n");
  1087af:	68 23 c9 10 00       	push   $0x10c923
  1087b4:	e8 f7 c2 ff ff       	call   104ab0 <dprintf>
    return 0;
  1087b9:	58                   	pop    %eax
  1087ba:	31 c0                	xor    %eax,%eax
  1087bc:	e9 03 fe ff ff       	jmp    1085c4 <PTQueueInit_test2+0x64>
  1087c1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  1087c8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1087cf:	00 

001087d0 <PTQueueInit_test_own>:
int PTQueueInit_test_own()
{
    // TODO [Lab 4] (optional)
    // dprintf("own test passed.\n");
    return 0;
}
  1087d0:	31 c0                	xor    %eax,%eax
  1087d2:	c3                   	ret
  1087d3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  1087d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1087df:	00 

001087e0 <test_PTQueueInit>:

int test_PTQueueInit()
{
  1087e0:	53                   	push   %ebx
    return PTQueueInit_test1() + PTQueueInit_test2() + PTQueueInit_test_own();
  1087e1:	e8 ea fc ff ff       	call   1084d0 <PTQueueInit_test1>
  1087e6:	89 c3                	mov    %eax,%ebx
  1087e8:	e8 73 fd ff ff       	call   108560 <PTQueueInit_test2>
  1087ed:	01 d8                	add    %ebx,%eax
}
  1087ef:	5b                   	pop    %ebx
  1087f0:	c3                   	ret
  1087f1:	66 90                	xchg   %ax,%ax
  1087f3:	66 90                	xchg   %ax,%ax
  1087f5:	66 90                	xchg   %ax,%ax
  1087f7:	66 90                	xchg   %ax,%ax
  1087f9:	66 90                	xchg   %ax,%ax
  1087fb:	66 90                	xchg   %ax,%ax
  1087fd:	66 90                	xchg   %ax,%ax
  1087ff:	90                   	nop

00108800 <get_curid>:

unsigned int CURID[NUM_CPUS];

unsigned int get_curid(void)
{
    return CURID[get_pcpu_idx()];
  108800:	e8 5b db ff ff       	call   106360 <get_pcpu_idx>
  108805:	8b 04 85 a0 de dd 00 	mov    0xdddea0(,%eax,4),%eax
}
  10880c:	c3                   	ret
  10880d:	8d 76 00             	lea    0x0(%esi),%esi

00108810 <set_curid>:

void set_curid(unsigned int curid)
{
    CURID[get_pcpu_idx()] = curid;
  108810:	e8 4b db ff ff       	call   106360 <get_pcpu_idx>
  108815:	8b 54 24 04          	mov    0x4(%esp),%edx
  108819:	89 14 85 a0 de dd 00 	mov    %edx,0xdddea0(,%eax,4)
}
  108820:	c3                   	ret
  108821:	66 90                	xchg   %ax,%ax
  108823:	66 90                	xchg   %ax,%ax
  108825:	66 90                	xchg   %ax,%ax
  108827:	66 90                	xchg   %ax,%ax
  108829:	66 90                	xchg   %ax,%ax
  10882b:	66 90                	xchg   %ax,%ax
  10882d:	66 90                	xchg   %ax,%ax
  10882f:	90                   	nop

00108830 <thread_init>:
    unsigned int i;
    for (i = 0; i < NUM_CPUS; i++) {
        sched_ticks[i] = 0;
    }

    spinlock_init(&sched_lk);
  108830:	68 e0 de dd 00       	push   $0xdddee0
        sched_ticks[i] = 0;
  108835:	c7 05 c0 de dd 00 00 	movl   $0x0,0xdddec0
  10883c:	00 00 00 
  10883f:	c7 05 c4 de dd 00 00 	movl   $0x0,0xdddec4
  108846:	00 00 00 
  108849:	c7 05 c8 de dd 00 00 	movl   $0x0,0xdddec8
  108850:	00 00 00 
  108853:	c7 05 cc de dd 00 00 	movl   $0x0,0xdddecc
  10885a:	00 00 00 
  10885d:	c7 05 d0 de dd 00 00 	movl   $0x0,0xddded0
  108864:	00 00 00 
  108867:	c7 05 d4 de dd 00 00 	movl   $0x0,0xddded4
  10886e:	00 00 00 
  108871:	c7 05 d8 de dd 00 00 	movl   $0x0,0xddded8
  108878:	00 00 00 
  10887b:	c7 05 dc de dd 00 00 	movl   $0x0,0xdddedc
  108882:	00 00 00 
    spinlock_init(&sched_lk);
  108885:	e8 86 d7 ff ff       	call   106010 <spinlock_init>
    tqueue_init(mbi_addr);
  10888a:	ff 74 24 08          	push   0x8(%esp)
  10888e:	e8 fd fb ff ff       	call   108490 <tqueue_init>
    set_curid(0);
  108893:	6a 00                	push   $0x0
  108895:	e8 76 ff ff ff       	call   108810 <set_curid>
    tcb_set_state(0, TSTATE_RUN);
  10889a:	6a 01                	push   $0x1
  10889c:	6a 00                	push   $0x0
  10889e:	e8 7d f9 ff ff       	call   108220 <tcb_set_state>
}
  1088a3:	83 c4 14             	add    $0x14,%esp
  1088a6:	c3                   	ret
  1088a7:	90                   	nop
  1088a8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1088af:	00 

001088b0 <thread_spawn>:
 */
unsigned int thread_spawn(void *entry, unsigned int id, unsigned int quota)
{
    unsigned int pid = NUM_IDS;

    spinlock_acquire(&sched_lk);
  1088b0:	68 e0 de dd 00       	push   $0xdddee0
  1088b5:	e8 e6 d7 ff ff       	call   1060a0 <spinlock_acquire>

    // TODO [Lab 4]

    spinlock_release(&sched_lk);
  1088ba:	68 e0 de dd 00       	push   $0xdddee0
  1088bf:	e8 5c d8 ff ff       	call   106120 <spinlock_release>

    return pid;
  1088c4:	58                   	pop    %eax
}
  1088c5:	b8 40 00 00 00       	mov    $0x40,%eax
    return pid;
  1088ca:	5a                   	pop    %edx
}
  1088cb:	c3                   	ret
  1088cc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

001088d0 <thread_yield>:
 * with spinlock_release(&sched_lk) before calling kctx_switch, and also on
 * the path where no switch is needed.
 */
void thread_yield(void)
{
    spinlock_acquire(&sched_lk);
  1088d0:	68 e0 de dd 00       	push   $0xdddee0
  1088d5:	e8 c6 d7 ff ff       	call   1060a0 <spinlock_acquire>

    // TODO [Lab 4]
}
  1088da:	58                   	pop    %eax
  1088db:	c3                   	ret
  1088dc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

001088e0 <sched_update>:

void sched_update(void)
{
    spinlock_acquire(&sched_lk);
  1088e0:	68 e0 de dd 00       	push   $0xdddee0
  1088e5:	e8 b6 d7 ff ff       	call   1060a0 <spinlock_acquire>
    sched_ticks[get_pcpu_idx()] += 1000 / LAPIC_TIMER_INTR_FREQ;
  1088ea:	e8 71 da ff ff       	call   106360 <get_pcpu_idx>
  1088ef:	83 04 85 c0 de dd 00 	addl   $0x1,0xdddec0(,%eax,4)
  1088f6:	01 
    if (sched_ticks[get_pcpu_idx()] >= SCHED_SLICE) {
  1088f7:	e8 64 da ff ff       	call   106360 <get_pcpu_idx>
  1088fc:	5a                   	pop    %edx
  1088fd:	83 3c 85 c0 de dd 00 	cmpl   $0x4,0xdddec0(,%eax,4)
  108904:	04 
  108905:	76 29                	jbe    108930 <sched_update+0x50>
        sched_ticks[get_pcpu_idx()] = 0;
  108907:	e8 54 da ff ff       	call   106360 <get_pcpu_idx>
  10890c:	c7 04 85 c0 de dd 00 	movl   $0x0,0xdddec0(,%eax,4)
  108913:	00 00 00 00 
        spinlock_release(&sched_lk);
  108917:	68 e0 de dd 00       	push   $0xdddee0
  10891c:	e8 ff d7 ff ff       	call   106120 <spinlock_release>
    spinlock_acquire(&sched_lk);
  108921:	68 e0 de dd 00       	push   $0xdddee0
  108926:	e8 75 d7 ff ff       	call   1060a0 <spinlock_acquire>
  10892b:	5a                   	pop    %edx
  10892c:	59                   	pop    %ecx
  10892d:	c3                   	ret
  10892e:	66 90                	xchg   %ax,%ax
        thread_yield();
    }
    else {
        spinlock_release(&sched_lk);
  108930:	68 e0 de dd 00       	push   $0xdddee0
  108935:	e8 e6 d7 ff ff       	call   106120 <spinlock_release>
  10893a:	58                   	pop    %eax
    }
}
  10893b:	c3                   	ret
  10893c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

00108940 <thread_sleep>:
 */
void thread_sleep(void *chan, spinlock_t *lk)
{
    // TODO [Lab 6]: your local variables here.

    if (lk == 0)
  108940:	8b 44 24 08          	mov    0x8(%esp),%eax
  108944:	85 c0                	test   %eax,%eax
  108946:	74 08                	je     108950 <thread_sleep+0x10>
    // TODO [Lab 6]: Context switch. (Release sched_lk before kctx_switch.)

    // TODO [Lab 6]: Tidy up.

    // TODO [Lab 6]: Reacquire original lock.
}
  108948:	c3                   	ret
  108949:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        KERN_PANIC("sleep without lock");
  108950:	68 6d cb 10 00       	push   $0x10cb6d
  108955:	6a 61                	push   $0x61
  108957:	68 80 cb 10 00       	push   $0x10cb80
  10895c:	e8 cf be ff ff       	call   104830 <debug_panic>
  108961:	83 c4 0c             	add    $0xc,%esp
}
  108964:	c3                   	ret
  108965:	8d 76 00             	lea    0x0(%esi),%esi
  108968:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10896f:	00 

00108970 <thread_wakeup>:
 * ran on (NUM_IDS + tcb_get_cpu(pid)). Hold sched_lk while doing this.
 */
void thread_wakeup(void *chan)
{
    // TODO [Lab 6]
}
  108970:	c3                   	ret
  108971:	66 90                	xchg   %ax,%ax
  108973:	66 90                	xchg   %ax,%ax
  108975:	66 90                	xchg   %ax,%ax
  108977:	66 90                	xchg   %ax,%ax
  108979:	66 90                	xchg   %ax,%ax
  10897b:	66 90                	xchg   %ax,%ax
  10897d:	66 90                	xchg   %ax,%ax
  10897f:	90                   	nop

00108980 <sleeper_thread>:
static int sleep_chan, other_chan;
static volatile int sleep_cond, sleep_woke;

static void sleeper_thread(void)
{
    spinlock_acquire(&sleep_lk);
  108980:	68 f8 de dd 00       	push   $0xdddef8
  108985:	e8 16 d7 ff ff       	call   1060a0 <spinlock_acquire>
    if (!sleep_cond)
  10898a:	58                   	pop    %eax
  10898b:	a1 ec de dd 00       	mov    0xdddeec,%eax
  108990:	85 c0                	test   %eax,%eax
  108992:	74 23                	je     1089b7 <sleeper_thread+0x37>
        thread_sleep(&sleep_chan, &sleep_lk);
    sleep_woke = 1;
    spinlock_release(&sleep_lk);
  108994:	68 f8 de dd 00       	push   $0xdddef8
    sleep_woke = 1;
  108999:	c7 05 e8 de dd 00 01 	movl   $0x1,0xdddee8
  1089a0:	00 00 00 
    spinlock_release(&sleep_lk);
  1089a3:	e8 78 d7 ff ff       	call   106120 <spinlock_release>
  1089a8:	58                   	pop    %eax
  1089a9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    while (1)
        thread_yield();
  1089b0:	e8 1b ff ff ff       	call   1088d0 <thread_yield>
    while (1)
  1089b5:	eb f9                	jmp    1089b0 <sleeper_thread+0x30>
        thread_sleep(&sleep_chan, &sleep_lk);
  1089b7:	68 f8 de dd 00       	push   $0xdddef8
  1089bc:	68 f4 de dd 00       	push   $0xdddef4
  1089c1:	e8 7a ff ff ff       	call   108940 <thread_sleep>
  1089c6:	5a                   	pop    %edx
  1089c7:	59                   	pop    %ecx
  1089c8:	eb ca                	jmp    108994 <sleeper_thread+0x14>
  1089ca:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

001089d0 <PThread_test1>:
{
  1089d0:	53                   	push   %ebx
    unsigned int chid = thread_spawn(dummy_addr, 0, 1000);
  1089d1:	68 e8 03 00 00       	push   $0x3e8
  1089d6:	6a 00                	push   $0x0
  1089d8:	6a 00                	push   $0x0
  1089da:	e8 d1 fe ff ff       	call   1088b0 <thread_spawn>
    if (tcb_get_state(chid) != TSTATE_READY) {
  1089df:	50                   	push   %eax
    unsigned int chid = thread_spawn(dummy_addr, 0, 1000);
  1089e0:	89 c3                	mov    %eax,%ebx
    if (tcb_get_state(chid) != TSTATE_READY) {
  1089e2:	e8 29 f8 ff ff       	call   108210 <tcb_get_state>
  1089e7:	83 c4 10             	add    $0x10,%esp
  1089ea:	85 c0                	test   %eax,%eax
  1089ec:	75 42                	jne    108a30 <PThread_test1+0x60>
    if (tqueue_get_tail(NUM_IDS) != chid) {
  1089ee:	6a 40                	push   $0x40
  1089f0:	e8 5b fa ff ff       	call   108450 <tqueue_get_tail>
  1089f5:	5a                   	pop    %edx
  1089f6:	39 d8                	cmp    %ebx,%eax
  1089f8:	74 26                	je     108a20 <PThread_test1+0x50>
        dprintf("test 1.2 failed: (%d != %d)\n",
  1089fa:	6a 40                	push   $0x40
  1089fc:	e8 4f fa ff ff       	call   108450 <tqueue_get_tail>
  108a01:	53                   	push   %ebx
  108a02:	50                   	push   %eax
  108a03:	68 52 ca 10 00       	push   $0x10ca52
  108a08:	e8 a3 c0 ff ff       	call   104ab0 <dprintf>
        return 1;
  108a0d:	83 c4 10             	add    $0x10,%esp
        return 1;
  108a10:	b8 01 00 00 00       	mov    $0x1,%eax
}
  108a15:	5b                   	pop    %ebx
  108a16:	c3                   	ret
  108a17:	90                   	nop
  108a18:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  108a1f:	00 
    dprintf("test 1 passed.\n");
  108a20:	68 13 c9 10 00       	push   $0x10c913
  108a25:	e8 86 c0 ff ff       	call   104ab0 <dprintf>
    return 0;
  108a2a:	58                   	pop    %eax
  108a2b:	31 c0                	xor    %eax,%eax
}
  108a2d:	5b                   	pop    %ebx
  108a2e:	c3                   	ret
  108a2f:	90                   	nop
        dprintf("test 1.1 failed: (%d != %d)\n",
  108a30:	53                   	push   %ebx
  108a31:	e8 da f7 ff ff       	call   108210 <tcb_get_state>
  108a36:	6a 00                	push   $0x0
  108a38:	50                   	push   %eax
  108a39:	68 35 ca 10 00       	push   $0x10ca35
  108a3e:	e8 6d c0 ff ff       	call   104ab0 <dprintf>
        return 1;
  108a43:	83 c4 10             	add    $0x10,%esp
  108a46:	eb c8                	jmp    108a10 <PThread_test1+0x40>
  108a48:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  108a4f:	00 

00108a50 <PThread_test_own>:
}
  108a50:	31 c0                	xor    %eax,%eax
  108a52:	c3                   	ret
  108a53:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  108a58:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  108a5f:	00 

00108a60 <test_PThread>:
    return PThread_test1() + PThread_test_own();
  108a60:	e9 6b ff ff ff       	jmp    1089d0 <PThread_test1>
  108a65:	8d 76 00             	lea    0x0(%esi),%esi
  108a68:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  108a6f:	00 

00108a70 <PThreadSleep_test1>:
}

int PThreadSleep_test1()
{
  108a70:	53                   	push   %ebx
    unsigned int pid;

    spinlock_init(&sleep_lk);
  108a71:	68 f8 de dd 00       	push   $0xdddef8
  108a76:	e8 95 d5 ff ff       	call   106010 <spinlock_init>
    unsigned int pid = thread_spawn(entry, 0, 100);
  108a7b:	6a 64                	push   $0x64
  108a7d:	6a 00                	push   $0x0
  108a7f:	68 80 89 10 00       	push   $0x108980
  108a84:	e8 27 fe ff ff       	call   1088b0 <thread_spawn>
  108a89:	89 c3                	mov    %eax,%ebx
    seg_init_proc(get_pcpu_idx(), pid);  // set up its kernel stack header
  108a8b:	e8 d0 d8 ff ff       	call   106360 <get_pcpu_idx>
  108a90:	53                   	push   %ebx
  108a91:	50                   	push   %eax
  108a92:	e8 d9 c7 ff ff       	call   105270 <seg_init_proc>
    pid = spawn_kthread(sleeper_thread);
    thread_yield();  // the sleeper runs and goes to sleep
  108a97:	e8 34 fe ff ff       	call   1088d0 <thread_yield>
    if (tcb_get_state(pid) != TSTATE_SLEEP || tcb_get_chan(pid) != &sleep_chan) {
  108a9c:	53                   	push   %ebx
  108a9d:	e8 6e f7 ff ff       	call   108210 <tcb_get_state>
  108aa2:	83 c4 1c             	add    $0x1c,%esp
  108aa5:	83 f8 02             	cmp    $0x2,%eax
  108aa8:	75 0e                	jne    108ab8 <PThreadSleep_test1+0x48>
  108aaa:	53                   	push   %ebx
  108aab:	e8 40 f8 ff ff       	call   1082f0 <tcb_get_chan>
  108ab0:	5a                   	pop    %edx
  108ab1:	3d f4 de dd 00       	cmp    $0xdddef4,%eax
  108ab6:	74 20                	je     108ad8 <PThreadSleep_test1+0x68>
        dprintf("test 1.1 failed: thread is not sleeping on its channel (state %d)\n",
  108ab8:	53                   	push   %ebx
  108ab9:	e8 52 f7 ff ff       	call   108210 <tcb_get_state>
  108abe:	50                   	push   %eax
  108abf:	68 34 dd 10 00       	push   $0x10dd34
  108ac4:	e8 e7 bf ff ff       	call   104ab0 <dprintf>
                tcb_get_state(pid));
        return 1;
  108ac9:	83 c4 0c             	add    $0xc,%esp
  108acc:	b8 01 00 00 00       	mov    $0x1,%eax
        dprintf("test 1.5 failed: thread did not continue after wakeup\n");
        return 1;
    }
    dprintf("test 1 passed.\n");
    return 0;
}
  108ad1:	5b                   	pop    %ebx
  108ad2:	c3                   	ret
  108ad3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    if (sleep_lk.lock != 0) {
  108ad8:	a1 fc de dd 00       	mov    0xdddefc,%eax
  108add:	85 c0                	test   %eax,%eax
  108adf:	75 27                	jne    108b08 <PThreadSleep_test1+0x98>
    thread_wakeup(&other_chan);
  108ae1:	68 f0 de dd 00       	push   $0xdddef0
  108ae6:	e8 85 fe ff ff       	call   108970 <thread_wakeup>
    if (tcb_get_state(pid) != TSTATE_SLEEP) {
  108aeb:	53                   	push   %ebx
  108aec:	e8 1f f7 ff ff       	call   108210 <tcb_get_state>
  108af1:	5a                   	pop    %edx
  108af2:	59                   	pop    %ecx
  108af3:	83 f8 02             	cmp    $0x2,%eax
  108af6:	74 20                	je     108b18 <PThreadSleep_test1+0xa8>
        dprintf("test 1.3 failed: woken up by a wakeup on another channel\n");
  108af8:	68 b0 dd 10 00       	push   $0x10ddb0
  108afd:	e8 ae bf ff ff       	call   104ab0 <dprintf>
        return 1;
  108b02:	5b                   	pop    %ebx
  108b03:	eb c7                	jmp    108acc <PThreadSleep_test1+0x5c>
  108b05:	8d 76 00             	lea    0x0(%esi),%esi
        dprintf("test 1.2 failed: thread_sleep did not release the lock\n");
  108b08:	68 78 dd 10 00       	push   $0x10dd78
  108b0d:	e8 9e bf ff ff       	call   104ab0 <dprintf>
        return 1;
  108b12:	5b                   	pop    %ebx
  108b13:	eb b7                	jmp    108acc <PThreadSleep_test1+0x5c>
  108b15:	8d 76 00             	lea    0x0(%esi),%esi
    spinlock_acquire(&sleep_lk);
  108b18:	68 f8 de dd 00       	push   $0xdddef8
  108b1d:	e8 7e d5 ff ff       	call   1060a0 <spinlock_acquire>
    thread_wakeup(&sleep_chan);
  108b22:	68 f4 de dd 00       	push   $0xdddef4
    sleep_cond = 1;
  108b27:	c7 05 ec de dd 00 01 	movl   $0x1,0xdddeec
  108b2e:	00 00 00 
    thread_wakeup(&sleep_chan);
  108b31:	e8 3a fe ff ff       	call   108970 <thread_wakeup>
    spinlock_release(&sleep_lk);
  108b36:	68 f8 de dd 00       	push   $0xdddef8
  108b3b:	e8 e0 d5 ff ff       	call   106120 <spinlock_release>
    if (tcb_get_state(pid) != TSTATE_READY) {
  108b40:	53                   	push   %ebx
  108b41:	e8 ca f6 ff ff       	call   108210 <tcb_get_state>
  108b46:	83 c4 10             	add    $0x10,%esp
  108b49:	85 c0                	test   %eax,%eax
  108b4b:	75 2b                	jne    108b78 <PThreadSleep_test1+0x108>
    thread_yield();  // the sleeper wakes up, holding the lock again
  108b4d:	e8 7e fd ff ff       	call   1088d0 <thread_yield>
    if (sleep_woke != 1 || sleep_lk.lock != 0) {
  108b52:	83 3d e8 de dd 00 01 	cmpl   $0x1,0xdddee8
  108b59:	75 3d                	jne    108b98 <PThreadSleep_test1+0x128>
  108b5b:	8b 0d fc de dd 00    	mov    0xdddefc,%ecx
  108b61:	85 c9                	test   %ecx,%ecx
  108b63:	75 33                	jne    108b98 <PThreadSleep_test1+0x128>
    dprintf("test 1 passed.\n");
  108b65:	68 13 c9 10 00       	push   $0x10c913
  108b6a:	e8 41 bf ff ff       	call   104ab0 <dprintf>
    return 0;
  108b6f:	58                   	pop    %eax
  108b70:	31 c0                	xor    %eax,%eax
}
  108b72:	5b                   	pop    %ebx
  108b73:	c3                   	ret
  108b74:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        dprintf("test 1.4 failed: thread_wakeup did not make the thread ready (state %d)\n",
  108b78:	53                   	push   %ebx
  108b79:	e8 92 f6 ff ff       	call   108210 <tcb_get_state>
  108b7e:	50                   	push   %eax
  108b7f:	68 ec dd 10 00       	push   $0x10ddec
  108b84:	e8 27 bf ff ff       	call   104ab0 <dprintf>
        return 1;
  108b89:	83 c4 0c             	add    $0xc,%esp
  108b8c:	e9 3b ff ff ff       	jmp    108acc <PThreadSleep_test1+0x5c>
  108b91:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        dprintf("test 1.5 failed: thread did not continue after wakeup\n");
  108b98:	68 38 de 10 00       	push   $0x10de38
  108b9d:	e8 0e bf ff ff       	call   104ab0 <dprintf>
        return 1;
  108ba2:	5a                   	pop    %edx
  108ba3:	e9 24 ff ff ff       	jmp    108acc <PThreadSleep_test1+0x5c>
  108ba8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  108baf:	00 

00108bb0 <test_PThreadSleep>:

int test_PThreadSleep()
{
    return PThreadSleep_test1();
  108bb0:	e9 bb fe ff ff       	jmp    108a70 <PThreadSleep_test1>
  108bb5:	66 90                	xchg   %ax,%ax
  108bb7:	66 90                	xchg   %ax,%ax
  108bb9:	66 90                	xchg   %ax,%ax
  108bbb:	66 90                	xchg   %ax,%ax
  108bbd:	66 90                	xchg   %ax,%ax
  108bbf:	90                   	nop

00108bc0 <proc_start_user>:
extern unsigned int last_active[NUM_CPUS];

void log_init();

void proc_start_user(void)
{
  108bc0:	56                   	push   %esi
  108bc1:	53                   	push   %ebx
    unsigned int cur_pid = get_curid();
  108bc2:	e8 39 fc ff ff       	call   108800 <get_curid>
  108bc7:	89 c3                	mov    %eax,%ebx
    unsigned int cpu_idx = get_pcpu_idx();
  108bc9:	e8 92 d7 ff ff       	call   106360 <get_pcpu_idx>
        started = TRUE;
        log_init();
    }
#endif

    kstack_switch(cur_pid);
  108bce:	53                   	push   %ebx
    unsigned int cpu_idx = get_pcpu_idx();
  108bcf:	89 c6                	mov    %eax,%esi
    kstack_switch(cur_pid);
  108bd1:	e8 8a c4 ff ff       	call   105060 <kstack_switch>
    set_pdir_base(cur_pid);
  108bd6:	53                   	push   %ebx
  108bd7:	e8 24 e7 ff ff       	call   107300 <set_pdir_base>
    last_active[cpu_idx] = cur_pid;
  108bdc:	89 1c b5 60 f0 e1 00 	mov    %ebx,0xe1f060(,%esi,4)

    trap_return((void *) &uctx_pool[cur_pid]);
  108be3:	6b db 44             	imul   $0x44,%ebx,%ebx
  108be6:	81 c3 00 df dd 00    	add    $0xdddf00,%ebx
  108bec:	53                   	push   %ebx
  108bed:	e8 ce 95 ff ff       	call   1021c0 <trap_return>
}
  108bf2:	83 c4 0c             	add    $0xc,%esp
  108bf5:	5b                   	pop    %ebx
  108bf6:	5e                   	pop    %esi
  108bf7:	c3                   	ret
  108bf8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  108bff:	00 

00108c00 <proc_create>:

unsigned int proc_create(void *elf_addr, unsigned int quota)
{
  108c00:	53                   	push   %ebx
  108c01:	83 ec 04             	sub    $0x4,%esp
    unsigned int pid, id;

    id = get_curid();
  108c04:	e8 f7 fb ff ff       	call   108800 <get_curid>
    pid = thread_spawn((void *) proc_start_user, id, quota);
  108c09:	ff 74 24 10          	push   0x10(%esp)
  108c0d:	50                   	push   %eax
  108c0e:	68 c0 8b 10 00       	push   $0x108bc0
  108c13:	e8 98 fc ff ff       	call   1088b0 <thread_spawn>

    if (pid != NUM_IDS) {
  108c18:	83 c4 0c             	add    $0xc,%esp
    pid = thread_spawn((void *) proc_start_user, id, quota);
  108c1b:	89 c3                	mov    %eax,%ebx
    if (pid != NUM_IDS) {
  108c1d:	83 f8 40             	cmp    $0x40,%eax
  108c20:	74 77                	je     108c99 <proc_create+0x99>
        elf_load(elf_addr, pid);
  108c22:	50                   	push   %eax
  108c23:	ff 74 24 10          	push   0x10(%esp)
  108c27:	e8 c4 d0 ff ff       	call   105cf0 <elf_load>

        uctx_pool[pid].es = CPU_GDT_UDATA | 3;
  108c2c:	6b d3 44             	imul   $0x44,%ebx,%edx
  108c2f:	b8 23 00 00 00       	mov    $0x23,%eax
        uctx_pool[pid].ds = CPU_GDT_UDATA | 3;
  108c34:	b9 23 00 00 00       	mov    $0x23,%ecx
        uctx_pool[pid].es = CPU_GDT_UDATA | 3;
  108c39:	66 89 82 20 df dd 00 	mov    %ax,0xdddf20(%edx)
        uctx_pool[pid].cs = CPU_GDT_UCODE | 3;
  108c40:	b8 1b 00 00 00       	mov    $0x1b,%eax
  108c45:	66 89 82 34 df dd 00 	mov    %ax,0xdddf34(%edx)
        uctx_pool[pid].ss = CPU_GDT_UDATA | 3;
  108c4c:	b8 23 00 00 00       	mov    $0x23,%eax
        uctx_pool[pid].esp = VM_USERHI;
        uctx_pool[pid].eflags = FL_IF;
  108c51:	89 54 24 08          	mov    %edx,0x8(%esp)
        uctx_pool[pid].ds = CPU_GDT_UDATA | 3;
  108c55:	66 89 8a 24 df dd 00 	mov    %cx,0xdddf24(%edx)
        uctx_pool[pid].ss = CPU_GDT_UDATA | 3;
  108c5c:	66 89 82 40 df dd 00 	mov    %ax,0xdddf40(%edx)
        uctx_pool[pid].esp = VM_USERHI;
  108c63:	c7 82 3c df dd 00 00 	movl   $0xf0000000,0xdddf3c(%edx)
  108c6a:	00 00 f0 
        uctx_pool[pid].eflags = FL_IF;
  108c6d:	c7 82 38 df dd 00 00 	movl   $0x200,0xdddf38(%edx)
  108c74:	02 00 00 
        uctx_pool[pid].eip = elf_entry(elf_addr);
  108c77:	ff 74 24 14          	push   0x14(%esp)
  108c7b:	e8 10 d3 ff ff       	call   105f90 <elf_entry>
  108c80:	8b 54 24 0c          	mov    0xc(%esp),%edx
  108c84:	89 82 30 df dd 00    	mov    %eax,0xdddf30(%edx)

        seg_init_proc(get_pcpu_idx(), pid);
  108c8a:	e8 d1 d6 ff ff       	call   106360 <get_pcpu_idx>
  108c8f:	53                   	push   %ebx
  108c90:	50                   	push   %eax
  108c91:	e8 da c5 ff ff       	call   105270 <seg_init_proc>
  108c96:	83 c4 14             	add    $0x14,%esp
    }

    return pid;
}
  108c99:	83 c4 04             	add    $0x4,%esp
  108c9c:	89 d8                	mov    %ebx,%eax
  108c9e:	5b                   	pop    %ebx
  108c9f:	c3                   	ret

00108ca0 <syscall_get_arg1>:
 */
unsigned int syscall_get_arg1(tf_t *tf)
{
    // TODO [Lab 5]
    return 0;
}
  108ca0:	31 c0                	xor    %eax,%eax
  108ca2:	c3                   	ret
  108ca3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  108ca8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  108caf:	00 

00108cb0 <syscall_get_arg2>:

unsigned int syscall_get_arg2(tf_t *tf)
  108cb0:	31 c0                	xor    %eax,%eax
  108cb2:	c3                   	ret
  108cb3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  108cb8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  108cbf:	00 

00108cc0 <syscall_get_arg3>:
{
    // TODO [Lab 5]
    return 0;
}

unsigned int syscall_get_arg3(tf_t *tf)
  108cc0:	31 c0                	xor    %eax,%eax
  108cc2:	c3                   	ret
  108cc3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  108cc8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  108ccf:	00 

00108cd0 <syscall_get_arg4>:
{
    // TODO [Lab 5]
    return 0;
}

unsigned int syscall_get_arg4(tf_t *tf)
  108cd0:	31 c0                	xor    %eax,%eax
  108cd2:	c3                   	ret
  108cd3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  108cd8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  108cdf:	00 

00108ce0 <syscall_get_arg5>:
{
    // TODO [Lab 5]
    return 0;
}

unsigned int syscall_get_arg5(tf_t *tf)
  108ce0:	31 c0                	xor    %eax,%eax
  108ce2:	c3                   	ret
  108ce3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  108ce8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  108cef:	00 

00108cf0 <syscall_get_arg6>:
{
    // TODO [Lab 5]
    return 0;
}

unsigned int syscall_get_arg6(tf_t *tf)
  108cf0:	31 c0                	xor    %eax,%eax
  108cf2:	c3                   	ret
  108cf3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  108cf8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  108cff:	00 

00108d00 <syscall_set_errno>:
 * to the current running process when we return to it.
 */
void syscall_set_errno(tf_t *tf, unsigned int errno)
{
    // TODO [Lab 5]
}
  108d00:	c3                   	ret
  108d01:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  108d08:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  108d0f:	00 

00108d10 <syscall_set_retval1>:

/**
 * Sets the return values in the trap frame [tf] that get passed
 * to the current running process when we return to it.
 */
void syscall_set_retval1(tf_t *tf, unsigned int retval)
  108d10:	c3                   	ret
  108d11:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  108d18:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  108d1f:	00 

00108d20 <syscall_set_retval2>:
{
    // TODO [Lab 5]
}

void syscall_set_retval2(tf_t *tf, unsigned int retval)
  108d20:	c3                   	ret
  108d21:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  108d28:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  108d2f:	00 

00108d30 <syscall_set_retval3>:
{
    // TODO [Lab 5]
}

void syscall_set_retval3(tf_t *tf, unsigned int retval)
  108d30:	c3                   	ret
  108d31:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  108d38:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  108d3f:	00 

00108d40 <syscall_set_retval4>:
{
    // TODO [Lab 5]
}

void syscall_set_retval4(tf_t *tf, unsigned int retval)
  108d40:	c3                   	ret
  108d41:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  108d48:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  108d4f:	00 

00108d50 <syscall_set_retval5>:
{
    // TODO [Lab 5]
}

void syscall_set_retval5(tf_t *tf, unsigned int retval)
  108d50:	c3                   	ret
  108d51:	66 90                	xchg   %ax,%ax
  108d53:	66 90                	xchg   %ax,%ax
  108d55:	66 90                	xchg   %ax,%ax
  108d57:	66 90                	xchg   %ax,%ax
  108d59:	66 90                	xchg   %ax,%ax
  108d5b:	66 90                	xchg   %ax,%ax
  108d5d:	66 90                	xchg   %ax,%ax
  108d5f:	90                   	nop

00108d60 <TSyscallArg_test1>:
#include <lib/string.h>
#include <lib/trap.h>
#include "export.h"

int TSyscallArg_test1()
{
  108d60:	53                   	push   %ebx
  108d61:	83 ec 44             	sub    $0x44,%esp
    tf_t tf;

    memzero(&tf, sizeof(tf));
  108d64:	6a 44                	push   $0x44
  108d66:	8d 5c 24 04          	lea    0x4(%esp),%ebx
  108d6a:	53                   	push   %ebx
  108d6b:	e8 c0 b8 ff ff       	call   104630 <memzero>
    tf.regs.eax = 11;
  108d70:	c7 44 24 24 0b 00 00 	movl   $0xb,0x24(%esp)
  108d77:	00 
    tf.regs.ebx = 22;
  108d78:	c7 44 24 18 16 00 00 	movl   $0x16,0x18(%esp)
  108d7f:	00 
    tf.regs.ecx = 33;
  108d80:	c7 44 24 20 21 00 00 	movl   $0x21,0x20(%esp)
  108d87:	00 
    tf.regs.edx = 44;
  108d88:	c7 44 24 1c 2c 00 00 	movl   $0x2c,0x1c(%esp)
  108d8f:	00 
    tf.regs.esi = 55;
  108d90:	c7 44 24 0c 37 00 00 	movl   $0x37,0xc(%esp)
  108d97:	00 
    tf.regs.edi = 66;
  108d98:	c7 44 24 08 42 00 00 	movl   $0x42,0x8(%esp)
  108d9f:	00 
    if (syscall_get_arg1(&tf) != 11 || syscall_get_arg2(&tf) != 22
  108da0:	53                   	push   %ebx
  108da1:	e8 fa fe ff ff       	call   108ca0 <syscall_get_arg1>
  108da6:	89 dc                	mov    %ebx,%esp
  108da8:	83 f8 0b             	cmp    $0xb,%eax
  108dab:	75 0c                	jne    108db9 <TSyscallArg_test1+0x59>
  108dad:	53                   	push   %ebx
  108dae:	e8 fd fe ff ff       	call   108cb0 <syscall_get_arg2>
  108db3:	5a                   	pop    %edx
  108db4:	83 f8 16             	cmp    $0x16,%eax
  108db7:	74 17                	je     108dd0 <TSyscallArg_test1+0x70>
        || syscall_get_arg3(&tf) != 33 || syscall_get_arg4(&tf) != 44
        || syscall_get_arg5(&tf) != 55 || syscall_get_arg6(&tf) != 66) {
        dprintf("test 1.1 failed: arguments are not read from eax, ebx, ecx, edx, esi, edi.\n");
  108db9:	68 70 de 10 00       	push   $0x10de70
  108dbe:	e8 ed bc ff ff       	call   104ab0 <dprintf>
        return 1;
  108dc3:	59                   	pop    %ecx
  108dc4:	b8 01 00 00 00       	mov    $0x1,%eax
    }
    dprintf("test 1 passed.\n");
    return 0;
}
  108dc9:	83 c4 44             	add    $0x44,%esp
  108dcc:	5b                   	pop    %ebx
  108dcd:	c3                   	ret
  108dce:	66 90                	xchg   %ax,%ax
        || syscall_get_arg3(&tf) != 33 || syscall_get_arg4(&tf) != 44
  108dd0:	53                   	push   %ebx
  108dd1:	e8 ea fe ff ff       	call   108cc0 <syscall_get_arg3>
  108dd6:	59                   	pop    %ecx
  108dd7:	83 f8 21             	cmp    $0x21,%eax
  108dda:	75 dd                	jne    108db9 <TSyscallArg_test1+0x59>
  108ddc:	53                   	push   %ebx
  108ddd:	e8 ee fe ff ff       	call   108cd0 <syscall_get_arg4>
  108de2:	5a                   	pop    %edx
  108de3:	83 f8 2c             	cmp    $0x2c,%eax
  108de6:	75 d1                	jne    108db9 <TSyscallArg_test1+0x59>
        || syscall_get_arg5(&tf) != 55 || syscall_get_arg6(&tf) != 66) {
  108de8:	53                   	push   %ebx
  108de9:	e8 f2 fe ff ff       	call   108ce0 <syscall_get_arg5>
  108dee:	59                   	pop    %ecx
  108def:	83 f8 37             	cmp    $0x37,%eax
  108df2:	75 c5                	jne    108db9 <TSyscallArg_test1+0x59>
  108df4:	53                   	push   %ebx
  108df5:	e8 f6 fe ff ff       	call   108cf0 <syscall_get_arg6>
  108dfa:	5a                   	pop    %edx
  108dfb:	83 f8 42             	cmp    $0x42,%eax
  108dfe:	75 b9                	jne    108db9 <TSyscallArg_test1+0x59>
    dprintf("test 1 passed.\n");
  108e00:	68 13 c9 10 00       	push   $0x10c913
  108e05:	e8 a6 bc ff ff       	call   104ab0 <dprintf>
    return 0;
  108e0a:	58                   	pop    %eax
  108e0b:	31 c0                	xor    %eax,%eax
  108e0d:	eb ba                	jmp    108dc9 <TSyscallArg_test1+0x69>
  108e0f:	90                   	nop

00108e10 <TSyscallArg_test2>:

int TSyscallArg_test2()
{
  108e10:	53                   	push   %ebx
  108e11:	83 ec 44             	sub    $0x44,%esp
    tf_t tf;

    memzero(&tf, sizeof(tf));
  108e14:	6a 44                	push   $0x44
  108e16:	8d 5c 24 04          	lea    0x4(%esp),%ebx
  108e1a:	53                   	push   %ebx
  108e1b:	e8 10 b8 ff ff       	call   104630 <memzero>
    syscall_set_errno(&tf, 7);
  108e20:	6a 07                	push   $0x7
  108e22:	53                   	push   %ebx
  108e23:	e8 d8 fe ff ff       	call   108d00 <syscall_set_errno>
    if (tf.regs.eax != 7) {
  108e28:	8b 44 24 2c          	mov    0x2c(%esp),%eax
  108e2c:	89 dc                	mov    %ebx,%esp
  108e2e:	83 f8 07             	cmp    $0x7,%eax
  108e31:	74 1d                	je     108e50 <TSyscallArg_test2+0x40>
        dprintf("test 2.1 failed: errno is not stored in eax (%d != 7).\n", tf.regs.eax);
  108e33:	50                   	push   %eax
  108e34:	68 bc de 10 00       	push   $0x10debc
  108e39:	e8 72 bc ff ff       	call   104ab0 <dprintf>
        return 1;
  108e3e:	89 dc                	mov    %ebx,%esp
  108e40:	b8 01 00 00 00       	mov    $0x1,%eax
        dprintf("test 2.3 failed: setting a return value changed errno.\n");
        return 1;
    }
    dprintf("test 2 passed.\n");
    return 0;
}
  108e45:	83 c4 44             	add    $0x44,%esp
  108e48:	5b                   	pop    %ebx
  108e49:	c3                   	ret
  108e4a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    syscall_set_retval1(&tf, 1);
  108e50:	6a 01                	push   $0x1
  108e52:	53                   	push   %ebx
  108e53:	e8 b8 fe ff ff       	call   108d10 <syscall_set_retval1>
    syscall_set_retval2(&tf, 2);
  108e58:	6a 02                	push   $0x2
  108e5a:	53                   	push   %ebx
  108e5b:	e8 c0 fe ff ff       	call   108d20 <syscall_set_retval2>
    syscall_set_retval3(&tf, 3);
  108e60:	6a 03                	push   $0x3
  108e62:	53                   	push   %ebx
  108e63:	e8 c8 fe ff ff       	call   108d30 <syscall_set_retval3>
    syscall_set_retval4(&tf, 4);
  108e68:	6a 04                	push   $0x4
  108e6a:	53                   	push   %ebx
  108e6b:	e8 d0 fe ff ff       	call   108d40 <syscall_set_retval4>
    syscall_set_retval5(&tf, 5);
  108e70:	83 c4 20             	add    $0x20,%esp
  108e73:	6a 05                	push   $0x5
  108e75:	53                   	push   %ebx
  108e76:	e8 d5 fe ff ff       	call   108d50 <syscall_set_retval5>
    if (tf.regs.ebx != 1 || tf.regs.ecx != 2 || tf.regs.edx != 3
  108e7b:	5b                   	pop    %ebx
  108e7c:	58                   	pop    %eax
  108e7d:	83 7c 24 10 01       	cmpl   $0x1,0x10(%esp)
  108e82:	75 34                	jne    108eb8 <TSyscallArg_test2+0xa8>
  108e84:	83 7c 24 18 02       	cmpl   $0x2,0x18(%esp)
  108e89:	75 2d                	jne    108eb8 <TSyscallArg_test2+0xa8>
  108e8b:	83 7c 24 14 03       	cmpl   $0x3,0x14(%esp)
  108e90:	75 26                	jne    108eb8 <TSyscallArg_test2+0xa8>
        || tf.regs.esi != 4 || tf.regs.edi != 5) {
  108e92:	83 7c 24 04 04       	cmpl   $0x4,0x4(%esp)
  108e97:	75 1f                	jne    108eb8 <TSyscallArg_test2+0xa8>
  108e99:	83 3c 24 05          	cmpl   $0x5,(%esp)
  108e9d:	75 19                	jne    108eb8 <TSyscallArg_test2+0xa8>
    if (tf.regs.eax != 7) {
  108e9f:	83 7c 24 1c 07       	cmpl   $0x7,0x1c(%esp)
  108ea4:	74 2a                	je     108ed0 <TSyscallArg_test2+0xc0>
        dprintf("test 2.3 failed: setting a return value changed errno.\n");
  108ea6:	68 40 df 10 00       	push   $0x10df40
  108eab:	e8 00 bc ff ff       	call   104ab0 <dprintf>
        return 1;
  108eb0:	5a                   	pop    %edx
  108eb1:	eb 8d                	jmp    108e40 <TSyscallArg_test2+0x30>
  108eb3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
        dprintf("test 2.2 failed: return values are not stored in ebx, ecx, edx, esi, edi.\n");
  108eb8:	68 f4 de 10 00       	push   $0x10def4
  108ebd:	e8 ee bb ff ff       	call   104ab0 <dprintf>
        return 1;
  108ec2:	59                   	pop    %ecx
  108ec3:	e9 78 ff ff ff       	jmp    108e40 <TSyscallArg_test2+0x30>
  108ec8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  108ecf:	00 
    dprintf("test 2 passed.\n");
  108ed0:	68 23 c9 10 00       	push   $0x10c923
  108ed5:	e8 d6 bb ff ff       	call   104ab0 <dprintf>
    return 0;
  108eda:	58                   	pop    %eax
  108edb:	31 c0                	xor    %eax,%eax
  108edd:	e9 63 ff ff ff       	jmp    108e45 <TSyscallArg_test2+0x35>
  108ee2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  108ee8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  108eef:	00 

00108ef0 <test_TSyscallArg>:

int test_TSyscallArg()
{
  108ef0:	53                   	push   %ebx
    return TSyscallArg_test1() + TSyscallArg_test2();
  108ef1:	e8 6a fe ff ff       	call   108d60 <TSyscallArg_test1>
  108ef6:	89 c3                	mov    %eax,%ebx
  108ef8:	e8 13 ff ff ff       	call   108e10 <TSyscallArg_test2>
  108efd:	01 d8                	add    %ebx,%eax
}
  108eff:	5b                   	pop    %ebx
  108f00:	c3                   	ret
  108f01:	66 90                	xchg   %ax,%ax
  108f03:	66 90                	xchg   %ax,%ax
  108f05:	66 90                	xchg   %ax,%ax
  108f07:	66 90                	xchg   %ax,%ax
  108f09:	66 90                	xchg   %ax,%ax
  108f0b:	66 90                	xchg   %ax,%ax
  108f0d:	66 90                	xchg   %ax,%ax
  108f0f:	90                   	nop

00108f10 <sys_puts>:
/**
 * Copies a string from user into buffer and prints it to the screen.
 * This is called by the user level "printf" library as a system call.
 */
void sys_puts(tf_t *tf)
{
  108f10:	83 ec 18             	sub    $0x18,%esp
  108f13:	89 74 24 0c          	mov    %esi,0xc(%esp)
  108f17:	89 7c 24 10          	mov    %edi,0x10(%esp)
    unsigned int cur_pid;
    unsigned int str_uva, str_len;
    unsigned int remain, cur_pos, nbytes;

    cur_pid = get_curid();
  108f1b:	e8 e0 f8 ff ff       	call   108800 <get_curid>
  108f20:	89 44 24 04          	mov    %eax,0x4(%esp)
  108f24:	89 c7                	mov    %eax,%edi
    str_uva = syscall_get_arg2(tf);
  108f26:	ff 74 24 1c          	push   0x1c(%esp)
  108f2a:	e8 81 fd ff ff       	call   108cb0 <syscall_get_arg2>
    str_len = syscall_get_arg3(tf);
  108f2f:	ff 74 24 20          	push   0x20(%esp)
    str_uva = syscall_get_arg2(tf);
  108f33:	89 c6                	mov    %eax,%esi
    str_len = syscall_get_arg3(tf);
  108f35:	e8 86 fd ff ff       	call   108cc0 <syscall_get_arg3>

    if (!(VM_USERLO <= str_uva && str_uva + str_len <= VM_USERHI)) {
  108f3a:	5a                   	pop    %edx
  108f3b:	59                   	pop    %ecx
  108f3c:	81 fe ff ff ff 3f    	cmp    $0x3fffffff,%esi
  108f42:	0f 86 b4 00 00 00    	jbe    108ffc <sys_puts+0xec>
  108f48:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  108f4c:	89 c3                	mov    %eax,%ebx
  108f4e:	8d 04 06             	lea    (%esi,%eax,1),%eax
  108f51:	3d 00 00 00 f0       	cmp    $0xf0000000,%eax
  108f56:	0f 87 9c 00 00 00    	ja     108ff8 <sys_puts+0xe8>
        if (remain < PAGESIZE - 1)
            nbytes = remain;
        else
            nbytes = PAGESIZE - 1;

        if (pt_copyin(cur_pid, cur_pos, sys_buf[cur_pid], nbytes) != nbytes) {
  108f5c:	c1 e7 0c             	shl    $0xc,%edi
  108f5f:	81 c7 00 f0 dd 00    	add    $0xddf000,%edi
    while (remain) {
  108f65:	85 db                	test   %ebx,%ebx
  108f67:	74 6b                	je     108fd4 <sys_puts+0xc4>
  108f69:	89 6c 24 14          	mov    %ebp,0x14(%esp)
  108f6d:	eb 18                	jmp    108f87 <sys_puts+0x77>
  108f6f:	90                   	nop
            syscall_set_errno(tf, E_MEM);
            return;
        }

        sys_buf[cur_pid][nbytes] = '\0';
  108f70:	c6 04 07 00          	movb   $0x0,(%edi,%eax,1)
#else
        KERN_INFO("%s", sys_buf[cur_pid]);
#endif

        remain -= nbytes;
        cur_pos += nbytes;
  108f74:	01 ee                	add    %ebp,%esi
        KERN_INFO("%s", sys_buf[cur_pid]);
  108f76:	57                   	push   %edi
  108f77:	68 ce c2 10 00       	push   $0x10c2ce
  108f7c:	e8 1f b8 ff ff       	call   1047a0 <debug_info>
    while (remain) {
  108f81:	59                   	pop    %ecx
  108f82:	58                   	pop    %eax
  108f83:	29 eb                	sub    %ebp,%ebx
  108f85:	74 49                	je     108fd0 <sys_puts+0xc0>
        if (remain < PAGESIZE - 1)
  108f87:	ba ff 0f 00 00       	mov    $0xfff,%edx
  108f8c:	39 d3                	cmp    %edx,%ebx
  108f8e:	0f 46 d3             	cmovbe %ebx,%edx
        if (pt_copyin(cur_pid, cur_pos, sys_buf[cur_pid], nbytes) != nbytes) {
  108f91:	52                   	push   %edx
  108f92:	89 54 24 04          	mov    %edx,0x4(%esp)
  108f96:	57                   	push   %edi
  108f97:	56                   	push   %esi
  108f98:	ff 74 24 10          	push   0x10(%esp)
  108f9c:	e8 6f ca ff ff       	call   105a10 <pt_copyin>
  108fa1:	83 c4 10             	add    $0x10,%esp
  108fa4:	89 c5                	mov    %eax,%ebp
  108fa6:	3b 04 24             	cmp    (%esp),%eax
  108fa9:	74 c5                	je     108f70 <sys_puts+0x60>
            syscall_set_errno(tf, E_MEM);
  108fab:	6a 01                	push   $0x1
  108fad:	ff 74 24 20          	push   0x20(%esp)
  108fb1:	e8 4a fd ff ff       	call   108d00 <syscall_set_errno>
            return;
  108fb6:	58                   	pop    %eax
  108fb7:	5a                   	pop    %edx
  108fb8:	8b 5c 24 08          	mov    0x8(%esp),%ebx
  108fbc:	8b 6c 24 14          	mov    0x14(%esp),%ebp
    }

    syscall_set_errno(tf, E_SUCC);
}
  108fc0:	8b 74 24 0c          	mov    0xc(%esp),%esi
  108fc4:	8b 7c 24 10          	mov    0x10(%esp),%edi
  108fc8:	83 c4 18             	add    $0x18,%esp
  108fcb:	c3                   	ret
  108fcc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  108fd0:	8b 6c 24 14          	mov    0x14(%esp),%ebp
    syscall_set_errno(tf, E_SUCC);
  108fd4:	6a 00                	push   $0x0
  108fd6:	ff 74 24 20          	push   0x20(%esp)
  108fda:	e8 21 fd ff ff       	call   108d00 <syscall_set_errno>
  108fdf:	58                   	pop    %eax
  108fe0:	5a                   	pop    %edx
  108fe1:	8b 5c 24 08          	mov    0x8(%esp),%ebx
}
  108fe5:	8b 74 24 0c          	mov    0xc(%esp),%esi
  108fe9:	8b 7c 24 10          	mov    0x10(%esp),%edi
  108fed:	83 c4 18             	add    $0x18,%esp
  108ff0:	c3                   	ret
  108ff1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  108ff8:	8b 5c 24 08          	mov    0x8(%esp),%ebx
        syscall_set_errno(tf, E_INVAL_ADDR);
  108ffc:	6a 04                	push   $0x4
  108ffe:	ff 74 24 20          	push   0x20(%esp)
  109002:	e8 f9 fc ff ff       	call   108d00 <syscall_set_errno>
        return;
  109007:	59                   	pop    %ecx
  109008:	5e                   	pop    %esi
}
  109009:	8b 74 24 0c          	mov    0xc(%esp),%esi
  10900d:	8b 7c 24 10          	mov    0x10(%esp),%edi
  109011:	83 c4 18             	add    $0x18,%esp
  109014:	c3                   	ret
  109015:	8d 76 00             	lea    0x0(%esi),%esi
  109018:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10901f:	00 

00109020 <sys_spawn>:
 * returning NUM_IDS in each of these error cases.
 */
void sys_spawn(tf_t *tf)
{
    // TODO [Lab 5]
}
  109020:	c3                   	ret
  109021:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  109028:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10902f:	00 

00109030 <sys_yield>:
 * Yields to another thread/process.
 * The user level library function sys_yield (defined in user/include/syscall.h)
 * does not take any argument and does not have any return values.
 * Do not forget to set the error number as E_SUCC.
 */
void sys_yield(tf_t *tf)
  109030:	c3                   	ret
  109031:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  109038:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10903f:	00 

00109040 <sys_fork>:
 * The test program is user/fork_test (elf_id 5).
 */
void sys_fork(tf_t *tf)
{
    // TODO [Lab 5] (optional)
    syscall_set_errno(tf, E_INVAL_CALLNR);
  109040:	6a 03                	push   $0x3
  109042:	ff 74 24 08          	push   0x8(%esp)
  109046:	e8 b5 fc ff ff       	call   108d00 <syscall_set_errno>
}
  10904b:	58                   	pop    %eax
  10904c:	5a                   	pop    %edx
  10904d:	c3                   	ret
  10904e:	66 90                	xchg   %ax,%ax

00109050 <sys_produce>:
 *     CPU <cpu>: Process <pid>: Consumed <item>
 * and set the error number to E_SUCC.
 */
static unsigned int nproduced[NUM_IDS];

void sys_produce(tf_t *tf)
  109050:	c3                   	ret
  109051:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  109058:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10905f:	00 

00109060 <sys_consume>:
{
    // TODO [Lab 6]
}

void sys_consume(tf_t *tf)
  109060:	c3                   	ret
  109061:	66 90                	xchg   %ax,%ax
  109063:	66 90                	xchg   %ax,%ax
  109065:	66 90                	xchg   %ax,%ax
  109067:	66 90                	xchg   %ax,%ax
  109069:	66 90                	xchg   %ax,%ax
  10906b:	66 90                	xchg   %ax,%ax
  10906d:	66 90                	xchg   %ax,%ax
  10906f:	90                   	nop

00109070 <bbuf_init>:
    unsigned int count;  // number of items in the buffer
} bbuf;

void bbuf_init(void)
{
    spinlock_init(&bbuf.lock);
  109070:	68 00 f0 e1 00       	push   $0xe1f000
  109075:	e8 96 cf ff ff       	call   106010 <spinlock_init>
    bbuf.head = 0;
    bbuf.count = 0;
}
  10907a:	58                   	pop    %eax
    bbuf.head = 0;
  10907b:	c7 05 30 f0 e1 00 00 	movl   $0x0,0xe1f030
  109082:	00 00 00 
    bbuf.count = 0;
  109085:	c7 05 34 f0 e1 00 00 	movl   $0x0,0xe1f034
  10908c:	00 00 00 
}
  10908f:	c3                   	ret

00109090 <bbuf_put>:
 * a different one for "not full" and for "not empty".
 */
void bbuf_put(unsigned int item)
{
    // TODO [Lab 6]
}
  109090:	c3                   	ret
  109091:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  109098:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10909f:	00 

001090a0 <bbuf_get>:
    unsigned int item = 0;

    // TODO [Lab 6]

    return item;
}
  1090a0:	31 c0                	xor    %eax,%eax
  1090a2:	c3                   	ret
  1090a3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  1090a8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1090af:	00 

001090b0 <bbuf_count>:

unsigned int bbuf_count(void)
{
    return bbuf.count;
}
  1090b0:	a1 34 f0 e1 00       	mov    0xe1f034,%eax
  1090b5:	c3                   	ret
  1090b6:	66 90                	xchg   %ax,%ax
  1090b8:	66 90                	xchg   %ax,%ax
  1090ba:	66 90                	xchg   %ax,%ax
  1090bc:	66 90                	xchg   %ax,%ax
  1090be:	66 90                	xchg   %ax,%ax

001090c0 <consumer_thread>:

static volatile unsigned int got_item, got_flag, put_flag;

static void consumer_thread(void)
{
    got_item = bbuf_get();
  1090c0:	e8 db ff ff ff       	call   1090a0 <bbuf_get>
  1090c5:	a3 40 f0 e1 00       	mov    %eax,0xe1f040
    got_flag = 1;
  1090ca:	c7 05 3c f0 e1 00 01 	movl   $0x1,0xe1f03c
  1090d1:	00 00 00 
  1090d4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  1090d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1090df:	00 
    while (1)
        thread_yield();
  1090e0:	e8 eb f7 ff ff       	call   1088d0 <thread_yield>
    while (1)
  1090e5:	eb f9                	jmp    1090e0 <consumer_thread+0x20>
  1090e7:	90                   	nop
  1090e8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1090ef:	00 

001090f0 <producer_thread>:
}

static void producer_thread(void)
{
    bbuf_put(999);
  1090f0:	68 e7 03 00 00       	push   $0x3e7
  1090f5:	e8 96 ff ff ff       	call   109090 <bbuf_put>
    put_flag = 1;
  1090fa:	58                   	pop    %eax
  1090fb:	c7 05 38 f0 e1 00 01 	movl   $0x1,0xe1f038
  109102:	00 00 00 
  109105:	8d 76 00             	lea    0x0(%esi),%esi
  109108:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10910f:	00 
    while (1)
        thread_yield();
  109110:	e8 bb f7 ff ff       	call   1088d0 <thread_yield>
    while (1)
  109115:	eb f9                	jmp    109110 <producer_thread+0x20>
  109117:	90                   	nop
  109118:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10911f:	00 

00109120 <TSyscall_test1>:
{
  109120:	53                   	push   %ebx
  109121:	83 ec 44             	sub    $0x44,%esp
    memzero(tf, sizeof(*tf));
  109124:	6a 44                	push   $0x44
  109126:	8d 5c 24 04          	lea    0x4(%esp),%ebx
  10912a:	53                   	push   %ebx
  10912b:	e8 00 b5 ff ff       	call   104630 <memzero>
    tf->regs.eax = SYS_spawn;
  109130:	c7 44 24 24 01 00 00 	movl   $0x1,0x24(%esp)
  109137:	00 
    tf->regs.ebx = elf_id;
  109138:	c7 44 24 18 63 00 00 	movl   $0x63,0x18(%esp)
  10913f:	00 
    tf->regs.ecx = quota;
  109140:	c7 44 24 20 64 00 00 	movl   $0x64,0x20(%esp)
  109147:	00 
    sys_spawn(tf);
  109148:	53                   	push   %ebx
  109149:	e8 d2 fe ff ff       	call   109020 <sys_spawn>
    if (tf.regs.eax != E_INVAL_PID || tf.regs.ebx != NUM_IDS) {
  10914e:	8b 44 24 28          	mov    0x28(%esp),%eax
  109152:	8b 54 24 1c          	mov    0x1c(%esp),%edx
  109156:	89 dc                	mov    %ebx,%esp
  109158:	83 f8 05             	cmp    $0x5,%eax
  10915b:	75 05                	jne    109162 <TSyscall_test1+0x42>
  10915d:	83 fa 40             	cmp    $0x40,%edx
  109160:	74 1e                	je     109180 <TSyscall_test1+0x60>
        dprintf("test 1.1 failed: invalid elf_id: (errno %d != %d || pid %d != %d)\n",
  109162:	6a 40                	push   $0x40
  109164:	52                   	push   %edx
  109165:	6a 05                	push   $0x5
  109167:	50                   	push   %eax
  109168:	68 78 df 10 00       	push   $0x10df78
  10916d:	e8 3e b9 ff ff       	call   104ab0 <dprintf>
        return 1;
  109172:	83 c4 14             	add    $0x14,%esp
  109175:	b8 01 00 00 00       	mov    $0x1,%eax
}
  10917a:	83 c4 44             	add    $0x44,%esp
  10917d:	5b                   	pop    %ebx
  10917e:	c3                   	ret
  10917f:	90                   	nop
    memzero(tf, sizeof(*tf));
  109180:	6a 44                	push   $0x44
  109182:	53                   	push   %ebx
  109183:	e8 a8 b4 ff ff       	call   104630 <memzero>
    tf->regs.eax = SYS_spawn;
  109188:	c7 44 24 24 01 00 00 	movl   $0x1,0x24(%esp)
  10918f:	00 
    tf->regs.ebx = elf_id;
  109190:	c7 44 24 18 01 00 00 	movl   $0x1,0x18(%esp)
  109197:	00 
    tf->regs.ecx = quota;
  109198:	c7 44 24 20 00 e1 f5 	movl   $0x5f5e100,0x20(%esp)
  10919f:	05 
    sys_spawn(tf);
  1091a0:	53                   	push   %ebx
  1091a1:	e8 7a fe ff ff       	call   109020 <sys_spawn>
    if (tf.regs.eax != E_EXCEEDS_QUOTA || tf.regs.ebx != NUM_IDS) {
  1091a6:	8b 44 24 28          	mov    0x28(%esp),%eax
  1091aa:	8b 54 24 1c          	mov    0x1c(%esp),%edx
  1091ae:	83 c4 0c             	add    $0xc,%esp
  1091b1:	83 f8 17             	cmp    $0x17,%eax
  1091b4:	75 05                	jne    1091bb <TSyscall_test1+0x9b>
  1091b6:	83 fa 40             	cmp    $0x40,%edx
  1091b9:	74 15                	je     1091d0 <TSyscall_test1+0xb0>
        dprintf("test 1.2 failed: quota too large: (errno %d != %d || pid %d != %d)\n",
  1091bb:	6a 40                	push   $0x40
  1091bd:	52                   	push   %edx
  1091be:	6a 17                	push   $0x17
  1091c0:	50                   	push   %eax
  1091c1:	68 bc df 10 00       	push   $0x10dfbc
  1091c6:	e8 e5 b8 ff ff       	call   104ab0 <dprintf>
        return 1;
  1091cb:	83 c4 14             	add    $0x14,%esp
  1091ce:	eb a5                	jmp    109175 <TSyscall_test1+0x55>
    dprintf("test 1 passed.\n");
  1091d0:	68 13 c9 10 00       	push   $0x10c913
  1091d5:	e8 d6 b8 ff ff       	call   104ab0 <dprintf>
    return 0;
  1091da:	58                   	pop    %eax
  1091db:	31 c0                	xor    %eax,%eax
  1091dd:	eb 9b                	jmp    10917a <TSyscall_test1+0x5a>
  1091df:	90                   	nop

001091e0 <TSyscall_test2>:
{
  1091e0:	53                   	push   %ebx
  1091e1:	83 ec 44             	sub    $0x44,%esp
    memzero(tf, sizeof(*tf));
  1091e4:	6a 44                	push   $0x44
  1091e6:	8d 5c 24 04          	lea    0x4(%esp),%ebx
  1091ea:	53                   	push   %ebx
  1091eb:	e8 40 b4 ff ff       	call   104630 <memzero>
    tf->regs.eax = SYS_spawn;
  1091f0:	c7 44 24 24 01 00 00 	movl   $0x1,0x24(%esp)
  1091f7:	00 
    tf->regs.ebx = elf_id;
  1091f8:	c7 44 24 18 01 00 00 	movl   $0x1,0x18(%esp)
  1091ff:	00 
    tf->regs.ecx = quota;
  109200:	c7 44 24 20 64 00 00 	movl   $0x64,0x20(%esp)
  109207:	00 
    sys_spawn(tf);
  109208:	53                   	push   %ebx
  109209:	e8 12 fe ff ff       	call   109020 <sys_spawn>
    if (tf.regs.eax != E_SUCC || pid == 0 || pid >= NUM_IDS) {
  10920e:	8b 44 24 28          	mov    0x28(%esp),%eax
    pid = tf.regs.ebx;
  109212:	8b 5c 24 1c          	mov    0x1c(%esp),%ebx
    if (tf.regs.eax != E_SUCC || pid == 0 || pid >= NUM_IDS) {
  109216:	83 c4 0c             	add    $0xc,%esp
  109219:	85 c0                	test   %eax,%eax
  10921b:	75 08                	jne    109225 <TSyscall_test2+0x45>
  10921d:	8d 53 ff             	lea    -0x1(%ebx),%edx
  109220:	83 fa 3e             	cmp    $0x3e,%edx
  109223:	76 1b                	jbe    109240 <TSyscall_test2+0x60>
        dprintf("test 2.1 failed: spawn ping: (errno %d != %d || pid = %d)\n",
  109225:	53                   	push   %ebx
  109226:	6a 00                	push   $0x0
  109228:	50                   	push   %eax
  109229:	68 00 e0 10 00       	push   $0x10e000
  10922e:	e8 7d b8 ff ff       	call   104ab0 <dprintf>
        return 1;
  109233:	83 c4 10             	add    $0x10,%esp
}
  109236:	83 c4 44             	add    $0x44,%esp
        return 1;
  109239:	b8 01 00 00 00       	mov    $0x1,%eax
}
  10923e:	5b                   	pop    %ebx
  10923f:	c3                   	ret
    if (tcb_get_state(pid) != TSTATE_READY) {
  109240:	53                   	push   %ebx
  109241:	e8 ca ef ff ff       	call   108210 <tcb_get_state>
  109246:	5a                   	pop    %edx
  109247:	85 c0                	test   %eax,%eax
  109249:	75 15                	jne    109260 <TSyscall_test2+0x80>
    dprintf("test 2 passed.\n");
  10924b:	68 23 c9 10 00       	push   $0x10c923
  109250:	e8 5b b8 ff ff       	call   104ab0 <dprintf>
    return 0;
  109255:	58                   	pop    %eax
  109256:	31 c0                	xor    %eax,%eax
}
  109258:	83 c4 44             	add    $0x44,%esp
  10925b:	5b                   	pop    %ebx
  10925c:	c3                   	ret
  10925d:	8d 76 00             	lea    0x0(%esi),%esi
        dprintf("test 2.2 failed: new process is not ready: (%d != %d)\n",
  109260:	53                   	push   %ebx
  109261:	e8 aa ef ff ff       	call   108210 <tcb_get_state>
  109266:	6a 00                	push   $0x0
  109268:	50                   	push   %eax
  109269:	68 3c e0 10 00       	push   $0x10e03c
  10926e:	e8 3d b8 ff ff       	call   104ab0 <dprintf>
        return 1;
  109273:	83 c4 10             	add    $0x10,%esp
  109276:	eb be                	jmp    109236 <TSyscall_test2+0x56>
  109278:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10927f:	00 

00109280 <test_TSyscall>:
{
  109280:	53                   	push   %ebx
    return TSyscall_test1() + TSyscall_test2();
  109281:	e8 9a fe ff ff       	call   109120 <TSyscall_test1>
  109286:	89 c3                	mov    %eax,%ebx
  109288:	e8 53 ff ff ff       	call   1091e0 <TSyscall_test2>
  10928d:	01 d8                	add    %ebx,%eax
}
  10928f:	5b                   	pop    %ebx
  109290:	c3                   	ret
  109291:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  109298:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10929f:	00 

001092a0 <BBuffer_test1>:
}

int BBuffer_test1()
{
  1092a0:	53                   	push   %ebx
    unsigned int i, item;

    if (bbuf_count() != 0) {
  1092a1:	e8 0a fe ff ff       	call   1090b0 <bbuf_count>
  1092a6:	85 c0                	test   %eax,%eax
  1092a8:	75 76                	jne    109320 <BBuffer_test1+0x80>
        dprintf("test 1.1 failed: buffer not empty at start (%d)\n", bbuf_count());
        return 1;
    }
    for (i = 1; i <= 3; i++)
        bbuf_put(i);
  1092aa:	6a 01                	push   $0x1
    if (bbuf_count() != 3) {
        dprintf("test 1.2 failed: (count %d != 3)\n", bbuf_count());
        return 1;
    }
    for (i = 1; i <= 3; i++) {
  1092ac:	bb 01 00 00 00       	mov    $0x1,%ebx
        bbuf_put(i);
  1092b1:	e8 da fd ff ff       	call   109090 <bbuf_put>
  1092b6:	6a 02                	push   $0x2
  1092b8:	e8 d3 fd ff ff       	call   109090 <bbuf_put>
  1092bd:	6a 03                	push   $0x3
  1092bf:	e8 cc fd ff ff       	call   109090 <bbuf_put>
    if (bbuf_count() != 3) {
  1092c4:	e8 e7 fd ff ff       	call   1090b0 <bbuf_count>
  1092c9:	83 c4 0c             	add    $0xc,%esp
  1092cc:	83 f8 03             	cmp    $0x3,%eax
  1092cf:	75 2f                	jne    109300 <BBuffer_test1+0x60>
        if ((item = bbuf_get()) != i) {
  1092d1:	e8 ca fd ff ff       	call   1090a0 <bbuf_get>
  1092d6:	39 c3                	cmp    %eax,%ebx
  1092d8:	75 76                	jne    109350 <BBuffer_test1+0xb0>
    for (i = 1; i <= 3; i++) {
  1092da:	83 c3 01             	add    $0x1,%ebx
  1092dd:	83 fb 04             	cmp    $0x4,%ebx
  1092e0:	75 ef                	jne    1092d1 <BBuffer_test1+0x31>
            dprintf("test 1.3 failed: not FIFO (got %d, expected %d)\n", item, i);
            return 1;
        }
    }
    if (bbuf_count() != 0) {
  1092e2:	e8 c9 fd ff ff       	call   1090b0 <bbuf_count>
  1092e7:	85 c0                	test   %eax,%eax
  1092e9:	75 4d                	jne    109338 <BBuffer_test1+0x98>
        dprintf("test 1.4 failed: (count %d != 0)\n", bbuf_count());
        return 1;
    }
    dprintf("test 1 passed.\n");
  1092eb:	68 13 c9 10 00       	push   $0x10c913
  1092f0:	e8 bb b7 ff ff       	call   104ab0 <dprintf>
    return 0;
  1092f5:	58                   	pop    %eax
  1092f6:	31 c0                	xor    %eax,%eax
}
  1092f8:	5b                   	pop    %ebx
  1092f9:	c3                   	ret
  1092fa:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
        dprintf("test 1.2 failed: (count %d != 3)\n", bbuf_count());
  109300:	e8 ab fd ff ff       	call   1090b0 <bbuf_count>
  109305:	50                   	push   %eax
  109306:	68 a8 e0 10 00       	push   $0x10e0a8
  10930b:	e8 a0 b7 ff ff       	call   104ab0 <dprintf>
        return 1;
  109310:	5b                   	pop    %ebx
  109311:	58                   	pop    %eax
        return 1;
  109312:	b8 01 00 00 00       	mov    $0x1,%eax
}
  109317:	5b                   	pop    %ebx
  109318:	c3                   	ret
  109319:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        dprintf("test 1.1 failed: buffer not empty at start (%d)\n", bbuf_count());
  109320:	e8 8b fd ff ff       	call   1090b0 <bbuf_count>
  109325:	50                   	push   %eax
  109326:	68 74 e0 10 00       	push   $0x10e074
  10932b:	e8 80 b7 ff ff       	call   104ab0 <dprintf>
        return 1;
  109330:	58                   	pop    %eax
  109331:	5a                   	pop    %edx
  109332:	eb de                	jmp    109312 <BBuffer_test1+0x72>
  109334:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        dprintf("test 1.4 failed: (count %d != 0)\n", bbuf_count());
  109338:	e8 73 fd ff ff       	call   1090b0 <bbuf_count>
  10933d:	50                   	push   %eax
  10933e:	68 00 e1 10 00       	push   $0x10e100
  109343:	e8 68 b7 ff ff       	call   104ab0 <dprintf>
        return 1;
  109348:	5a                   	pop    %edx
  109349:	59                   	pop    %ecx
  10934a:	eb c6                	jmp    109312 <BBuffer_test1+0x72>
  10934c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
            dprintf("test 1.3 failed: not FIFO (got %d, expected %d)\n", item, i);
  109350:	53                   	push   %ebx
  109351:	50                   	push   %eax
  109352:	68 cc e0 10 00       	push   $0x10e0cc
  109357:	e8 54 b7 ff ff       	call   104ab0 <dprintf>
            return 1;
  10935c:	83 c4 0c             	add    $0xc,%esp
  10935f:	eb b1                	jmp    109312 <BBuffer_test1+0x72>
  109361:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  109368:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10936f:	00 

00109370 <BBuffer_test2>:

int BBuffer_test2()
{
  109370:	53                   	push   %ebx
    unsigned int pid = thread_spawn(entry, 0, 100);
  109371:	6a 64                	push   $0x64
  109373:	6a 00                	push   $0x0
  109375:	68 c0 90 10 00       	push   $0x1090c0
  10937a:	e8 31 f5 ff ff       	call   1088b0 <thread_spawn>
  10937f:	89 c3                	mov    %eax,%ebx
    seg_init_proc(get_pcpu_idx(), pid);  // set up its kernel stack header
  109381:	e8 da cf ff ff       	call   106360 <get_pcpu_idx>
  109386:	53                   	push   %ebx
  109387:	50                   	push   %eax
  109388:	e8 e3 be ff ff       	call   105270 <seg_init_proc>
    unsigned int pid = spawn_kthread(consumer_thread);

    thread_yield();  // the consumer runs and must block on the empty buffer
  10938d:	e8 3e f5 ff ff       	call   1088d0 <thread_yield>
    if (got_flag != 0 || tcb_get_state(pid) != TSTATE_SLEEP) {
  109392:	8b 0d 3c f0 e1 00    	mov    0xe1f03c,%ecx
  109398:	83 c4 14             	add    $0x14,%esp
  10939b:	85 c9                	test   %ecx,%ecx
  10939d:	75 0c                	jne    1093ab <BBuffer_test2+0x3b>
  10939f:	53                   	push   %ebx
  1093a0:	e8 6b ee ff ff       	call   108210 <tcb_get_state>
  1093a5:	5a                   	pop    %edx
  1093a6:	83 f8 02             	cmp    $0x2,%eax
  1093a9:	74 25                	je     1093d0 <BBuffer_test2+0x60>
        dprintf("test 2.1 failed: consumer did not sleep on an empty buffer (state %d)\n",
  1093ab:	53                   	push   %ebx
  1093ac:	e8 5f ee ff ff       	call   108210 <tcb_get_state>
  1093b1:	50                   	push   %eax
  1093b2:	68 24 e1 10 00       	push   $0x10e124
  1093b7:	e8 f4 b6 ff ff       	call   104ab0 <dprintf>
                tcb_get_state(pid));
        return 1;
  1093bc:	83 c4 0c             	add    $0xc,%esp
  1093bf:	b8 01 00 00 00       	mov    $0x1,%eax
                got_flag, got_item, bbuf_count());
        return 1;
    }
    dprintf("test 2 passed.\n");
    return 0;
}
  1093c4:	5b                   	pop    %ebx
  1093c5:	c3                   	ret
  1093c6:	66 90                	xchg   %ax,%ax
  1093c8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1093cf:	00 
    bbuf_put(42);
  1093d0:	6a 2a                	push   $0x2a
  1093d2:	e8 b9 fc ff ff       	call   109090 <bbuf_put>
    if (tcb_get_state(pid) != TSTATE_READY) {
  1093d7:	53                   	push   %ebx
  1093d8:	e8 33 ee ff ff       	call   108210 <tcb_get_state>
  1093dd:	5a                   	pop    %edx
  1093de:	59                   	pop    %ecx
  1093df:	85 c0                	test   %eax,%eax
  1093e1:	75 3d                	jne    109420 <BBuffer_test2+0xb0>
    thread_yield();  // the consumer takes the item
  1093e3:	e8 e8 f4 ff ff       	call   1088d0 <thread_yield>
    if (got_flag != 1 || got_item != 42 || bbuf_count() != 0) {
  1093e8:	83 3d 3c f0 e1 00 01 	cmpl   $0x1,0xe1f03c
  1093ef:	75 09                	jne    1093fa <BBuffer_test2+0x8a>
  1093f1:	83 3d 40 f0 e1 00 2a 	cmpl   $0x2a,0xe1f040
  1093f8:	74 46                	je     109440 <BBuffer_test2+0xd0>
        dprintf("test 2.3 failed: (flag %d, item %d != 42, count %d)\n",
  1093fa:	e8 b1 fc ff ff       	call   1090b0 <bbuf_count>
  1093ff:	89 c2                	mov    %eax,%edx
  109401:	a1 40 f0 e1 00       	mov    0xe1f040,%eax
  109406:	52                   	push   %edx
  109407:	50                   	push   %eax
  109408:	ff 35 3c f0 e1 00    	push   0xe1f03c
  10940e:	68 b0 e1 10 00       	push   $0x10e1b0
  109413:	e8 98 b6 ff ff       	call   104ab0 <dprintf>
        return 1;
  109418:	83 c4 10             	add    $0x10,%esp
  10941b:	eb a2                	jmp    1093bf <BBuffer_test2+0x4f>
  10941d:	8d 76 00             	lea    0x0(%esi),%esi
        dprintf("test 2.2 failed: bbuf_put did not wake up the consumer (state %d)\n",
  109420:	53                   	push   %ebx
  109421:	e8 ea ed ff ff       	call   108210 <tcb_get_state>
  109426:	50                   	push   %eax
  109427:	68 6c e1 10 00       	push   $0x10e16c
  10942c:	e8 7f b6 ff ff       	call   104ab0 <dprintf>
        return 1;
  109431:	83 c4 0c             	add    $0xc,%esp
  109434:	eb 89                	jmp    1093bf <BBuffer_test2+0x4f>
  109436:	66 90                	xchg   %ax,%ax
  109438:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10943f:	00 
    if (got_flag != 1 || got_item != 42 || bbuf_count() != 0) {
  109440:	e8 6b fc ff ff       	call   1090b0 <bbuf_count>
  109445:	85 c0                	test   %eax,%eax
  109447:	75 b1                	jne    1093fa <BBuffer_test2+0x8a>
    dprintf("test 2 passed.\n");
  109449:	68 23 c9 10 00       	push   $0x10c923
  10944e:	e8 5d b6 ff ff       	call   104ab0 <dprintf>
    return 0;
  109453:	58                   	pop    %eax
  109454:	31 c0                	xor    %eax,%eax
}
  109456:	5b                   	pop    %ebx
  109457:	c3                   	ret
  109458:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10945f:	00 

00109460 <BBuffer_test3>:

int BBuffer_test3()
{
  109460:	83 ec 08             	sub    $0x8,%esp
  109463:	89 1c 24             	mov    %ebx,(%esp)
  109466:	bb 64 00 00 00       	mov    $0x64,%ebx
  10946b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    unsigned int i, item, pid;

    for (i = 0; i < BBUF_SIZE; i++)
        bbuf_put(100 + i);
  109470:	53                   	push   %ebx
    for (i = 0; i < BBUF_SIZE; i++)
  109471:	83 c3 01             	add    $0x1,%ebx
        bbuf_put(100 + i);
  109474:	e8 17 fc ff ff       	call   109090 <bbuf_put>
    for (i = 0; i < BBUF_SIZE; i++)
  109479:	58                   	pop    %eax
  10947a:	83 fb 6e             	cmp    $0x6e,%ebx
  10947d:	75 f1                	jne    109470 <BBuffer_test3+0x10>
    unsigned int pid = thread_spawn(entry, 0, 100);
  10947f:	6a 64                	push   $0x64
  109481:	6a 00                	push   $0x0
  109483:	68 f0 90 10 00       	push   $0x1090f0
  109488:	e8 23 f4 ff ff       	call   1088b0 <thread_spawn>
  10948d:	89 c3                	mov    %eax,%ebx
    seg_init_proc(get_pcpu_idx(), pid);  // set up its kernel stack header
  10948f:	e8 cc ce ff ff       	call   106360 <get_pcpu_idx>
  109494:	53                   	push   %ebx
  109495:	50                   	push   %eax
  109496:	e8 d5 bd ff ff       	call   105270 <seg_init_proc>
    pid = spawn_kthread(producer_thread);
    thread_yield();  // the producer runs and must block on the full buffer
  10949b:	e8 30 f4 ff ff       	call   1088d0 <thread_yield>
    if (put_flag != 0 || tcb_get_state(pid) != TSTATE_SLEEP
  1094a0:	8b 0d 38 f0 e1 00    	mov    0xe1f038,%ecx
  1094a6:	83 c4 14             	add    $0x14,%esp
  1094a9:	85 c9                	test   %ecx,%ecx
  1094ab:	75 0c                	jne    1094b9 <BBuffer_test3+0x59>
  1094ad:	53                   	push   %ebx
  1094ae:	e8 5d ed ff ff       	call   108210 <tcb_get_state>
  1094b3:	5a                   	pop    %edx
  1094b4:	83 f8 02             	cmp    $0x2,%eax
  1094b7:	74 37                	je     1094f0 <BBuffer_test3+0x90>
  1094b9:	89 74 24 04          	mov    %esi,0x4(%esp)
        || bbuf_count() != BBUF_SIZE) {
        dprintf("test 3.1 failed: producer did not sleep on a full buffer (state %d, count %d)\n",
  1094bd:	e8 ee fb ff ff       	call   1090b0 <bbuf_count>
  1094c2:	53                   	push   %ebx
  1094c3:	89 c6                	mov    %eax,%esi
  1094c5:	e8 46 ed ff ff       	call   108210 <tcb_get_state>
  1094ca:	56                   	push   %esi
  1094cb:	50                   	push   %eax
  1094cc:	68 e8 e1 10 00       	push   $0x10e1e8
  1094d1:	e8 da b5 ff ff       	call   104ab0 <dprintf>
                tcb_get_state(pid), bbuf_count());
        return 1;
  1094d6:	83 c4 10             	add    $0x10,%esp
  1094d9:	8b 74 24 04          	mov    0x4(%esp),%esi
  1094dd:	b8 01 00 00 00       	mov    $0x1,%eax
        dprintf("test 3.5 failed: (got %d != 999)\n", item);
        return 1;
    }
    dprintf("test 3 passed.\n");
    return 0;
}
  1094e2:	8b 1c 24             	mov    (%esp),%ebx
  1094e5:	83 c4 08             	add    $0x8,%esp
  1094e8:	c3                   	ret
  1094e9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        || bbuf_count() != BBUF_SIZE) {
  1094f0:	e8 bb fb ff ff       	call   1090b0 <bbuf_count>
  1094f5:	83 f8 0a             	cmp    $0xa,%eax
  1094f8:	75 bf                	jne    1094b9 <BBuffer_test3+0x59>
    if ((item = bbuf_get()) != 100) {
  1094fa:	e8 a1 fb ff ff       	call   1090a0 <bbuf_get>
  1094ff:	83 f8 64             	cmp    $0x64,%eax
  109502:	75 4c                	jne    109550 <BBuffer_test3+0xf0>
    thread_yield();  // the producer adds its item
  109504:	e8 c7 f3 ff ff       	call   1088d0 <thread_yield>
    if (put_flag != 1 || bbuf_count() != BBUF_SIZE) {
  109509:	83 3d 38 f0 e1 00 01 	cmpl   $0x1,0xe1f038
  109510:	75 50                	jne    109562 <BBuffer_test3+0x102>
  109512:	e8 99 fb ff ff       	call   1090b0 <bbuf_count>
  109517:	83 f8 0a             	cmp    $0xa,%eax
  10951a:	75 46                	jne    109562 <BBuffer_test3+0x102>
  10951c:	bb 65 00 00 00       	mov    $0x65,%ebx
        if ((item = bbuf_get()) != 100 + i) {
  109521:	e8 7a fb ff ff       	call   1090a0 <bbuf_get>
  109526:	39 d8                	cmp    %ebx,%eax
  109528:	75 56                	jne    109580 <BBuffer_test3+0x120>
    for (i = 1; i < BBUF_SIZE; i++) {
  10952a:	83 c3 01             	add    $0x1,%ebx
  10952d:	83 fb 6e             	cmp    $0x6e,%ebx
  109530:	75 ef                	jne    109521 <BBuffer_test3+0xc1>
    if ((item = bbuf_get()) != 999) {
  109532:	e8 69 fb ff ff       	call   1090a0 <bbuf_get>
  109537:	3d e7 03 00 00       	cmp    $0x3e7,%eax
  10953c:	74 56                	je     109594 <BBuffer_test3+0x134>
        dprintf("test 3.5 failed: (got %d != 999)\n", item);
  10953e:	50                   	push   %eax
  10953f:	68 c0 e2 10 00       	push   $0x10e2c0
  109544:	e8 67 b5 ff ff       	call   104ab0 <dprintf>
        return 1;
  109549:	5a                   	pop    %edx
  10954a:	59                   	pop    %ecx
  10954b:	eb 90                	jmp    1094dd <BBuffer_test3+0x7d>
  10954d:	8d 76 00             	lea    0x0(%esi),%esi
        dprintf("test 3.2 failed: (got %d != 100)\n", item);
  109550:	50                   	push   %eax
  109551:	68 38 e2 10 00       	push   $0x10e238
  109556:	e8 55 b5 ff ff       	call   104ab0 <dprintf>
        return 1;
  10955b:	5b                   	pop    %ebx
  10955c:	58                   	pop    %eax
  10955d:	e9 7b ff ff ff       	jmp    1094dd <BBuffer_test3+0x7d>
        dprintf("test 3.3 failed: producer was not woken up (flag %d, count %d)\n",
  109562:	e8 49 fb ff ff       	call   1090b0 <bbuf_count>
  109567:	50                   	push   %eax
  109568:	ff 35 38 f0 e1 00    	push   0xe1f038
  10956e:	68 5c e2 10 00       	push   $0x10e25c
  109573:	e8 38 b5 ff ff       	call   104ab0 <dprintf>
        return 1;
  109578:	83 c4 0c             	add    $0xc,%esp
  10957b:	e9 5d ff ff ff       	jmp    1094dd <BBuffer_test3+0x7d>
            dprintf("test 3.4 failed: (got %d != %d)\n", item, 100 + i);
  109580:	53                   	push   %ebx
  109581:	50                   	push   %eax
  109582:	68 9c e2 10 00       	push   $0x10e29c
  109587:	e8 24 b5 ff ff       	call   104ab0 <dprintf>
            return 1;
  10958c:	83 c4 0c             	add    $0xc,%esp
  10958f:	e9 49 ff ff ff       	jmp    1094dd <BBuffer_test3+0x7d>
    dprintf("test 3 passed.\n");
  109594:	68 87 c9 10 00       	push   $0x10c987
  109599:	e8 12 b5 ff ff       	call   104ab0 <dprintf>
    return 0;
  10959e:	58                   	pop    %eax
  10959f:	31 c0                	xor    %eax,%eax
  1095a1:	e9 3c ff ff ff       	jmp    1094e2 <BBuffer_test3+0x82>
  1095a6:	66 90                	xchg   %ax,%ax
  1095a8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1095af:	00 

001095b0 <test_BBuffer>:

int test_BBuffer()
{
    return BBuffer_test1() || BBuffer_test2() || BBuffer_test3();
  1095b0:	e8 eb fc ff ff       	call   1092a0 <BBuffer_test1>
  1095b5:	85 c0                	test   %eax,%eax
  1095b7:	74 07                	je     1095c0 <test_BBuffer+0x10>
}
  1095b9:	c3                   	ret
  1095ba:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    return BBuffer_test1() || BBuffer_test2() || BBuffer_test3();
  1095c0:	e8 ab fd ff ff       	call   109370 <BBuffer_test2>
  1095c5:	85 c0                	test   %eax,%eax
  1095c7:	75 f0                	jne    1095b9 <test_BBuffer+0x9>
  1095c9:	e9 92 fe ff ff       	jmp    109460 <BBuffer_test3>
  1095ce:	66 90                	xchg   %ax,%ax

001095d0 <syscall_dispatch>:

#include "import.h"
#include <kern/fs/sysfile.h>

void syscall_dispatch(tf_t *tf)
{
  1095d0:	53                   	push   %ebx
  1095d1:	8b 5c 24 08          	mov    0x8(%esp),%ebx
    unsigned int nr;

    nr = syscall_get_arg1(tf);
  1095d5:	53                   	push   %ebx
  1095d6:	e8 c5 f6 ff ff       	call   108ca0 <syscall_get_arg1>

    switch (nr) {
  1095db:	59                   	pop    %ecx
  1095dc:	83 f8 0e             	cmp    $0xe,%eax
  1095df:	0f 87 f1 00 00 00    	ja     1096d6 <syscall_dispatch+0x106>
        break;
    case SYS_produce:
        sys_produce(tf);
        break;
    case SYS_consume:
        sys_consume(tf);
  1095e5:	89 5c 24 08          	mov    %ebx,0x8(%esp)
    switch (nr) {
  1095e9:	ff 24 85 90 ee 10 00 	jmp    *0x10ee90(,%eax,4)
        sys_fstat(tf);
        break;
    default:
        syscall_set_errno(tf, E_INVAL_CALLNR);
    }
}
  1095f0:	5b                   	pop    %ebx
        sys_produce(tf);
  1095f1:	e9 5a fa ff ff       	jmp    109050 <sys_produce>
  1095f6:	66 90                	xchg   %ax,%ax
  1095f8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1095ff:	00 
}
  109600:	5b                   	pop    %ebx
        sys_consume(tf);
  109601:	e9 5a fa ff ff       	jmp    109060 <sys_consume>
  109606:	66 90                	xchg   %ax,%ax
  109608:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10960f:	00 
}
  109610:	5b                   	pop    %ebx
        sys_puts(tf);
  109611:	e9 fa f8 ff ff       	jmp    108f10 <sys_puts>
  109616:	66 90                	xchg   %ax,%ax
  109618:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10961f:	00 
}
  109620:	5b                   	pop    %ebx
        sys_spawn(tf);
  109621:	e9 fa f9 ff ff       	jmp    109020 <sys_spawn>
  109626:	66 90                	xchg   %ax,%ax
  109628:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10962f:	00 
}
  109630:	5b                   	pop    %ebx
        sys_yield(tf);
  109631:	e9 fa f9 ff ff       	jmp    109030 <sys_yield>
  109636:	66 90                	xchg   %ax,%ax
  109638:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10963f:	00 
}
  109640:	5b                   	pop    %ebx
        sys_open(tf);
  109641:	e9 fa 26 00 00       	jmp    10bd40 <sys_open>
  109646:	66 90                	xchg   %ax,%ax
  109648:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10964f:	00 
}
  109650:	5b                   	pop    %ebx
        sys_close(tf);
  109651:	e9 9a 22 00 00       	jmp    10b8f0 <sys_close>
  109656:	66 90                	xchg   %ax,%ax
  109658:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10965f:	00 
}
  109660:	5b                   	pop    %ebx
        sys_read(tf);
  109661:	e9 6a 22 00 00       	jmp    10b8d0 <sys_read>
  109666:	66 90                	xchg   %ax,%ax
  109668:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10966f:	00 
}
  109670:	5b                   	pop    %ebx
        sys_write(tf);
  109671:	e9 6a 22 00 00       	jmp    10b8e0 <sys_write>
  109676:	66 90                	xchg   %ax,%ax
  109678:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10967f:	00 
}
  109680:	5b                   	pop    %ebx
        sys_mkdir(tf);
  109681:	e9 1a 28 00 00       	jmp    10bea0 <sys_mkdir>
  109686:	66 90                	xchg   %ax,%ax
  109688:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10968f:	00 
}
  109690:	5b                   	pop    %ebx
        sys_chdir(tf);
  109691:	e9 ca 28 00 00       	jmp    10bf60 <sys_chdir>
  109696:	66 90                	xchg   %ax,%ax
  109698:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10969f:	00 
}
  1096a0:	5b                   	pop    %ebx
        sys_link(tf);
  1096a1:	e9 6a 22 00 00       	jmp    10b910 <sys_link>
  1096a6:	66 90                	xchg   %ax,%ax
  1096a8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1096af:	00 
}
  1096b0:	5b                   	pop    %ebx
        sys_unlink(tf);
  1096b1:	e9 fa 23 00 00       	jmp    10bab0 <sys_unlink>
  1096b6:	66 90                	xchg   %ax,%ax
  1096b8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1096bf:	00 
}
  1096c0:	5b                   	pop    %ebx
        sys_fstat(tf);
  1096c1:	e9 3a 22 00 00       	jmp    10b900 <sys_fstat>
  1096c6:	66 90                	xchg   %ax,%ax
  1096c8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1096cf:	00 
}
  1096d0:	5b                   	pop    %ebx
        sys_fork(tf);
  1096d1:	e9 6a f9 ff ff       	jmp    109040 <sys_fork>
        syscall_set_errno(tf, E_INVAL_CALLNR);
  1096d6:	6a 03                	push   $0x3
  1096d8:	53                   	push   %ebx
  1096d9:	e8 22 f6 ff ff       	call   108d00 <syscall_set_errno>
  1096de:	58                   	pop    %eax
  1096df:	5a                   	pop    %edx
}
  1096e0:	5b                   	pop    %ebx
  1096e1:	c3                   	ret
  1096e2:	66 90                	xchg   %ax,%ax
  1096e4:	66 90                	xchg   %ax,%ax
  1096e6:	66 90                	xchg   %ax,%ax
  1096e8:	66 90                	xchg   %ax,%ax
  1096ea:	66 90                	xchg   %ax,%ax
  1096ec:	66 90                	xchg   %ax,%ax
  1096ee:	66 90                	xchg   %ax,%ax

001096f0 <exception_handler>:
 * All other exceptions should be routed to the default exception handler.
 */
void exception_handler(tf_t *tf)
{
    // TODO [Lab 5]
}
  1096f0:	c3                   	ret
  1096f1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  1096f8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1096ff:	00 

00109700 <trap_dump.part.0>:
static void trap_dump(tf_t *tf)
  109700:	53                   	push   %ebx
  109701:	89 c3                	mov    %eax,%ebx
    KERN_DEBUG("trapframe at %x\n", base);
  109703:	50                   	push   %eax
  109704:	68 9e cb 10 00       	push   $0x10cb9e
  109709:	6a 18                	push   $0x18
  10970b:	68 e4 e2 10 00       	push   $0x10e2e4
  109710:	e8 cb b0 ff ff       	call   1047e0 <debug_normal>
    KERN_DEBUG("\t%08x:\tedi:   \t\t%08x\n", &tf->regs.edi, tf->regs.edi);
  109715:	ff 33                	push   (%ebx)
  109717:	53                   	push   %ebx
  109718:	68 af cb 10 00       	push   $0x10cbaf
  10971d:	6a 19                	push   $0x19
  10971f:	68 e4 e2 10 00       	push   $0x10e2e4
  109724:	e8 b7 b0 ff ff       	call   1047e0 <debug_normal>
    KERN_DEBUG("\t%08x:\tesi:   \t\t%08x\n", &tf->regs.esi, tf->regs.esi);
  109729:	83 c4 24             	add    $0x24,%esp
  10972c:	8d 43 04             	lea    0x4(%ebx),%eax
  10972f:	ff 73 04             	push   0x4(%ebx)
  109732:	50                   	push   %eax
  109733:	68 c5 cb 10 00       	push   $0x10cbc5
  109738:	6a 1a                	push   $0x1a
  10973a:	68 e4 e2 10 00       	push   $0x10e2e4
  10973f:	e8 9c b0 ff ff       	call   1047e0 <debug_normal>
    KERN_DEBUG("\t%08x:\tebp:   \t\t%08x\n", &tf->regs.ebp, tf->regs.ebp);
  109744:	8d 43 08             	lea    0x8(%ebx),%eax
  109747:	ff 73 08             	push   0x8(%ebx)
  10974a:	50                   	push   %eax
  10974b:	68 db cb 10 00       	push   $0x10cbdb
  109750:	6a 1b                	push   $0x1b
  109752:	68 e4 e2 10 00       	push   $0x10e2e4
  109757:	e8 84 b0 ff ff       	call   1047e0 <debug_normal>
    KERN_DEBUG("\t%08x:\tesp:   \t\t%08x\n", &tf->regs.oesp, tf->regs.oesp);
  10975c:	83 c4 28             	add    $0x28,%esp
  10975f:	8d 43 0c             	lea    0xc(%ebx),%eax
  109762:	ff 73 0c             	push   0xc(%ebx)
  109765:	50                   	push   %eax
  109766:	68 f1 cb 10 00       	push   $0x10cbf1
  10976b:	6a 1c                	push   $0x1c
  10976d:	68 e4 e2 10 00       	push   $0x10e2e4
  109772:	e8 69 b0 ff ff       	call   1047e0 <debug_normal>
    KERN_DEBUG("\t%08x:\tebx:   \t\t%08x\n", &tf->regs.ebx, tf->regs.ebx);
  109777:	8d 43 10             	lea    0x10(%ebx),%eax
  10977a:	ff 73 10             	push   0x10(%ebx)
  10977d:	50                   	push   %eax
  10977e:	68 07 cc 10 00       	push   $0x10cc07
  109783:	6a 1d                	push   $0x1d
  109785:	68 e4 e2 10 00       	push   $0x10e2e4
  10978a:	e8 51 b0 ff ff       	call   1047e0 <debug_normal>
    KERN_DEBUG("\t%08x:\tedx:   \t\t%08x\n", &tf->regs.edx, tf->regs.edx);
  10978f:	83 c4 28             	add    $0x28,%esp
  109792:	8d 43 14             	lea    0x14(%ebx),%eax
  109795:	ff 73 14             	push   0x14(%ebx)
  109798:	50                   	push   %eax
  109799:	68 1d cc 10 00       	push   $0x10cc1d
  10979e:	6a 1e                	push   $0x1e
  1097a0:	68 e4 e2 10 00       	push   $0x10e2e4
  1097a5:	e8 36 b0 ff ff       	call   1047e0 <debug_normal>
    KERN_DEBUG("\t%08x:\tecx:   \t\t%08x\n", &tf->regs.ecx, tf->regs.ecx);
  1097aa:	8d 43 18             	lea    0x18(%ebx),%eax
  1097ad:	ff 73 18             	push   0x18(%ebx)
  1097b0:	50                   	push   %eax
  1097b1:	68 33 cc 10 00       	push   $0x10cc33
  1097b6:	6a 1f                	push   $0x1f
  1097b8:	68 e4 e2 10 00       	push   $0x10e2e4
  1097bd:	e8 1e b0 ff ff       	call   1047e0 <debug_normal>
    KERN_DEBUG("\t%08x:\teax:   \t\t%08x\n", &tf->regs.eax, tf->regs.eax);
  1097c2:	83 c4 28             	add    $0x28,%esp
  1097c5:	8d 43 1c             	lea    0x1c(%ebx),%eax
  1097c8:	ff 73 1c             	push   0x1c(%ebx)
  1097cb:	50                   	push   %eax
  1097cc:	68 49 cc 10 00       	push   $0x10cc49
  1097d1:	6a 20                	push   $0x20
  1097d3:	68 e4 e2 10 00       	push   $0x10e2e4
  1097d8:	e8 03 b0 ff ff       	call   1047e0 <debug_normal>
    KERN_DEBUG("\t%08x:\tes:    \t\t%08x\n", &tf->es, tf->es);
  1097dd:	0f b7 43 20          	movzwl 0x20(%ebx),%eax
  1097e1:	50                   	push   %eax
  1097e2:	8d 43 20             	lea    0x20(%ebx),%eax
  1097e5:	50                   	push   %eax
  1097e6:	68 5f cc 10 00       	push   $0x10cc5f
  1097eb:	6a 21                	push   $0x21
  1097ed:	68 e4 e2 10 00       	push   $0x10e2e4
  1097f2:	e8 e9 af ff ff       	call   1047e0 <debug_normal>
    KERN_DEBUG("\t%08x:\tds:    \t\t%08x\n", &tf->ds, tf->ds);
  1097f7:	0f b7 43 24          	movzwl 0x24(%ebx),%eax
  1097fb:	83 c4 28             	add    $0x28,%esp
  1097fe:	50                   	push   %eax
  1097ff:	8d 43 24             	lea    0x24(%ebx),%eax
  109802:	50                   	push   %eax
  109803:	68 75 cc 10 00       	push   $0x10cc75
  109808:	6a 22                	push   $0x22
  10980a:	68 e4 e2 10 00       	push   $0x10e2e4
  10980f:	e8 cc af ff ff       	call   1047e0 <debug_normal>
    KERN_DEBUG("\t%08x:\ttrapno:\t\t%08x\n", &tf->trapno, tf->trapno);
  109814:	8d 43 28             	lea    0x28(%ebx),%eax
  109817:	ff 73 28             	push   0x28(%ebx)
  10981a:	50                   	push   %eax
  10981b:	68 8b cc 10 00       	push   $0x10cc8b
  109820:	6a 23                	push   $0x23
  109822:	68 e4 e2 10 00       	push   $0x10e2e4
  109827:	e8 b4 af ff ff       	call   1047e0 <debug_normal>
    KERN_DEBUG("\t%08x:\terr:   \t\t%08x\n", &tf->err, tf->err);
  10982c:	83 c4 28             	add    $0x28,%esp
  10982f:	8d 43 2c             	lea    0x2c(%ebx),%eax
  109832:	ff 73 2c             	push   0x2c(%ebx)
  109835:	50                   	push   %eax
  109836:	68 a1 cc 10 00       	push   $0x10cca1
  10983b:	6a 24                	push   $0x24
  10983d:	68 e4 e2 10 00       	push   $0x10e2e4
  109842:	e8 99 af ff ff       	call   1047e0 <debug_normal>
    KERN_DEBUG("\t%08x:\teip:   \t\t%08x\n", &tf->eip, tf->eip);
  109847:	8d 43 30             	lea    0x30(%ebx),%eax
  10984a:	ff 73 30             	push   0x30(%ebx)
  10984d:	50                   	push   %eax
  10984e:	68 b7 cc 10 00       	push   $0x10ccb7
  109853:	6a 25                	push   $0x25
  109855:	68 e4 e2 10 00       	push   $0x10e2e4
  10985a:	e8 81 af ff ff       	call   1047e0 <debug_normal>
    KERN_DEBUG("\t%08x:\tcs:    \t\t%08x\n", &tf->cs, tf->cs);
  10985f:	0f b7 43 34          	movzwl 0x34(%ebx),%eax
  109863:	83 c4 28             	add    $0x28,%esp
  109866:	50                   	push   %eax
  109867:	8d 43 34             	lea    0x34(%ebx),%eax
  10986a:	50                   	push   %eax
  10986b:	68 cd cc 10 00       	push   $0x10cccd
  109870:	6a 26                	push   $0x26
  109872:	68 e4 e2 10 00       	push   $0x10e2e4
  109877:	e8 64 af ff ff       	call   1047e0 <debug_normal>
    KERN_DEBUG("\t%08x:\teflags:\t\t%08x\n", &tf->eflags, tf->eflags);
  10987c:	8d 43 38             	lea    0x38(%ebx),%eax
  10987f:	ff 73 38             	push   0x38(%ebx)
  109882:	50                   	push   %eax
  109883:	68 e3 cc 10 00       	push   $0x10cce3
  109888:	6a 27                	push   $0x27
  10988a:	68 e4 e2 10 00       	push   $0x10e2e4
  10988f:	e8 4c af ff ff       	call   1047e0 <debug_normal>
    KERN_DEBUG("\t%08x:\tesp:   \t\t%08x\n", &tf->esp, tf->esp);
  109894:	83 c4 28             	add    $0x28,%esp
  109897:	8d 43 3c             	lea    0x3c(%ebx),%eax
  10989a:	ff 73 3c             	push   0x3c(%ebx)
  10989d:	50                   	push   %eax
    KERN_DEBUG("\t%08x:\tss:    \t\t%08x\n", &tf->ss, tf->ss);
  10989e:	83 c3 40             	add    $0x40,%ebx
    KERN_DEBUG("\t%08x:\tesp:   \t\t%08x\n", &tf->esp, tf->esp);
  1098a1:	68 f1 cb 10 00       	push   $0x10cbf1
  1098a6:	6a 28                	push   $0x28
  1098a8:	68 e4 e2 10 00       	push   $0x10e2e4
  1098ad:	e8 2e af ff ff       	call   1047e0 <debug_normal>
    KERN_DEBUG("\t%08x:\tss:    \t\t%08x\n", &tf->ss, tf->ss);
  1098b2:	0f b7 03             	movzwl (%ebx),%eax
  1098b5:	50                   	push   %eax
  1098b6:	53                   	push   %ebx
  1098b7:	68 f9 cc 10 00       	push   $0x10ccf9
  1098bc:	6a 29                	push   $0x29
  1098be:	68 e4 e2 10 00       	push   $0x10e2e4
  1098c3:	e8 18 af ff ff       	call   1047e0 <debug_normal>
  1098c8:	83 c4 28             	add    $0x28,%esp
}
  1098cb:	5b                   	pop    %ebx
  1098cc:	c3                   	ret
  1098cd:	8d 76 00             	lea    0x0(%esi),%esi

001098d0 <interrupt_handler>:

/**
 * Any interrupt request other than the spurious or timer should be
 * routed to the default interrupt handler.
 */
void interrupt_handler(tf_t *tf)
  1098d0:	c3                   	ret
  1098d1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  1098d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1098df:	00 

001098e0 <default_exception_handler>:
{
  1098e0:	53                   	push   %ebx
  1098e1:	8b 5c 24 08          	mov    0x8(%esp),%ebx
    cur_pid = get_curid();
  1098e5:	e8 16 ef ff ff       	call   108800 <get_curid>
    if (tf == NULL)
  1098ea:	85 db                	test   %ebx,%ebx
  1098ec:	74 07                	je     1098f5 <default_exception_handler+0x15>
    uintptr_t base = (uintptr_t) tf;
  1098ee:	89 d8                	mov    %ebx,%eax
  1098f0:	e8 0b fe ff ff       	call   109700 <trap_dump.part.0>
    KERN_PANIC("Trap %d @ 0x%08x.\n", tf->trapno, tf->eip);
  1098f5:	ff 73 30             	push   0x30(%ebx)
  1098f8:	ff 73 28             	push   0x28(%ebx)
  1098fb:	68 0f cd 10 00       	push   $0x10cd0f
  109900:	6a 33                	push   $0x33
  109902:	68 e4 e2 10 00       	push   $0x10e2e4
  109907:	e8 24 af ff ff       	call   104830 <debug_panic>
}
  10990c:	83 c4 14             	add    $0x14,%esp
  10990f:	5b                   	pop    %ebx
  109910:	c3                   	ret
  109911:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  109918:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10991f:	00 

00109920 <pgflt_handler>:
{
  109920:	57                   	push   %edi
  109921:	56                   	push   %esi
  109922:	53                   	push   %ebx
    cur_pid = get_curid();
  109923:	e8 d8 ee ff ff       	call   108800 <get_curid>
  109928:	89 c6                	mov    %eax,%esi
    errno = tf->err;
  10992a:	8b 44 24 10          	mov    0x10(%esp),%eax
  10992e:	8b 78 2c             	mov    0x2c(%eax),%edi
    fault_va = rcr2();
  109931:	e8 fa bc ff ff       	call   105630 <rcr2>
  109936:	89 c3                	mov    %eax,%ebx
    if ((errno & 0x3) == 0x3) {
  109938:	89 f8                	mov    %edi,%eax
  10993a:	f7 d0                	not    %eax
  10993c:	a8 03                	test   $0x3,%al
  10993e:	74 20                	je     109960 <pgflt_handler+0x40>
    if (errno & PFE_PR) {
  109940:	f7 c7 01 00 00 00    	test   $0x1,%edi
  109946:	75 26                	jne    10996e <pgflt_handler+0x4e>
    if (alloc_page(cur_pid, fault_va, PTE_W | PTE_U | PTE_P) == MagicNumber) {
  109948:	6a 07                	push   $0x7
  10994a:	53                   	push   %ebx
  10994b:	56                   	push   %esi
  10994c:	e8 0f e6 ff ff       	call   107f60 <alloc_page>
  109951:	83 c4 0c             	add    $0xc,%esp
  109954:	3d 01 00 10 00       	cmp    $0x100001,%eax
  109959:	74 55                	je     1099b0 <pgflt_handler+0x90>
}
  10995b:	5b                   	pop    %ebx
  10995c:	5e                   	pop    %esi
  10995d:	5f                   	pop    %edi
  10995e:	c3                   	ret
  10995f:	90                   	nop
        pte_entry = get_ptbl_entry_by_va(cur_pid, fault_va);
  109960:	53                   	push   %ebx
  109961:	56                   	push   %esi
  109962:	e8 19 dd ff ff       	call   107680 <get_ptbl_entry_by_va>
        if (pte_entry & PTE_COW) {
  109967:	5a                   	pop    %edx
  109968:	59                   	pop    %ecx
  109969:	f6 c4 08             	test   $0x8,%ah
  10996c:	74 2a                	je     109998 <pgflt_handler+0x78>
    uintptr_t base = (uintptr_t) tf;
  10996e:	8b 44 24 10          	mov    0x10(%esp),%eax
  109972:	e8 89 fd ff ff       	call   109700 <trap_dump.part.0>
        KERN_PANIC("Permission denied: va = 0x%08x, errno = 0x%08x.\n",
  109977:	57                   	push   %edi
  109978:	53                   	push   %ebx
  109979:	68 30 e3 10 00       	push   $0x10e330
  10997e:	6a 54                	push   $0x54
  109980:	68 e4 e2 10 00       	push   $0x10e2e4
  109985:	e8 a6 ae ff ff       	call   104830 <debug_panic>
        return;
  10998a:	83 c4 14             	add    $0x14,%esp
}
  10998d:	5b                   	pop    %ebx
  10998e:	5e                   	pop    %esi
  10998f:	5f                   	pop    %edi
  109990:	c3                   	ret
  109991:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
            KERN_PANIC("Writing to read-only page: va = %p\n", fault_va);
  109998:	53                   	push   %ebx
  109999:	68 0c e3 10 00       	push   $0x10e30c
  10999e:	6a 4a                	push   $0x4a
  1099a0:	68 e4 e2 10 00       	push   $0x10e2e4
  1099a5:	e8 86 ae ff ff       	call   104830 <debug_panic>
  1099aa:	83 c4 10             	add    $0x10,%esp
  1099ad:	eb bf                	jmp    10996e <pgflt_handler+0x4e>
  1099af:	90                   	nop
        KERN_PANIC("Page allocation failed: va = 0x%08x, errno = 0x%08x.\n",
  1099b0:	57                   	push   %edi
  1099b1:	53                   	push   %ebx
  1099b2:	68 64 e3 10 00       	push   $0x10e364
  1099b7:	6a 5a                	push   $0x5a
  1099b9:	68 e4 e2 10 00       	push   $0x10e2e4
  1099be:	e8 6d ae ff ff       	call   104830 <debug_panic>
  1099c3:	83 c4 14             	add    $0x14,%esp
}
  1099c6:	5b                   	pop    %ebx
  1099c7:	5e                   	pop    %esi
  1099c8:	5f                   	pop    %edi
  1099c9:	c3                   	ret
  1099ca:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

001099d0 <trap>:
}

unsigned int last_active[NUM_CPUS];

void trap(tf_t *tf)
{
  1099d0:	55                   	push   %ebp
  1099d1:	57                   	push   %edi
  1099d2:	56                   	push   %esi
  1099d3:	53                   	push   %ebx
  1099d4:	8b 5c 24 14          	mov    0x14(%esp),%ebx
    unsigned int cur_pid = get_curid();
  1099d8:	e8 23 ee ff ff       	call   108800 <get_curid>
  1099dd:	89 c6                	mov    %eax,%esi
    unsigned int cpu_idx = get_pcpu_idx();
  1099df:	e8 7c c9 ff ff       	call   106360 <get_pcpu_idx>
    trap_cb_t handler;

    unsigned int last_pid = last_active[cpu_idx];
  1099e4:	8b 3c 85 60 f0 e1 00 	mov    0xe1f060(,%eax,4),%edi
    unsigned int cpu_idx = get_pcpu_idx();
  1099eb:	89 c5                	mov    %eax,%ebp

    if (last_pid != 0)
  1099ed:	85 ff                	test   %edi,%edi
  1099ef:	75 2f                	jne    109a20 <trap+0x50>
    {
        set_pdir_base(0);  // switch to the kernel's page table
        last_active[cpu_idx] = 0;
    }

    handler = TRAP_HANDLER[get_pcpu_idx()][tf->trapno];
  1099f1:	e8 6a c9 ff ff       	call   106360 <get_pcpu_idx>
  1099f6:	8b 53 28             	mov    0x28(%ebx),%edx
  1099f9:	c1 e0 08             	shl    $0x8,%eax
  1099fc:	01 d0                	add    %edx,%eax
  1099fe:	8b 04 85 80 f0 e1 00 	mov    0xe1f080(,%eax,4),%eax
#if LAB < 6
    /*
     * Before lab 6 (where you fill in the trap handler table in
     * kern/trap/TTrapInit/TTrapInit.c), traps are routed by their numbers.
     */
    if (handler == NULL) {
  109a05:	85 c0                	test   %eax,%eax
  109a07:	74 57                	je     109a60 <trap+0x90>
            handler = syscall_dispatch;
    }
#endif

    if (handler) {
        handler(tf);
  109a09:	53                   	push   %ebx
  109a0a:	ff d0                	call   *%eax
  109a0c:	59                   	pop    %ecx
    } else {
        KERN_WARN("No handler for user trap 0x%x, process %d, eip 0x%08x.\n",
                  tf->trapno, cur_pid, tf->eip);
    }

    if (last_pid != 0)
  109a0d:	85 ff                	test   %edi,%edi
  109a0f:	75 27                	jne    109a38 <trap+0x68>
        kstack_switch(cur_pid);
        set_pdir_base(cur_pid);
        last_active[cpu_idx] = last_pid;
    }

    trap_return((void *) tf);
  109a11:	89 5c 24 14          	mov    %ebx,0x14(%esp)
}
  109a15:	5b                   	pop    %ebx
  109a16:	5e                   	pop    %esi
  109a17:	5f                   	pop    %edi
  109a18:	5d                   	pop    %ebp
    trap_return((void *) tf);
  109a19:	e9 a2 87 ff ff       	jmp    1021c0 <trap_return>
  109a1e:	66 90                	xchg   %ax,%ax
        set_pdir_base(0);  // switch to the kernel's page table
  109a20:	6a 00                	push   $0x0
  109a22:	e8 d9 d8 ff ff       	call   107300 <set_pdir_base>
        last_active[cpu_idx] = 0;
  109a27:	c7 04 ad 60 f0 e1 00 	movl   $0x0,0xe1f060(,%ebp,4)
  109a2e:	00 00 00 00 
  109a32:	58                   	pop    %eax
  109a33:	eb bc                	jmp    1099f1 <trap+0x21>
  109a35:	8d 76 00             	lea    0x0(%esi),%esi
        kstack_switch(cur_pid);
  109a38:	56                   	push   %esi
  109a39:	e8 22 b6 ff ff       	call   105060 <kstack_switch>
        set_pdir_base(cur_pid);
  109a3e:	56                   	push   %esi
  109a3f:	e8 bc d8 ff ff       	call   107300 <set_pdir_base>
        last_active[cpu_idx] = last_pid;
  109a44:	89 3c ad 60 f0 e1 00 	mov    %edi,0xe1f060(,%ebp,4)
  109a4b:	58                   	pop    %eax
  109a4c:	5a                   	pop    %edx
    trap_return((void *) tf);
  109a4d:	89 5c 24 14          	mov    %ebx,0x14(%esp)
}
  109a51:	5b                   	pop    %ebx
  109a52:	5e                   	pop    %esi
  109a53:	5f                   	pop    %edi
  109a54:	5d                   	pop    %ebp
    trap_return((void *) tf);
  109a55:	e9 66 87 ff ff       	jmp    1021c0 <trap_return>
  109a5a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
        if (T_DIVIDE <= tf->trapno && tf->trapno <= T_SECEV)
  109a60:	83 fa 1e             	cmp    $0x1e,%edx
  109a63:	76 3b                	jbe    109aa0 <trap+0xd0>
                 && tf->trapno <= T_IRQ0 + IRQ_IDE2)
  109a65:	8d 42 e0             	lea    -0x20(%edx),%eax
        else if (T_IRQ0 + IRQ_TIMER <= tf->trapno
  109a68:	83 f8 0f             	cmp    $0xf,%eax
  109a6b:	76 43                	jbe    109ab0 <trap+0xe0>
            handler = syscall_dispatch;
  109a6d:	b8 d0 95 10 00       	mov    $0x1095d0,%eax
        else if (tf->trapno == T_SYSCALL)
  109a72:	83 fa 30             	cmp    $0x30,%edx
  109a75:	74 92                	je     109a09 <trap+0x39>
        KERN_WARN("No handler for user trap 0x%x, process %d, eip 0x%08x.\n",
  109a77:	ff 73 30             	push   0x30(%ebx)
  109a7a:	56                   	push   %esi
  109a7b:	52                   	push   %edx
  109a7c:	68 9c e3 10 00       	push   $0x10e39c
  109a81:	68 ab 00 00 00       	push   $0xab
  109a86:	68 e4 e2 10 00       	push   $0x10e2e4
  109a8b:	e8 c0 ae ff ff       	call   104950 <debug_warn>
  109a90:	83 c4 18             	add    $0x18,%esp
  109a93:	e9 75 ff ff ff       	jmp    109a0d <trap+0x3d>
  109a98:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  109a9f:	00 
            handler = exception_handler;
  109aa0:	b8 f0 96 10 00       	mov    $0x1096f0,%eax
  109aa5:	e9 5f ff ff ff       	jmp    109a09 <trap+0x39>
  109aaa:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
            handler = interrupt_handler;
  109ab0:	b8 d0 98 10 00       	mov    $0x1098d0,%eax
  109ab5:	e9 4f ff ff ff       	jmp    109a09 <trap+0x39>
  109aba:	66 90                	xchg   %ax,%ax
  109abc:	66 90                	xchg   %ax,%ax
  109abe:	66 90                	xchg   %ax,%ax

00109ac0 <trap_init_array>:

trap_cb_t TRAP_HANDLER[NUM_CPUS][256];

void trap_init_array(void)
{
    KERN_ASSERT(inited == FALSE);
  109ac0:	8b 0d 80 10 e2 00    	mov    0xe21080,%ecx
  109ac6:	85 c9                	test   %ecx,%ecx
  109ac8:	75 26                	jne    109af0 <trap_init_array+0x30>
    memzero(&TRAP_HANDLER, sizeof(trap_cb_t) * 8 * 256);
  109aca:	68 00 20 00 00       	push   $0x2000
  109acf:	68 80 f0 e1 00       	push   $0xe1f080
  109ad4:	e8 57 ab ff ff       	call   104630 <memzero>
    inited = TRUE;
}
  109ad9:	58                   	pop    %eax
  109ada:	5a                   	pop    %edx
    inited = TRUE;
  109adb:	c7 05 80 10 e2 00 01 	movl   $0x1,0xe21080
  109ae2:	00 00 00 
}
  109ae5:	c3                   	ret
  109ae6:	66 90                	xchg   %ax,%ax
  109ae8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  109aef:	00 
    KERN_ASSERT(inited == FALSE);
  109af0:	68 22 cd 10 00       	push   $0x10cd22
  109af5:	68 6c c3 10 00       	push   $0x10c36c
  109afa:	6a 11                	push   $0x11
  109afc:	68 d4 e3 10 00       	push   $0x10e3d4
  109b01:	e8 2a ad ff ff       	call   104830 <debug_panic>
  109b06:	83 c4 10             	add    $0x10,%esp
  109b09:	eb bf                	jmp    109aca <trap_init_array+0xa>
  109b0b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

00109b10 <trap_handler_register>:

void trap_handler_register(int cpu_idx, int trapno, trap_cb_t cb)
{
    KERN_ASSERT(0 <= cpu_idx && cpu_idx < 8);
  109b10:	83 7c 24 04 07       	cmpl   $0x7,0x4(%esp)
  109b15:	77 29                	ja     109b40 <trap_handler_register+0x30>
    KERN_ASSERT(0 <= trapno && trapno < 256);
  109b17:	81 7c 24 08 ff 00 00 	cmpl   $0xff,0x8(%esp)
  109b1e:	00 
  109b1f:	77 42                	ja     109b63 <trap_handler_register+0x53>
    KERN_ASSERT(cb != NULL);
  109b21:	8b 44 24 0c          	mov    0xc(%esp),%eax
  109b25:	85 c0                	test   %eax,%eax
  109b27:	74 5b                	je     109b84 <trap_handler_register+0x74>

    TRAP_HANDLER[cpu_idx][trapno] = cb;
  109b29:	8b 44 24 04          	mov    0x4(%esp),%eax
  109b2d:	8b 54 24 0c          	mov    0xc(%esp),%edx
  109b31:	c1 e0 08             	shl    $0x8,%eax
  109b34:	03 44 24 08          	add    0x8(%esp),%eax
  109b38:	89 14 85 80 f0 e1 00 	mov    %edx,0xe1f080(,%eax,4)
}
  109b3f:	c3                   	ret
    KERN_ASSERT(0 <= cpu_idx && cpu_idx < 8);
  109b40:	68 32 cd 10 00       	push   $0x10cd32
  109b45:	68 6c c3 10 00       	push   $0x10c36c
  109b4a:	6a 18                	push   $0x18
  109b4c:	68 d4 e3 10 00       	push   $0x10e3d4
  109b51:	e8 da ac ff ff       	call   104830 <debug_panic>
  109b56:	83 c4 10             	add    $0x10,%esp
    KERN_ASSERT(0 <= trapno && trapno < 256);
  109b59:	81 7c 24 08 ff 00 00 	cmpl   $0xff,0x8(%esp)
  109b60:	00 
  109b61:	76 be                	jbe    109b21 <trap_handler_register+0x11>
  109b63:	68 4e cd 10 00       	push   $0x10cd4e
  109b68:	68 6c c3 10 00       	push   $0x10c36c
  109b6d:	6a 19                	push   $0x19
  109b6f:	68 d4 e3 10 00       	push   $0x10e3d4
  109b74:	e8 b7 ac ff ff       	call   104830 <debug_panic>
    KERN_ASSERT(cb != NULL);
  109b79:	8b 44 24 1c          	mov    0x1c(%esp),%eax
    KERN_ASSERT(0 <= trapno && trapno < 256);
  109b7d:	83 c4 10             	add    $0x10,%esp
    KERN_ASSERT(cb != NULL);
  109b80:	85 c0                	test   %eax,%eax
  109b82:	75 a5                	jne    109b29 <trap_handler_register+0x19>
  109b84:	68 6a cd 10 00       	push   $0x10cd6a
  109b89:	68 6c c3 10 00       	push   $0x10c36c
  109b8e:	6a 1a                	push   $0x1a
  109b90:	68 d4 e3 10 00       	push   $0x10e3d4
  109b95:	e8 96 ac ff ff       	call   104830 <debug_panic>
  109b9a:	83 c4 10             	add    $0x10,%esp
  109b9d:	eb 8a                	jmp    109b29 <trap_handler_register+0x19>
  109b9f:	90                   	nop

00109ba0 <trap_init>:

void trap_init(unsigned int cpu_idx)
{
  109ba0:	53                   	push   %ebx
  109ba1:	8b 5c 24 08          	mov    0x8(%esp),%ebx
    if (cpu_idx == 0) {
  109ba5:	85 db                	test   %ebx,%ebx
  109ba7:	74 57                	je     109c00 <trap_init+0x60>
        trap_init_array();
    }

    KERN_INFO_CPU("Register trap handlers...\n", cpu_idx);
  109ba9:	53                   	push   %ebx
  109baa:	68 f4 e3 10 00       	push   $0x10e3f4
  109baf:	e8 ec ab ff ff       	call   1047a0 <debug_info>
    // TODO [Lab 6]: for CPU # [cpu_idx], register appropriate trap handler for each trap number,
    // with trap_handler_register function defined above.
    // (Until you do this, labs 1-5 route traps by number in trap(), see
    // kern/trap/TTrapHandler/TTrapHandler.c; from lab 6 on that fallback is gone.)

    KERN_INFO_CPU("Done.\n", cpu_idx);
  109bb4:	53                   	push   %ebx
  109bb5:	68 75 cd 10 00       	push   $0x10cd75
  109bba:	e8 e1 ab ff ff       	call   1047a0 <debug_info>
    KERN_INFO_CPU("Enabling interrupts...\n", cpu_idx);
  109bbf:	53                   	push   %ebx
  109bc0:	68 1c e4 10 00       	push   $0x10e41c
  109bc5:	e8 d6 ab ff ff       	call   1047a0 <debug_info>

    /* enable interrupts */
    intr_enable(IRQ_TIMER, cpu_idx);
  109bca:	53                   	push   %ebx
  109bcb:	6a 00                	push   $0x0
  109bcd:	e8 ee 79 ff ff       	call   1015c0 <intr_enable>
    intr_enable(IRQ_KBD, cpu_idx);
  109bd2:	83 c4 20             	add    $0x20,%esp
  109bd5:	53                   	push   %ebx
  109bd6:	6a 01                	push   $0x1
  109bd8:	e8 e3 79 ff ff       	call   1015c0 <intr_enable>
    intr_enable(IRQ_SERIAL13, cpu_idx);
  109bdd:	53                   	push   %ebx
  109bde:	6a 04                	push   $0x4
  109be0:	e8 db 79 ff ff       	call   1015c0 <intr_enable>
    intr_enable(IRQ_IDE1, cpu_idx);
  109be5:	53                   	push   %ebx
  109be6:	6a 0e                	push   $0xe
  109be8:	e8 d3 79 ff ff       	call   1015c0 <intr_enable>

    KERN_INFO_CPU("Done.\n", cpu_idx);
  109bed:	53                   	push   %ebx
  109bee:	68 75 cd 10 00       	push   $0x10cd75
  109bf3:	e8 a8 ab ff ff       	call   1047a0 <debug_info>
  109bf8:	83 c4 20             	add    $0x20,%esp
}
  109bfb:	5b                   	pop    %ebx
  109bfc:	c3                   	ret
  109bfd:	8d 76 00             	lea    0x0(%esi),%esi
    KERN_ASSERT(inited == FALSE);
  109c00:	a1 80 10 e2 00       	mov    0xe21080,%eax
  109c05:	85 c0                	test   %eax,%eax
  109c07:	75 77                	jne    109c80 <trap_init+0xe0>
    memzero(&TRAP_HANDLER, sizeof(trap_cb_t) * 8 * 256);
  109c09:	68 00 20 00 00       	push   $0x2000
  109c0e:	68 80 f0 e1 00       	push   $0xe1f080
  109c13:	e8 18 aa ff ff       	call   104630 <memzero>
    KERN_INFO_CPU("Register trap handlers...\n", cpu_idx);
  109c18:	68 40 e4 10 00       	push   $0x10e440
    inited = TRUE;
  109c1d:	c7 05 80 10 e2 00 01 	movl   $0x1,0xe21080
  109c24:	00 00 00 
    KERN_INFO_CPU("Register trap handlers...\n", cpu_idx);
  109c27:	e8 74 ab ff ff       	call   1047a0 <debug_info>
    KERN_INFO_CPU("Done.\n", cpu_idx);
  109c2c:	68 88 cd 10 00       	push   $0x10cd88
  109c31:	e8 6a ab ff ff       	call   1047a0 <debug_info>
    KERN_INFO_CPU("Enabling interrupts...\n", cpu_idx);
  109c36:	68 68 e4 10 00       	push   $0x10e468
  109c3b:	e8 60 ab ff ff       	call   1047a0 <debug_info>
    intr_enable(IRQ_TIMER, cpu_idx);
  109c40:	6a 00                	push   $0x0
  109c42:	6a 00                	push   $0x0
  109c44:	e8 77 79 ff ff       	call   1015c0 <intr_enable>
    intr_enable(IRQ_KBD, cpu_idx);
  109c49:	6a 00                	push   $0x0
  109c4b:	6a 01                	push   $0x1
  109c4d:	e8 6e 79 ff ff       	call   1015c0 <intr_enable>
    intr_enable(IRQ_SERIAL13, cpu_idx);
  109c52:	83 c4 24             	add    $0x24,%esp
  109c55:	6a 00                	push   $0x0
  109c57:	6a 04                	push   $0x4
  109c59:	e8 62 79 ff ff       	call   1015c0 <intr_enable>
    intr_enable(IRQ_IDE1, cpu_idx);
  109c5e:	6a 00                	push   $0x0
  109c60:	6a 0e                	push   $0xe
  109c62:	e8 59 79 ff ff       	call   1015c0 <intr_enable>
    KERN_INFO_CPU("Done.\n", cpu_idx);
  109c67:	83 c4 10             	add    $0x10,%esp
  109c6a:	c7 44 24 08 88 cd 10 	movl   $0x10cd88,0x8(%esp)
  109c71:	00 
}
  109c72:	5b                   	pop    %ebx
    KERN_INFO_CPU("Done.\n", cpu_idx);
  109c73:	e9 28 ab ff ff       	jmp    1047a0 <debug_info>
  109c78:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  109c7f:	00 
    KERN_ASSERT(inited == FALSE);
  109c80:	68 22 cd 10 00       	push   $0x10cd22
  109c85:	68 6c c3 10 00       	push   $0x10c36c
  109c8a:	6a 11                	push   $0x11
  109c8c:	68 d4 e3 10 00       	push   $0x10e3d4
  109c91:	e8 9a ab ff ff       	call   104830 <debug_panic>
  109c96:	83 c4 10             	add    $0x10,%esp
  109c99:	e9 6b ff ff ff       	jmp    109c09 <trap_init+0x69>
  109c9e:	66 90                	xchg   %ax,%ax

00109ca0 <TTrapInit_test1>:
void interrupt_handler(tf_t *tf);
void syscall_dispatch(tf_t *tf);

static int check(int trapno, trap_cb_t expected, const char *name)
{
    if (TRAP_HANDLER[0][trapno] != expected) {
  109ca0:	81 3d 80 f0 e1 00 f0 	cmpl   $0x1096f0,0xe1f080
  109ca7:	96 10 00 
  109caa:	0f 85 90 00 00 00    	jne    109d40 <TTrapInit_test1+0xa0>
  109cb0:	81 3d b4 f0 e1 00 f0 	cmpl   $0x1096f0,0xe1f0b4
  109cb7:	96 10 00 
  109cba:	75 64                	jne    109d20 <TTrapInit_test1+0x80>
  109cbc:	81 3d b8 f0 e1 00 f0 	cmpl   $0x1096f0,0xe1f0b8
  109cc3:	96 10 00 
  109cc6:	0f 85 b4 00 00 00    	jne    109d80 <TTrapInit_test1+0xe0>
  109ccc:	81 3d 00 f1 e1 00 d0 	cmpl   $0x1098d0,0xe1f100
  109cd3:	98 10 00 
  109cd6:	0f 85 84 00 00 00    	jne    109d60 <TTrapInit_test1+0xc0>
  109cdc:	81 3d 04 f1 e1 00 d0 	cmpl   $0x1098d0,0xe1f104
  109ce3:	98 10 00 
  109ce6:	0f 85 b4 00 00 00    	jne    109da0 <TTrapInit_test1+0x100>
  109cec:	81 3d 38 f1 e1 00 d0 	cmpl   $0x1098d0,0xe1f138
  109cf3:	98 10 00 
  109cf6:	0f 85 e4 00 00 00    	jne    109de0 <TTrapInit_test1+0x140>
  109cfc:	81 3d 40 f1 e1 00 d0 	cmpl   $0x1095d0,0xe1f140
  109d03:	95 10 00 
  109d06:	0f 85 b4 00 00 00    	jne    109dc0 <TTrapInit_test1+0x120>
        || check(T_IRQ0 + IRQ_TIMER, interrupt_handler, "interrupt_handler")
        || check(T_IRQ0 + IRQ_KBD, interrupt_handler, "interrupt_handler")
        || check(T_IRQ0 + IRQ_IDE1, interrupt_handler, "interrupt_handler")
        || check(T_SYSCALL, syscall_dispatch, "syscall_dispatch"))
        return 1;
    dprintf("test 1 passed.\n");
  109d0c:	68 13 c9 10 00       	push   $0x10c913
  109d11:	e8 9a ad ff ff       	call   104ab0 <dprintf>
    return 0;
  109d16:	58                   	pop    %eax
  109d17:	31 c0                	xor    %eax,%eax
}
  109d19:	c3                   	ret
  109d1a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
        dprintf("test failed: trap %d is not handled by %s\n", trapno, name);
  109d20:	68 9a cd 10 00       	push   $0x10cd9a
  109d25:	6a 0d                	push   $0xd
  109d27:	68 8c e4 10 00       	push   $0x10e48c
  109d2c:	e8 7f ad ff ff       	call   104ab0 <dprintf>
  109d31:	83 c4 0c             	add    $0xc,%esp
        return 1;
  109d34:	b8 01 00 00 00       	mov    $0x1,%eax
  109d39:	c3                   	ret
  109d3a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
        dprintf("test failed: trap %d is not handled by %s\n", trapno, name);
  109d40:	68 9a cd 10 00       	push   $0x10cd9a
  109d45:	6a 00                	push   $0x0
  109d47:	68 8c e4 10 00       	push   $0x10e48c
  109d4c:	e8 5f ad ff ff       	call   104ab0 <dprintf>
  109d51:	83 c4 0c             	add    $0xc,%esp
        return 1;
  109d54:	b8 01 00 00 00       	mov    $0x1,%eax
  109d59:	c3                   	ret
  109d5a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
        dprintf("test failed: trap %d is not handled by %s\n", trapno, name);
  109d60:	68 ac cd 10 00       	push   $0x10cdac
  109d65:	6a 20                	push   $0x20
  109d67:	68 8c e4 10 00       	push   $0x10e48c
  109d6c:	e8 3f ad ff ff       	call   104ab0 <dprintf>
  109d71:	83 c4 0c             	add    $0xc,%esp
  109d74:	eb be                	jmp    109d34 <TTrapInit_test1+0x94>
  109d76:	66 90                	xchg   %ax,%ax
  109d78:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  109d7f:	00 
  109d80:	68 9a cd 10 00       	push   $0x10cd9a
  109d85:	6a 0e                	push   $0xe
  109d87:	68 8c e4 10 00       	push   $0x10e48c
  109d8c:	e8 1f ad ff ff       	call   104ab0 <dprintf>
  109d91:	83 c4 0c             	add    $0xc,%esp
        return 1;
  109d94:	b8 01 00 00 00       	mov    $0x1,%eax
  109d99:	c3                   	ret
  109d9a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
        dprintf("test failed: trap %d is not handled by %s\n", trapno, name);
  109da0:	68 ac cd 10 00       	push   $0x10cdac
  109da5:	6a 21                	push   $0x21
  109da7:	68 8c e4 10 00       	push   $0x10e48c
  109dac:	e8 ff ac ff ff       	call   104ab0 <dprintf>
  109db1:	83 c4 0c             	add    $0xc,%esp
  109db4:	e9 7b ff ff ff       	jmp    109d34 <TTrapInit_test1+0x94>
  109db9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  109dc0:	68 be cd 10 00       	push   $0x10cdbe
  109dc5:	6a 30                	push   $0x30
  109dc7:	68 8c e4 10 00       	push   $0x10e48c
  109dcc:	e8 df ac ff ff       	call   104ab0 <dprintf>
  109dd1:	83 c4 0c             	add    $0xc,%esp
  109dd4:	e9 5b ff ff ff       	jmp    109d34 <TTrapInit_test1+0x94>
  109dd9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  109de0:	68 ac cd 10 00       	push   $0x10cdac
  109de5:	6a 2e                	push   $0x2e
  109de7:	68 8c e4 10 00       	push   $0x10e48c
  109dec:	e8 bf ac ff ff       	call   104ab0 <dprintf>
  109df1:	83 c4 0c             	add    $0xc,%esp
  109df4:	e9 3b ff ff ff       	jmp    109d34 <TTrapInit_test1+0x94>
  109df9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

00109e00 <test_TTrapInit>:

int test_TTrapInit()
{
    return TTrapInit_test1();
  109e00:	e9 9b fe ff ff       	jmp    109ca0 <TTrapInit_test1>
  109e05:	66 90                	xchg   %ax,%ax
  109e07:	66 90                	xchg   %ax,%ax
  109e09:	66 90                	xchg   %ax,%ax
  109e0b:	66 90                	xchg   %ax,%ax
  109e0d:	66 90                	xchg   %ax,%ax
  109e0f:	90                   	nop

00109e10 <bufcache_init>:
    // head.next is most recently used.
    struct buf head;
} bcache;

void bufcache_init(void)
{
  109e10:	83 ec 04             	sub    $0x4,%esp
    struct buf *b;

    spinlock_init(&bcache.lock);
  109e13:	c7 04 24 a0 10 e2 00 	movl   $0xe210a0,(%esp)
  109e1a:	e8 f1 c1 ff ff       	call   106010 <spinlock_init>

    // Create linked list of buffers
    bcache.head.prev = &bcache.head;
  109e1f:	ba 98 25 e2 00       	mov    $0xe22598,%edx
    bcache.head.next = &bcache.head;
    for (b = bcache.buf; b < bcache.buf + NBUF; b++) {
  109e24:	b8 a8 10 e2 00       	mov    $0xe210a8,%eax
    bcache.head.prev = &bcache.head;
  109e29:	89 15 a4 25 e2 00    	mov    %edx,0xe225a4
  109e2f:	ba 98 25 e2 00       	mov    $0xe22598,%edx
  109e34:	eb 0f                	jmp    109e45 <bufcache_init+0x35>
  109e36:	66 90                	xchg   %ax,%ax
  109e38:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  109e3f:	00 
    for (b = bcache.buf; b < bcache.buf + NBUF; b++) {
  109e40:	05 18 02 00 00       	add    $0x218,%eax
        b->next = bcache.head.next;
  109e45:	89 50 10             	mov    %edx,0x10(%eax)
    for (b = bcache.buf; b < bcache.buf + NBUF; b++) {
  109e48:	3d 80 23 e2 00       	cmp    $0xe22380,%eax
        b->prev = &bcache.head;
  109e4d:	c7 40 0c 98 25 e2 00 	movl   $0xe22598,0xc(%eax)
        b->dev = -1;
  109e54:	c7 40 04 ff ff ff ff 	movl   $0xffffffff,0x4(%eax)
        bcache.head.next->prev = b;
  109e5b:	89 42 0c             	mov    %eax,0xc(%edx)
    for (b = bcache.buf; b < bcache.buf + NBUF; b++) {
  109e5e:	89 c2                	mov    %eax,%edx
  109e60:	75 de                	jne    109e40 <bufcache_init+0x30>
  109e62:	a3 a8 25 e2 00       	mov    %eax,0xe225a8
        bcache.head.next = b;
    }
}
  109e67:	58                   	pop    %eax
  109e68:	c3                   	ret
  109e69:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

00109e70 <bufcache_read>:

/**
 * Return a B_BUSY buf with the contents of the indicated disk sector.
 */
struct buf *bufcache_read(uint32_t dev, uint32_t sector)
{
  109e70:	56                   	push   %esi
  109e71:	53                   	push   %ebx
  109e72:	83 ec 10             	sub    $0x10,%esp
    spinlock_acquire(&bcache.lock);
  109e75:	c7 04 24 a0 10 e2 00 	movl   $0xe210a0,(%esp)
{
  109e7c:	8b 5c 24 1c          	mov    0x1c(%esp),%ebx
  109e80:	8b 74 24 20          	mov    0x20(%esp),%esi
    spinlock_acquire(&bcache.lock);
  109e84:	e8 17 c2 ff ff       	call   1060a0 <spinlock_acquire>
    for (b = bcache.head.next; b != &bcache.head; b = b->next) {
  109e89:	a1 a8 25 e2 00       	mov    0xe225a8,%eax
  109e8e:	3d 98 25 e2 00       	cmp    $0xe22598,%eax
  109e93:	75 15                	jne    109eaa <bufcache_read+0x3a>
  109e95:	eb 41                	jmp    109ed8 <bufcache_read+0x68>
  109e97:	90                   	nop
  109e98:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  109e9f:	00 
  109ea0:	8b 40 10             	mov    0x10(%eax),%eax
  109ea3:	3d 98 25 e2 00       	cmp    $0xe22598,%eax
  109ea8:	74 2e                	je     109ed8 <bufcache_read+0x68>
        if (b->dev == dev && b->sector == sector) {
  109eaa:	3b 58 04             	cmp    0x4(%eax),%ebx
  109ead:	75 f1                	jne    109ea0 <bufcache_read+0x30>
  109eaf:	3b 70 08             	cmp    0x8(%eax),%esi
  109eb2:	75 ec                	jne    109ea0 <bufcache_read+0x30>
            if (!(b->flags & B_BUSY)) {
  109eb4:	8b 10                	mov    (%eax),%edx
  109eb6:	f6 c2 01             	test   $0x1,%dl
  109eb9:	0f 84 af 00 00 00    	je     109f6e <bufcache_read+0xfe>
            thread_sleep(b, &bcache.lock);
  109ebf:	89 04 24             	mov    %eax,(%esp)
  109ec2:	ba a0 10 e2 00       	mov    $0xe210a0,%edx
  109ec7:	89 54 24 04          	mov    %edx,0x4(%esp)
  109ecb:	e8 70 ea ff ff       	call   108940 <thread_sleep>
            goto loop;
  109ed0:	eb b7                	jmp    109e89 <bufcache_read+0x19>
  109ed2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    for (b = bcache.head.prev; b != &bcache.head; b = b->prev) {
  109ed8:	a1 a4 25 e2 00       	mov    0xe225a4,%eax
  109edd:	3d 98 25 e2 00       	cmp    $0xe22598,%eax
  109ee2:	74 1b                	je     109eff <bufcache_read+0x8f>
  109ee4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  109ee8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  109eef:	00 
        if ((b->flags & B_BUSY) == 0 && (b->flags & B_DIRTY) == 0) {
  109ef0:	f6 00 05             	testb  $0x5,(%eax)
  109ef3:	74 33                	je     109f28 <bufcache_read+0xb8>
    for (b = bcache.head.prev; b != &bcache.head; b = b->prev) {
  109ef5:	8b 40 0c             	mov    0xc(%eax),%eax
  109ef8:	3d 98 25 e2 00       	cmp    $0xe22598,%eax
  109efd:	75 f1                	jne    109ef0 <bufcache_read+0x80>
    KERN_PANIC("bufcache_get: no buffers");
  109eff:	c7 44 24 08 cf cd 10 	movl   $0x10cdcf,0x8(%esp)
  109f06:	00 
  109f07:	c7 44 24 04 5d 00 00 	movl   $0x5d,0x4(%esp)
  109f0e:	00 
  109f0f:	c7 04 24 e8 cd 10 00 	movl   $0x10cde8,(%esp)
  109f16:	e8 15 a9 ff ff       	call   104830 <debug_panic>
    struct buf *b;

    b = bufcache_get(dev, sector);
    if (!(b->flags & B_VALID)) {
  109f1b:	a1 00 00 00 00       	mov    0x0,%eax
  109f20:	0f 0b                	ud2
  109f22:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
            b->dev = dev;
  109f28:	89 58 04             	mov    %ebx,0x4(%eax)
            b->sector = sector;
  109f2b:	89 70 08             	mov    %esi,0x8(%eax)
            b->flags = B_BUSY;
  109f2e:	c7 00 01 00 00 00    	movl   $0x1,(%eax)
            spinlock_release(&bcache.lock);
  109f34:	c7 04 24 a0 10 e2 00 	movl   $0xe210a0,(%esp)
            b->flags = B_BUSY;
  109f3b:	89 44 24 0c          	mov    %eax,0xc(%esp)
            spinlock_release(&bcache.lock);
  109f3f:	e8 dc c1 ff ff       	call   106120 <spinlock_release>
            return b;
  109f44:	8b 44 24 0c          	mov    0xc(%esp),%eax
    if (!(b->flags & B_VALID)) {
  109f48:	f6 00 02             	testb  $0x2,(%eax)
  109f4b:	74 0b                	je     109f58 <bufcache_read+0xe8>
        ide_rw(b);
    }
    return b;
}
  109f4d:	83 c4 10             	add    $0x10,%esp
  109f50:	5b                   	pop    %ebx
  109f51:	5e                   	pop    %esi
  109f52:	c3                   	ret
  109f53:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
        ide_rw(b);
  109f58:	89 04 24             	mov    %eax,(%esp)
  109f5b:	89 44 24 0c          	mov    %eax,0xc(%esp)
  109f5f:	e8 0c a1 ff ff       	call   104070 <ide_rw>
  109f64:	8b 44 24 0c          	mov    0xc(%esp),%eax
}
  109f68:	83 c4 10             	add    $0x10,%esp
  109f6b:	5b                   	pop    %ebx
  109f6c:	5e                   	pop    %esi
  109f6d:	c3                   	ret
                b->flags |= B_BUSY;
  109f6e:	89 44 24 0c          	mov    %eax,0xc(%esp)
  109f72:	83 ca 01             	or     $0x1,%edx
  109f75:	89 10                	mov    %edx,(%eax)
                spinlock_release(&bcache.lock);
  109f77:	c7 04 24 a0 10 e2 00 	movl   $0xe210a0,(%esp)
  109f7e:	e8 9d c1 ff ff       	call   106120 <spinlock_release>
                return b;
  109f83:	8b 44 24 0c          	mov    0xc(%esp),%eax
  109f87:	eb bf                	jmp    109f48 <bufcache_read+0xd8>
  109f89:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

00109f90 <bufcache_write>:

/**
 * Write b's contents to disk. Must be B_BUSY.
 */
void bufcache_write(struct buf *b)
{
  109f90:	83 ec 10             	sub    $0x10,%esp
  109f93:	8b 54 24 14          	mov    0x14(%esp),%edx
    if ((b->flags & B_BUSY) == 0)
  109f97:	8b 02                	mov    (%edx),%eax
  109f99:	a8 01                	test   $0x1,%al
  109f9b:	74 13                	je     109fb0 <bufcache_write+0x20>
        KERN_PANIC("bwrite");

    b->flags |= B_DIRTY;
  109f9d:	83 c8 04             	or     $0x4,%eax
  109fa0:	89 02                	mov    %eax,(%edx)
    ide_rw(b);
  109fa2:	89 54 24 14          	mov    %edx,0x14(%esp)
}
  109fa6:	83 c4 10             	add    $0x10,%esp
    ide_rw(b);
  109fa9:	e9 c2 a0 ff ff       	jmp    104070 <ide_rw>
  109fae:	66 90                	xchg   %ax,%ax
  109fb0:	89 54 24 0c          	mov    %edx,0xc(%esp)
        KERN_PANIC("bwrite");
  109fb4:	b8 fb cd 10 00       	mov    $0x10cdfb,%eax
  109fb9:	ba 75 00 00 00       	mov    $0x75,%edx
  109fbe:	89 44 24 08          	mov    %eax,0x8(%esp)
  109fc2:	89 54 24 04          	mov    %edx,0x4(%esp)
  109fc6:	c7 04 24 e8 cd 10 00 	movl   $0x10cde8,(%esp)
  109fcd:	e8 5e a8 ff ff       	call   104830 <debug_panic>
    b->flags |= B_DIRTY;
  109fd2:	8b 54 24 0c          	mov    0xc(%esp),%edx
  109fd6:	8b 02                	mov    (%edx),%eax
  109fd8:	eb c3                	jmp    109f9d <bufcache_write+0xd>
  109fda:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

00109fe0 <bufcache_release>:
/**
 * Release a B_BUSY buffer.
 * Move to the head of the MRU list.
 */
void bufcache_release(struct buf *b)
{
  109fe0:	83 ec 10             	sub    $0x10,%esp
  109fe3:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
  109fe7:	8b 5c 24 14          	mov    0x14(%esp),%ebx
    if ((b->flags & B_BUSY) == 0)
  109feb:	f6 03 01             	testb  $0x1,(%ebx)
  109fee:	74 50                	je     10a040 <bufcache_release+0x60>
        KERN_PANIC("brelse");

    spinlock_acquire(&bcache.lock);
  109ff0:	c7 04 24 a0 10 e2 00 	movl   $0xe210a0,(%esp)
  109ff7:	e8 a4 c0 ff ff       	call   1060a0 <spinlock_acquire>

    b->next->prev = b->prev;
  109ffc:	8b 43 0c             	mov    0xc(%ebx),%eax
  109fff:	8b 53 10             	mov    0x10(%ebx),%edx
  10a002:	89 42 0c             	mov    %eax,0xc(%edx)
    b->prev->next = b->next;
  10a005:	89 50 10             	mov    %edx,0x10(%eax)
    b->next = bcache.head.next;
  10a008:	a1 a8 25 e2 00       	mov    0xe225a8,%eax
    b->prev = &bcache.head;
  10a00d:	c7 43 0c 98 25 e2 00 	movl   $0xe22598,0xc(%ebx)
    b->next = bcache.head.next;
  10a014:	89 43 10             	mov    %eax,0x10(%ebx)
    bcache.head.next->prev = b;
  10a017:	89 58 0c             	mov    %ebx,0xc(%eax)
    bcache.head.next = b;
  10a01a:	89 1d a8 25 e2 00    	mov    %ebx,0xe225a8

    b->flags &= ~B_BUSY;
  10a020:	83 23 fe             	andl   $0xfffffffe,(%ebx)
    thread_wakeup(b);
  10a023:	89 1c 24             	mov    %ebx,(%esp)
  10a026:	e8 45 e9 ff ff       	call   108970 <thread_wakeup>

    spinlock_release(&bcache.lock);
}
  10a02b:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
    spinlock_release(&bcache.lock);
  10a02f:	b8 a0 10 e2 00       	mov    $0xe210a0,%eax
  10a034:	89 44 24 14          	mov    %eax,0x14(%esp)
}
  10a038:	83 c4 10             	add    $0x10,%esp
    spinlock_release(&bcache.lock);
  10a03b:	e9 e0 c0 ff ff       	jmp    106120 <spinlock_release>
        KERN_PANIC("brelse");
  10a040:	c7 04 24 e8 cd 10 00 	movl   $0x10cde8,(%esp)
  10a047:	ba 02 ce 10 00       	mov    $0x10ce02,%edx
  10a04c:	b9 82 00 00 00       	mov    $0x82,%ecx
  10a051:	89 54 24 08          	mov    %edx,0x8(%esp)
  10a055:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  10a059:	e8 d2 a7 ff ff       	call   104830 <debug_panic>
  10a05e:	eb 90                	jmp    109ff0 <bufcache_release+0x10>

0010a060 <install_trans>:
// Copy committed blocks from log to their home location.
static void install_trans(void)
{
    int tail;

    for (tail = 0; tail < log.lh.n; tail++) {
  10a060:	8b 15 d8 27 e2 00    	mov    0xe227d8,%edx
  10a066:	85 d2                	test   %edx,%edx
  10a068:	0f 8e 92 00 00 00    	jle    10a100 <install_trans+0xa0>
{
  10a06e:	57                   	push   %edi
  10a06f:	56                   	push   %esi
  10a070:	53                   	push   %ebx
    for (tail = 0; tail < log.lh.n; tail++) {
  10a071:	31 db                	xor    %ebx,%ebx
{
  10a073:	83 ec 0c             	sub    $0xc,%esp
  10a076:	66 90                	xchg   %ax,%ax
  10a078:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10a07f:	00 
        struct buf *lbuf = bufcache_read(log.dev, log.start + tail + 1);  // read log block
  10a080:	a1 c8 27 e2 00       	mov    0xe227c8,%eax
  10a085:	8d 44 18 01          	lea    0x1(%eax,%ebx,1),%eax
  10a089:	89 44 24 04          	mov    %eax,0x4(%esp)
  10a08d:	a1 d4 27 e2 00       	mov    0xe227d4,%eax
  10a092:	89 04 24             	mov    %eax,(%esp)
  10a095:	e8 d6 fd ff ff       	call   109e70 <bufcache_read>
  10a09a:	89 c7                	mov    %eax,%edi
        struct buf *dbuf = bufcache_read(log.dev, log.lh.sector[tail]);   // read dst
  10a09c:	8b 04 9d dc 27 e2 00 	mov    0xe227dc(,%ebx,4),%eax
    for (tail = 0; tail < log.lh.n; tail++) {
  10a0a3:	43                   	inc    %ebx
        struct buf *dbuf = bufcache_read(log.dev, log.lh.sector[tail]);   // read dst
  10a0a4:	89 44 24 04          	mov    %eax,0x4(%esp)
  10a0a8:	a1 d4 27 e2 00       	mov    0xe227d4,%eax
  10a0ad:	89 04 24             	mov    %eax,(%esp)
  10a0b0:	e8 bb fd ff ff       	call   109e70 <bufcache_read>
  10a0b5:	89 c6                	mov    %eax,%esi
        memmove(dbuf->data, lbuf->data, BSIZE);                           // copy block to dst
  10a0b7:	b8 00 02 00 00       	mov    $0x200,%eax
  10a0bc:	89 44 24 08          	mov    %eax,0x8(%esp)
  10a0c0:	8d 47 18             	lea    0x18(%edi),%eax
  10a0c3:	89 44 24 04          	mov    %eax,0x4(%esp)
  10a0c7:	8d 46 18             	lea    0x18(%esi),%eax
  10a0ca:	89 04 24             	mov    %eax,(%esp)
  10a0cd:	e8 ae a3 ff ff       	call   104480 <memmove>
        bufcache_write(dbuf);                                             // write dst to disk
  10a0d2:	89 34 24             	mov    %esi,(%esp)
  10a0d5:	e8 b6 fe ff ff       	call   109f90 <bufcache_write>
        bufcache_release(lbuf);
  10a0da:	89 3c 24             	mov    %edi,(%esp)
  10a0dd:	e8 fe fe ff ff       	call   109fe0 <bufcache_release>
        bufcache_release(dbuf);
  10a0e2:	89 34 24             	mov    %esi,(%esp)
  10a0e5:	e8 f6 fe ff ff       	call   109fe0 <bufcache_release>
    for (tail = 0; tail < log.lh.n; tail++) {
  10a0ea:	39 1d d8 27 e2 00    	cmp    %ebx,0xe227d8
  10a0f0:	7f 8e                	jg     10a080 <install_trans+0x20>
    }
}
  10a0f2:	83 c4 0c             	add    $0xc,%esp
  10a0f5:	5b                   	pop    %ebx
  10a0f6:	5e                   	pop    %esi
  10a0f7:	5f                   	pop    %edi
  10a0f8:	c3                   	ret
  10a0f9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  10a100:	c3                   	ret
  10a101:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  10a108:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10a10f:	00 

0010a110 <write_head>:
}

// Write in-memory log header to disk.
// This is the true point at which the current transaction commits.
static void write_head(void)
{
  10a110:	83 ec 0c             	sub    $0xc,%esp
  10a113:	89 5c 24 08          	mov    %ebx,0x8(%esp)
    struct buf *buf = bufcache_read(log.dev, log.start);
  10a117:	a1 c8 27 e2 00       	mov    0xe227c8,%eax
  10a11c:	89 44 24 04          	mov    %eax,0x4(%esp)
  10a120:	a1 d4 27 e2 00       	mov    0xe227d4,%eax
  10a125:	89 04 24             	mov    %eax,(%esp)
  10a128:	e8 43 fd ff ff       	call   109e70 <bufcache_read>
    struct logheader *hb = (struct logheader *) (buf->data);
    int i;
    hb->n = log.lh.n;
  10a12d:	8b 0d d8 27 e2 00    	mov    0xe227d8,%ecx
    for (i = 0; i < log.lh.n; i++) {
  10a133:	85 c9                	test   %ecx,%ecx
    hb->n = log.lh.n;
  10a135:	89 48 18             	mov    %ecx,0x18(%eax)
    struct buf *buf = bufcache_read(log.dev, log.start);
  10a138:	89 c3                	mov    %eax,%ebx
    for (i = 0; i < log.lh.n; i++) {
  10a13a:	7e 14                	jle    10a150 <write_head+0x40>
  10a13c:	31 c0                	xor    %eax,%eax
  10a13e:	66 90                	xchg   %ax,%ax
        hb->sector[i] = log.lh.sector[i];
  10a140:	8b 14 85 dc 27 e2 00 	mov    0xe227dc(,%eax,4),%edx
  10a147:	89 54 83 1c          	mov    %edx,0x1c(%ebx,%eax,4)
    for (i = 0; i < log.lh.n; i++) {
  10a14b:	40                   	inc    %eax
  10a14c:	39 c1                	cmp    %eax,%ecx
  10a14e:	75 f0                	jne    10a140 <write_head+0x30>
    }
    bufcache_write(buf);
  10a150:	89 1c 24             	mov    %ebx,(%esp)
  10a153:	e8 38 fe ff ff       	call   109f90 <bufcache_write>
    bufcache_release(buf);
  10a158:	89 1c 24             	mov    %ebx,(%esp)
  10a15b:	e8 80 fe ff ff       	call   109fe0 <bufcache_release>
}
  10a160:	8b 5c 24 08          	mov    0x8(%esp),%ebx
  10a164:	83 c4 0c             	add    $0xc,%esp
  10a167:	c3                   	ret
  10a168:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10a16f:	00 

0010a170 <log_init>:
{
  10a170:	83 ec 1c             	sub    $0x1c,%esp
    spinlock_init(&log.lock);
  10a173:	c7 04 24 c0 27 e2 00 	movl   $0xe227c0,(%esp)
{
  10a17a:	89 5c 24 18          	mov    %ebx,0x18(%esp)
    spinlock_init(&log.lock);
  10a17e:	e8 8d be ff ff       	call   106010 <spinlock_init>
    read_superblock(ROOTDEV, &sb);
  10a183:	8d 44 24 08          	lea    0x8(%esp),%eax
  10a187:	89 44 24 04          	mov    %eax,0x4(%esp)
  10a18b:	c7 04 24 01 00 00 00 	movl   $0x1,(%esp)
  10a192:	e8 69 02 00 00       	call   10a400 <read_superblock>
    log.start = sb.size - sb.nlog;
  10a197:	8b 54 24 14          	mov    0x14(%esp),%edx
    struct buf *buf = bufcache_read(log.dev, log.start);
  10a19b:	c7 04 24 01 00 00 00 	movl   $0x1,(%esp)
    log.start = sb.size - sb.nlog;
  10a1a2:	8b 44 24 08          	mov    0x8(%esp),%eax
    log.size = sb.nlog;
  10a1a6:	89 15 cc 27 e2 00    	mov    %edx,0xe227cc
    log.start = sb.size - sb.nlog;
  10a1ac:	29 d0                	sub    %edx,%eax
    log.dev = ROOTDEV;
  10a1ae:	ba 01 00 00 00       	mov    $0x1,%edx
    struct buf *buf = bufcache_read(log.dev, log.start);
  10a1b3:	89 44 24 04          	mov    %eax,0x4(%esp)
    log.start = sb.size - sb.nlog;
  10a1b7:	a3 c8 27 e2 00       	mov    %eax,0xe227c8
    log.dev = ROOTDEV;
  10a1bc:	89 15 d4 27 e2 00    	mov    %edx,0xe227d4
    struct buf *buf = bufcache_read(log.dev, log.start);
  10a1c2:	e8 a9 fc ff ff       	call   109e70 <bufcache_read>
    log.lh.n = lh->n;
  10a1c7:	8b 58 18             	mov    0x18(%eax),%ebx
    struct buf *buf = bufcache_read(log.dev, log.start);
  10a1ca:	89 c1                	mov    %eax,%ecx
    log.lh.n = lh->n;
  10a1cc:	89 1d d8 27 e2 00    	mov    %ebx,0xe227d8
    for (i = 0; i < log.lh.n; i++) {
  10a1d2:	85 db                	test   %ebx,%ebx
  10a1d4:	7e 1a                	jle    10a1f0 <log_init+0x80>
  10a1d6:	31 c0                	xor    %eax,%eax
  10a1d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10a1df:	00 
        log.lh.sector[i] = lh->sector[i];
  10a1e0:	8b 54 81 1c          	mov    0x1c(%ecx,%eax,4),%edx
  10a1e4:	89 14 85 dc 27 e2 00 	mov    %edx,0xe227dc(,%eax,4)
    for (i = 0; i < log.lh.n; i++) {
  10a1eb:	40                   	inc    %eax
  10a1ec:	39 c3                	cmp    %eax,%ebx
  10a1ee:	75 f0                	jne    10a1e0 <log_init+0x70>
    bufcache_release(buf);
  10a1f0:	89 0c 24             	mov    %ecx,(%esp)
  10a1f3:	e8 e8 fd ff ff       	call   109fe0 <bufcache_release>

static void recover_from_log(void)
{
    read_head();
    install_trans();  // if committed, copy from log to disk
  10a1f8:	e8 63 fe ff ff       	call   10a060 <install_trans>
    log.lh.n = 0;
  10a1fd:	31 c0                	xor    %eax,%eax
  10a1ff:	a3 d8 27 e2 00       	mov    %eax,0xe227d8
    write_head();     // clear the log
  10a204:	e8 07 ff ff ff       	call   10a110 <write_head>
}
  10a209:	8b 5c 24 18          	mov    0x18(%esp),%ebx
  10a20d:	83 c4 1c             	add    $0x1c,%esp
  10a210:	c3                   	ret
  10a211:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  10a218:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10a21f:	00 

0010a220 <begin_trans>:
}

void begin_trans(void)
{
  10a220:	83 ec 08             	sub    $0x8,%esp
    spinlock_acquire(&log.lock);
  10a223:	c7 04 24 c0 27 e2 00 	movl   $0xe227c0,(%esp)
  10a22a:	e8 71 be ff ff       	call   1060a0 <spinlock_acquire>
    while (log.busy) {
  10a22f:	a1 d0 27 e2 00       	mov    0xe227d0,%eax
  10a234:	85 c0                	test   %eax,%eax
  10a236:	74 27                	je     10a25f <begin_trans+0x3f>
  10a238:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10a23f:	00 
        thread_sleep(&log, &log.lock);
  10a240:	c7 04 24 c0 27 e2 00 	movl   $0xe227c0,(%esp)
  10a247:	ba c0 27 e2 00       	mov    $0xe227c0,%edx
  10a24c:	89 54 24 04          	mov    %edx,0x4(%esp)
  10a250:	e8 eb e6 ff ff       	call   108940 <thread_sleep>
    while (log.busy) {
  10a255:	8b 0d d0 27 e2 00    	mov    0xe227d0,%ecx
  10a25b:	85 c9                	test   %ecx,%ecx
  10a25d:	75 e1                	jne    10a240 <begin_trans+0x20>
    }
    log.busy = 1;
    spinlock_release(&log.lock);
  10a25f:	c7 04 24 c0 27 e2 00 	movl   $0xe227c0,(%esp)
    log.busy = 1;
  10a266:	b8 01 00 00 00       	mov    $0x1,%eax
  10a26b:	a3 d0 27 e2 00       	mov    %eax,0xe227d0
    spinlock_release(&log.lock);
  10a270:	e8 ab be ff ff       	call   106120 <spinlock_release>
}
  10a275:	83 c4 08             	add    $0x8,%esp
  10a278:	c3                   	ret
  10a279:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

0010a280 <commit_trans>:

void commit_trans(void)
{
  10a280:	83 ec 04             	sub    $0x4,%esp
    if (log.lh.n > 0) {
  10a283:	a1 d8 27 e2 00       	mov    0xe227d8,%eax
  10a288:	85 c0                	test   %eax,%eax
  10a28a:	7e 17                	jle    10a2a3 <commit_trans+0x23>
        write_head();     // Write header to disk -- the real commit
  10a28c:	e8 7f fe ff ff       	call   10a110 <write_head>
        install_trans();  // Now install writes to home locations
  10a291:	e8 ca fd ff ff       	call   10a060 <install_trans>
        log.lh.n = 0;
  10a296:	31 c9                	xor    %ecx,%ecx
  10a298:	89 0d d8 27 e2 00    	mov    %ecx,0xe227d8
        write_head();     // Erase the transaction from the log
  10a29e:	e8 6d fe ff ff       	call   10a110 <write_head>
    }

    spinlock_acquire(&log.lock);
  10a2a3:	c7 04 24 c0 27 e2 00 	movl   $0xe227c0,(%esp)
  10a2aa:	e8 f1 bd ff ff       	call   1060a0 <spinlock_acquire>
    log.busy = 0;
  10a2af:	31 c0                	xor    %eax,%eax
    thread_wakeup(&log);
  10a2b1:	c7 04 24 c0 27 e2 00 	movl   $0xe227c0,(%esp)
    log.busy = 0;
  10a2b8:	a3 d0 27 e2 00       	mov    %eax,0xe227d0
    thread_wakeup(&log);
  10a2bd:	e8 ae e6 ff ff       	call   108970 <thread_wakeup>
    spinlock_release(&log.lock);
  10a2c2:	c7 04 24 c0 27 e2 00 	movl   $0xe227c0,(%esp)
  10a2c9:	e8 52 be ff ff       	call   106120 <spinlock_release>
}
  10a2ce:	5a                   	pop    %edx
  10a2cf:	c3                   	ret

0010a2d0 <log_write>:
//   bp = bufcache_read(...)
//   modify bp->data[]
//   log_write(bp)
//   bufcache_release(bp)
void log_write(struct buf *b)
{
  10a2d0:	57                   	push   %edi
  10a2d1:	56                   	push   %esi
  10a2d2:	53                   	push   %ebx
  10a2d3:	83 ec 18             	sub    $0x18,%esp
    int i;

    if (log.lh.n >= LOGSIZE || log.lh.n >= log.size - 1)
  10a2d6:	a1 d8 27 e2 00       	mov    0xe227d8,%eax
{
  10a2db:	8b 74 24 28          	mov    0x28(%esp),%esi
    if (log.lh.n >= LOGSIZE || log.lh.n >= log.size - 1)
  10a2df:	8b 15 cc 27 e2 00    	mov    0xe227cc,%edx
  10a2e5:	83 f8 09             	cmp    $0x9,%eax
  10a2e8:	0f 8f aa 00 00 00    	jg     10a398 <log_write+0xc8>
  10a2ee:	8d 4a ff             	lea    -0x1(%edx),%ecx
  10a2f1:	39 c8                	cmp    %ecx,%eax
  10a2f3:	0f 8d 9f 00 00 00    	jge    10a398 <log_write+0xc8>
        KERN_PANIC("too big a transaction. %d < %d <= %d",
                   log.size, log.lh.n, LOGSIZE);
    if (!log.busy)
  10a2f9:	8b 1d d0 27 e2 00    	mov    0xe227d0,%ebx
  10a2ff:	85 db                	test   %ebx,%ebx
  10a301:	0f 84 ce 00 00 00    	je     10a3d5 <log_write+0x105>
        KERN_PANIC("write outside of trans");

    for (i = 0; i < log.lh.n; i++) {
  10a307:	8b 15 d8 27 e2 00    	mov    0xe227d8,%edx
  10a30d:	31 db                	xor    %ebx,%ebx
        if (log.lh.sector[i] == b->sector)  // log absorbtion?
            break;
    }
    log.lh.sector[i] = b->sector;
  10a30f:	8b 46 08             	mov    0x8(%esi),%eax
    for (i = 0; i < log.lh.n; i++) {
  10a312:	85 d2                	test   %edx,%edx
  10a314:	7f 0f                	jg     10a325 <log_write+0x55>
  10a316:	eb 16                	jmp    10a32e <log_write+0x5e>
  10a318:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10a31f:	00 
  10a320:	43                   	inc    %ebx
  10a321:	39 d3                	cmp    %edx,%ebx
  10a323:	74 09                	je     10a32e <log_write+0x5e>
        if (log.lh.sector[i] == b->sector)  // log absorbtion?
  10a325:	39 04 9d dc 27 e2 00 	cmp    %eax,0xe227dc(,%ebx,4)
  10a32c:	75 f2                	jne    10a320 <log_write+0x50>
    log.lh.sector[i] = b->sector;
  10a32e:	89 04 9d dc 27 e2 00 	mov    %eax,0xe227dc(,%ebx,4)
    struct buf *lbuf = bufcache_read(b->dev, log.start + i + 1);
  10a335:	a1 c8 27 e2 00       	mov    0xe227c8,%eax
  10a33a:	8d 44 18 01          	lea    0x1(%eax,%ebx,1),%eax
  10a33e:	89 44 24 04          	mov    %eax,0x4(%esp)
  10a342:	8b 46 04             	mov    0x4(%esi),%eax
  10a345:	89 04 24             	mov    %eax,(%esp)
  10a348:	e8 23 fb ff ff       	call   109e70 <bufcache_read>
  10a34d:	89 c7                	mov    %eax,%edi
    memmove(lbuf->data, b->data, BSIZE);
  10a34f:	b8 00 02 00 00       	mov    $0x200,%eax
  10a354:	89 44 24 08          	mov    %eax,0x8(%esp)
  10a358:	8d 46 18             	lea    0x18(%esi),%eax
  10a35b:	89 44 24 04          	mov    %eax,0x4(%esp)
  10a35f:	8d 47 18             	lea    0x18(%edi),%eax
  10a362:	89 04 24             	mov    %eax,(%esp)
  10a365:	e8 16 a1 ff ff       	call   104480 <memmove>
    bufcache_write(lbuf);
  10a36a:	89 3c 24             	mov    %edi,(%esp)
  10a36d:	e8 1e fc ff ff       	call   109f90 <bufcache_write>
    bufcache_release(lbuf);
  10a372:	89 3c 24             	mov    %edi,(%esp)
  10a375:	e8 66 fc ff ff       	call   109fe0 <bufcache_release>
    if (i == log.lh.n)
  10a37a:	39 1d d8 27 e2 00    	cmp    %ebx,0xe227d8
  10a380:	75 07                	jne    10a389 <log_write+0xb9>
        log.lh.n++;
  10a382:	43                   	inc    %ebx
  10a383:	89 1d d8 27 e2 00    	mov    %ebx,0xe227d8
    b->flags |= B_DIRTY;  // XXX: prevent eviction
  10a389:	83 0e 04             	orl    $0x4,(%esi)
}
  10a38c:	83 c4 18             	add    $0x18,%esp
  10a38f:	5b                   	pop    %ebx
  10a390:	5e                   	pop    %esi
  10a391:	5f                   	pop    %edi
  10a392:	c3                   	ret
  10a393:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
        KERN_PANIC("too big a transaction. %d < %d <= %d",
  10a398:	89 44 24 10          	mov    %eax,0x10(%esp)
  10a39c:	b8 b8 e4 10 00       	mov    $0x10e4b8,%eax
  10a3a1:	bf 0a 00 00 00       	mov    $0xa,%edi
  10a3a6:	89 44 24 08          	mov    %eax,0x8(%esp)
  10a3aa:	b8 9d 00 00 00       	mov    $0x9d,%eax
  10a3af:	89 7c 24 14          	mov    %edi,0x14(%esp)
  10a3b3:	89 54 24 0c          	mov    %edx,0xc(%esp)
  10a3b7:	89 44 24 04          	mov    %eax,0x4(%esp)
  10a3bb:	c7 04 24 09 ce 10 00 	movl   $0x10ce09,(%esp)
  10a3c2:	e8 69 a4 ff ff       	call   104830 <debug_panic>
    if (!log.busy)
  10a3c7:	8b 1d d0 27 e2 00    	mov    0xe227d0,%ebx
  10a3cd:	85 db                	test   %ebx,%ebx
  10a3cf:	0f 85 32 ff ff ff    	jne    10a307 <log_write+0x37>
        KERN_PANIC("write outside of trans");
  10a3d5:	c7 04 24 09 ce 10 00 	movl   $0x10ce09,(%esp)
  10a3dc:	ba 17 ce 10 00       	mov    $0x10ce17,%edx
  10a3e1:	b9 a0 00 00 00       	mov    $0xa0,%ecx
  10a3e6:	89 54 24 08          	mov    %edx,0x8(%esp)
  10a3ea:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  10a3ee:	e8 3d a4 ff ff       	call   104830 <debug_panic>
  10a3f3:	e9 0f ff ff ff       	jmp    10a307 <log_write+0x37>
  10a3f8:	66 90                	xchg   %ax,%ax
  10a3fa:	66 90                	xchg   %ax,%ax
  10a3fc:	66 90                	xchg   %ax,%ax
  10a3fe:	66 90                	xchg   %ax,%ax

0010a400 <read_superblock>:
#include "dinode.h"
#include "log.h"

// Read the super block.
void read_superblock(int dev, struct superblock *sb)
{
  10a400:	83 ec 14             	sub    $0x14,%esp
    struct buf *bp;

    bp = bufcache_read(dev, 1);  // Block 1 is super block.
  10a403:	b8 01 00 00 00       	mov    $0x1,%eax
  10a408:	89 44 24 04          	mov    %eax,0x4(%esp)
  10a40c:	8b 44 24 18          	mov    0x18(%esp),%eax
{
  10a410:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
  10a414:	89 74 24 10          	mov    %esi,0x10(%esp)
  10a418:	8b 74 24 1c          	mov    0x1c(%esp),%esi
    bp = bufcache_read(dev, 1);  // Block 1 is super block.
  10a41c:	89 04 24             	mov    %eax,(%esp)
  10a41f:	e8 4c fa ff ff       	call   109e70 <bufcache_read>
    memmove(sb, bp->data, sizeof(*sb));
  10a424:	ba 10 00 00 00       	mov    $0x10,%edx
  10a429:	89 34 24             	mov    %esi,(%esp)
  10a42c:	89 54 24 08          	mov    %edx,0x8(%esp)
    bp = bufcache_read(dev, 1);  // Block 1 is super block.
  10a430:	89 c3                	mov    %eax,%ebx
    memmove(sb, bp->data, sizeof(*sb));
  10a432:	8d 40 18             	lea    0x18(%eax),%eax
  10a435:	89 44 24 04          	mov    %eax,0x4(%esp)
  10a439:	e8 42 a0 ff ff       	call   104480 <memmove>
    bufcache_release(bp);
}
  10a43e:	8b 74 24 10          	mov    0x10(%esp),%esi
    bufcache_release(bp);
  10a442:	89 5c 24 18          	mov    %ebx,0x18(%esp)
}
  10a446:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
  10a44a:	83 c4 14             	add    $0x14,%esp
    bufcache_release(bp);
  10a44d:	e9 8e fb ff ff       	jmp    109fe0 <bufcache_release>
  10a452:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  10a458:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10a45f:	00 

0010a460 <block_zero>:

// Zero a block.
void block_zero(uint32_t dev, uint32_t bno)
{
  10a460:	83 ec 10             	sub    $0x10,%esp
  10a463:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
    struct buf *bp;

    bp = bufcache_read(dev, bno);
  10a467:	8b 44 24 18          	mov    0x18(%esp),%eax
  10a46b:	89 44 24 04          	mov    %eax,0x4(%esp)
  10a46f:	8b 44 24 14          	mov    0x14(%esp),%eax
  10a473:	89 04 24             	mov    %eax,(%esp)
  10a476:	e8 f5 f9 ff ff       	call   109e70 <bufcache_read>
    memset(bp->data, 0, BSIZE);
  10a47b:	31 d2                	xor    %edx,%edx
  10a47d:	89 54 24 04          	mov    %edx,0x4(%esp)
    bp = bufcache_read(dev, bno);
  10a481:	89 c3                	mov    %eax,%ebx
    memset(bp->data, 0, BSIZE);
  10a483:	b8 00 02 00 00       	mov    $0x200,%eax
  10a488:	89 44 24 08          	mov    %eax,0x8(%esp)
  10a48c:	8d 43 18             	lea    0x18(%ebx),%eax
  10a48f:	89 04 24             	mov    %eax,(%esp)
  10a492:	e8 a9 9f ff ff       	call   104440 <memset>
    log_write(bp);
  10a497:	89 1c 24             	mov    %ebx,(%esp)
  10a49a:	e8 31 fe ff ff       	call   10a2d0 <log_write>
    bufcache_release(bp);
  10a49f:	89 5c 24 14          	mov    %ebx,0x14(%esp)
}
  10a4a3:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
  10a4a7:	83 c4 10             	add    $0x10,%esp
    bufcache_release(bp);
  10a4aa:	e9 31 fb ff ff       	jmp    109fe0 <bufcache_release>
  10a4af:	90                   	nop

0010a4b0 <block_alloc>:

// Allocate a zeroed disk block.
uint32_t block_alloc(uint32_t dev)
{
  10a4b0:	83 ec 34             	sub    $0x34,%esp
    bp = bufcache_read(dev, 1);  // Block 1 is super block.
  10a4b3:	b8 01 00 00 00       	mov    $0x1,%eax
  10a4b8:	89 44 24 04          	mov    %eax,0x4(%esp)
  10a4bc:	8b 44 24 38          	mov    0x38(%esp),%eax
{
  10a4c0:	89 5c 24 24          	mov    %ebx,0x24(%esp)
    bp = bufcache_read(dev, 1);  // Block 1 is super block.
  10a4c4:	89 04 24             	mov    %eax,(%esp)
  10a4c7:	e8 a4 f9 ff ff       	call   109e70 <bufcache_read>
    memmove(sb, bp->data, sizeof(*sb));
  10a4cc:	ba 10 00 00 00       	mov    $0x10,%edx
  10a4d1:	89 54 24 08          	mov    %edx,0x8(%esp)
    bp = bufcache_read(dev, 1);  // Block 1 is super block.
  10a4d5:	89 c3                	mov    %eax,%ebx
    memmove(sb, bp->data, sizeof(*sb));
  10a4d7:	83 c0 18             	add    $0x18,%eax
  10a4da:	89 44 24 04          	mov    %eax,0x4(%esp)
  10a4de:	8d 44 24 14          	lea    0x14(%esp),%eax
  10a4e2:	89 04 24             	mov    %eax,(%esp)
  10a4e5:	e8 96 9f ff ff       	call   104480 <memmove>
    bufcache_release(bp);
  10a4ea:	89 1c 24             	mov    %ebx,(%esp)
  10a4ed:	e8 ee fa ff ff       	call   109fe0 <bufcache_release>
    struct buf *bp;
    struct superblock sb;

    bp = 0;
    read_superblock(dev, &sb);
    for (b = 0; b < sb.size; b += BPB) {
  10a4f2:	8b 4c 24 14          	mov    0x14(%esp),%ecx
  10a4f6:	85 c9                	test   %ecx,%ecx
  10a4f8:	0f 84 93 00 00 00    	je     10a591 <block_alloc+0xe1>
  10a4fe:	89 6c 24 30          	mov    %ebp,0x30(%esp)
  10a502:	31 ed                	xor    %ebp,%ebp
  10a504:	89 74 24 28          	mov    %esi,0x28(%esp)
  10a508:	89 7c 24 2c          	mov    %edi,0x2c(%esp)
        bp = bufcache_read(dev, BBLOCK(b, sb.ninodes));
  10a50c:	8b 44 24 1c          	mov    0x1c(%esp),%eax
  10a510:	89 ea                	mov    %ebp,%edx
  10a512:	89 eb                	mov    %ebp,%ebx
  10a514:	c1 fa 0c             	sar    $0xc,%edx
  10a517:	c1 e8 03             	shr    $0x3,%eax
  10a51a:	8d 44 10 03          	lea    0x3(%eax,%edx,1),%eax
  10a51e:	89 44 24 04          	mov    %eax,0x4(%esp)
  10a522:	8b 44 24 38          	mov    0x38(%esp),%eax
  10a526:	89 04 24             	mov    %eax,(%esp)
  10a529:	e8 42 f9 ff ff       	call   109e70 <bufcache_read>
  10a52e:	89 6c 24 10          	mov    %ebp,0x10(%esp)
  10a532:	89 c7                	mov    %eax,%edi
        for (bi = 0; bi < BPB && b + bi < sb.size; bi++) {
  10a534:	8b 44 24 14          	mov    0x14(%esp),%eax
  10a538:	89 44 24 0c          	mov    %eax,0xc(%esp)
  10a53c:	31 c0                	xor    %eax,%eax
  10a53e:	eb 27                	jmp    10a567 <block_alloc+0xb7>
            m = 1 << (bi % 8);
  10a540:	89 c1                	mov    %eax,%ecx
  10a542:	be 01 00 00 00       	mov    $0x1,%esi
  10a547:	83 e1 07             	and    $0x7,%ecx
  10a54a:	d3 e6                	shl    %cl,%esi
  10a54c:	89 f1                	mov    %esi,%ecx
            if ((bp->data[bi / 8] & m) == 0) {  // Is block free?
  10a54e:	89 c6                	mov    %eax,%esi
  10a550:	c1 fe 03             	sar    $0x3,%esi
  10a553:	0f b6 6c 37 18       	movzbl 0x18(%edi,%esi,1),%ebp
  10a558:	85 cd                	test   %ecx,%ebp
  10a55a:	89 ea                	mov    %ebp,%edx
  10a55c:	74 62                	je     10a5c0 <block_alloc+0x110>
        for (bi = 0; bi < BPB && b + bi < sb.size; bi++) {
  10a55e:	40                   	inc    %eax
  10a55f:	43                   	inc    %ebx
  10a560:	3d 00 10 00 00       	cmp    $0x1000,%eax
  10a565:	74 06                	je     10a56d <block_alloc+0xbd>
  10a567:	3b 5c 24 0c          	cmp    0xc(%esp),%ebx
  10a56b:	72 d3                	jb     10a540 <block_alloc+0x90>
                bufcache_release(bp);
                block_zero(dev, b + bi);
                return b + bi;
            }
        }
        bufcache_release(bp);
  10a56d:	89 3c 24             	mov    %edi,(%esp)
  10a570:	8b 6c 24 10          	mov    0x10(%esp),%ebp
  10a574:	e8 67 fa ff ff       	call   109fe0 <bufcache_release>
    for (b = 0; b < sb.size; b += BPB) {
  10a579:	81 c5 00 10 00 00    	add    $0x1000,%ebp
  10a57f:	3b 6c 24 14          	cmp    0x14(%esp),%ebp
  10a583:	72 87                	jb     10a50c <block_alloc+0x5c>
  10a585:	8b 74 24 28          	mov    0x28(%esp),%esi
  10a589:	8b 7c 24 2c          	mov    0x2c(%esp),%edi
  10a58d:	8b 6c 24 30          	mov    0x30(%esp),%ebp
    }
    KERN_PANIC("balloc: out of blocks");
  10a591:	c7 04 24 44 ce 10 00 	movl   $0x10ce44,(%esp)
  10a598:	b8 2e ce 10 00       	mov    $0x10ce2e,%eax
  10a59d:	ba 35 00 00 00       	mov    $0x35,%edx
  10a5a2:	89 44 24 08          	mov    %eax,0x8(%esp)
    return 0;
  10a5a6:	31 db                	xor    %ebx,%ebx
    KERN_PANIC("balloc: out of blocks");
  10a5a8:	89 54 24 04          	mov    %edx,0x4(%esp)
  10a5ac:	e8 7f a2 ff ff       	call   104830 <debug_panic>
}
  10a5b1:	89 d8                	mov    %ebx,%eax
  10a5b3:	8b 5c 24 24          	mov    0x24(%esp),%ebx
  10a5b7:	83 c4 34             	add    $0x34,%esp
  10a5ba:	c3                   	ret
  10a5bb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
                bp->data[bi / 8] |= m;          // Mark block in use.
  10a5c0:	08 ca                	or     %cl,%dl
  10a5c2:	88 54 37 18          	mov    %dl,0x18(%edi,%esi,1)
                log_write(bp);
  10a5c6:	89 3c 24             	mov    %edi,(%esp)
  10a5c9:	e8 02 fd ff ff       	call   10a2d0 <log_write>
                bufcache_release(bp);
  10a5ce:	89 3c 24             	mov    %edi,(%esp)
    memset(bp->data, 0, BSIZE);
  10a5d1:	31 ff                	xor    %edi,%edi
                bufcache_release(bp);
  10a5d3:	e8 08 fa ff ff       	call   109fe0 <bufcache_release>
    bp = bufcache_read(dev, bno);
  10a5d8:	8b 44 24 38          	mov    0x38(%esp),%eax
  10a5dc:	89 5c 24 04          	mov    %ebx,0x4(%esp)
  10a5e0:	89 04 24             	mov    %eax,(%esp)
  10a5e3:	e8 88 f8 ff ff       	call   109e70 <bufcache_read>
    memset(bp->data, 0, BSIZE);
  10a5e8:	b9 00 02 00 00       	mov    $0x200,%ecx
  10a5ed:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  10a5f1:	89 7c 24 04          	mov    %edi,0x4(%esp)
    bp = bufcache_read(dev, bno);
  10a5f5:	89 c6                	mov    %eax,%esi
    memset(bp->data, 0, BSIZE);
  10a5f7:	8d 40 18             	lea    0x18(%eax),%eax
  10a5fa:	89 04 24             	mov    %eax,(%esp)
  10a5fd:	e8 3e 9e ff ff       	call   104440 <memset>
    log_write(bp);
  10a602:	89 34 24             	mov    %esi,(%esp)
  10a605:	e8 c6 fc ff ff       	call   10a2d0 <log_write>
    bufcache_release(bp);
  10a60a:	89 34 24             	mov    %esi,(%esp)
  10a60d:	e8 ce f9 ff ff       	call   109fe0 <bufcache_release>
}
  10a612:	89 d8                	mov    %ebx,%eax
                return b + bi;
  10a614:	8b 74 24 28          	mov    0x28(%esp),%esi
  10a618:	8b 7c 24 2c          	mov    0x2c(%esp),%edi
  10a61c:	8b 6c 24 30          	mov    0x30(%esp),%ebp
}
  10a620:	8b 5c 24 24          	mov    0x24(%esp),%ebx
  10a624:	83 c4 34             	add    $0x34,%esp
  10a627:	c3                   	ret
  10a628:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10a62f:	00 

0010a630 <block_free>:

// Free a disk block.
void block_free(uint32_t dev, uint32_t b)
{
  10a630:	83 ec 2c             	sub    $0x2c,%esp
    bp = bufcache_read(dev, 1);  // Block 1 is super block.
  10a633:	b9 01 00 00 00       	mov    $0x1,%ecx
{
  10a638:	89 74 24 24          	mov    %esi,0x24(%esp)
  10a63c:	8b 74 24 30          	mov    0x30(%esp),%esi
    bp = bufcache_read(dev, 1);  // Block 1 is super block.
  10a640:	89 4c 24 04          	mov    %ecx,0x4(%esp)
{
  10a644:	89 5c 24 20          	mov    %ebx,0x20(%esp)
  10a648:	8b 5c 24 34          	mov    0x34(%esp),%ebx
  10a64c:	89 7c 24 28          	mov    %edi,0x28(%esp)
    bp = bufcache_read(dev, 1);  // Block 1 is super block.
  10a650:	89 34 24             	mov    %esi,(%esp)
  10a653:	e8 18 f8 ff ff       	call   109e70 <bufcache_read>
    memmove(sb, bp->data, sizeof(*sb));
  10a658:	ba 10 00 00 00       	mov    $0x10,%edx
  10a65d:	89 54 24 08          	mov    %edx,0x8(%esp)
    bp = bufcache_read(dev, 1);  // Block 1 is super block.
  10a661:	89 c7                	mov    %eax,%edi
    memmove(sb, bp->data, sizeof(*sb));
  10a663:	83 c0 18             	add    $0x18,%eax
  10a666:	89 44 24 04          	mov    %eax,0x4(%esp)
  10a66a:	8d 44 24 10          	lea    0x10(%esp),%eax
  10a66e:	89 04 24             	mov    %eax,(%esp)
  10a671:	e8 0a 9e ff ff       	call   104480 <memmove>
    bufcache_release(bp);
  10a676:	89 3c 24             	mov    %edi,(%esp)
  10a679:	e8 62 f9 ff ff       	call   109fe0 <bufcache_release>
    struct buf *bp;
    struct superblock sb;
    int bi, m;

    read_superblock(dev, &sb);
    bp = bufcache_read(dev, BBLOCK(b, sb.ninodes));
  10a67e:	8b 44 24 18          	mov    0x18(%esp),%eax
  10a682:	89 da                	mov    %ebx,%edx
  10a684:	89 34 24             	mov    %esi,(%esp)
  10a687:	c1 ea 0c             	shr    $0xc,%edx
  10a68a:	c1 e8 03             	shr    $0x3,%eax
  10a68d:	8d 44 10 03          	lea    0x3(%eax,%edx,1),%eax
  10a691:	89 44 24 04          	mov    %eax,0x4(%esp)
  10a695:	e8 d6 f7 ff ff       	call   109e70 <bufcache_read>
    bi = b % BPB;
    m = 1 << (bi % 8);
  10a69a:	89 d9                	mov    %ebx,%ecx
    if ((bp->data[bi / 8] & m) == 0)
  10a69c:	c1 fb 03             	sar    $0x3,%ebx
    m = 1 << (bi % 8);
  10a69f:	83 e1 07             	and    $0x7,%ecx
    if ((bp->data[bi / 8] & m) == 0)
  10a6a2:	81 e3 ff 01 00 00    	and    $0x1ff,%ebx
    bp = bufcache_read(dev, BBLOCK(b, sb.ninodes));
  10a6a8:	89 c6                	mov    %eax,%esi
    m = 1 << (bi % 8);
  10a6aa:	b8 01 00 00 00       	mov    $0x1,%eax
  10a6af:	d3 e0                	shl    %cl,%eax
    if ((bp->data[bi / 8] & m) == 0)
  10a6b1:	0f b6 4c 1e 18       	movzbl 0x18(%esi,%ebx,1),%ecx
  10a6b6:	85 c1                	test   %eax,%ecx
  10a6b8:	89 ca                	mov    %ecx,%edx
  10a6ba:	74 2c                	je     10a6e8 <block_free+0xb8>
        KERN_PANIC("freeing free block");
    bp->data[bi / 8] &= ~m;
  10a6bc:	f6 d0                	not    %al
  10a6be:	20 d0                	and    %dl,%al
  10a6c0:	88 44 1e 18          	mov    %al,0x18(%esi,%ebx,1)
    log_write(bp);
  10a6c4:	89 34 24             	mov    %esi,(%esp)
  10a6c7:	e8 04 fc ff ff       	call   10a2d0 <log_write>
    bufcache_release(bp);
  10a6cc:	89 34 24             	mov    %esi,(%esp)
  10a6cf:	e8 0c f9 ff ff       	call   109fe0 <bufcache_release>
}
  10a6d4:	8b 5c 24 20          	mov    0x20(%esp),%ebx
  10a6d8:	8b 74 24 24          	mov    0x24(%esp),%esi
  10a6dc:	8b 7c 24 28          	mov    0x28(%esp),%edi
  10a6e0:	83 c4 2c             	add    $0x2c,%esp
  10a6e3:	c3                   	ret
  10a6e4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  10a6e8:	89 44 24 0c          	mov    %eax,0xc(%esp)
        KERN_PANIC("freeing free block");
  10a6ec:	ba 45 00 00 00       	mov    $0x45,%edx
  10a6f1:	b8 54 ce 10 00       	mov    $0x10ce54,%eax
  10a6f6:	89 44 24 08          	mov    %eax,0x8(%esp)
  10a6fa:	89 54 24 04          	mov    %edx,0x4(%esp)
  10a6fe:	c7 04 24 44 ce 10 00 	movl   $0x10ce44,(%esp)
  10a705:	e8 26 a1 ff ff       	call   104830 <debug_panic>
    bp->data[bi / 8] &= ~m;
  10a70a:	0f b6 54 1e 18       	movzbl 0x18(%esi,%ebx,1),%edx
  10a70f:	8b 44 24 0c          	mov    0xc(%esp),%eax
  10a713:	eb a7                	jmp    10a6bc <block_free+0x8c>
  10a715:	66 90                	xchg   %ax,%ax
  10a717:	66 90                	xchg   %ax,%ax
  10a719:	66 90                	xchg   %ax,%ax
  10a71b:	66 90                	xchg   %ax,%ax
  10a71d:	66 90                	xchg   %ax,%ax
  10a71f:	90                   	nop

0010a720 <bmap>:
/**
 * Return the disk block address of the nth block in inode ip.
 * If there is no such block, bmap allocates one.
 */
static uint32_t bmap(struct inode *ip, uint32_t bn)
{
  10a720:	83 ec 1c             	sub    $0x1c,%esp
    uint32_t addr, *a;
    struct buf *bp;

    if (bn < NDIRECT) {
  10a723:	83 fa 0b             	cmp    $0xb,%edx
{
  10a726:	89 5c 24 18          	mov    %ebx,0x18(%esp)
  10a72a:	89 c3                	mov    %eax,%ebx
    if (bn < NDIRECT) {
  10a72c:	0f 86 7e 00 00 00    	jbe    10a7b0 <bmap+0x90>
        if ((addr = ip->addrs[bn]) == 0)
            ip->addrs[bn] = addr = block_alloc(ip->dev);
        return addr;
    }
    bn -= NDIRECT;
  10a732:	83 ea 0c             	sub    $0xc,%edx

    if (bn < NINDIRECT) {
  10a735:	83 fa 7f             	cmp    $0x7f,%edx
  10a738:	77 46                	ja     10a780 <bmap+0x60>
        // Load indirect block, allocating if necessary.
        if ((addr = ip->addrs[NDIRECT]) == 0)
  10a73a:	8b 40 4c             	mov    0x4c(%eax),%eax
  10a73d:	85 c0                	test   %eax,%eax
  10a73f:	0f 84 db 00 00 00    	je     10a820 <bmap+0x100>
            ip->addrs[NDIRECT] = addr = block_alloc(ip->dev);
        bp = bufcache_read(ip->dev, addr);
  10a745:	89 44 24 04          	mov    %eax,0x4(%esp)
  10a749:	89 54 24 0c          	mov    %edx,0xc(%esp)
  10a74d:	8b 03                	mov    (%ebx),%eax
  10a74f:	89 04 24             	mov    %eax,(%esp)
  10a752:	e8 19 f7 ff ff       	call   109e70 <bufcache_read>
        a = (uint32_t *) bp->data;
        if ((addr = a[bn]) == 0) {
  10a757:	8b 54 24 0c          	mov    0xc(%esp),%edx
  10a75b:	8d 54 90 18          	lea    0x18(%eax,%edx,4),%edx
        bp = bufcache_read(ip->dev, addr);
  10a75f:	89 c1                	mov    %eax,%ecx
        if ((addr = a[bn]) == 0) {
  10a761:	8b 02                	mov    (%edx),%eax
  10a763:	85 c0                	test   %eax,%eax
  10a765:	74 79                	je     10a7e0 <bmap+0xc0>
            a[bn] = addr = block_alloc(ip->dev);
            log_write(bp);
        }
        bufcache_release(bp);
  10a767:	89 0c 24             	mov    %ecx,(%esp)
  10a76a:	89 44 24 0c          	mov    %eax,0xc(%esp)
  10a76e:	e8 6d f8 ff ff       	call   109fe0 <bufcache_release>
        return addr;
  10a773:	8b 44 24 0c          	mov    0xc(%esp),%eax
    }

    KERN_PANIC("bmap: out of range");
    return 0;
}
  10a777:	8b 5c 24 18          	mov    0x18(%esp),%ebx
  10a77b:	83 c4 1c             	add    $0x1c,%esp
  10a77e:	c3                   	ret
  10a77f:	90                   	nop
    KERN_PANIC("bmap: out of range");
  10a780:	c7 04 24 7a ce 10 00 	movl   $0x10ce7a,(%esp)
  10a787:	b8 67 ce 10 00       	mov    $0x10ce67,%eax
  10a78c:	ba fd 00 00 00       	mov    $0xfd,%edx
  10a791:	89 44 24 08          	mov    %eax,0x8(%esp)
  10a795:	89 54 24 04          	mov    %edx,0x4(%esp)
  10a799:	e8 92 a0 ff ff       	call   104830 <debug_panic>
}
  10a79e:	8b 5c 24 18          	mov    0x18(%esp),%ebx
    return 0;
  10a7a2:	31 c0                	xor    %eax,%eax
}
  10a7a4:	83 c4 1c             	add    $0x1c,%esp
  10a7a7:	c3                   	ret
  10a7a8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10a7af:	00 
        if ((addr = ip->addrs[bn]) == 0)
  10a7b0:	83 c2 04             	add    $0x4,%edx
  10a7b3:	8b 44 90 0c          	mov    0xc(%eax,%edx,4),%eax
  10a7b7:	85 c0                	test   %eax,%eax
  10a7b9:	75 bc                	jne    10a777 <bmap+0x57>
  10a7bb:	89 54 24 0c          	mov    %edx,0xc(%esp)
            ip->addrs[bn] = addr = block_alloc(ip->dev);
  10a7bf:	8b 03                	mov    (%ebx),%eax
  10a7c1:	89 04 24             	mov    %eax,(%esp)
  10a7c4:	e8 e7 fc ff ff       	call   10a4b0 <block_alloc>
  10a7c9:	8b 54 24 0c          	mov    0xc(%esp),%edx
  10a7cd:	89 44 93 0c          	mov    %eax,0xc(%ebx,%edx,4)
}
  10a7d1:	8b 5c 24 18          	mov    0x18(%esp),%ebx
  10a7d5:	83 c4 1c             	add    $0x1c,%esp
  10a7d8:	c3                   	ret
  10a7d9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  10a7e0:	89 4c 24 14          	mov    %ecx,0x14(%esp)
            a[bn] = addr = block_alloc(ip->dev);
  10a7e4:	8b 03                	mov    (%ebx),%eax
  10a7e6:	89 54 24 0c          	mov    %edx,0xc(%esp)
  10a7ea:	89 04 24             	mov    %eax,(%esp)
  10a7ed:	e8 be fc ff ff       	call   10a4b0 <block_alloc>
            log_write(bp);
  10a7f2:	8b 4c 24 14          	mov    0x14(%esp),%ecx
            a[bn] = addr = block_alloc(ip->dev);
  10a7f6:	8b 54 24 0c          	mov    0xc(%esp),%edx
            log_write(bp);
  10a7fa:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
            a[bn] = addr = block_alloc(ip->dev);
  10a7fe:	89 02                	mov    %eax,(%edx)
            log_write(bp);
  10a800:	89 0c 24             	mov    %ecx,(%esp)
            a[bn] = addr = block_alloc(ip->dev);
  10a803:	89 44 24 10          	mov    %eax,0x10(%esp)
            log_write(bp);
  10a807:	e8 c4 fa ff ff       	call   10a2d0 <log_write>
  10a80c:	8b 44 24 10          	mov    0x10(%esp),%eax
  10a810:	8b 4c 24 0c          	mov    0xc(%esp),%ecx
  10a814:	e9 4e ff ff ff       	jmp    10a767 <bmap+0x47>
  10a819:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  10a820:	89 54 24 0c          	mov    %edx,0xc(%esp)
            ip->addrs[NDIRECT] = addr = block_alloc(ip->dev);
  10a824:	8b 03                	mov    (%ebx),%eax
  10a826:	89 04 24             	mov    %eax,(%esp)
  10a829:	e8 82 fc ff ff       	call   10a4b0 <block_alloc>
  10a82e:	8b 54 24 0c          	mov    0xc(%esp),%edx
  10a832:	89 43 4c             	mov    %eax,0x4c(%ebx)
  10a835:	e9 0b ff ff ff       	jmp    10a745 <bmap+0x25>
  10a83a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

0010a840 <inode_init>:
{
  10a840:	83 ec 04             	sub    $0x4,%esp
    spinlock_init(&inode_cache.lock);
  10a843:	c7 04 24 20 28 e2 00 	movl   $0xe22820,(%esp)
  10a84a:	e8 c1 b7 ff ff       	call   106010 <spinlock_init>
}
  10a84f:	58                   	pop    %eax
  10a850:	c3                   	ret
  10a851:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  10a858:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10a85f:	00 

0010a860 <inode_update>:
{
  10a860:	56                   	push   %esi
  10a861:	53                   	push   %ebx
  10a862:	83 ec 0c             	sub    $0xc,%esp
  10a865:	8b 5c 24 18          	mov    0x18(%esp),%ebx
    bp = bufcache_read(ip->dev, IBLOCK(ip->inum));
  10a869:	8b 43 04             	mov    0x4(%ebx),%eax
    memmove(dip->addrs, ip->addrs, sizeof(ip->addrs));
  10a86c:	83 c3 1c             	add    $0x1c,%ebx
    bp = bufcache_read(ip->dev, IBLOCK(ip->inum));
  10a86f:	c1 e8 03             	shr    $0x3,%eax
  10a872:	83 c0 02             	add    $0x2,%eax
  10a875:	89 44 24 04          	mov    %eax,0x4(%esp)
  10a879:	8b 43 e4             	mov    -0x1c(%ebx),%eax
  10a87c:	89 04 24             	mov    %eax,(%esp)
  10a87f:	e8 ec f5 ff ff       	call   109e70 <bufcache_read>
    dip->type = ip->type;
  10a884:	8b 53 f8             	mov    -0x8(%ebx),%edx
  10a887:	8b 4b f4             	mov    -0xc(%ebx),%ecx
    bp = bufcache_read(ip->dev, IBLOCK(ip->inum));
  10a88a:	89 c6                	mov    %eax,%esi
    dip = (struct dinode *) bp->data + ip->inum % IPB;
  10a88c:	8b 43 e8             	mov    -0x18(%ebx),%eax
  10a88f:	83 e0 07             	and    $0x7,%eax
  10a892:	c1 e0 06             	shl    $0x6,%eax
    dip->type = ip->type;
  10a895:	89 54 06 1c          	mov    %edx,0x1c(%esi,%eax,1)
    dip->size = ip->size;
  10a899:	8b 53 fc             	mov    -0x4(%ebx),%edx
    dip->type = ip->type;
  10a89c:	89 4c 06 18          	mov    %ecx,0x18(%esi,%eax,1)
    dip->size = ip->size;
  10a8a0:	89 54 06 20          	mov    %edx,0x20(%esi,%eax,1)
    memmove(dip->addrs, ip->addrs, sizeof(ip->addrs));
  10a8a4:	8d 44 06 24          	lea    0x24(%esi,%eax,1),%eax
  10a8a8:	ba 34 00 00 00       	mov    $0x34,%edx
  10a8ad:	89 54 24 08          	mov    %edx,0x8(%esp)
  10a8b1:	89 5c 24 04          	mov    %ebx,0x4(%esp)
  10a8b5:	89 04 24             	mov    %eax,(%esp)
  10a8b8:	e8 c3 9b ff ff       	call   104480 <memmove>
    log_write(bp);
  10a8bd:	89 34 24             	mov    %esi,(%esp)
  10a8c0:	e8 0b fa ff ff       	call   10a2d0 <log_write>
    bufcache_release(bp);
  10a8c5:	89 74 24 18          	mov    %esi,0x18(%esp)
}
  10a8c9:	83 c4 0c             	add    $0xc,%esp
  10a8cc:	5b                   	pop    %ebx
  10a8cd:	5e                   	pop    %esi
    bufcache_release(bp);
  10a8ce:	e9 0d f7 ff ff       	jmp    109fe0 <bufcache_release>
  10a8d3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  10a8d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10a8df:	00 

0010a8e0 <inode_get>:
{
  10a8e0:	57                   	push   %edi
  10a8e1:	56                   	push   %esi
  10a8e2:	53                   	push   %ebx
    empty = 0;
  10a8e3:	31 db                	xor    %ebx,%ebx
{
  10a8e5:	83 ec 10             	sub    $0x10,%esp
    spinlock_acquire(&inode_cache.lock);
  10a8e8:	c7 04 24 20 28 e2 00 	movl   $0xe22820,(%esp)
{
  10a8ef:	8b 74 24 20          	mov    0x20(%esp),%esi
  10a8f3:	8b 7c 24 24          	mov    0x24(%esp),%edi
    spinlock_acquire(&inode_cache.lock);
  10a8f7:	e8 a4 b7 ff ff       	call   1060a0 <spinlock_acquire>
    for (ip = &inode_cache.inode[0]; ip < &inode_cache.inode[NINODE]; ip++) {
  10a8fc:	b8 28 28 e2 00       	mov    $0xe22828,%eax
  10a901:	eb 13                	jmp    10a916 <inode_get+0x36>
  10a903:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
        if (ip->ref > 0 && ip->dev == dev && ip->inum == inum) {
  10a908:	39 30                	cmp    %esi,(%eax)
  10a90a:	74 64                	je     10a970 <inode_get+0x90>
    for (ip = &inode_cache.inode[0]; ip < &inode_cache.inode[NINODE]; ip++) {
  10a90c:	83 c0 50             	add    $0x50,%eax
  10a90f:	3d c8 37 e2 00       	cmp    $0xe237c8,%eax
  10a914:	74 2a                	je     10a940 <inode_get+0x60>
        if (ip->ref > 0 && ip->dev == dev && ip->inum == inum) {
  10a916:	8b 50 08             	mov    0x8(%eax),%edx
  10a919:	85 d2                	test   %edx,%edx
  10a91b:	7f eb                	jg     10a908 <inode_get+0x28>
        if (empty == 0 && ip->ref == 0)  // Remember empty slot.
  10a91d:	85 db                	test   %ebx,%ebx
  10a91f:	75 eb                	jne    10a90c <inode_get+0x2c>
  10a921:	85 d2                	test   %edx,%edx
  10a923:	75 71                	jne    10a996 <inode_get+0xb6>
            empty = ip;
  10a925:	89 c3                	mov    %eax,%ebx
    for (ip = &inode_cache.inode[0]; ip < &inode_cache.inode[NINODE]; ip++) {
  10a927:	83 c0 50             	add    $0x50,%eax
  10a92a:	3d c8 37 e2 00       	cmp    $0xe237c8,%eax
  10a92f:	75 e5                	jne    10a916 <inode_get+0x36>
  10a931:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  10a938:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10a93f:	00 
    if (empty == 0)
  10a940:	85 db                	test   %ebx,%ebx
  10a942:	74 6c                	je     10a9b0 <inode_get+0xd0>
    ip->dev = dev;
  10a944:	89 33                	mov    %esi,(%ebx)
    ip->inum = inum;
  10a946:	89 7b 04             	mov    %edi,0x4(%ebx)
    ip->ref = 1;
  10a949:	c7 43 08 01 00 00 00 	movl   $0x1,0x8(%ebx)
    ip->flags = 0;
  10a950:	c7 43 0c 00 00 00 00 	movl   $0x0,0xc(%ebx)
    spinlock_release(&inode_cache.lock);
  10a957:	c7 04 24 20 28 e2 00 	movl   $0xe22820,(%esp)
  10a95e:	e8 bd b7 ff ff       	call   106120 <spinlock_release>
}
  10a963:	83 c4 10             	add    $0x10,%esp
  10a966:	89 d8                	mov    %ebx,%eax
  10a968:	5b                   	pop    %ebx
  10a969:	5e                   	pop    %esi
  10a96a:	5f                   	pop    %edi
  10a96b:	c3                   	ret
  10a96c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        if (ip->ref > 0 && ip->dev == dev && ip->inum == inum) {
  10a970:	39 78 04             	cmp    %edi,0x4(%eax)
  10a973:	75 97                	jne    10a90c <inode_get+0x2c>
            ip->ref++;
  10a975:	89 44 24 0c          	mov    %eax,0xc(%esp)
  10a979:	42                   	inc    %edx
  10a97a:	89 50 08             	mov    %edx,0x8(%eax)
            spinlock_release(&inode_cache.lock);
  10a97d:	c7 04 24 20 28 e2 00 	movl   $0xe22820,(%esp)
  10a984:	e8 97 b7 ff ff       	call   106120 <spinlock_release>
            return ip;
  10a989:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
}
  10a98d:	83 c4 10             	add    $0x10,%esp
  10a990:	89 d8                	mov    %ebx,%eax
  10a992:	5b                   	pop    %ebx
  10a993:	5e                   	pop    %esi
  10a994:	5f                   	pop    %edi
  10a995:	c3                   	ret
    for (ip = &inode_cache.inode[0]; ip < &inode_cache.inode[NINODE]; ip++) {
  10a996:	83 c0 50             	add    $0x50,%eax
  10a999:	3d c8 37 e2 00       	cmp    $0xe237c8,%eax
  10a99e:	74 10                	je     10a9b0 <inode_get+0xd0>
        if (ip->ref > 0 && ip->dev == dev && ip->inum == inum) {
  10a9a0:	8b 50 08             	mov    0x8(%eax),%edx
  10a9a3:	85 d2                	test   %edx,%edx
  10a9a5:	0f 8f 5d ff ff ff    	jg     10a908 <inode_get+0x28>
  10a9ab:	e9 71 ff ff ff       	jmp    10a921 <inode_get+0x41>
        KERN_PANIC("inode_get: no inodes");
  10a9b0:	c7 04 24 7a ce 10 00 	movl   $0x10ce7a,(%esp)
  10a9b7:	b8 8a ce 10 00       	mov    $0x10ce8a,%eax
  10a9bc:	ba 69 00 00 00       	mov    $0x69,%edx
  10a9c1:	89 44 24 08          	mov    %eax,0x8(%esp)
  10a9c5:	31 db                	xor    %ebx,%ebx
  10a9c7:	89 54 24 04          	mov    %edx,0x4(%esp)
  10a9cb:	e8 60 9e ff ff       	call   104830 <debug_panic>
  10a9d0:	e9 6f ff ff ff       	jmp    10a944 <inode_get+0x64>
  10a9d5:	8d 76 00             	lea    0x0(%esi),%esi
  10a9d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10a9df:	00 

0010a9e0 <inode_alloc>:
{
  10a9e0:	83 ec 2c             	sub    $0x2c,%esp
  10a9e3:	89 74 24 24          	mov    %esi,0x24(%esp)
  10a9e7:	8b 74 24 30          	mov    0x30(%esp),%esi
    read_superblock(dev, &sb);
  10a9eb:	8d 44 24 10          	lea    0x10(%esp),%eax
  10a9ef:	89 44 24 04          	mov    %eax,0x4(%esp)
  10a9f3:	89 34 24             	mov    %esi,(%esp)
  10a9f6:	e8 05 fa ff ff       	call   10a400 <read_superblock>
    for (inum = 1; inum < sb.ninodes; inum++) {
  10a9fb:	83 7c 24 18 01       	cmpl   $0x1,0x18(%esp)
  10aa00:	0f 86 b2 00 00 00    	jbe    10aab8 <inode_alloc+0xd8>
  10aa06:	89 5c 24 20          	mov    %ebx,0x20(%esp)
  10aa0a:	bb 01 00 00 00       	mov    $0x1,%ebx
  10aa0f:	89 7c 24 28          	mov    %edi,0x28(%esp)
  10aa13:	eb 16                	jmp    10aa2b <inode_alloc+0x4b>
  10aa15:	8d 76 00             	lea    0x0(%esi),%esi
        bufcache_release(bp);
  10aa18:	89 3c 24             	mov    %edi,(%esp)
    for (inum = 1; inum < sb.ninodes; inum++) {
  10aa1b:	43                   	inc    %ebx
        bufcache_release(bp);
  10aa1c:	e8 bf f5 ff ff       	call   109fe0 <bufcache_release>
    for (inum = 1; inum < sb.ninodes; inum++) {
  10aa21:	3b 5c 24 18          	cmp    0x18(%esp),%ebx
  10aa25:	0f 83 85 00 00 00    	jae    10aab0 <inode_alloc+0xd0>
        bp = bufcache_read(dev, IBLOCK(inum));
  10aa2b:	89 34 24             	mov    %esi,(%esp)
  10aa2e:	89 d8                	mov    %ebx,%eax
  10aa30:	c1 e8 03             	shr    $0x3,%eax
  10aa33:	83 c0 02             	add    $0x2,%eax
  10aa36:	89 44 24 04          	mov    %eax,0x4(%esp)
  10aa3a:	e8 31 f4 ff ff       	call   109e70 <bufcache_read>
  10aa3f:	89 c7                	mov    %eax,%edi
        dip = (struct dinode *) bp->data + inum % IPB;
  10aa41:	89 d8                	mov    %ebx,%eax
  10aa43:	83 e0 07             	and    $0x7,%eax
  10aa46:	c1 e0 06             	shl    $0x6,%eax
  10aa49:	8d 54 07 18          	lea    0x18(%edi,%eax,1),%edx
        if (dip->type == 0) {  // a free inode
  10aa4d:	66 83 3a 00          	cmpw   $0x0,(%edx)
  10aa51:	75 c5                	jne    10aa18 <inode_alloc+0x38>
            memset(dip, 0, sizeof(*dip));
  10aa53:	89 14 24             	mov    %edx,(%esp)
  10aa56:	b9 40 00 00 00       	mov    $0x40,%ecx
  10aa5b:	31 c0                	xor    %eax,%eax
  10aa5d:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  10aa61:	89 44 24 04          	mov    %eax,0x4(%esp)
  10aa65:	89 54 24 0c          	mov    %edx,0xc(%esp)
  10aa69:	e8 d2 99 ff ff       	call   104440 <memset>
            dip->type = type;
  10aa6e:	0f bf 44 24 34       	movswl 0x34(%esp),%eax
  10aa73:	8b 54 24 0c          	mov    0xc(%esp),%edx
  10aa77:	66 89 02             	mov    %ax,(%edx)
            log_write(bp);  // mark it allocated on the disk
  10aa7a:	89 3c 24             	mov    %edi,(%esp)
  10aa7d:	e8 4e f8 ff ff       	call   10a2d0 <log_write>
            bufcache_release(bp);
  10aa82:	89 3c 24             	mov    %edi,(%esp)
  10aa85:	e8 56 f5 ff ff       	call   109fe0 <bufcache_release>
            return inode_get(dev, inum);
  10aa8a:	89 5c 24 04          	mov    %ebx,0x4(%esp)
  10aa8e:	89 34 24             	mov    %esi,(%esp)
  10aa91:	e8 4a fe ff ff       	call   10a8e0 <inode_get>
  10aa96:	8b 5c 24 20          	mov    0x20(%esp),%ebx
  10aa9a:	8b 7c 24 28          	mov    0x28(%esp),%edi
}
  10aa9e:	8b 74 24 24          	mov    0x24(%esp),%esi
  10aaa2:	83 c4 2c             	add    $0x2c,%esp
  10aaa5:	c3                   	ret
  10aaa6:	66 90                	xchg   %ax,%ax
  10aaa8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10aaaf:	00 
  10aab0:	8b 5c 24 20          	mov    0x20(%esp),%ebx
  10aab4:	8b 7c 24 28          	mov    0x28(%esp),%edi
    KERN_PANIC("inode_alloc: no inodes");
  10aab8:	c7 04 24 7a ce 10 00 	movl   $0x10ce7a,(%esp)
  10aabf:	b8 9f ce 10 00       	mov    $0x10ce9f,%eax
  10aac4:	ba 38 00 00 00       	mov    $0x38,%edx
  10aac9:	89 44 24 08          	mov    %eax,0x8(%esp)
  10aacd:	89 54 24 04          	mov    %edx,0x4(%esp)
  10aad1:	e8 5a 9d ff ff       	call   104830 <debug_panic>
}
  10aad6:	8b 74 24 24          	mov    0x24(%esp),%esi
    return NULL;
  10aada:	31 c0                	xor    %eax,%eax
}
  10aadc:	83 c4 2c             	add    $0x2c,%esp
  10aadf:	c3                   	ret

0010aae0 <inode_dup>:
{
  10aae0:	83 ec 08             	sub    $0x8,%esp
  10aae3:	89 5c 24 04          	mov    %ebx,0x4(%esp)
  10aae7:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
    spinlock_acquire(&inode_cache.lock);
  10aaeb:	c7 04 24 20 28 e2 00 	movl   $0xe22820,(%esp)
  10aaf2:	e8 a9 b5 ff ff       	call   1060a0 <spinlock_acquire>
    ip->ref++;
  10aaf7:	ff 43 08             	incl   0x8(%ebx)
    spinlock_release(&inode_cache.lock);
  10aafa:	c7 04 24 20 28 e2 00 	movl   $0xe22820,(%esp)
  10ab01:	e8 1a b6 ff ff       	call   106120 <spinlock_release>
}
  10ab06:	89 d8                	mov    %ebx,%eax
  10ab08:	8b 5c 24 04          	mov    0x4(%esp),%ebx
  10ab0c:	83 c4 08             	add    $0x8,%esp
  10ab0f:	c3                   	ret

0010ab10 <inode_lock>:
{
  10ab10:	83 ec 14             	sub    $0x14,%esp
  10ab13:	89 5c 24 10          	mov    %ebx,0x10(%esp)
  10ab17:	8b 5c 24 18          	mov    0x18(%esp),%ebx
    if (ip == 0 || ip->ref < 1)
  10ab1b:	85 db                	test   %ebx,%ebx
  10ab1d:	74 61                	je     10ab80 <inode_lock+0x70>
  10ab1f:	8b 43 08             	mov    0x8(%ebx),%eax
  10ab22:	85 c0                	test   %eax,%eax
  10ab24:	7e 5a                	jle    10ab80 <inode_lock+0x70>
    spinlock_acquire(&inode_cache.lock);
  10ab26:	c7 04 24 20 28 e2 00 	movl   $0xe22820,(%esp)
  10ab2d:	e8 6e b5 ff ff       	call   1060a0 <spinlock_acquire>
    while (ip->flags & I_BUSY)
  10ab32:	8b 43 0c             	mov    0xc(%ebx),%eax
  10ab35:	a8 01                	test   $0x1,%al
  10ab37:	74 1f                	je     10ab58 <inode_lock+0x48>
  10ab39:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        thread_sleep(ip, &inode_cache.lock);
  10ab40:	89 1c 24             	mov    %ebx,(%esp)
  10ab43:	b8 20 28 e2 00       	mov    $0xe22820,%eax
  10ab48:	89 44 24 04          	mov    %eax,0x4(%esp)
  10ab4c:	e8 ef dd ff ff       	call   108940 <thread_sleep>
    while (ip->flags & I_BUSY)
  10ab51:	8b 43 0c             	mov    0xc(%ebx),%eax
  10ab54:	a8 01                	test   $0x1,%al
  10ab56:	75 e8                	jne    10ab40 <inode_lock+0x30>
    ip->flags |= I_BUSY;
  10ab58:	83 c8 01             	or     $0x1,%eax
  10ab5b:	89 43 0c             	mov    %eax,0xc(%ebx)
    spinlock_release(&inode_cache.lock);
  10ab5e:	c7 04 24 20 28 e2 00 	movl   $0xe22820,(%esp)
  10ab65:	e8 b6 b5 ff ff       	call   106120 <spinlock_release>
    if (!(ip->flags & I_VALID)) {
  10ab6a:	f6 43 0c 02          	testb  $0x2,0xc(%ebx)
  10ab6e:	74 30                	je     10aba0 <inode_lock+0x90>
}
  10ab70:	8b 5c 24 10          	mov    0x10(%esp),%ebx
  10ab74:	83 c4 14             	add    $0x14,%esp
  10ab77:	c3                   	ret
  10ab78:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10ab7f:	00 
        KERN_PANIC("inode_lock");
  10ab80:	c7 04 24 7a ce 10 00 	movl   $0x10ce7a,(%esp)
  10ab87:	b8 b6 ce 10 00       	mov    $0x10ceb6,%eax
  10ab8c:	89 44 24 08          	mov    %eax,0x8(%esp)
  10ab90:	b8 8b 00 00 00       	mov    $0x8b,%eax
  10ab95:	89 44 24 04          	mov    %eax,0x4(%esp)
  10ab99:	e8 92 9c ff ff       	call   104830 <debug_panic>
  10ab9e:	eb 86                	jmp    10ab26 <inode_lock+0x16>
        bp = bufcache_read(ip->dev, IBLOCK(ip->inum));
  10aba0:	8b 43 04             	mov    0x4(%ebx),%eax
  10aba3:	c1 e8 03             	shr    $0x3,%eax
  10aba6:	83 c0 02             	add    $0x2,%eax
  10aba9:	89 44 24 04          	mov    %eax,0x4(%esp)
  10abad:	8b 03                	mov    (%ebx),%eax
  10abaf:	89 04 24             	mov    %eax,(%esp)
  10abb2:	e8 b9 f2 ff ff       	call   109e70 <bufcache_read>
  10abb7:	89 c2                	mov    %eax,%edx
        dip = (struct dinode *) bp->data + ip->inum % IPB;
  10abb9:	8b 43 04             	mov    0x4(%ebx),%eax
  10abbc:	89 54 24 0c          	mov    %edx,0xc(%esp)
  10abc0:	83 e0 07             	and    $0x7,%eax
  10abc3:	c1 e0 06             	shl    $0x6,%eax
  10abc6:	8d 44 02 18          	lea    0x18(%edx,%eax,1),%eax
        ip->type = dip->type;
  10abca:	8b 48 04             	mov    0x4(%eax),%ecx
        memmove(ip->addrs, dip->addrs, sizeof(ip->addrs));
  10abcd:	83 c0 0c             	add    $0xc,%eax
        ip->type = dip->type;
  10abd0:	8b 50 f4             	mov    -0xc(%eax),%edx
  10abd3:	89 4b 14             	mov    %ecx,0x14(%ebx)
        ip->size = dip->size;
  10abd6:	8b 48 fc             	mov    -0x4(%eax),%ecx
        ip->type = dip->type;
  10abd9:	89 53 10             	mov    %edx,0x10(%ebx)
        ip->size = dip->size;
  10abdc:	89 4b 18             	mov    %ecx,0x18(%ebx)
        memmove(ip->addrs, dip->addrs, sizeof(ip->addrs));
  10abdf:	b9 34 00 00 00       	mov    $0x34,%ecx
  10abe4:	89 44 24 04          	mov    %eax,0x4(%esp)
  10abe8:	8d 43 1c             	lea    0x1c(%ebx),%eax
  10abeb:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  10abef:	89 04 24             	mov    %eax,(%esp)
  10abf2:	e8 89 98 ff ff       	call   104480 <memmove>
        bufcache_release(bp);
  10abf7:	8b 54 24 0c          	mov    0xc(%esp),%edx
  10abfb:	89 14 24             	mov    %edx,(%esp)
  10abfe:	e8 dd f3 ff ff       	call   109fe0 <bufcache_release>
        ip->flags |= I_VALID;
  10ac03:	83 4b 0c 02          	orl    $0x2,0xc(%ebx)
        if (ip->type == 0)
  10ac07:	66 83 7b 10 00       	cmpw   $0x0,0x10(%ebx)
  10ac0c:	0f 85 5e ff ff ff    	jne    10ab70 <inode_lock+0x60>
            KERN_PANIC("inode_lock: no type");
  10ac12:	c7 04 24 7a ce 10 00 	movl   $0x10ce7a,(%esp)
  10ac19:	b8 c1 ce 10 00       	mov    $0x10cec1,%eax
  10ac1e:	ba 9f 00 00 00       	mov    $0x9f,%edx
  10ac23:	89 44 24 08          	mov    %eax,0x8(%esp)
  10ac27:	89 54 24 04          	mov    %edx,0x4(%esp)
  10ac2b:	e8 00 9c ff ff       	call   104830 <debug_panic>
}
  10ac30:	8b 5c 24 10          	mov    0x10(%esp),%ebx
  10ac34:	83 c4 14             	add    $0x14,%esp
  10ac37:	c3                   	ret
  10ac38:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10ac3f:	00 

0010ac40 <inode_unlock>:
{
  10ac40:	83 ec 10             	sub    $0x10,%esp
  10ac43:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
  10ac47:	8b 5c 24 14          	mov    0x14(%esp),%ebx
    if (ip == 0 || !(ip->flags & I_BUSY) || ip->ref < 1)
  10ac4b:	85 db                	test   %ebx,%ebx
  10ac4d:	74 06                	je     10ac55 <inode_unlock+0x15>
  10ac4f:	f6 43 0c 01          	testb  $0x1,0xc(%ebx)
  10ac53:	75 4b                	jne    10aca0 <inode_unlock+0x60>
        KERN_PANIC("inode_unlock");
  10ac55:	c7 04 24 7a ce 10 00 	movl   $0x10ce7a,(%esp)
  10ac5c:	ba d5 ce 10 00       	mov    $0x10ced5,%edx
  10ac61:	b9 aa 00 00 00       	mov    $0xaa,%ecx
  10ac66:	89 54 24 08          	mov    %edx,0x8(%esp)
  10ac6a:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  10ac6e:	e8 bd 9b ff ff       	call   104830 <debug_panic>
    spinlock_acquire(&inode_cache.lock);
  10ac73:	c7 04 24 20 28 e2 00 	movl   $0xe22820,(%esp)
  10ac7a:	e8 21 b4 ff ff       	call   1060a0 <spinlock_acquire>
    ip->flags &= ~I_BUSY;
  10ac7f:	83 63 0c fe          	andl   $0xfffffffe,0xc(%ebx)
    thread_wakeup(ip);
  10ac83:	89 1c 24             	mov    %ebx,(%esp)
  10ac86:	e8 e5 dc ff ff       	call   108970 <thread_wakeup>
}
  10ac8b:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
    spinlock_release(&inode_cache.lock);
  10ac8f:	b8 20 28 e2 00       	mov    $0xe22820,%eax
  10ac94:	89 44 24 14          	mov    %eax,0x14(%esp)
}
  10ac98:	83 c4 10             	add    $0x10,%esp
    spinlock_release(&inode_cache.lock);
  10ac9b:	e9 80 b4 ff ff       	jmp    106120 <spinlock_release>
    if (ip == 0 || !(ip->flags & I_BUSY) || ip->ref < 1)
  10aca0:	8b 43 08             	mov    0x8(%ebx),%eax
  10aca3:	85 c0                	test   %eax,%eax
  10aca5:	7f cc                	jg     10ac73 <inode_unlock+0x33>
  10aca7:	eb ac                	jmp    10ac55 <inode_unlock+0x15>
  10aca9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

0010acb0 <inode_put>:
{
  10acb0:	83 ec 1c             	sub    $0x1c,%esp
  10acb3:	89 74 24 10          	mov    %esi,0x10(%esp)
  10acb7:	8b 74 24 20          	mov    0x20(%esp),%esi
    spinlock_acquire(&inode_cache.lock);
  10acbb:	c7 04 24 20 28 e2 00 	movl   $0xe22820,(%esp)
  10acc2:	e8 d9 b3 ff ff       	call   1060a0 <spinlock_acquire>
    if (ip->ref == 1 && (ip->flags & I_VALID) && ip->nlink == 0) {
  10acc7:	8b 46 08             	mov    0x8(%esi),%eax
  10acca:	83 f8 01             	cmp    $0x1,%eax
  10accd:	74 21                	je     10acf0 <inode_put+0x40>
    ip->ref--;
  10accf:	48                   	dec    %eax
  10acd0:	89 46 08             	mov    %eax,0x8(%esi)
}
  10acd3:	8b 74 24 10          	mov    0x10(%esp),%esi
    spinlock_release(&inode_cache.lock);
  10acd7:	b8 20 28 e2 00       	mov    $0xe22820,%eax
  10acdc:	89 44 24 20          	mov    %eax,0x20(%esp)
}
  10ace0:	83 c4 1c             	add    $0x1c,%esp
    spinlock_release(&inode_cache.lock);
  10ace3:	e9 38 b4 ff ff       	jmp    106120 <spinlock_release>
  10ace8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10acef:	00 
    if (ip->ref == 1 && (ip->flags & I_VALID) && ip->nlink == 0) {
  10acf0:	8b 56 0c             	mov    0xc(%esi),%edx
  10acf3:	f6 c2 02             	test   $0x2,%dl
  10acf6:	74 d7                	je     10accf <inode_put+0x1f>
  10acf8:	66 83 7e 16 00       	cmpw   $0x0,0x16(%esi)
  10acfd:	75 d0                	jne    10accf <inode_put+0x1f>
  10acff:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
        if (ip->flags & I_BUSY)
  10ad03:	f6 c2 01             	test   $0x1,%dl
  10ad06:	89 7c 24 14          	mov    %edi,0x14(%esp)
  10ad0a:	0f 85 97 00 00 00    	jne    10ada7 <inode_put+0xf7>
        ip->flags |= I_BUSY;
  10ad10:	8d 5e 1c             	lea    0x1c(%esi),%ebx
  10ad13:	83 ca 01             	or     $0x1,%edx
  10ad16:	89 56 0c             	mov    %edx,0xc(%esi)
        spinlock_release(&inode_cache.lock);
  10ad19:	8d 7e 4c             	lea    0x4c(%esi),%edi
  10ad1c:	c7 04 24 20 28 e2 00 	movl   $0xe22820,(%esp)
  10ad23:	e8 f8 b3 ff ff       	call   106120 <spinlock_release>
{
    int i, j;
    struct buf *bp;
    uint32_t *a;

    for (i = 0; i < NDIRECT; i++) {
  10ad28:	eb 0d                	jmp    10ad37 <inode_put+0x87>
  10ad2a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  10ad30:	83 c3 04             	add    $0x4,%ebx
  10ad33:	39 fb                	cmp    %edi,%ebx
  10ad35:	74 21                	je     10ad58 <inode_put+0xa8>
        if (ip->addrs[i]) {
  10ad37:	8b 03                	mov    (%ebx),%eax
  10ad39:	85 c0                	test   %eax,%eax
  10ad3b:	74 f3                	je     10ad30 <inode_put+0x80>
            block_free(ip->dev, ip->addrs[i]);
  10ad3d:	89 44 24 04          	mov    %eax,0x4(%esp)
  10ad41:	8b 06                	mov    (%esi),%eax
  10ad43:	89 04 24             	mov    %eax,(%esp)
  10ad46:	e8 e5 f8 ff ff       	call   10a630 <block_free>
            ip->addrs[i] = 0;
  10ad4b:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
  10ad51:	eb dd                	jmp    10ad30 <inode_put+0x80>
  10ad53:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
        }
    }

    if (ip->addrs[NDIRECT]) {
  10ad58:	8b 46 4c             	mov    0x4c(%esi),%eax
  10ad5b:	85 c0                	test   %eax,%eax
  10ad5d:	75 6e                	jne    10adcd <inode_put+0x11d>
        bufcache_release(bp);
        block_free(ip->dev, ip->addrs[NDIRECT]);
        ip->addrs[NDIRECT] = 0;
    }

    ip->size = 0;
  10ad5f:	c7 46 18 00 00 00 00 	movl   $0x0,0x18(%esi)
    inode_update(ip);
  10ad66:	89 34 24             	mov    %esi,(%esp)
  10ad69:	e8 f2 fa ff ff       	call   10a860 <inode_update>
        ip->type = 0;
  10ad6e:	66 c7 46 10 00 00    	movw   $0x0,0x10(%esi)
        inode_update(ip);
  10ad74:	89 34 24             	mov    %esi,(%esp)
  10ad77:	e8 e4 fa ff ff       	call   10a860 <inode_update>
        spinlock_acquire(&inode_cache.lock);
  10ad7c:	c7 04 24 20 28 e2 00 	movl   $0xe22820,(%esp)
  10ad83:	e8 18 b3 ff ff       	call   1060a0 <spinlock_acquire>
        ip->flags = 0;
  10ad88:	c7 46 0c 00 00 00 00 	movl   $0x0,0xc(%esi)
        thread_wakeup(ip);
  10ad8f:	89 34 24             	mov    %esi,(%esp)
  10ad92:	e8 d9 db ff ff       	call   108970 <thread_wakeup>
    ip->ref--;
  10ad97:	8b 46 08             	mov    0x8(%esi),%eax
  10ad9a:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
  10ad9e:	8b 7c 24 14          	mov    0x14(%esp),%edi
  10ada2:	e9 28 ff ff ff       	jmp    10accf <inode_put+0x1f>
            KERN_PANIC("inode_put busy");
  10ada7:	c7 04 24 7a ce 10 00 	movl   $0x10ce7a,(%esp)
  10adae:	ba e2 ce 10 00       	mov    $0x10cee2,%edx
  10adb3:	b9 bf 00 00 00       	mov    $0xbf,%ecx
  10adb8:	89 54 24 08          	mov    %edx,0x8(%esp)
  10adbc:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  10adc0:	e8 6b 9a ff ff       	call   104830 <debug_panic>
        ip->flags |= I_BUSY;
  10adc5:	8b 56 0c             	mov    0xc(%esi),%edx
  10adc8:	e9 43 ff ff ff       	jmp    10ad10 <inode_put+0x60>
        bp = bufcache_read(ip->dev, ip->addrs[NDIRECT]);
  10adcd:	89 44 24 04          	mov    %eax,0x4(%esp)
  10add1:	89 6c 24 18          	mov    %ebp,0x18(%esp)
  10add5:	8b 06                	mov    (%esi),%eax
  10add7:	89 04 24             	mov    %eax,(%esp)
  10adda:	e8 91 f0 ff ff       	call   109e70 <bufcache_read>
  10addf:	8d 58 18             	lea    0x18(%eax),%ebx
  10ade2:	89 c5                	mov    %eax,%ebp
        for (j = 0; j < NINDIRECT; j++) {
  10ade4:	8d b8 18 02 00 00    	lea    0x218(%eax),%edi
  10adea:	eb 0b                	jmp    10adf7 <inode_put+0x147>
  10adec:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  10adf0:	83 c3 04             	add    $0x4,%ebx
  10adf3:	39 fb                	cmp    %edi,%ebx
  10adf5:	74 16                	je     10ae0d <inode_put+0x15d>
            if (a[j])
  10adf7:	8b 03                	mov    (%ebx),%eax
  10adf9:	85 c0                	test   %eax,%eax
  10adfb:	74 f3                	je     10adf0 <inode_put+0x140>
                block_free(ip->dev, a[j]);
  10adfd:	89 44 24 04          	mov    %eax,0x4(%esp)
  10ae01:	8b 06                	mov    (%esi),%eax
  10ae03:	89 04 24             	mov    %eax,(%esp)
  10ae06:	e8 25 f8 ff ff       	call   10a630 <block_free>
  10ae0b:	eb e3                	jmp    10adf0 <inode_put+0x140>
        bufcache_release(bp);
  10ae0d:	89 2c 24             	mov    %ebp,(%esp)
  10ae10:	e8 cb f1 ff ff       	call   109fe0 <bufcache_release>
        block_free(ip->dev, ip->addrs[NDIRECT]);
  10ae15:	8b 46 4c             	mov    0x4c(%esi),%eax
  10ae18:	89 44 24 04          	mov    %eax,0x4(%esp)
  10ae1c:	8b 06                	mov    (%esi),%eax
  10ae1e:	89 04 24             	mov    %eax,(%esp)
  10ae21:	e8 0a f8 ff ff       	call   10a630 <block_free>
        ip->addrs[NDIRECT] = 0;
  10ae26:	8b 6c 24 18          	mov    0x18(%esp),%ebp
  10ae2a:	c7 46 4c 00 00 00 00 	movl   $0x0,0x4c(%esi)
  10ae31:	e9 29 ff ff ff       	jmp    10ad5f <inode_put+0xaf>
  10ae36:	66 90                	xchg   %ax,%ax
  10ae38:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10ae3f:	00 

0010ae40 <inode_unlockput>:
{
  10ae40:	83 ec 08             	sub    $0x8,%esp
  10ae43:	89 5c 24 04          	mov    %ebx,0x4(%esp)
  10ae47:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
    inode_unlock(ip);
  10ae4b:	89 1c 24             	mov    %ebx,(%esp)
  10ae4e:	e8 ed fd ff ff       	call   10ac40 <inode_unlock>
    inode_put(ip);
  10ae53:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
}
  10ae57:	8b 5c 24 04          	mov    0x4(%esp),%ebx
  10ae5b:	83 c4 08             	add    $0x8,%esp
    inode_put(ip);
  10ae5e:	e9 4d fe ff ff       	jmp    10acb0 <inode_put>
  10ae63:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  10ae68:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10ae6f:	00 

0010ae70 <inode_stat>:

/**
 * Copy stat information from inode.
 */
void inode_stat(struct inode *ip, struct file_stat *st)
{
  10ae70:	8b 54 24 04          	mov    0x4(%esp),%edx
  10ae74:	8b 44 24 08          	mov    0x8(%esp),%eax
    st->dev = ip->dev;
  10ae78:	8b 0a                	mov    (%edx),%ecx
  10ae7a:	89 48 04             	mov    %ecx,0x4(%eax)
    st->ino = ip->inum;
  10ae7d:	8b 4a 04             	mov    0x4(%edx),%ecx
  10ae80:	89 48 08             	mov    %ecx,0x8(%eax)
    st->type = ip->type;
  10ae83:	8b 4a 10             	mov    0x10(%edx),%ecx
  10ae86:	66 89 08             	mov    %cx,(%eax)
    st->nlink = ip->nlink;
  10ae89:	0f b7 4a 16          	movzwl 0x16(%edx),%ecx
    st->size = ip->size;
  10ae8d:	8b 52 18             	mov    0x18(%edx),%edx
    st->nlink = ip->nlink;
  10ae90:	66 89 48 0c          	mov    %cx,0xc(%eax)
    st->size = ip->size;
  10ae94:	89 50 10             	mov    %edx,0x10(%eax)
}
  10ae97:	c3                   	ret
  10ae98:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10ae9f:	00 

0010aea0 <inode_read>:

/**
 * Read data from inode.
 */
int inode_read(struct inode *ip, char *dst, uint32_t off, uint32_t n)
{
  10aea0:	83 ec 2c             	sub    $0x2c,%esp
  10aea3:	89 6c 24 28          	mov    %ebp,0x28(%esp)
  10aea7:	8b 6c 24 30          	mov    0x30(%esp),%ebp
  10aeab:	89 74 24 20          	mov    %esi,0x20(%esp)
  10aeaf:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  10aeb3:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  10aeb7:	8b 74 24 38          	mov    0x38(%esp),%esi
    uint32_t tot, m;
    struct buf *bp;

    if (ip->type == T_DEV) {
  10aebb:	66 83 7d 10 03       	cmpw   $0x3,0x10(%ebp)
{
  10aec0:	89 44 24 10          	mov    %eax,0x10(%esp)
    if (ip->type == T_DEV) {
  10aec4:	0f 84 e6 00 00 00    	je     10afb0 <inode_read+0x110>
        if (ip->major < 0 || ip->major >= NDEV || !devsw[ip->major].read)
            return -1;
        return devsw[ip->major].read(ip, dst, n);
    }

    if (off > ip->size || off + n < off)
  10aeca:	8b 55 18             	mov    0x18(%ebp),%edx
  10aecd:	39 f2                	cmp    %esi,%edx
  10aecf:	0f 82 1f 01 00 00    	jb     10aff4 <inode_read+0x154>
  10aed5:	89 5c 24 1c          	mov    %ebx,0x1c(%esp)
  10aed9:	8b 5c 24 10          	mov    0x10(%esp),%ebx
  10aedd:	89 7c 24 24          	mov    %edi,0x24(%esp)
  10aee1:	31 ff                	xor    %edi,%edi
  10aee3:	01 f3                	add    %esi,%ebx
  10aee5:	0f 82 16 01 00 00    	jb     10b001 <inode_read+0x161>
  10aeeb:	85 ff                	test   %edi,%edi
  10aeed:	0f 85 f9 00 00 00    	jne    10afec <inode_read+0x14c>
        return -1;
    if (off + n > ip->size)
        n = ip->size - off;
  10aef3:	89 d0                	mov    %edx,%eax
  10aef5:	29 f0                	sub    %esi,%eax
  10aef7:	39 da                	cmp    %ebx,%edx
  10aef9:	0f 43 44 24 10       	cmovae 0x10(%esp),%eax
  10aefe:	89 44 24 10          	mov    %eax,0x10(%esp)

    for (tot = 0; tot < n; tot += m, off += m, dst += m) {
  10af02:	85 c0                	test   %eax,%eax
  10af04:	0f 84 86 00 00 00    	je     10af90 <inode_read+0xf0>
        bp = bufcache_read(ip->dev, bmap(ip, off / BSIZE));
        m = min(n - tot, BSIZE - off % BSIZE);
  10af0a:	89 cb                	mov    %ecx,%ebx
  10af0c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        bp = bufcache_read(ip->dev, bmap(ip, off / BSIZE));
  10af10:	89 f2                	mov    %esi,%edx
  10af12:	89 e8                	mov    %ebp,%eax
  10af14:	c1 ea 09             	shr    $0x9,%edx
  10af17:	e8 04 f8 ff ff       	call   10a720 <bmap>
  10af1c:	89 44 24 04          	mov    %eax,0x4(%esp)
  10af20:	8b 45 00             	mov    0x0(%ebp),%eax
  10af23:	89 04 24             	mov    %eax,(%esp)
  10af26:	e8 45 ef ff ff       	call   109e70 <bufcache_read>
        m = min(n - tot, BSIZE - off % BSIZE);
  10af2b:	89 f1                	mov    %esi,%ecx
  10af2d:	81 e1 ff 01 00 00    	and    $0x1ff,%ecx
  10af33:	89 4c 24 18          	mov    %ecx,0x18(%esp)
        bp = bufcache_read(ip->dev, bmap(ip, off / BSIZE));
  10af37:	89 44 24 0c          	mov    %eax,0xc(%esp)
        m = min(n - tot, BSIZE - off % BSIZE);
  10af3b:	b8 00 02 00 00       	mov    $0x200,%eax
  10af40:	29 c8                	sub    %ecx,%eax
  10af42:	89 44 24 04          	mov    %eax,0x4(%esp)
  10af46:	8b 44 24 10          	mov    0x10(%esp),%eax
  10af4a:	29 f8                	sub    %edi,%eax
  10af4c:	89 04 24             	mov    %eax,(%esp)
  10af4f:	e8 3c a4 ff ff       	call   105390 <min>
        memmove(dst, bp->data + off % BSIZE, m);
  10af54:	8b 54 24 0c          	mov    0xc(%esp),%edx
  10af58:	89 1c 24             	mov    %ebx,(%esp)
  10af5b:	8b 4c 24 18          	mov    0x18(%esp),%ecx
  10af5f:	89 44 24 08          	mov    %eax,0x8(%esp)
  10af63:	89 44 24 14          	mov    %eax,0x14(%esp)
  10af67:	8d 44 0a 18          	lea    0x18(%edx,%ecx,1),%eax
  10af6b:	89 44 24 04          	mov    %eax,0x4(%esp)
  10af6f:	e8 0c 95 ff ff       	call   104480 <memmove>
        bufcache_release(bp);
  10af74:	8b 54 24 0c          	mov    0xc(%esp),%edx
  10af78:	89 14 24             	mov    %edx,(%esp)
  10af7b:	e8 60 f0 ff ff       	call   109fe0 <bufcache_release>
    for (tot = 0; tot < n; tot += m, off += m, dst += m) {
  10af80:	8b 54 24 14          	mov    0x14(%esp),%edx
  10af84:	01 d7                	add    %edx,%edi
  10af86:	01 d6                	add    %edx,%esi
  10af88:	01 d3                	add    %edx,%ebx
  10af8a:	3b 7c 24 10          	cmp    0x10(%esp),%edi
  10af8e:	72 80                	jb     10af10 <inode_read+0x70>
    }
    return n;
  10af90:	8b 44 24 10          	mov    0x10(%esp),%eax
  10af94:	8b 5c 24 1c          	mov    0x1c(%esp),%ebx
  10af98:	8b 7c 24 24          	mov    0x24(%esp),%edi
}
  10af9c:	8b 74 24 20          	mov    0x20(%esp),%esi
  10afa0:	8b 6c 24 28          	mov    0x28(%esp),%ebp
  10afa4:	83 c4 2c             	add    $0x2c,%esp
  10afa7:	c3                   	ret
  10afa8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10afaf:	00 
        if (ip->major < 0 || ip->major >= NDEV || !devsw[ip->major].read)
  10afb0:	0f bf 55 12          	movswl 0x12(%ebp),%edx
  10afb4:	66 83 fa 09          	cmp    $0x9,%dx
  10afb8:	77 3a                	ja     10aff4 <inode_read+0x154>
  10afba:	89 5c 24 1c          	mov    %ebx,0x1c(%esp)
  10afbe:	8b 1d c8 37 e2 00    	mov    0xe237c8,%ebx
  10afc4:	8b 14 d3             	mov    (%ebx,%edx,8),%edx
  10afc7:	85 d2                	test   %edx,%edx
  10afc9:	74 30                	je     10affb <inode_read+0x15b>
        return devsw[ip->major].read(ip, dst, n);
  10afcb:	89 6c 24 30          	mov    %ebp,0x30(%esp)
  10afcf:	8b 44 24 10          	mov    0x10(%esp),%eax
  10afd3:	8b 5c 24 1c          	mov    0x1c(%esp),%ebx
  10afd7:	89 4c 24 34          	mov    %ecx,0x34(%esp)
}
  10afdb:	8b 74 24 20          	mov    0x20(%esp),%esi
  10afdf:	8b 6c 24 28          	mov    0x28(%esp),%ebp
        return devsw[ip->major].read(ip, dst, n);
  10afe3:	89 44 24 38          	mov    %eax,0x38(%esp)
}
  10afe7:	83 c4 2c             	add    $0x2c,%esp
        return devsw[ip->major].read(ip, dst, n);
  10afea:	ff e2                	jmp    *%edx
  10afec:	8b 5c 24 1c          	mov    0x1c(%esp),%ebx
  10aff0:	8b 7c 24 24          	mov    0x24(%esp),%edi
            return -1;
  10aff4:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  10aff9:	eb a1                	jmp    10af9c <inode_read+0xfc>
  10affb:	8b 5c 24 1c          	mov    0x1c(%esp),%ebx
  10afff:	eb f3                	jmp    10aff4 <inode_read+0x154>
  10b001:	bf 01 00 00 00       	mov    $0x1,%edi
  10b006:	e9 e0 fe ff ff       	jmp    10aeeb <inode_read+0x4b>
  10b00b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

0010b010 <inode_write>:

/**
 * Write data to inode.
 */
int inode_write(struct inode *ip, char *src, uint32_t off, uint32_t n)
{
  10b010:	83 ec 2c             	sub    $0x2c,%esp
  10b013:	89 74 24 20          	mov    %esi,0x20(%esp)
  10b017:	8b 44 24 34          	mov    0x34(%esp),%eax
  10b01b:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  10b01f:	8b 74 24 38          	mov    0x38(%esp),%esi
  10b023:	89 44 24 10          	mov    %eax,0x10(%esp)
  10b027:	8b 44 24 3c          	mov    0x3c(%esp),%eax
    uint32_t tot, m;
    struct buf *bp;

    if (ip->type == T_DEV) {
  10b02b:	66 83 79 10 03       	cmpw   $0x3,0x10(%ecx)
{
  10b030:	89 44 24 0c          	mov    %eax,0xc(%esp)
    if (ip->type == T_DEV) {
  10b034:	0f 84 fe 00 00 00    	je     10b138 <inode_write+0x128>
        if (ip->major < 0 || ip->major >= NDEV || !devsw[ip->major].write)
            return -1;
        return devsw[ip->major].write(ip, src, n);
    }

    if (off > ip->size || off + n < off)
  10b03a:	39 71 18             	cmp    %esi,0x18(%ecx)
  10b03d:	0f 82 4e 01 00 00    	jb     10b191 <inode_write+0x181>
  10b043:	89 5c 24 1c          	mov    %ebx,0x1c(%esp)
  10b047:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
  10b04b:	31 d2                	xor    %edx,%edx
  10b04d:	01 f3                	add    %esi,%ebx
  10b04f:	0f 82 43 01 00 00    	jb     10b198 <inode_write+0x188>
        return -1;
    if (off + n > MAXFILE * BSIZE)
  10b055:	81 fb 00 18 01 00    	cmp    $0x11800,%ebx
  10b05b:	0f 87 2c 01 00 00    	ja     10b18d <inode_write+0x17d>
  10b061:	85 d2                	test   %edx,%edx
  10b063:	0f 85 24 01 00 00    	jne    10b18d <inode_write+0x17d>
        return -1;

    for (tot = 0; tot < n; tot += m, off += m, src += m) {
  10b069:	8b 44 24 0c          	mov    0xc(%esp),%eax
  10b06d:	85 c0                	test   %eax,%eax
  10b06f:	0f 84 b0 00 00 00    	je     10b125 <inode_write+0x115>
  10b075:	89 7c 24 24          	mov    %edi,0x24(%esp)
  10b079:	31 ff                	xor    %edi,%edi
  10b07b:	89 6c 24 28          	mov    %ebp,0x28(%esp)
        bp = bufcache_read(ip->dev, bmap(ip, off / BSIZE));
        m = min(n - tot, BSIZE - off % BSIZE);
  10b07f:	89 cd                	mov    %ecx,%ebp
  10b081:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  10b088:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10b08f:	00 
        bp = bufcache_read(ip->dev, bmap(ip, off / BSIZE));
  10b090:	89 f2                	mov    %esi,%edx
  10b092:	89 e8                	mov    %ebp,%eax
  10b094:	c1 ea 09             	shr    $0x9,%edx
  10b097:	e8 84 f6 ff ff       	call   10a720 <bmap>
  10b09c:	89 44 24 04          	mov    %eax,0x4(%esp)
  10b0a0:	8b 45 00             	mov    0x0(%ebp),%eax
  10b0a3:	89 04 24             	mov    %eax,(%esp)
  10b0a6:	e8 c5 ed ff ff       	call   109e70 <bufcache_read>
        m = min(n - tot, BSIZE - off % BSIZE);
  10b0ab:	89 f1                	mov    %esi,%ecx
  10b0ad:	81 e1 ff 01 00 00    	and    $0x1ff,%ecx
  10b0b3:	89 4c 24 18          	mov    %ecx,0x18(%esp)
        bp = bufcache_read(ip->dev, bmap(ip, off / BSIZE));
  10b0b7:	89 c3                	mov    %eax,%ebx
        m = min(n - tot, BSIZE - off % BSIZE);
  10b0b9:	b8 00 02 00 00       	mov    $0x200,%eax
  10b0be:	29 c8                	sub    %ecx,%eax
  10b0c0:	89 44 24 04          	mov    %eax,0x4(%esp)
  10b0c4:	8b 44 24 0c          	mov    0xc(%esp),%eax
  10b0c8:	29 f8                	sub    %edi,%eax
  10b0ca:	89 04 24             	mov    %eax,(%esp)
  10b0cd:	e8 be a2 ff ff       	call   105390 <min>
        memmove(bp->data + off % BSIZE, src, m);
  10b0d2:	8b 4c 24 10          	mov    0x10(%esp),%ecx
  10b0d6:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  10b0da:	8b 4c 24 18          	mov    0x18(%esp),%ecx
  10b0de:	89 44 24 08          	mov    %eax,0x8(%esp)
  10b0e2:	89 44 24 14          	mov    %eax,0x14(%esp)
  10b0e6:	8d 44 0b 18          	lea    0x18(%ebx,%ecx,1),%eax
  10b0ea:	89 04 24             	mov    %eax,(%esp)
  10b0ed:	e8 8e 93 ff ff       	call   104480 <memmove>
        log_write(bp);
  10b0f2:	89 1c 24             	mov    %ebx,(%esp)
  10b0f5:	e8 d6 f1 ff ff       	call   10a2d0 <log_write>
        bufcache_release(bp);
  10b0fa:	89 1c 24             	mov    %ebx,(%esp)
  10b0fd:	e8 de ee ff ff       	call   109fe0 <bufcache_release>
    for (tot = 0; tot < n; tot += m, off += m, src += m) {
  10b102:	8b 54 24 14          	mov    0x14(%esp),%edx
  10b106:	01 54 24 10          	add    %edx,0x10(%esp)
  10b10a:	01 d7                	add    %edx,%edi
  10b10c:	01 d6                	add    %edx,%esi
  10b10e:	3b 7c 24 0c          	cmp    0xc(%esp),%edi
  10b112:	0f 82 78 ff ff ff    	jb     10b090 <inode_write+0x80>
    }

    if (n > 0 && off > ip->size) {
  10b118:	39 75 18             	cmp    %esi,0x18(%ebp)
  10b11b:	72 5b                	jb     10b178 <inode_write+0x168>
  10b11d:	8b 7c 24 24          	mov    0x24(%esp),%edi
  10b121:	8b 6c 24 28          	mov    0x28(%esp),%ebp
        ip->size = off;
        inode_update(ip);
    }
    return n;
  10b125:	8b 44 24 0c          	mov    0xc(%esp),%eax
  10b129:	8b 5c 24 1c          	mov    0x1c(%esp),%ebx
}
  10b12d:	8b 74 24 20          	mov    0x20(%esp),%esi
  10b131:	83 c4 2c             	add    $0x2c,%esp
  10b134:	c3                   	ret
  10b135:	8d 76 00             	lea    0x0(%esi),%esi
        if (ip->major < 0 || ip->major >= NDEV || !devsw[ip->major].write)
  10b138:	0f bf 51 12          	movswl 0x12(%ecx),%edx
  10b13c:	66 83 fa 09          	cmp    $0x9,%dx
  10b140:	77 4f                	ja     10b191 <inode_write+0x181>
  10b142:	89 5c 24 1c          	mov    %ebx,0x1c(%esp)
  10b146:	8b 1d c8 37 e2 00    	mov    0xe237c8,%ebx
  10b14c:	8b 54 d3 04          	mov    0x4(%ebx,%edx,8),%edx
  10b150:	85 d2                	test   %edx,%edx
  10b152:	74 39                	je     10b18d <inode_write+0x17d>
        return devsw[ip->major].write(ip, src, n);
  10b154:	8b 44 24 0c          	mov    0xc(%esp),%eax
  10b158:	89 4c 24 30          	mov    %ecx,0x30(%esp)
  10b15c:	8b 5c 24 1c          	mov    0x1c(%esp),%ebx
}
  10b160:	8b 74 24 20          	mov    0x20(%esp),%esi
        return devsw[ip->major].write(ip, src, n);
  10b164:	89 44 24 38          	mov    %eax,0x38(%esp)
  10b168:	8b 44 24 10          	mov    0x10(%esp),%eax
  10b16c:	89 44 24 34          	mov    %eax,0x34(%esp)
}
  10b170:	83 c4 2c             	add    $0x2c,%esp
        return devsw[ip->major].write(ip, src, n);
  10b173:	ff e2                	jmp    *%edx
  10b175:	8d 76 00             	lea    0x0(%esi),%esi
        ip->size = off;
  10b178:	89 75 18             	mov    %esi,0x18(%ebp)
        inode_update(ip);
  10b17b:	89 2c 24             	mov    %ebp,(%esp)
  10b17e:	e8 dd f6 ff ff       	call   10a860 <inode_update>
  10b183:	8b 7c 24 24          	mov    0x24(%esp),%edi
  10b187:	8b 6c 24 28          	mov    0x28(%esp),%ebp
  10b18b:	eb 98                	jmp    10b125 <inode_write+0x115>
  10b18d:	8b 5c 24 1c          	mov    0x1c(%esp),%ebx
            return -1;
  10b191:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  10b196:	eb 95                	jmp    10b12d <inode_write+0x11d>
  10b198:	ba 01 00 00 00       	mov    $0x1,%edx
  10b19d:	e9 b3 fe ff ff       	jmp    10b055 <inode_write+0x45>
  10b1a2:	66 90                	xchg   %ax,%ax
  10b1a4:	66 90                	xchg   %ax,%ax
  10b1a6:	66 90                	xchg   %ax,%ax
  10b1a8:	66 90                	xchg   %ax,%ax
  10b1aa:	66 90                	xchg   %ax,%ax
  10b1ac:	66 90                	xchg   %ax,%ax
  10b1ae:	66 90                	xchg   %ax,%ax

0010b1b0 <dir_namecmp>:
#include "dir.h"

// Directories

int dir_namecmp(const char *s, const char *t)
{
  10b1b0:	83 ec 0c             	sub    $0xc,%esp
    return strncmp(s, t, DIRSIZ);
  10b1b3:	b8 0e 00 00 00       	mov    $0xe,%eax
  10b1b8:	89 44 24 08          	mov    %eax,0x8(%esp)
  10b1bc:	8b 44 24 14          	mov    0x14(%esp),%eax
  10b1c0:	89 44 24 04          	mov    %eax,0x4(%esp)
  10b1c4:	8b 44 24 10          	mov    0x10(%esp),%eax
  10b1c8:	89 04 24             	mov    %eax,(%esp)
  10b1cb:	e8 60 93 ff ff       	call   104530 <strncmp>
}
  10b1d0:	83 c4 0c             	add    $0xc,%esp
  10b1d3:	c3                   	ret
  10b1d4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  10b1d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10b1df:	00 

0010b1e0 <dir_lookup>:
/**
 * Look for a directory entry in a directory.
 * If found, set *poff to byte offset of entry.
 */
struct inode *dir_lookup(struct inode *dp, char *name, uint32_t * poff)
{
  10b1e0:	83 ec 0c             	sub    $0xc,%esp
    uint32_t off, inum;
    struct dirent de;

    if (dp->type != T_DIR)
  10b1e3:	8b 44 24 10          	mov    0x10(%esp),%eax
  10b1e7:	66 83 78 10 01       	cmpw   $0x1,0x10(%eax)
  10b1ec:	74 1e                	je     10b20c <dir_lookup+0x2c>
        KERN_PANIC("dir_lookup not DIR");
  10b1ee:	c7 04 24 04 cf 10 00 	movl   $0x10cf04,(%esp)
  10b1f5:	b8 f1 ce 10 00       	mov    $0x10cef1,%eax
  10b1fa:	ba 18 00 00 00       	mov    $0x18,%edx
  10b1ff:	89 44 24 08          	mov    %eax,0x8(%esp)
  10b203:	89 54 24 04          	mov    %edx,0x4(%esp)
  10b207:	e8 24 96 ff ff       	call   104830 <debug_panic>

    // TODO [Lab 7]

    return 0;
}
  10b20c:	31 c0                	xor    %eax,%eax
  10b20e:	83 c4 0c             	add    $0xc,%esp
  10b211:	c3                   	ret
  10b212:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  10b218:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10b21f:	00 

0010b220 <dir_link>:
    // TODO [Lab 7]: Check that name is not present.

    // TODO [Lab 7]: Look for an empty dirent.

    return 0;
}
  10b220:	31 c0                	xor    %eax,%eax
  10b222:	c3                   	ret
  10b223:	66 90                	xchg   %ax,%ax
  10b225:	66 90                	xchg   %ax,%ax
  10b227:	66 90                	xchg   %ax,%ax
  10b229:	66 90                	xchg   %ax,%ax
  10b22b:	66 90                	xchg   %ax,%ax
  10b22d:	66 90                	xchg   %ax,%ax
  10b22f:	90                   	nop

0010b230 <namei>:

/**
 * Return the inode corresponding to path.
 */
struct inode *namei(char *path)
{
  10b230:	83 ec 08             	sub    $0x8,%esp
    if (*path == '/') {
  10b233:	8b 44 24 0c          	mov    0xc(%esp),%eax
  10b237:	80 38 2f             	cmpb   $0x2f,(%eax)
  10b23a:	74 1c                	je     10b258 <namei+0x28>
        ip = inode_dup((struct inode *) tcb_get_cwd(get_curid()));
  10b23c:	e8 bf d5 ff ff       	call   108800 <get_curid>
  10b241:	89 04 24             	mov    %eax,(%esp)
  10b244:	e8 f7 d0 ff ff       	call   108340 <tcb_get_cwd>
  10b249:	89 44 24 0c          	mov    %eax,0xc(%esp)
    char name[DIRSIZ];
    return namex(path, FALSE, name);
}
  10b24d:	83 c4 08             	add    $0x8,%esp
        ip = inode_dup((struct inode *) tcb_get_cwd(get_curid()));
  10b250:	e9 8b f8 ff ff       	jmp    10aae0 <inode_dup>
  10b255:	8d 76 00             	lea    0x0(%esi),%esi
        ip = inode_get(ROOTDEV, ROOTINO);
  10b258:	c7 04 24 01 00 00 00 	movl   $0x1,(%esp)
  10b25f:	b8 01 00 00 00       	mov    $0x1,%eax
  10b264:	89 44 24 04          	mov    %eax,0x4(%esp)
  10b268:	e8 73 f6 ff ff       	call   10a8e0 <inode_get>
}
  10b26d:	83 c4 08             	add    $0x8,%esp
  10b270:	c3                   	ret
  10b271:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  10b278:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10b27f:	00 

0010b280 <nameiparent>:
/**
 * Return the inode corresponding to path's parent directory and copy the final
 * element into name.
 */
struct inode *nameiparent(char *path, char *name)
{
  10b280:	83 ec 08             	sub    $0x8,%esp
    if (*path == '/') {
  10b283:	8b 44 24 0c          	mov    0xc(%esp),%eax
  10b287:	80 38 2f             	cmpb   $0x2f,(%eax)
  10b28a:	74 24                	je     10b2b0 <nameiparent+0x30>
        ip = inode_dup((struct inode *) tcb_get_cwd(get_curid()));
  10b28c:	e8 6f d5 ff ff       	call   108800 <get_curid>
  10b291:	89 04 24             	mov    %eax,(%esp)
  10b294:	e8 a7 d0 ff ff       	call   108340 <tcb_get_cwd>
  10b299:	89 04 24             	mov    %eax,(%esp)
  10b29c:	e8 3f f8 ff ff       	call   10aae0 <inode_dup>
        inode_put(ip);
  10b2a1:	89 04 24             	mov    %eax,(%esp)
  10b2a4:	e8 07 fa ff ff       	call   10acb0 <inode_put>
    return namex(path, TRUE, name);
}
  10b2a9:	31 c0                	xor    %eax,%eax
  10b2ab:	83 c4 08             	add    $0x8,%esp
  10b2ae:	c3                   	ret
  10b2af:	90                   	nop
        ip = inode_get(ROOTDEV, ROOTINO);
  10b2b0:	c7 04 24 01 00 00 00 	movl   $0x1,(%esp)
  10b2b7:	b8 01 00 00 00       	mov    $0x1,%eax
  10b2bc:	89 44 24 04          	mov    %eax,0x4(%esp)
  10b2c0:	e8 1b f6 ff ff       	call   10a8e0 <inode_get>
        inode_put(ip);
  10b2c5:	89 04 24             	mov    %eax,(%esp)
  10b2c8:	e8 e3 f9 ff ff       	call   10acb0 <inode_put>
}
  10b2cd:	31 c0                	xor    %eax,%eax
  10b2cf:	83 c4 08             	add    $0x8,%esp
  10b2d2:	c3                   	ret
  10b2d3:	66 90                	xchg   %ax,%ax
  10b2d5:	66 90                	xchg   %ax,%ax
  10b2d7:	66 90                	xchg   %ax,%ax
  10b2d9:	66 90                	xchg   %ax,%ax
  10b2db:	66 90                	xchg   %ax,%ax
  10b2dd:	66 90                	xchg   %ax,%ax
  10b2df:	90                   	nop

0010b2e0 <file_init>:
    spinlock_t lock;
    struct file file[NFILE];
} ftable;

void file_init(void)
{
  10b2e0:	83 ec 04             	sub    $0x4,%esp
    spinlock_init(&ftable.lock);
  10b2e3:	c7 04 24 e0 37 e2 00 	movl   $0xe237e0,(%esp)
  10b2ea:	e8 21 ad ff ff       	call   106010 <spinlock_init>
}
  10b2ef:	58                   	pop    %eax
  10b2f0:	c3                   	ret
  10b2f1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  10b2f8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10b2ff:	00 

0010b300 <file_alloc>:

/**
 * Allocate a file structure.
 */
struct file *file_alloc(void)
{
  10b300:	83 ec 08             	sub    $0x8,%esp
    struct file *f;

    spinlock_acquire(&ftable.lock);
  10b303:	c7 04 24 e0 37 e2 00 	movl   $0xe237e0,(%esp)
  10b30a:	e8 91 ad ff ff       	call   1060a0 <spinlock_acquire>
    for (f = ftable.file; f < ftable.file + NFILE; f++) {
  10b30f:	b8 e8 37 e2 00       	mov    $0xe237e8,%eax
  10b314:	eb 14                	jmp    10b32a <file_alloc+0x2a>
  10b316:	66 90                	xchg   %ax,%ax
  10b318:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10b31f:	00 
  10b320:	83 c0 14             	add    $0x14,%eax
  10b323:	3d b8 3f e2 00       	cmp    $0xe23fb8,%eax
  10b328:	74 26                	je     10b350 <file_alloc+0x50>
        if (f->ref == 0) {
  10b32a:	8b 50 04             	mov    0x4(%eax),%edx
  10b32d:	85 d2                	test   %edx,%edx
  10b32f:	75 ef                	jne    10b320 <file_alloc+0x20>
            f->ref = 1;
  10b331:	c7 40 04 01 00 00 00 	movl   $0x1,0x4(%eax)
            spinlock_release(&ftable.lock);
  10b338:	c7 04 24 e0 37 e2 00 	movl   $0xe237e0,(%esp)
            f->ref = 1;
  10b33f:	89 44 24 04          	mov    %eax,0x4(%esp)
            spinlock_release(&ftable.lock);
  10b343:	e8 d8 ad ff ff       	call   106120 <spinlock_release>
            return f;
  10b348:	8b 44 24 04          	mov    0x4(%esp),%eax
        }
    }
    spinlock_release(&ftable.lock);
    return 0;
}
  10b34c:	83 c4 08             	add    $0x8,%esp
  10b34f:	c3                   	ret
    spinlock_release(&ftable.lock);
  10b350:	c7 04 24 e0 37 e2 00 	movl   $0xe237e0,(%esp)
  10b357:	e8 c4 ad ff ff       	call   106120 <spinlock_release>
    return 0;
  10b35c:	31 c0                	xor    %eax,%eax
}
  10b35e:	83 c4 08             	add    $0x8,%esp
  10b361:	c3                   	ret
  10b362:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  10b368:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10b36f:	00 

0010b370 <file_dup>:

/**
 * Increment ref count for file f.
 */
struct file *file_dup(struct file *f)
{
  10b370:	83 ec 10             	sub    $0x10,%esp
  10b373:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
  10b377:	8b 5c 24 14          	mov    0x14(%esp),%ebx
    spinlock_acquire(&ftable.lock);
  10b37b:	c7 04 24 e0 37 e2 00 	movl   $0xe237e0,(%esp)
  10b382:	e8 19 ad ff ff       	call   1060a0 <spinlock_acquire>
    if (f->ref < 1)
  10b387:	8b 43 04             	mov    0x4(%ebx),%eax
  10b38a:	85 c0                	test   %eax,%eax
  10b38c:	7e 22                	jle    10b3b0 <file_dup+0x40>
        KERN_PANIC("file_dup");
    f->ref++;
  10b38e:	40                   	inc    %eax
  10b38f:	89 43 04             	mov    %eax,0x4(%ebx)
    spinlock_release(&ftable.lock);
  10b392:	c7 04 24 e0 37 e2 00 	movl   $0xe237e0,(%esp)
  10b399:	e8 82 ad ff ff       	call   106120 <spinlock_release>
    return f;
}
  10b39e:	89 d8                	mov    %ebx,%eax
  10b3a0:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
  10b3a4:	83 c4 10             	add    $0x10,%esp
  10b3a7:	c3                   	ret
  10b3a8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10b3af:	00 
        KERN_PANIC("file_dup");
  10b3b0:	c7 04 24 1b cf 10 00 	movl   $0x10cf1b,(%esp)
  10b3b7:	b8 12 cf 10 00       	mov    $0x10cf12,%eax
  10b3bc:	ba 31 00 00 00       	mov    $0x31,%edx
  10b3c1:	89 44 24 08          	mov    %eax,0x8(%esp)
  10b3c5:	89 54 24 04          	mov    %edx,0x4(%esp)
  10b3c9:	e8 62 94 ff ff       	call   104830 <debug_panic>
    f->ref++;
  10b3ce:	8b 43 04             	mov    0x4(%ebx),%eax
  10b3d1:	eb bb                	jmp    10b38e <file_dup+0x1e>
  10b3d3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  10b3d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10b3df:	00 

0010b3e0 <file_close>:

/**
 * Close file f. Decrement ref count, close when reaches 0.
 */
void file_close(struct file *f)
{
  10b3e0:	83 ec 18             	sub    $0x18,%esp
  10b3e3:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
  10b3e7:	8b 5c 24 1c          	mov    0x1c(%esp),%ebx
    struct file ff;

    spinlock_acquire(&ftable.lock);
  10b3eb:	c7 04 24 e0 37 e2 00 	movl   $0xe237e0,(%esp)
  10b3f2:	e8 a9 ac ff ff       	call   1060a0 <spinlock_acquire>
    if (f->ref < 1)
  10b3f7:	8b 43 04             	mov    0x4(%ebx),%eax
  10b3fa:	85 c0                	test   %eax,%eax
  10b3fc:	7e 62                	jle    10b460 <file_close+0x80>
        KERN_PANIC("file_close");
    if (--f->ref > 0) {
  10b3fe:	48                   	dec    %eax
  10b3ff:	89 43 04             	mov    %eax,0x4(%ebx)
  10b402:	85 c0                	test   %eax,%eax
  10b404:	7f 42                	jg     10b448 <file_close+0x68>
  10b406:	89 74 24 10          	mov    %esi,0x10(%esp)
        spinlock_release(&ftable.lock);
        return;
    }
    ff = *f;
  10b40a:	8b 33                	mov    (%ebx),%esi
  10b40c:	89 7c 24 14          	mov    %edi,0x14(%esp)
  10b410:	8b 7b 0c             	mov    0xc(%ebx),%edi
    f->ref = 0;
  10b413:	c7 43 04 00 00 00 00 	movl   $0x0,0x4(%ebx)
    f->type = FD_NONE;
  10b41a:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
    spinlock_release(&ftable.lock);
  10b420:	c7 04 24 e0 37 e2 00 	movl   $0xe237e0,(%esp)
  10b427:	e8 f4 ac ff ff       	call   106120 <spinlock_release>

    if (ff.type == FD_INODE) {
  10b42c:	83 fe 02             	cmp    $0x2,%esi
  10b42f:	74 5f                	je     10b490 <file_close+0xb0>
  10b431:	8b 74 24 10          	mov    0x10(%esp),%esi
  10b435:	8b 7c 24 14          	mov    0x14(%esp),%edi
        begin_trans();
        inode_put(ff.ip);
        commit_trans();
    }
}
  10b439:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
  10b43d:	83 c4 18             	add    $0x18,%esp
  10b440:	c3                   	ret
  10b441:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  10b448:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
        spinlock_release(&ftable.lock);
  10b44c:	b8 e0 37 e2 00       	mov    $0xe237e0,%eax
  10b451:	89 44 24 1c          	mov    %eax,0x1c(%esp)
}
  10b455:	83 c4 18             	add    $0x18,%esp
        spinlock_release(&ftable.lock);
  10b458:	e9 c3 ac ff ff       	jmp    106120 <spinlock_release>
  10b45d:	8d 76 00             	lea    0x0(%esi),%esi
        KERN_PANIC("file_close");
  10b460:	c7 04 24 1b cf 10 00 	movl   $0x10cf1b,(%esp)
  10b467:	ba 2a cf 10 00       	mov    $0x10cf2a,%edx
  10b46c:	b9 40 00 00 00       	mov    $0x40,%ecx
  10b471:	89 54 24 08          	mov    %edx,0x8(%esp)
  10b475:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  10b479:	e8 b2 93 ff ff       	call   104830 <debug_panic>
    if (--f->ref > 0) {
  10b47e:	8b 43 04             	mov    0x4(%ebx),%eax
  10b481:	e9 78 ff ff ff       	jmp    10b3fe <file_close+0x1e>
  10b486:	66 90                	xchg   %ax,%ax
  10b488:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10b48f:	00 
        begin_trans();
  10b490:	e8 8b ed ff ff       	call   10a220 <begin_trans>
        inode_put(ff.ip);
  10b495:	89 3c 24             	mov    %edi,(%esp)
  10b498:	e8 13 f8 ff ff       	call   10acb0 <inode_put>
        commit_trans();
  10b49d:	8b 74 24 10          	mov    0x10(%esp),%esi
  10b4a1:	8b 7c 24 14          	mov    0x14(%esp),%edi
}
  10b4a5:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
  10b4a9:	83 c4 18             	add    $0x18,%esp
        commit_trans();
  10b4ac:	e9 cf ed ff ff       	jmp    10a280 <commit_trans>
  10b4b1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  10b4b8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10b4bf:	00 

0010b4c0 <file_stat>:

/**
 * Get metadata about file f.
 */
int file_stat(struct file *f, struct file_stat *st)
{
  10b4c0:	83 ec 0c             	sub    $0xc,%esp
  10b4c3:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  10b4c7:	8b 5c 24 10          	mov    0x10(%esp),%ebx
    if (f->type == FD_INODE) {
  10b4cb:	83 3b 02             	cmpl   $0x2,(%ebx)
  10b4ce:	75 38                	jne    10b508 <file_stat+0x48>
        inode_lock(f->ip);
  10b4d0:	8b 43 0c             	mov    0xc(%ebx),%eax
  10b4d3:	89 04 24             	mov    %eax,(%esp)
  10b4d6:	e8 35 f6 ff ff       	call   10ab10 <inode_lock>
        inode_stat(f->ip, st);
  10b4db:	8b 44 24 14          	mov    0x14(%esp),%eax
  10b4df:	89 44 24 04          	mov    %eax,0x4(%esp)
  10b4e3:	8b 43 0c             	mov    0xc(%ebx),%eax
  10b4e6:	89 04 24             	mov    %eax,(%esp)
  10b4e9:	e8 82 f9 ff ff       	call   10ae70 <inode_stat>
        inode_unlock(f->ip);
  10b4ee:	8b 43 0c             	mov    0xc(%ebx),%eax
  10b4f1:	89 04 24             	mov    %eax,(%esp)
  10b4f4:	e8 47 f7 ff ff       	call   10ac40 <inode_unlock>
        return 0;
    }
    return -1;
}
  10b4f9:	8b 5c 24 08          	mov    0x8(%esp),%ebx
        return 0;
  10b4fd:	31 c0                	xor    %eax,%eax
}
  10b4ff:	83 c4 0c             	add    $0xc,%esp
  10b502:	c3                   	ret
  10b503:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  10b508:	8b 5c 24 08          	mov    0x8(%esp),%ebx
    return -1;
  10b50c:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
  10b511:	83 c4 0c             	add    $0xc,%esp
  10b514:	c3                   	ret
  10b515:	8d 76 00             	lea    0x0(%esi),%esi
  10b518:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10b51f:	00 

0010b520 <file_read>:

/**
 * Read from file f.
 */
int file_read(struct file *f, char *addr, int n)
{
  10b520:	83 ec 18             	sub    $0x18,%esp
  10b523:	89 5c 24 14          	mov    %ebx,0x14(%esp)
  10b527:	8b 5c 24 1c          	mov    0x1c(%esp),%ebx
    int r;

    if (f->readable == 0)
  10b52b:	80 7b 08 00          	cmpb   $0x0,0x8(%ebx)
  10b52f:	74 75                	je     10b5a6 <file_read+0x86>
        return -1;
    if (f->type == FD_INODE) {
  10b531:	83 3b 02             	cmpl   $0x2,(%ebx)
  10b534:	75 52                	jne    10b588 <file_read+0x68>
        inode_lock(f->ip);
  10b536:	8b 43 0c             	mov    0xc(%ebx),%eax
  10b539:	89 04 24             	mov    %eax,(%esp)
  10b53c:	e8 cf f5 ff ff       	call   10ab10 <inode_lock>
        if ((r = inode_read(f->ip, addr, f->off, n)) > 0)
  10b541:	8b 44 24 24          	mov    0x24(%esp),%eax
  10b545:	89 44 24 0c          	mov    %eax,0xc(%esp)
  10b549:	8b 43 10             	mov    0x10(%ebx),%eax
  10b54c:	89 44 24 08          	mov    %eax,0x8(%esp)
  10b550:	8b 44 24 20          	mov    0x20(%esp),%eax
  10b554:	89 44 24 04          	mov    %eax,0x4(%esp)
  10b558:	8b 43 0c             	mov    0xc(%ebx),%eax
  10b55b:	89 04 24             	mov    %eax,(%esp)
  10b55e:	e8 3d f9 ff ff       	call   10aea0 <inode_read>
  10b563:	85 c0                	test   %eax,%eax
  10b565:	7e 03                	jle    10b56a <file_read+0x4a>
            f->off += r;
  10b567:	01 43 10             	add    %eax,0x10(%ebx)
        inode_unlock(f->ip);
  10b56a:	8b 53 0c             	mov    0xc(%ebx),%edx
  10b56d:	89 44 24 10          	mov    %eax,0x10(%esp)
  10b571:	89 14 24             	mov    %edx,(%esp)
  10b574:	e8 c7 f6 ff ff       	call   10ac40 <inode_unlock>
        return r;
  10b579:	8b 44 24 10          	mov    0x10(%esp),%eax
    }
    KERN_PANIC("file_read");
    return -1;
}
  10b57d:	8b 5c 24 14          	mov    0x14(%esp),%ebx
  10b581:	83 c4 18             	add    $0x18,%esp
  10b584:	c3                   	ret
  10b585:	8d 76 00             	lea    0x0(%esi),%esi
    KERN_PANIC("file_read");
  10b588:	c7 04 24 1b cf 10 00 	movl   $0x10cf1b,(%esp)
  10b58f:	b8 35 cf 10 00       	mov    $0x10cf35,%eax
  10b594:	ba 6f 00 00 00       	mov    $0x6f,%edx
  10b599:	89 44 24 08          	mov    %eax,0x8(%esp)
  10b59d:	89 54 24 04          	mov    %edx,0x4(%esp)
  10b5a1:	e8 8a 92 ff ff       	call   104830 <debug_panic>
        return -1;
  10b5a6:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  10b5ab:	eb d0                	jmp    10b57d <file_read+0x5d>
  10b5ad:	8d 76 00             	lea    0x0(%esi),%esi

0010b5b0 <file_write>:

/**
 * Write to file f.
 */
int file_write(struct file *f, char *addr, int n)
{
  10b5b0:	83 ec 24             	sub    $0x24,%esp
  10b5b3:	89 6c 24 20          	mov    %ebp,0x20(%esp)
  10b5b7:	8b 6c 24 28          	mov    0x28(%esp),%ebp
  10b5bb:	89 7c 24 1c          	mov    %edi,0x1c(%esp)
  10b5bf:	8b 7c 24 30          	mov    0x30(%esp),%edi
  10b5c3:	89 74 24 18          	mov    %esi,0x18(%esp)
    int r;

    if (f->writable == 0)
  10b5c7:	80 7d 09 00          	cmpb   $0x0,0x9(%ebp)
  10b5cb:	0f 84 15 01 00 00    	je     10b6e6 <file_write+0x136>
        return -1;
    if (f->type == FD_INODE) {
  10b5d1:	83 7d 00 02          	cmpl   $0x2,0x0(%ebp)
  10b5d5:	0f 85 ed 00 00 00    	jne    10b6c8 <file_write+0x118>
        // and 2 blocks of slop for non-aligned writes.
        // this really belongs lower down, since inode_write()
        // might be writing a device like the console.
        int max = ((LOGSIZE - 1 - 1 - 2) / 2) * 512;
        int i = 0;
        while (i < n) {
  10b5db:	85 ff                	test   %edi,%edi
  10b5dd:	0f 8e e1 00 00 00    	jle    10b6c4 <file_write+0x114>
  10b5e3:	89 5c 24 14          	mov    %ebx,0x14(%esp)
        int i = 0;
  10b5e7:	31 f6                	xor    %esi,%esi
  10b5e9:	eb 2b                	jmp    10b616 <file_write+0x66>
  10b5eb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
                n1 = max;

            begin_trans();
            inode_lock(f->ip);
            if ((r = inode_write(f->ip, addr + i, f->off, n1)) > 0)
                f->off += r;
  10b5f0:	01 45 10             	add    %eax,0x10(%ebp)
            inode_unlock(f->ip);
  10b5f3:	89 0c 24             	mov    %ecx,(%esp)
                f->off += r;
  10b5f6:	89 44 24 10          	mov    %eax,0x10(%esp)
            inode_unlock(f->ip);
  10b5fa:	e8 41 f6 ff ff       	call   10ac40 <inode_unlock>
            commit_trans();
  10b5ff:	e8 7c ec ff ff       	call   10a280 <commit_trans>

            if (r < 0)
                break;
            if (r != n1)
  10b604:	8b 44 24 10          	mov    0x10(%esp),%eax
  10b608:	39 d8                	cmp    %ebx,%eax
  10b60a:	75 68                	jne    10b674 <file_write+0xc4>
                KERN_PANIC("short file_write");
            i += r;
  10b60c:	01 c6                	add    %eax,%esi
        while (i < n) {
  10b60e:	39 f7                	cmp    %esi,%edi
  10b610:	0f 8e 8e 00 00 00    	jle    10b6a4 <file_write+0xf4>
            int n1 = n - i;
  10b616:	89 fb                	mov    %edi,%ebx
            if (n1 > max)
  10b618:	b8 00 06 00 00       	mov    $0x600,%eax
            int n1 = n - i;
  10b61d:	29 f3                	sub    %esi,%ebx
            if (n1 > max)
  10b61f:	39 c3                	cmp    %eax,%ebx
  10b621:	0f 4f d8             	cmovg  %eax,%ebx
            begin_trans();
  10b624:	e8 f7 eb ff ff       	call   10a220 <begin_trans>
            inode_lock(f->ip);
  10b629:	8b 45 0c             	mov    0xc(%ebp),%eax
  10b62c:	89 04 24             	mov    %eax,(%esp)
  10b62f:	e8 dc f4 ff ff       	call   10ab10 <inode_lock>
            if ((r = inode_write(f->ip, addr + i, f->off, n1)) > 0)
  10b634:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
  10b638:	8b 45 10             	mov    0x10(%ebp),%eax
  10b63b:	89 44 24 08          	mov    %eax,0x8(%esp)
  10b63f:	8b 44 24 2c          	mov    0x2c(%esp),%eax
  10b643:	01 f0                	add    %esi,%eax
  10b645:	89 44 24 04          	mov    %eax,0x4(%esp)
  10b649:	8b 45 0c             	mov    0xc(%ebp),%eax
  10b64c:	89 04 24             	mov    %eax,(%esp)
  10b64f:	e8 bc f9 ff ff       	call   10b010 <inode_write>
            inode_unlock(f->ip);
  10b654:	8b 4d 0c             	mov    0xc(%ebp),%ecx
            if ((r = inode_write(f->ip, addr + i, f->off, n1)) > 0)
  10b657:	85 c0                	test   %eax,%eax
  10b659:	7f 95                	jg     10b5f0 <file_write+0x40>
            inode_unlock(f->ip);
  10b65b:	89 0c 24             	mov    %ecx,(%esp)
  10b65e:	89 44 24 10          	mov    %eax,0x10(%esp)
  10b662:	e8 d9 f5 ff ff       	call   10ac40 <inode_unlock>
            commit_trans();
  10b667:	e8 14 ec ff ff       	call   10a280 <commit_trans>
            if (r < 0)
  10b66c:	8b 44 24 10          	mov    0x10(%esp),%eax
  10b670:	85 c0                	test   %eax,%eax
  10b672:	75 30                	jne    10b6a4 <file_write+0xf4>
                KERN_PANIC("short file_write");
  10b674:	c7 04 24 1b cf 10 00 	movl   $0x10cf1b,(%esp)
  10b67b:	b9 3f cf 10 00       	mov    $0x10cf3f,%ecx
  10b680:	bb 94 00 00 00       	mov    $0x94,%ebx
  10b685:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  10b689:	89 5c 24 04          	mov    %ebx,0x4(%esp)
  10b68d:	89 44 24 10          	mov    %eax,0x10(%esp)
  10b691:	e8 9a 91 ff ff       	call   104830 <debug_panic>
  10b696:	8b 44 24 10          	mov    0x10(%esp),%eax
            i += r;
  10b69a:	01 c6                	add    %eax,%esi
        while (i < n) {
  10b69c:	39 f7                	cmp    %esi,%edi
  10b69e:	0f 8f 72 ff ff ff    	jg     10b616 <file_write+0x66>
  10b6a4:	8b 5c 24 14          	mov    0x14(%esp),%ebx
        return -1;
  10b6a8:	39 f7                	cmp    %esi,%edi
  10b6aa:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  10b6af:	0f 45 f0             	cmovne %eax,%esi
        }
        return i == n ? n : -1;
    }
    KERN_PANIC("file_write");
    return -1;
}
  10b6b2:	89 f0                	mov    %esi,%eax
  10b6b4:	8b 7c 24 1c          	mov    0x1c(%esp),%edi
  10b6b8:	8b 74 24 18          	mov    0x18(%esp),%esi
  10b6bc:	8b 6c 24 20          	mov    0x20(%esp),%ebp
  10b6c0:	83 c4 24             	add    $0x24,%esp
  10b6c3:	c3                   	ret
        int i = 0;
  10b6c4:	31 f6                	xor    %esi,%esi
  10b6c6:	eb e0                	jmp    10b6a8 <file_write+0xf8>
    KERN_PANIC("file_write");
  10b6c8:	c7 04 24 1b cf 10 00 	movl   $0x10cf1b,(%esp)
  10b6cf:	b8 45 cf 10 00       	mov    $0x10cf45,%eax
  10b6d4:	ba 99 00 00 00       	mov    $0x99,%edx
  10b6d9:	89 44 24 08          	mov    %eax,0x8(%esp)
  10b6dd:	89 54 24 04          	mov    %edx,0x4(%esp)
  10b6e1:	e8 4a 91 ff ff       	call   104830 <debug_panic>
        return -1;
  10b6e6:	be ff ff ff ff       	mov    $0xffffffff,%esi
  10b6eb:	eb c5                	jmp    10b6b2 <file_write+0x102>
  10b6ed:	66 90                	xchg   %ax,%ax
  10b6ef:	90                   	nop

0010b6f0 <create.constprop.0>:
    commit_trans();
    syscall_set_errno(tf, E_DISK_OP);
    return;
}

static struct inode *create(char *path, short type, short major, short minor)
  10b6f0:	83 ec 30             	sub    $0x30,%esp
  10b6f3:	89 7c 24 28          	mov    %edi,0x28(%esp)
{
    uint32_t off;
    struct inode *ip, *dp;
    char name[DIRSIZ];

    if ((dp = nameiparent(path, name)) == 0)
  10b6f7:	8d 7c 24 12          	lea    0x12(%esp),%edi
  10b6fb:	89 7c 24 04          	mov    %edi,0x4(%esp)
  10b6ff:	89 04 24             	mov    %eax,(%esp)
static struct inode *create(char *path, short type, short major, short minor)
  10b702:	89 74 24 24          	mov    %esi,0x24(%esp)
  10b706:	0f bf f2             	movswl %dx,%esi
  10b709:	89 5c 24 20          	mov    %ebx,0x20(%esp)
    if ((dp = nameiparent(path, name)) == 0)
  10b70d:	e8 6e fb ff ff       	call   10b280 <nameiparent>
  10b712:	85 c0                	test   %eax,%eax
  10b714:	0f 84 06 01 00 00    	je     10b820 <create.constprop.0+0x130>
        return 0;
    inode_lock(dp);
  10b71a:	89 04 24             	mov    %eax,(%esp)
  10b71d:	89 6c 24 2c          	mov    %ebp,0x2c(%esp)
  10b721:	89 c5                	mov    %eax,%ebp
  10b723:	e8 e8 f3 ff ff       	call   10ab10 <inode_lock>

    if ((ip = dir_lookup(dp, name, &off)) != 0) {
  10b728:	8d 44 24 0c          	lea    0xc(%esp),%eax
  10b72c:	89 44 24 08          	mov    %eax,0x8(%esp)
  10b730:	89 7c 24 04          	mov    %edi,0x4(%esp)
  10b734:	89 2c 24             	mov    %ebp,(%esp)
  10b737:	e8 a4 fa ff ff       	call   10b1e0 <dir_lookup>
  10b73c:	85 c0                	test   %eax,%eax
  10b73e:	89 c3                	mov    %eax,%ebx
  10b740:	74 4e                	je     10b790 <create.constprop.0+0xa0>
        inode_unlockput(dp);
  10b742:	89 2c 24             	mov    %ebp,(%esp)
  10b745:	e8 f6 f6 ff ff       	call   10ae40 <inode_unlockput>
        inode_lock(ip);
  10b74a:	89 1c 24             	mov    %ebx,(%esp)
  10b74d:	e8 be f3 ff ff       	call   10ab10 <inode_lock>
        if (type == T_FILE && ip->type == T_FILE)
  10b752:	83 fe 02             	cmp    $0x2,%esi
  10b755:	75 21                	jne    10b778 <create.constprop.0+0x88>
  10b757:	66 83 7b 10 02       	cmpw   $0x2,0x10(%ebx)
  10b75c:	75 1a                	jne    10b778 <create.constprop.0+0x88>
  10b75e:	8b 6c 24 2c          	mov    0x2c(%esp),%ebp
    if (dir_link(dp, name, ip->inum) < 0)
        KERN_PANIC("create: dir_link");

    inode_unlockput(dp);
    return ip;
}
  10b762:	89 d8                	mov    %ebx,%eax
  10b764:	8b 74 24 24          	mov    0x24(%esp),%esi
  10b768:	8b 5c 24 20          	mov    0x20(%esp),%ebx
  10b76c:	8b 7c 24 28          	mov    0x28(%esp),%edi
  10b770:	83 c4 30             	add    $0x30,%esp
  10b773:	c3                   	ret
  10b774:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        inode_unlockput(ip);
  10b778:	89 1c 24             	mov    %ebx,(%esp)
        return 0;
  10b77b:	31 db                	xor    %ebx,%ebx
        inode_unlockput(ip);
  10b77d:	e8 be f6 ff ff       	call   10ae40 <inode_unlockput>
        return 0;
  10b782:	8b 6c 24 2c          	mov    0x2c(%esp),%ebp
  10b786:	eb da                	jmp    10b762 <create.constprop.0+0x72>
  10b788:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10b78f:	00 
    if ((ip = inode_alloc(dp->dev, type)) == 0)
  10b790:	89 74 24 04          	mov    %esi,0x4(%esp)
  10b794:	8b 45 00             	mov    0x0(%ebp),%eax
  10b797:	89 04 24             	mov    %eax,(%esp)
  10b79a:	e8 41 f2 ff ff       	call   10a9e0 <inode_alloc>
  10b79f:	85 c0                	test   %eax,%eax
  10b7a1:	89 c3                	mov    %eax,%ebx
  10b7a3:	0f 84 f7 00 00 00    	je     10b8a0 <create.constprop.0+0x1b0>
    inode_lock(ip);
  10b7a9:	89 1c 24             	mov    %ebx,(%esp)
  10b7ac:	e8 5f f3 ff ff       	call   10ab10 <inode_lock>
    ip->major = major;
  10b7b1:	66 c7 43 12 00 00    	movw   $0x0,0x12(%ebx)
    ip->minor = minor;
  10b7b7:	c7 43 14 00 00 01 00 	movl   $0x10000,0x14(%ebx)
    inode_update(ip);
  10b7be:	89 1c 24             	mov    %ebx,(%esp)
  10b7c1:	e8 9a f0 ff ff       	call   10a860 <inode_update>
    if (type == T_DIR) {  // Create . and .. entries.
  10b7c6:	4e                   	dec    %esi
  10b7c7:	74 67                	je     10b830 <create.constprop.0+0x140>
    if (dir_link(dp, name, ip->inum) < 0)
  10b7c9:	8b 43 04             	mov    0x4(%ebx),%eax
  10b7cc:	89 7c 24 04          	mov    %edi,0x4(%esp)
  10b7d0:	89 2c 24             	mov    %ebp,(%esp)
  10b7d3:	89 44 24 08          	mov    %eax,0x8(%esp)
  10b7d7:	e8 44 fa ff ff       	call   10b220 <dir_link>
  10b7dc:	85 c0                	test   %eax,%eax
  10b7de:	78 18                	js     10b7f8 <create.constprop.0+0x108>
    inode_unlockput(dp);
  10b7e0:	89 2c 24             	mov    %ebp,(%esp)
  10b7e3:	e8 58 f6 ff ff       	call   10ae40 <inode_unlockput>
    return ip;
  10b7e8:	8b 6c 24 2c          	mov    0x2c(%esp),%ebp
  10b7ec:	e9 71 ff ff ff       	jmp    10b762 <create.constprop.0+0x72>
  10b7f1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        KERN_PANIC("create: dir_link");
  10b7f8:	c7 04 24 5f cf 10 00 	movl   $0x10cf5f,(%esp)
  10b7ff:	b8 80 cf 10 00       	mov    $0x10cf80,%eax
  10b804:	ba f7 00 00 00       	mov    $0xf7,%edx
  10b809:	89 44 24 08          	mov    %eax,0x8(%esp)
  10b80d:	89 54 24 04          	mov    %edx,0x4(%esp)
  10b811:	e8 1a 90 ff ff       	call   104830 <debug_panic>
  10b816:	eb c8                	jmp    10b7e0 <create.constprop.0+0xf0>
  10b818:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10b81f:	00 
        return 0;
  10b820:	31 db                	xor    %ebx,%ebx
  10b822:	e9 3b ff ff ff       	jmp    10b762 <create.constprop.0+0x72>
  10b827:	90                   	nop
  10b828:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10b82f:	00 
        dp->nlink++;      // for ".."
  10b830:	66 ff 45 16          	incw   0x16(%ebp)
        inode_update(dp);
  10b834:	89 2c 24             	mov    %ebp,(%esp)
  10b837:	e8 24 f0 ff ff       	call   10a860 <inode_update>
        if (dir_link(ip, ".", ip->inum) < 0
  10b83c:	8b 43 04             	mov    0x4(%ebx),%eax
  10b83f:	89 1c 24             	mov    %ebx,(%esp)
  10b842:	89 44 24 08          	mov    %eax,0x8(%esp)
  10b846:	b8 7e cf 10 00       	mov    $0x10cf7e,%eax
  10b84b:	89 44 24 04          	mov    %eax,0x4(%esp)
  10b84f:	e8 cc f9 ff ff       	call   10b220 <dir_link>
  10b854:	85 c0                	test   %eax,%eax
  10b856:	78 20                	js     10b878 <create.constprop.0+0x188>
            || dir_link(ip, "..", dp->inum) < 0)
  10b858:	8b 45 04             	mov    0x4(%ebp),%eax
  10b85b:	b9 7d cf 10 00       	mov    $0x10cf7d,%ecx
  10b860:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  10b864:	89 1c 24             	mov    %ebx,(%esp)
  10b867:	89 44 24 08          	mov    %eax,0x8(%esp)
  10b86b:	e8 b0 f9 ff ff       	call   10b220 <dir_link>
  10b870:	85 c0                	test   %eax,%eax
  10b872:	0f 89 51 ff ff ff    	jns    10b7c9 <create.constprop.0+0xd9>
            KERN_PANIC("create dots");
  10b878:	c7 04 24 5f cf 10 00 	movl   $0x10cf5f,(%esp)
  10b87f:	be 71 cf 10 00       	mov    $0x10cf71,%esi
  10b884:	b8 f3 00 00 00       	mov    $0xf3,%eax
  10b889:	89 74 24 08          	mov    %esi,0x8(%esp)
  10b88d:	89 44 24 04          	mov    %eax,0x4(%esp)
  10b891:	e8 9a 8f ff ff       	call   104830 <debug_panic>
  10b896:	e9 2e ff ff ff       	jmp    10b7c9 <create.constprop.0+0xd9>
  10b89b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
        KERN_PANIC("create: ialloc");
  10b8a0:	c7 04 24 5f cf 10 00 	movl   $0x10cf5f,(%esp)
  10b8a7:	b8 50 cf 10 00       	mov    $0x10cf50,%eax
  10b8ac:	89 44 24 08          	mov    %eax,0x8(%esp)
  10b8b0:	b8 e5 00 00 00       	mov    $0xe5,%eax
  10b8b5:	89 44 24 04          	mov    %eax,0x4(%esp)
  10b8b9:	e8 72 8f ff ff       	call   104830 <debug_panic>
  10b8be:	e9 e6 fe ff ff       	jmp    10b7a9 <create.constprop.0+0xb9>
  10b8c3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  10b8c8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10b8cf:	00 

0010b8d0 <sys_read>:
}
  10b8d0:	c3                   	ret
  10b8d1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  10b8d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10b8df:	00 

0010b8e0 <sys_write>:
void sys_write(tf_t *tf)
  10b8e0:	c3                   	ret
  10b8e1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  10b8e8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10b8ef:	00 

0010b8f0 <sys_close>:
void sys_close(tf_t *tf)
  10b8f0:	c3                   	ret
  10b8f1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  10b8f8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10b8ff:	00 

0010b900 <sys_fstat>:
void sys_fstat(tf_t *tf)
  10b900:	c3                   	ret
  10b901:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  10b908:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10b90f:	00 

0010b910 <sys_link>:
{
  10b910:	81 ec 30 01 00 00    	sub    $0x130,%esp
  10b916:	89 b4 24 24 01 00 00 	mov    %esi,0x124(%esp)
  10b91d:	8b b4 24 34 01 00 00 	mov    0x134(%esp),%esi
  10b924:	89 9c 24 20 01 00 00 	mov    %ebx,0x120(%esp)
    pt_copyin(get_curid(), syscall_get_arg2(tf), old, 128);
  10b92b:	bb 80 00 00 00       	mov    $0x80,%ebx
{
  10b930:	89 bc 24 28 01 00 00 	mov    %edi,0x128(%esp)
  10b937:	89 ac 24 2c 01 00 00 	mov    %ebp,0x12c(%esp)
    pt_copyin(get_curid(), syscall_get_arg2(tf), old, 128);
  10b93e:	89 34 24             	mov    %esi,(%esp)
  10b941:	e8 6a d3 ff ff       	call   108cb0 <syscall_get_arg2>
  10b946:	89 c7                	mov    %eax,%edi
  10b948:	e8 b3 ce ff ff       	call   108800 <get_curid>
  10b94d:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
  10b951:	8d 9c 24 a0 00 00 00 	lea    0xa0(%esp),%ebx
  10b958:	89 7c 24 04          	mov    %edi,0x4(%esp)
    pt_copyin(get_curid(), syscall_get_arg3(tf), new, 128);
  10b95c:	bf 80 00 00 00       	mov    $0x80,%edi
    pt_copyin(get_curid(), syscall_get_arg2(tf), old, 128);
  10b961:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  10b965:	89 04 24             	mov    %eax,(%esp)
  10b968:	e8 a3 a0 ff ff       	call   105a10 <pt_copyin>
    pt_copyin(get_curid(), syscall_get_arg3(tf), new, 128);
  10b96d:	89 34 24             	mov    %esi,(%esp)
  10b970:	e8 4b d3 ff ff       	call   108cc0 <syscall_get_arg3>
  10b975:	89 c5                	mov    %eax,%ebp
  10b977:	e8 84 ce ff ff       	call   108800 <get_curid>
  10b97c:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  10b980:	8d 7c 24 20          	lea    0x20(%esp),%edi
  10b984:	89 7c 24 08          	mov    %edi,0x8(%esp)
  10b988:	89 6c 24 04          	mov    %ebp,0x4(%esp)
  10b98c:	89 04 24             	mov    %eax,(%esp)
  10b98f:	e8 7c a0 ff ff       	call   105a10 <pt_copyin>
    if ((ip = namei(old)) == 0) {
  10b994:	89 1c 24             	mov    %ebx,(%esp)
  10b997:	e8 94 f8 ff ff       	call   10b230 <namei>
  10b99c:	85 c0                	test   %eax,%eax
  10b99e:	0f 84 f4 00 00 00    	je     10ba98 <sys_link+0x188>
  10b9a4:	89 c3                	mov    %eax,%ebx
    begin_trans();
  10b9a6:	e8 75 e8 ff ff       	call   10a220 <begin_trans>
    inode_lock(ip);
  10b9ab:	89 1c 24             	mov    %ebx,(%esp)
  10b9ae:	e8 5d f1 ff ff       	call   10ab10 <inode_lock>
    if (ip->type == T_DIR) {
  10b9b3:	66 83 7b 10 01       	cmpw   $0x1,0x10(%ebx)
  10b9b8:	0f 84 96 00 00 00    	je     10ba54 <sys_link+0x144>
    ip->nlink++;
  10b9be:	66 ff 43 16          	incw   0x16(%ebx)
    if ((dp = nameiparent(new, name)) == 0)
  10b9c2:	8d 6c 24 12          	lea    0x12(%esp),%ebp
    inode_update(ip);
  10b9c6:	89 1c 24             	mov    %ebx,(%esp)
  10b9c9:	e8 92 ee ff ff       	call   10a860 <inode_update>
    inode_unlock(ip);
  10b9ce:	89 1c 24             	mov    %ebx,(%esp)
  10b9d1:	e8 6a f2 ff ff       	call   10ac40 <inode_unlock>
    if ((dp = nameiparent(new, name)) == 0)
  10b9d6:	89 3c 24             	mov    %edi,(%esp)
  10b9d9:	89 6c 24 04          	mov    %ebp,0x4(%esp)
  10b9dd:	e8 9e f8 ff ff       	call   10b280 <nameiparent>
  10b9e2:	85 c0                	test   %eax,%eax
  10b9e4:	89 c7                	mov    %eax,%edi
  10b9e6:	74 58                	je     10ba40 <sys_link+0x130>
    inode_lock(dp);
  10b9e8:	89 04 24             	mov    %eax,(%esp)
  10b9eb:	e8 20 f1 ff ff       	call   10ab10 <inode_lock>
    if (dp->dev != ip->dev || dir_link(dp, name, ip->inum) < 0) {
  10b9f0:	8b 03                	mov    (%ebx),%eax
  10b9f2:	39 07                	cmp    %eax,(%edi)
  10b9f4:	75 42                	jne    10ba38 <sys_link+0x128>
  10b9f6:	8b 43 04             	mov    0x4(%ebx),%eax
  10b9f9:	89 6c 24 04          	mov    %ebp,0x4(%esp)
  10b9fd:	89 3c 24             	mov    %edi,(%esp)
  10ba00:	89 44 24 08          	mov    %eax,0x8(%esp)
  10ba04:	e8 17 f8 ff ff       	call   10b220 <dir_link>
  10ba09:	85 c0                	test   %eax,%eax
  10ba0b:	78 2b                	js     10ba38 <sys_link+0x128>
    inode_unlockput(dp);
  10ba0d:	89 3c 24             	mov    %edi,(%esp)
  10ba10:	e8 2b f4 ff ff       	call   10ae40 <inode_unlockput>
    inode_put(ip);
  10ba15:	89 1c 24             	mov    %ebx,(%esp)
  10ba18:	e8 93 f2 ff ff       	call   10acb0 <inode_put>
    commit_trans();
  10ba1d:	e8 5e e8 ff ff       	call   10a280 <commit_trans>
    syscall_set_errno(tf, E_SUCC);
  10ba22:	31 d2                	xor    %edx,%edx
  10ba24:	89 54 24 04          	mov    %edx,0x4(%esp)
  10ba28:	89 34 24             	mov    %esi,(%esp)
  10ba2b:	e8 d0 d2 ff ff       	call   108d00 <syscall_set_errno>
    return;
  10ba30:	eb 40                	jmp    10ba72 <sys_link+0x162>
  10ba32:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
        inode_unlockput(dp);
  10ba38:	89 3c 24             	mov    %edi,(%esp)
  10ba3b:	e8 00 f4 ff ff       	call   10ae40 <inode_unlockput>
    inode_lock(ip);
  10ba40:	89 1c 24             	mov    %ebx,(%esp)
  10ba43:	e8 c8 f0 ff ff       	call   10ab10 <inode_lock>
    ip->nlink--;
  10ba48:	66 ff 4b 16          	decw   0x16(%ebx)
    inode_update(ip);
  10ba4c:	89 1c 24             	mov    %ebx,(%esp)
  10ba4f:	e8 0c ee ff ff       	call   10a860 <inode_update>
    inode_unlockput(ip);
  10ba54:	89 1c 24             	mov    %ebx,(%esp)
  10ba57:	e8 e4 f3 ff ff       	call   10ae40 <inode_unlockput>
    commit_trans();
  10ba5c:	e8 1f e8 ff ff       	call   10a280 <commit_trans>
    syscall_set_errno(tf, E_DISK_OP);
  10ba61:	b8 0d 00 00 00       	mov    $0xd,%eax
  10ba66:	89 44 24 04          	mov    %eax,0x4(%esp)
  10ba6a:	89 34 24             	mov    %esi,(%esp)
  10ba6d:	e8 8e d2 ff ff       	call   108d00 <syscall_set_errno>
}
  10ba72:	8b 9c 24 20 01 00 00 	mov    0x120(%esp),%ebx
  10ba79:	8b b4 24 24 01 00 00 	mov    0x124(%esp),%esi
  10ba80:	8b bc 24 28 01 00 00 	mov    0x128(%esp),%edi
  10ba87:	8b ac 24 2c 01 00 00 	mov    0x12c(%esp),%ebp
  10ba8e:	81 c4 30 01 00 00    	add    $0x130,%esp
  10ba94:	c3                   	ret
  10ba95:	8d 76 00             	lea    0x0(%esi),%esi
        syscall_set_errno(tf, E_NEXIST);
  10ba98:	89 34 24             	mov    %esi,(%esp)
  10ba9b:	b9 1a 00 00 00       	mov    $0x1a,%ecx
  10baa0:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  10baa4:	e8 57 d2 ff ff       	call   108d00 <syscall_set_errno>
        return;
  10baa9:	eb c7                	jmp    10ba72 <sys_link+0x162>
  10baab:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

0010bab0 <sys_unlink>:
{
  10bab0:	81 ec c4 00 00 00    	sub    $0xc4,%esp
  10bab6:	89 bc 24 bc 00 00 00 	mov    %edi,0xbc(%esp)
  10babd:	8b bc 24 c8 00 00 00 	mov    0xc8(%esp),%edi
  10bac4:	89 9c 24 b4 00 00 00 	mov    %ebx,0xb4(%esp)
    pt_copyin(get_curid(), syscall_get_arg2(tf), path, 128);
  10bacb:	8d 5c 24 34          	lea    0x34(%esp),%ebx
{
  10bacf:	89 b4 24 b8 00 00 00 	mov    %esi,0xb8(%esp)
    pt_copyin(get_curid(), syscall_get_arg2(tf), path, 128);
  10bad6:	89 3c 24             	mov    %edi,(%esp)
  10bad9:	e8 d2 d1 ff ff       	call   108cb0 <syscall_get_arg2>
  10bade:	89 c6                	mov    %eax,%esi
  10bae0:	e8 1b cd ff ff       	call   108800 <get_curid>
  10bae5:	ba 80 00 00 00       	mov    $0x80,%edx
  10baea:	89 54 24 0c          	mov    %edx,0xc(%esp)
  10baee:	89 74 24 04          	mov    %esi,0x4(%esp)
    if ((dp = nameiparent(path, name)) == 0) {
  10baf2:	8d 74 24 16          	lea    0x16(%esp),%esi
    pt_copyin(get_curid(), syscall_get_arg2(tf), path, 128);
  10baf6:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  10bafa:	89 04 24             	mov    %eax,(%esp)
  10bafd:	e8 0e 9f ff ff       	call   105a10 <pt_copyin>
    if ((dp = nameiparent(path, name)) == 0) {
  10bb02:	89 74 24 04          	mov    %esi,0x4(%esp)
  10bb06:	89 1c 24             	mov    %ebx,(%esp)
  10bb09:	e8 72 f7 ff ff       	call   10b280 <nameiparent>
  10bb0e:	85 c0                	test   %eax,%eax
  10bb10:	74 31                	je     10bb43 <sys_unlink+0x93>
  10bb12:	89 c3                	mov    %eax,%ebx
    begin_trans();
  10bb14:	e8 07 e7 ff ff       	call   10a220 <begin_trans>
    inode_lock(dp);
  10bb19:	89 1c 24             	mov    %ebx,(%esp)
  10bb1c:	e8 ef ef ff ff       	call   10ab10 <inode_lock>
    if (dir_namecmp(name, ".") == 0 || dir_namecmp(name, "..") == 0)
  10bb21:	b8 7e cf 10 00       	mov    $0x10cf7e,%eax
  10bb26:	89 44 24 04          	mov    %eax,0x4(%esp)
  10bb2a:	89 34 24             	mov    %esi,(%esp)
  10bb2d:	e8 7e f6 ff ff       	call   10b1b0 <dir_namecmp>
  10bb32:	85 c0                	test   %eax,%eax
  10bb34:	75 3a                	jne    10bb70 <sys_unlink+0xc0>
    inode_unlockput(dp);
  10bb36:	89 1c 24             	mov    %ebx,(%esp)
  10bb39:	e8 02 f3 ff ff       	call   10ae40 <inode_unlockput>
    commit_trans();
  10bb3e:	e8 3d e7 ff ff       	call   10a280 <commit_trans>
    syscall_set_errno(tf, E_DISK_OP);
  10bb43:	89 3c 24             	mov    %edi,(%esp)
  10bb46:	b8 0d 00 00 00       	mov    $0xd,%eax
  10bb4b:	89 44 24 04          	mov    %eax,0x4(%esp)
  10bb4f:	e8 ac d1 ff ff       	call   108d00 <syscall_set_errno>
}
  10bb54:	8b 9c 24 b4 00 00 00 	mov    0xb4(%esp),%ebx
  10bb5b:	8b b4 24 b8 00 00 00 	mov    0xb8(%esp),%esi
  10bb62:	8b bc 24 bc 00 00 00 	mov    0xbc(%esp),%edi
  10bb69:	81 c4 c4 00 00 00    	add    $0xc4,%esp
  10bb6f:	c3                   	ret
    if (dir_namecmp(name, ".") == 0 || dir_namecmp(name, "..") == 0)
  10bb70:	89 34 24             	mov    %esi,(%esp)
  10bb73:	b8 7d cf 10 00       	mov    $0x10cf7d,%eax
  10bb78:	89 44 24 04          	mov    %eax,0x4(%esp)
  10bb7c:	e8 2f f6 ff ff       	call   10b1b0 <dir_namecmp>
  10bb81:	85 c0                	test   %eax,%eax
  10bb83:	74 b1                	je     10bb36 <sys_unlink+0x86>
    if ((ip = dir_lookup(dp, name, &off)) == 0)
  10bb85:	89 74 24 04          	mov    %esi,0x4(%esp)
  10bb89:	8d 44 24 10          	lea    0x10(%esp),%eax
  10bb8d:	89 44 24 08          	mov    %eax,0x8(%esp)
  10bb91:	89 1c 24             	mov    %ebx,(%esp)
  10bb94:	e8 47 f6 ff ff       	call   10b1e0 <dir_lookup>
  10bb99:	85 c0                	test   %eax,%eax
  10bb9b:	89 c6                	mov    %eax,%esi
  10bb9d:	74 97                	je     10bb36 <sys_unlink+0x86>
    inode_lock(ip);
  10bb9f:	89 04 24             	mov    %eax,(%esp)
  10bba2:	e8 69 ef ff ff       	call   10ab10 <inode_lock>
    if (ip->nlink < 1)
  10bba7:	66 83 7e 16 00       	cmpw   $0x0,0x16(%esi)
  10bbac:	0f 8e 3e 01 00 00    	jle    10bcf0 <sys_unlink+0x240>
    if (ip->type == T_DIR && !isdirempty(ip)) {
  10bbb2:	66 83 7e 10 01       	cmpw   $0x1,0x10(%esi)
  10bbb7:	0f 84 a3 00 00 00    	je     10bc60 <sys_unlink+0x1b0>
    memset(&de, 0, sizeof(de));
  10bbbd:	b8 10 00 00 00       	mov    $0x10,%eax
  10bbc2:	89 44 24 08          	mov    %eax,0x8(%esp)
  10bbc6:	31 c0                	xor    %eax,%eax
  10bbc8:	89 44 24 04          	mov    %eax,0x4(%esp)
  10bbcc:	8d 44 24 24          	lea    0x24(%esp),%eax
  10bbd0:	89 04 24             	mov    %eax,(%esp)
  10bbd3:	e8 68 88 ff ff       	call   104440 <memset>
    if (inode_write(dp, (char *) &de, off, sizeof(de)) != sizeof(de))
  10bbd8:	b8 10 00 00 00       	mov    $0x10,%eax
  10bbdd:	89 44 24 0c          	mov    %eax,0xc(%esp)
  10bbe1:	8b 44 24 10          	mov    0x10(%esp),%eax
  10bbe5:	89 1c 24             	mov    %ebx,(%esp)
  10bbe8:	89 44 24 08          	mov    %eax,0x8(%esp)
  10bbec:	8d 44 24 24          	lea    0x24(%esp),%eax
  10bbf0:	89 44 24 04          	mov    %eax,0x4(%esp)
  10bbf4:	e8 17 f4 ff ff       	call   10b010 <inode_write>
  10bbf9:	83 f8 10             	cmp    $0x10,%eax
  10bbfc:	74 1e                	je     10bc1c <sys_unlink+0x16c>
        KERN_PANIC("unlink: writei");
  10bbfe:	c7 04 24 5f cf 10 00 	movl   $0x10cf5f,(%esp)
  10bc05:	b9 b5 cf 10 00       	mov    $0x10cfb5,%ecx
  10bc0a:	b8 ba 00 00 00       	mov    $0xba,%eax
  10bc0f:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  10bc13:	89 44 24 04          	mov    %eax,0x4(%esp)
  10bc17:	e8 14 8c ff ff       	call   104830 <debug_panic>
    if (ip->type == T_DIR) {
  10bc1c:	66 83 7e 10 01       	cmpw   $0x1,0x10(%esi)
  10bc21:	0f 84 f1 00 00 00    	je     10bd18 <sys_unlink+0x268>
    inode_unlockput(dp);
  10bc27:	89 1c 24             	mov    %ebx,(%esp)
  10bc2a:	e8 11 f2 ff ff       	call   10ae40 <inode_unlockput>
    ip->nlink--;
  10bc2f:	66 ff 4e 16          	decw   0x16(%esi)
    inode_update(ip);
  10bc33:	89 34 24             	mov    %esi,(%esp)
  10bc36:	e8 25 ec ff ff       	call   10a860 <inode_update>
    inode_unlockput(ip);
  10bc3b:	89 34 24             	mov    %esi,(%esp)
  10bc3e:	e8 fd f1 ff ff       	call   10ae40 <inode_unlockput>
    commit_trans();
  10bc43:	e8 38 e6 ff ff       	call   10a280 <commit_trans>
    syscall_set_errno(tf, E_SUCC);
  10bc48:	31 d2                	xor    %edx,%edx
  10bc4a:	89 54 24 04          	mov    %edx,0x4(%esp)
  10bc4e:	89 3c 24             	mov    %edi,(%esp)
  10bc51:	e8 aa d0 ff ff       	call   108d00 <syscall_set_errno>
    return;
  10bc56:	e9 f9 fe ff ff       	jmp    10bb54 <sys_unlink+0xa4>
  10bc5b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    for (off = 2 * sizeof(de); off < dp->size; off += sizeof(de)) {
  10bc60:	83 7e 18 20          	cmpl   $0x20,0x18(%esi)
  10bc64:	0f 86 53 ff ff ff    	jbe    10bbbd <sys_unlink+0x10d>
  10bc6a:	89 ac 24 c0 00 00 00 	mov    %ebp,0xc0(%esp)
  10bc71:	bd 20 00 00 00       	mov    $0x20,%ebp
  10bc76:	eb 14                	jmp    10bc8c <sys_unlink+0x1dc>
  10bc78:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10bc7f:	00 
  10bc80:	83 c5 10             	add    $0x10,%ebp
  10bc83:	3b 6e 18             	cmp    0x18(%esi),%ebp
  10bc86:	0f 83 a4 00 00 00    	jae    10bd30 <sys_unlink+0x280>
        if (inode_read(dp, (char *) &de, off, sizeof(de)) != sizeof(de))
  10bc8c:	89 6c 24 08          	mov    %ebp,0x8(%esp)
  10bc90:	8d 44 24 24          	lea    0x24(%esp),%eax
  10bc94:	b9 10 00 00 00       	mov    $0x10,%ecx
  10bc99:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  10bc9d:	89 44 24 04          	mov    %eax,0x4(%esp)
  10bca1:	89 34 24             	mov    %esi,(%esp)
  10bca4:	e8 f7 f1 ff ff       	call   10aea0 <inode_read>
  10bca9:	83 f8 10             	cmp    $0x10,%eax
  10bcac:	74 1e                	je     10bccc <sys_unlink+0x21c>
            KERN_PANIC("isdirempty: readi");
  10bcae:	c7 04 24 5f cf 10 00 	movl   $0x10cf5f,(%esp)
  10bcb5:	b8 a3 cf 10 00       	mov    $0x10cfa3,%eax
  10bcba:	ba 90 00 00 00       	mov    $0x90,%edx
  10bcbf:	89 44 24 08          	mov    %eax,0x8(%esp)
  10bcc3:	89 54 24 04          	mov    %edx,0x4(%esp)
  10bcc7:	e8 64 8b ff ff       	call   104830 <debug_panic>
        if (de.inum != 0)
  10bccc:	66 83 7c 24 24 00    	cmpw   $0x0,0x24(%esp)
  10bcd2:	74 ac                	je     10bc80 <sys_unlink+0x1d0>
        inode_unlockput(ip);
  10bcd4:	89 34 24             	mov    %esi,(%esp)
  10bcd7:	e8 64 f1 ff ff       	call   10ae40 <inode_unlockput>
        goto bad;
  10bcdc:	8b ac 24 c0 00 00 00 	mov    0xc0(%esp),%ebp
  10bce3:	e9 4e fe ff ff       	jmp    10bb36 <sys_unlink+0x86>
  10bce8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10bcef:	00 
        KERN_PANIC("unlink: nlink < 1");
  10bcf0:	c7 04 24 5f cf 10 00 	movl   $0x10cf5f,(%esp)
  10bcf7:	b8 91 cf 10 00       	mov    $0x10cf91,%eax
  10bcfc:	89 44 24 08          	mov    %eax,0x8(%esp)
  10bd00:	b8 b2 00 00 00       	mov    $0xb2,%eax
  10bd05:	89 44 24 04          	mov    %eax,0x4(%esp)
  10bd09:	e8 22 8b ff ff       	call   104830 <debug_panic>
  10bd0e:	e9 9f fe ff ff       	jmp    10bbb2 <sys_unlink+0x102>
  10bd13:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
        dp->nlink--;
  10bd18:	66 ff 4b 16          	decw   0x16(%ebx)
        inode_update(dp);
  10bd1c:	89 1c 24             	mov    %ebx,(%esp)
  10bd1f:	e8 3c eb ff ff       	call   10a860 <inode_update>
  10bd24:	e9 fe fe ff ff       	jmp    10bc27 <sys_unlink+0x177>
  10bd29:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  10bd30:	8b ac 24 c0 00 00 00 	mov    0xc0(%esp),%ebp
  10bd37:	e9 81 fe ff ff       	jmp    10bbbd <sys_unlink+0x10d>
  10bd3c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

0010bd40 <sys_open>:

void sys_open(tf_t *tf)
{
  10bd40:	81 ec 9c 00 00 00    	sub    $0x9c,%esp
  10bd46:	89 b4 24 94 00 00 00 	mov    %esi,0x94(%esp)
  10bd4d:	8b b4 24 a0 00 00 00 	mov    0xa0(%esp),%esi
  10bd54:	89 9c 24 90 00 00 00 	mov    %ebx,0x90(%esp)
    char path[128];
    int fd, omode;
    struct file *f;
    struct inode *ip;

    pt_copyin(get_curid(), syscall_get_arg2(tf), path, 128);
  10bd5b:	8d 5c 24 10          	lea    0x10(%esp),%ebx
{
  10bd5f:	89 bc 24 98 00 00 00 	mov    %edi,0x98(%esp)
    pt_copyin(get_curid(), syscall_get_arg2(tf), path, 128);
  10bd66:	89 34 24             	mov    %esi,(%esp)
  10bd69:	e8 42 cf ff ff       	call   108cb0 <syscall_get_arg2>
  10bd6e:	89 c7                	mov    %eax,%edi
  10bd70:	e8 8b ca ff ff       	call   108800 <get_curid>
  10bd75:	ba 80 00 00 00       	mov    $0x80,%edx
  10bd7a:	89 54 24 0c          	mov    %edx,0xc(%esp)
  10bd7e:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  10bd82:	89 7c 24 04          	mov    %edi,0x4(%esp)
  10bd86:	89 04 24             	mov    %eax,(%esp)
  10bd89:	e8 82 9c ff ff       	call   105a10 <pt_copyin>
    omode = syscall_get_arg3(tf);
  10bd8e:	89 34 24             	mov    %esi,(%esp)
  10bd91:	e8 2a cf ff ff       	call   108cc0 <syscall_get_arg3>

    if (omode & O_CREATE) {
  10bd96:	f6 c4 02             	test   $0x2,%ah
  10bd99:	74 7d                	je     10be18 <sys_open+0xd8>
        begin_trans();
  10bd9b:	e8 80 e4 ff ff       	call   10a220 <begin_trans>
        ip = create(path, T_FILE, 0, 0);
  10bda0:	ba 02 00 00 00       	mov    $0x2,%edx
  10bda5:	89 d8                	mov    %ebx,%eax
  10bda7:	e8 44 f9 ff ff       	call   10b6f0 <create.constprop.0>
  10bdac:	89 c3                	mov    %eax,%ebx
        commit_trans();
  10bdae:	e8 cd e4 ff ff       	call   10a280 <commit_trans>
        if (ip == 0) {
  10bdb3:	85 db                	test   %ebx,%ebx
  10bdb5:	0f 84 bd 00 00 00    	je     10be78 <sys_open+0x138>
            syscall_set_errno(tf, E_DISK_OP);
            return;
        }
    }

    if ((f = file_alloc()) == 0 || (fd = fdalloc(f)) < 0) {
  10bdbb:	e8 40 f5 ff ff       	call   10b300 <file_alloc>
        if (f)
  10bdc0:	85 c0                	test   %eax,%eax
  10bdc2:	74 08                	je     10bdcc <sys_open+0x8c>
            file_close(f);
  10bdc4:	89 04 24             	mov    %eax,(%esp)
  10bdc7:	e8 14 f6 ff ff       	call   10b3e0 <file_close>
        inode_unlockput(ip);
  10bdcc:	89 1c 24             	mov    %ebx,(%esp)
  10bdcf:	e8 6c f0 ff ff       	call   10ae40 <inode_unlockput>
        syscall_set_retval1(tf, -1);
  10bdd4:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  10bdd9:	89 44 24 04          	mov    %eax,0x4(%esp)
  10bddd:	89 34 24             	mov    %esi,(%esp)
  10bde0:	e8 2b cf ff ff       	call   108d10 <syscall_set_retval1>
        syscall_set_errno(tf, E_DISK_OP);
  10bde5:	ba 0d 00 00 00       	mov    $0xd,%edx
  10bdea:	89 54 24 04          	mov    %edx,0x4(%esp)
  10bdee:	89 34 24             	mov    %esi,(%esp)
  10bdf1:	e8 0a cf ff ff       	call   108d00 <syscall_set_errno>
    f->off = 0;
    f->readable = !(omode & O_WRONLY);
    f->writable = (omode & O_WRONLY) || (omode & O_RDWR);
    syscall_set_retval1(tf, fd);
    syscall_set_errno(tf, E_SUCC);
}
  10bdf6:	8b 9c 24 90 00 00 00 	mov    0x90(%esp),%ebx
  10bdfd:	8b b4 24 94 00 00 00 	mov    0x94(%esp),%esi
  10be04:	8b bc 24 98 00 00 00 	mov    0x98(%esp),%edi
  10be0b:	81 c4 9c 00 00 00    	add    $0x9c,%esp
  10be11:	c3                   	ret
  10be12:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
        if ((ip = namei(path)) == 0) {
  10be18:	89 1c 24             	mov    %ebx,(%esp)
  10be1b:	89 c7                	mov    %eax,%edi
  10be1d:	e8 0e f4 ff ff       	call   10b230 <namei>
  10be22:	85 c0                	test   %eax,%eax
  10be24:	89 c3                	mov    %eax,%ebx
  10be26:	74 28                	je     10be50 <sys_open+0x110>
        inode_lock(ip);
  10be28:	89 04 24             	mov    %eax,(%esp)
  10be2b:	e8 e0 ec ff ff       	call   10ab10 <inode_lock>
        if (ip->type == T_DIR && omode != O_RDONLY) {
  10be30:	66 83 7b 10 01       	cmpw   $0x1,0x10(%ebx)
  10be35:	75 84                	jne    10bdbb <sys_open+0x7b>
  10be37:	85 ff                	test   %edi,%edi
  10be39:	75 91                	jne    10bdcc <sys_open+0x8c>
    if ((f = file_alloc()) == 0 || (fd = fdalloc(f)) < 0) {
  10be3b:	e8 c0 f4 ff ff       	call   10b300 <file_alloc>
        if (f)
  10be40:	85 c0                	test   %eax,%eax
  10be42:	75 80                	jne    10bdc4 <sys_open+0x84>
  10be44:	eb 86                	jmp    10bdcc <sys_open+0x8c>
  10be46:	66 90                	xchg   %ax,%ax
  10be48:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10be4f:	00 
            syscall_set_retval1(tf, -1);
  10be50:	89 34 24             	mov    %esi,(%esp)
  10be53:	b9 ff ff ff ff       	mov    $0xffffffff,%ecx
            syscall_set_errno(tf, E_NEXIST);
  10be58:	bb 1a 00 00 00       	mov    $0x1a,%ebx
            syscall_set_retval1(tf, -1);
  10be5d:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  10be61:	e8 aa ce ff ff       	call   108d10 <syscall_set_retval1>
            syscall_set_errno(tf, E_NEXIST);
  10be66:	89 5c 24 04          	mov    %ebx,0x4(%esp)
  10be6a:	89 34 24             	mov    %esi,(%esp)
  10be6d:	e8 8e ce ff ff       	call   108d00 <syscall_set_errno>
            return;
  10be72:	eb 82                	jmp    10bdf6 <sys_open+0xb6>
  10be74:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
            syscall_set_retval1(tf, -1);
  10be78:	89 34 24             	mov    %esi,(%esp)
  10be7b:	bf ff ff ff ff       	mov    $0xffffffff,%edi
  10be80:	89 7c 24 04          	mov    %edi,0x4(%esp)
  10be84:	e8 87 ce ff ff       	call   108d10 <syscall_set_retval1>
            syscall_set_errno(tf, E_CREATE);
  10be89:	b8 1b 00 00 00       	mov    $0x1b,%eax
  10be8e:	89 44 24 04          	mov    %eax,0x4(%esp)
  10be92:	89 34 24             	mov    %esi,(%esp)
  10be95:	e8 66 ce ff ff       	call   108d00 <syscall_set_errno>
            return;
  10be9a:	e9 57 ff ff ff       	jmp    10bdf6 <sys_open+0xb6>
  10be9f:	90                   	nop

0010bea0 <sys_mkdir>:

void sys_mkdir(tf_t *tf)
{
  10bea0:	81 ec 9c 00 00 00    	sub    $0x9c,%esp
  10bea6:	89 b4 24 94 00 00 00 	mov    %esi,0x94(%esp)
  10bead:	8b b4 24 a0 00 00 00 	mov    0xa0(%esp),%esi
  10beb4:	89 9c 24 90 00 00 00 	mov    %ebx,0x90(%esp)
    char path[128];
    struct inode *ip;

    pt_copyin(get_curid(), syscall_get_arg2(tf), path, 128);
  10bebb:	8d 5c 24 10          	lea    0x10(%esp),%ebx
{
  10bebf:	89 bc 24 98 00 00 00 	mov    %edi,0x98(%esp)
    pt_copyin(get_curid(), syscall_get_arg2(tf), path, 128);
  10bec6:	89 34 24             	mov    %esi,(%esp)
  10bec9:	e8 e2 cd ff ff       	call   108cb0 <syscall_get_arg2>
  10bece:	89 c7                	mov    %eax,%edi
  10bed0:	e8 2b c9 ff ff       	call   108800 <get_curid>
  10bed5:	b9 80 00 00 00       	mov    $0x80,%ecx
  10beda:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  10bede:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  10bee2:	89 7c 24 04          	mov    %edi,0x4(%esp)
  10bee6:	89 04 24             	mov    %eax,(%esp)
  10bee9:	e8 22 9b ff ff       	call   105a10 <pt_copyin>

    begin_trans();
  10beee:	e8 2d e3 ff ff       	call   10a220 <begin_trans>
    if ((ip = (struct inode *) create(path, T_DIR, 0, 0)) == 0) {
  10bef3:	ba 01 00 00 00       	mov    $0x1,%edx
  10bef8:	89 d8                	mov    %ebx,%eax
  10befa:	e8 f1 f7 ff ff       	call   10b6f0 <create.constprop.0>
  10beff:	85 c0                	test   %eax,%eax
  10bf01:	74 3d                	je     10bf40 <sys_mkdir+0xa0>
        commit_trans();
        syscall_set_errno(tf, E_DISK_OP);
        return;
    }
    inode_unlockput(ip);
  10bf03:	89 04 24             	mov    %eax,(%esp)
  10bf06:	e8 35 ef ff ff       	call   10ae40 <inode_unlockput>
    commit_trans();
  10bf0b:	e8 70 e3 ff ff       	call   10a280 <commit_trans>
    syscall_set_errno(tf, E_SUCC);
  10bf10:	31 c0                	xor    %eax,%eax
  10bf12:	89 44 24 04          	mov    %eax,0x4(%esp)
  10bf16:	89 34 24             	mov    %esi,(%esp)
  10bf19:	e8 e2 cd ff ff       	call   108d00 <syscall_set_errno>
}
  10bf1e:	8b 9c 24 90 00 00 00 	mov    0x90(%esp),%ebx
  10bf25:	8b b4 24 94 00 00 00 	mov    0x94(%esp),%esi
  10bf2c:	8b bc 24 98 00 00 00 	mov    0x98(%esp),%edi
  10bf33:	81 c4 9c 00 00 00    	add    $0x9c,%esp
  10bf39:	c3                   	ret
  10bf3a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
        commit_trans();
  10bf40:	e8 3b e3 ff ff       	call   10a280 <commit_trans>
        syscall_set_errno(tf, E_DISK_OP);
  10bf45:	ba 0d 00 00 00       	mov    $0xd,%edx
  10bf4a:	89 54 24 04          	mov    %edx,0x4(%esp)
  10bf4e:	89 34 24             	mov    %esi,(%esp)
  10bf51:	e8 aa cd ff ff       	call   108d00 <syscall_set_errno>
        return;
  10bf56:	eb c6                	jmp    10bf1e <sys_mkdir+0x7e>
  10bf58:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10bf5f:	00 

0010bf60 <sys_chdir>:

void sys_chdir(tf_t *tf)
{
  10bf60:	81 ec a0 00 00 00    	sub    $0xa0,%esp
  10bf66:	89 9c 24 90 00 00 00 	mov    %ebx,0x90(%esp)
    char path[128];
    struct inode *ip;
    int pid = get_curid();

    pt_copyin(get_curid(), syscall_get_arg2(tf), path, 128);
  10bf6d:	8d 5c 24 10          	lea    0x10(%esp),%ebx
{
  10bf71:	89 b4 24 94 00 00 00 	mov    %esi,0x94(%esp)
  10bf78:	8b b4 24 a4 00 00 00 	mov    0xa4(%esp),%esi
  10bf7f:	89 bc 24 98 00 00 00 	mov    %edi,0x98(%esp)
  10bf86:	89 ac 24 9c 00 00 00 	mov    %ebp,0x9c(%esp)
    int pid = get_curid();
  10bf8d:	e8 6e c8 ff ff       	call   108800 <get_curid>
    pt_copyin(get_curid(), syscall_get_arg2(tf), path, 128);
  10bf92:	89 34 24             	mov    %esi,(%esp)
    int pid = get_curid();
  10bf95:	89 c7                	mov    %eax,%edi
    pt_copyin(get_curid(), syscall_get_arg2(tf), path, 128);
  10bf97:	e8 14 cd ff ff       	call   108cb0 <syscall_get_arg2>
  10bf9c:	89 c5                	mov    %eax,%ebp
  10bf9e:	e8 5d c8 ff ff       	call   108800 <get_curid>
  10bfa3:	b9 80 00 00 00       	mov    $0x80,%ecx
  10bfa8:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  10bfac:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  10bfb0:	89 6c 24 04          	mov    %ebp,0x4(%esp)
  10bfb4:	89 04 24             	mov    %eax,(%esp)
  10bfb7:	e8 54 9a ff ff       	call   105a10 <pt_copyin>

    if ((ip = namei(path)) == 0) {
  10bfbc:	89 1c 24             	mov    %ebx,(%esp)
  10bfbf:	e8 6c f2 ff ff       	call   10b230 <namei>
  10bfc4:	85 c0                	test   %eax,%eax
  10bfc6:	74 19                	je     10bfe1 <sys_chdir+0x81>
        syscall_set_errno(tf, E_DISK_OP);
        return;
    }
    inode_lock(ip);
  10bfc8:	89 04 24             	mov    %eax,(%esp)
  10bfcb:	89 c3                	mov    %eax,%ebx
  10bfcd:	e8 3e eb ff ff       	call   10ab10 <inode_lock>
    if (ip->type != T_DIR) {
  10bfd2:	66 83 7b 10 01       	cmpw   $0x1,0x10(%ebx)
        inode_unlockput(ip);
  10bfd7:	89 1c 24             	mov    %ebx,(%esp)
    if (ip->type != T_DIR) {
  10bfda:	74 3c                	je     10c018 <sys_chdir+0xb8>
        inode_unlockput(ip);
  10bfdc:	e8 5f ee ff ff       	call   10ae40 <inode_unlockput>
        syscall_set_errno(tf, E_DISK_OP);
  10bfe1:	89 34 24             	mov    %esi,(%esp)
  10bfe4:	ba 0d 00 00 00       	mov    $0xd,%edx
  10bfe9:	89 54 24 04          	mov    %edx,0x4(%esp)
  10bfed:	e8 0e cd ff ff       	call   108d00 <syscall_set_errno>
    }
    inode_unlock(ip);
    inode_put(tcb_get_cwd(pid));
    tcb_set_cwd(pid, ip);
    syscall_set_errno(tf, E_SUCC);
}
  10bff2:	8b 9c 24 90 00 00 00 	mov    0x90(%esp),%ebx
  10bff9:	8b b4 24 94 00 00 00 	mov    0x94(%esp),%esi
  10c000:	8b bc 24 98 00 00 00 	mov    0x98(%esp),%edi
  10c007:	8b ac 24 9c 00 00 00 	mov    0x9c(%esp),%ebp
  10c00e:	81 c4 a0 00 00 00    	add    $0xa0,%esp
  10c014:	c3                   	ret
  10c015:	8d 76 00             	lea    0x0(%esi),%esi
    inode_unlock(ip);
  10c018:	e8 23 ec ff ff       	call   10ac40 <inode_unlock>
    inode_put(tcb_get_cwd(pid));
  10c01d:	89 3c 24             	mov    %edi,(%esp)
  10c020:	e8 1b c3 ff ff       	call   108340 <tcb_get_cwd>
  10c025:	89 04 24             	mov    %eax,(%esp)
  10c028:	e8 83 ec ff ff       	call   10acb0 <inode_put>
    tcb_set_cwd(pid, ip);
  10c02d:	89 5c 24 04          	mov    %ebx,0x4(%esp)
  10c031:	89 3c 24             	mov    %edi,(%esp)
  10c034:	e8 17 c3 ff ff       	call   108350 <tcb_set_cwd>
    syscall_set_errno(tf, E_SUCC);
  10c039:	31 c0                	xor    %eax,%eax
  10c03b:	89 44 24 04          	mov    %eax,0x4(%esp)
  10c03f:	89 34 24             	mov    %esi,(%esp)
  10c042:	e8 b9 cc ff ff       	call   108d00 <syscall_set_errno>
  10c047:	eb a9                	jmp    10bff2 <sys_chdir+0x92>
  10c049:	66 90                	xchg   %ax,%ax
  10c04b:	66 90                	xchg   %ax,%ax
  10c04d:	66 90                	xchg   %ax,%ax
  10c04f:	90                   	nop

0010c050 <__udivdi3>:
  10c050:	f3 0f 1e fb          	endbr32
  10c054:	55                   	push   %ebp
  10c055:	89 e5                	mov    %esp,%ebp
  10c057:	57                   	push   %edi
  10c058:	56                   	push   %esi
  10c059:	53                   	push   %ebx
  10c05a:	83 ec 1c             	sub    $0x1c,%esp
  10c05d:	8b 75 08             	mov    0x8(%ebp),%esi
  10c060:	8b 45 14             	mov    0x14(%ebp),%eax
  10c063:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  10c066:	8b 7d 10             	mov    0x10(%ebp),%edi
  10c069:	89 75 e4             	mov    %esi,-0x1c(%ebp)
  10c06c:	85 c0                	test   %eax,%eax
  10c06e:	75 20                	jne    10c090 <__udivdi3+0x40>
  10c070:	39 fb                	cmp    %edi,%ebx
  10c072:	73 54                	jae    10c0c8 <__udivdi3+0x78>
  10c074:	89 f0                	mov    %esi,%eax
  10c076:	31 f6                	xor    %esi,%esi
  10c078:	89 da                	mov    %ebx,%edx
  10c07a:	f7 f7                	div    %edi
  10c07c:	89 f2                	mov    %esi,%edx
  10c07e:	83 c4 1c             	add    $0x1c,%esp
  10c081:	5b                   	pop    %ebx
  10c082:	5e                   	pop    %esi
  10c083:	5f                   	pop    %edi
  10c084:	5d                   	pop    %ebp
  10c085:	c3                   	ret
  10c086:	66 90                	xchg   %ax,%ax
  10c088:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10c08f:	00 
  10c090:	39 c3                	cmp    %eax,%ebx
  10c092:	73 14                	jae    10c0a8 <__udivdi3+0x58>
  10c094:	31 f6                	xor    %esi,%esi
  10c096:	31 c0                	xor    %eax,%eax
  10c098:	89 f2                	mov    %esi,%edx
  10c09a:	83 c4 1c             	add    $0x1c,%esp
  10c09d:	5b                   	pop    %ebx
  10c09e:	5e                   	pop    %esi
  10c09f:	5f                   	pop    %edi
  10c0a0:	5d                   	pop    %ebp
  10c0a1:	c3                   	ret
  10c0a2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  10c0a8:	0f bd f0             	bsr    %eax,%esi
  10c0ab:	83 f6 1f             	xor    $0x1f,%esi
  10c0ae:	75 40                	jne    10c0f0 <__udivdi3+0xa0>
  10c0b0:	39 d8                	cmp    %ebx,%eax
  10c0b2:	72 07                	jb     10c0bb <__udivdi3+0x6b>
  10c0b4:	31 c0                	xor    %eax,%eax
  10c0b6:	39 7d e4             	cmp    %edi,-0x1c(%ebp)
  10c0b9:	72 dd                	jb     10c098 <__udivdi3+0x48>
  10c0bb:	b8 01 00 00 00       	mov    $0x1,%eax
  10c0c0:	eb d6                	jmp    10c098 <__udivdi3+0x48>
  10c0c2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  10c0c8:	89 f9                	mov    %edi,%ecx
  10c0ca:	85 ff                	test   %edi,%edi
  10c0cc:	75 0b                	jne    10c0d9 <__udivdi3+0x89>
  10c0ce:	b8 01 00 00 00       	mov    $0x1,%eax
  10c0d3:	31 d2                	xor    %edx,%edx
  10c0d5:	f7 f7                	div    %edi
  10c0d7:	89 c1                	mov    %eax,%ecx
  10c0d9:	31 d2                	xor    %edx,%edx
  10c0db:	89 d8                	mov    %ebx,%eax
  10c0dd:	f7 f1                	div    %ecx
  10c0df:	89 c6                	mov    %eax,%esi
  10c0e1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  10c0e4:	f7 f1                	div    %ecx
  10c0e6:	89 f2                	mov    %esi,%edx
  10c0e8:	83 c4 1c             	add    $0x1c,%esp
  10c0eb:	5b                   	pop    %ebx
  10c0ec:	5e                   	pop    %esi
  10c0ed:	5f                   	pop    %edi
  10c0ee:	5d                   	pop    %ebp
  10c0ef:	c3                   	ret
  10c0f0:	89 f1                	mov    %esi,%ecx
  10c0f2:	ba 20 00 00 00       	mov    $0x20,%edx
  10c0f7:	29 f2                	sub    %esi,%edx
  10c0f9:	d3 e0                	shl    %cl,%eax
  10c0fb:	89 45 e0             	mov    %eax,-0x20(%ebp)
  10c0fe:	89 d1                	mov    %edx,%ecx
  10c100:	89 f8                	mov    %edi,%eax
  10c102:	d3 e8                	shr    %cl,%eax
  10c104:	8b 4d e0             	mov    -0x20(%ebp),%ecx
  10c107:	09 c1                	or     %eax,%ecx
  10c109:	89 d8                	mov    %ebx,%eax
  10c10b:	89 4d e0             	mov    %ecx,-0x20(%ebp)
  10c10e:	89 f1                	mov    %esi,%ecx
  10c110:	d3 e7                	shl    %cl,%edi
  10c112:	89 d1                	mov    %edx,%ecx
  10c114:	d3 e8                	shr    %cl,%eax
  10c116:	89 f1                	mov    %esi,%ecx
  10c118:	89 7d dc             	mov    %edi,-0x24(%ebp)
  10c11b:	89 45 d8             	mov    %eax,-0x28(%ebp)
  10c11e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  10c121:	d3 e3                	shl    %cl,%ebx
  10c123:	89 d1                	mov    %edx,%ecx
  10c125:	8b 55 d8             	mov    -0x28(%ebp),%edx
  10c128:	d3 e8                	shr    %cl,%eax
  10c12a:	09 d8                	or     %ebx,%eax
  10c12c:	f7 75 e0             	divl   -0x20(%ebp)
  10c12f:	89 d3                	mov    %edx,%ebx
  10c131:	89 c7                	mov    %eax,%edi
  10c133:	f7 65 dc             	mull   -0x24(%ebp)
  10c136:	89 45 e0             	mov    %eax,-0x20(%ebp)
  10c139:	39 d3                	cmp    %edx,%ebx
  10c13b:	72 23                	jb     10c160 <__udivdi3+0x110>
  10c13d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  10c140:	89 f1                	mov    %esi,%ecx
  10c142:	d3 e0                	shl    %cl,%eax
  10c144:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  10c147:	73 04                	jae    10c14d <__udivdi3+0xfd>
  10c149:	39 d3                	cmp    %edx,%ebx
  10c14b:	74 13                	je     10c160 <__udivdi3+0x110>
  10c14d:	89 f8                	mov    %edi,%eax
  10c14f:	31 f6                	xor    %esi,%esi
  10c151:	e9 42 ff ff ff       	jmp    10c098 <__udivdi3+0x48>
  10c156:	66 90                	xchg   %ax,%ax
  10c158:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10c15f:	00 
  10c160:	8d 47 ff             	lea    -0x1(%edi),%eax
  10c163:	31 f6                	xor    %esi,%esi
  10c165:	e9 2e ff ff ff       	jmp    10c098 <__udivdi3+0x48>
  10c16a:	66 90                	xchg   %ax,%ax
  10c16c:	66 90                	xchg   %ax,%ax
  10c16e:	66 90                	xchg   %ax,%ax

0010c170 <__umoddi3>:
  10c170:	f3 0f 1e fb          	endbr32
  10c174:	55                   	push   %ebp
  10c175:	89 e5                	mov    %esp,%ebp
  10c177:	57                   	push   %edi
  10c178:	56                   	push   %esi
  10c179:	53                   	push   %ebx
  10c17a:	83 ec 2c             	sub    $0x2c,%esp
  10c17d:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  10c180:	8b 45 14             	mov    0x14(%ebp),%eax
  10c183:	8b 75 08             	mov    0x8(%ebp),%esi
  10c186:	8b 7d 10             	mov    0x10(%ebp),%edi
  10c189:	89 da                	mov    %ebx,%edx
  10c18b:	85 c0                	test   %eax,%eax
  10c18d:	75 19                	jne    10c1a8 <__umoddi3+0x38>
  10c18f:	39 fb                	cmp    %edi,%ebx
  10c191:	73 5d                	jae    10c1f0 <__umoddi3+0x80>
  10c193:	89 f0                	mov    %esi,%eax
  10c195:	f7 f7                	div    %edi
  10c197:	89 d0                	mov    %edx,%eax
  10c199:	31 d2                	xor    %edx,%edx
  10c19b:	83 c4 2c             	add    $0x2c,%esp
  10c19e:	5b                   	pop    %ebx
  10c19f:	5e                   	pop    %esi
  10c1a0:	5f                   	pop    %edi
  10c1a1:	5d                   	pop    %ebp
  10c1a2:	c3                   	ret
  10c1a3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  10c1a8:	89 75 e0             	mov    %esi,-0x20(%ebp)
  10c1ab:	39 c3                	cmp    %eax,%ebx
  10c1ad:	73 11                	jae    10c1c0 <__umoddi3+0x50>
  10c1af:	89 f0                	mov    %esi,%eax
  10c1b1:	83 c4 2c             	add    $0x2c,%esp
  10c1b4:	5b                   	pop    %ebx
  10c1b5:	5e                   	pop    %esi
  10c1b6:	5f                   	pop    %edi
  10c1b7:	5d                   	pop    %ebp
  10c1b8:	c3                   	ret
  10c1b9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  10c1c0:	0f bd c8             	bsr    %eax,%ecx
  10c1c3:	83 f1 1f             	xor    $0x1f,%ecx
  10c1c6:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  10c1c9:	75 45                	jne    10c210 <__umoddi3+0xa0>
  10c1cb:	39 d8                	cmp    %ebx,%eax
  10c1cd:	0f 82 d5 00 00 00    	jb     10c2a8 <__umoddi3+0x138>
  10c1d3:	39 fe                	cmp    %edi,%esi
  10c1d5:	0f 83 cd 00 00 00    	jae    10c2a8 <__umoddi3+0x138>
  10c1db:	8b 45 e0             	mov    -0x20(%ebp),%eax
  10c1de:	83 c4 2c             	add    $0x2c,%esp
  10c1e1:	5b                   	pop    %ebx
  10c1e2:	5e                   	pop    %esi
  10c1e3:	5f                   	pop    %edi
  10c1e4:	5d                   	pop    %ebp
  10c1e5:	c3                   	ret
  10c1e6:	66 90                	xchg   %ax,%ax
  10c1e8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10c1ef:	00 
  10c1f0:	89 f9                	mov    %edi,%ecx
  10c1f2:	85 ff                	test   %edi,%edi
  10c1f4:	75 0b                	jne    10c201 <__umoddi3+0x91>
  10c1f6:	b8 01 00 00 00       	mov    $0x1,%eax
  10c1fb:	31 d2                	xor    %edx,%edx
  10c1fd:	f7 f7                	div    %edi
  10c1ff:	89 c1                	mov    %eax,%ecx
  10c201:	89 d8                	mov    %ebx,%eax
  10c203:	31 d2                	xor    %edx,%edx
  10c205:	f7 f1                	div    %ecx
  10c207:	89 f0                	mov    %esi,%eax
  10c209:	f7 f1                	div    %ecx
  10c20b:	eb 8a                	jmp    10c197 <__umoddi3+0x27>
  10c20d:	8d 76 00             	lea    0x0(%esi),%esi
  10c210:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  10c214:	ba 20 00 00 00       	mov    $0x20,%edx
  10c219:	2b 55 e4             	sub    -0x1c(%ebp),%edx
  10c21c:	89 55 e0             	mov    %edx,-0x20(%ebp)
  10c21f:	d3 e0                	shl    %cl,%eax
  10c221:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
  10c225:	89 45 dc             	mov    %eax,-0x24(%ebp)
  10c228:	89 f8                	mov    %edi,%eax
  10c22a:	8b 55 dc             	mov    -0x24(%ebp),%edx
  10c22d:	d3 e8                	shr    %cl,%eax
  10c22f:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  10c233:	09 c2                	or     %eax,%edx
  10c235:	d3 e7                	shl    %cl,%edi
  10c237:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
  10c23b:	89 55 dc             	mov    %edx,-0x24(%ebp)
  10c23e:	89 da                	mov    %ebx,%edx
  10c240:	89 7d d8             	mov    %edi,-0x28(%ebp)
  10c243:	89 f7                	mov    %esi,%edi
  10c245:	d3 ea                	shr    %cl,%edx
  10c247:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  10c24b:	d3 e3                	shl    %cl,%ebx
  10c24d:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
  10c251:	d3 ef                	shr    %cl,%edi
  10c253:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  10c257:	89 f8                	mov    %edi,%eax
  10c259:	d3 e6                	shl    %cl,%esi
  10c25b:	09 d8                	or     %ebx,%eax
  10c25d:	f7 75 dc             	divl   -0x24(%ebp)
  10c260:	89 d3                	mov    %edx,%ebx
  10c262:	89 75 d4             	mov    %esi,-0x2c(%ebp)
  10c265:	89 f7                	mov    %esi,%edi
  10c267:	f7 65 d8             	mull   -0x28(%ebp)
  10c26a:	89 c6                	mov    %eax,%esi
  10c26c:	89 d1                	mov    %edx,%ecx
  10c26e:	39 d3                	cmp    %edx,%ebx
  10c270:	72 06                	jb     10c278 <__umoddi3+0x108>
  10c272:	75 0e                	jne    10c282 <__umoddi3+0x112>
  10c274:	39 c7                	cmp    %eax,%edi
  10c276:	73 0a                	jae    10c282 <__umoddi3+0x112>
  10c278:	2b 45 d8             	sub    -0x28(%ebp),%eax
  10c27b:	1b 55 dc             	sbb    -0x24(%ebp),%edx
  10c27e:	89 d1                	mov    %edx,%ecx
  10c280:	89 c6                	mov    %eax,%esi
  10c282:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  10c285:	29 f0                	sub    %esi,%eax
  10c287:	19 cb                	sbb    %ecx,%ebx
  10c289:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
  10c28d:	89 da                	mov    %ebx,%edx
  10c28f:	d3 e2                	shl    %cl,%edx
  10c291:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  10c295:	d3 e8                	shr    %cl,%eax
  10c297:	d3 eb                	shr    %cl,%ebx
  10c299:	09 d0                	or     %edx,%eax
  10c29b:	89 da                	mov    %ebx,%edx
  10c29d:	83 c4 2c             	add    $0x2c,%esp
  10c2a0:	5b                   	pop    %ebx
  10c2a1:	5e                   	pop    %esi
  10c2a2:	5f                   	pop    %edi
  10c2a3:	5d                   	pop    %ebp
  10c2a4:	c3                   	ret
  10c2a5:	8d 76 00             	lea    0x0(%esi),%esi
  10c2a8:	89 da                	mov    %ebx,%edx
  10c2aa:	29 fe                	sub    %edi,%esi
  10c2ac:	19 c2                	sbb    %eax,%edx
  10c2ae:	89 75 e0             	mov    %esi,-0x20(%ebp)
  10c2b1:	e9 25 ff ff ff       	jmp    10c1db <__umoddi3+0x6b>
