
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
  10000b:	a3 78 06 15 00       	mov    %eax,0x150678
  100010:	80 7c 24 10 00       	cmpb   $0x0,0x10(%esp)
  100015:	74 0a                	je     100021 <pmmap_init.cold+0x21>
  100017:	c7 05 7c 06 15 00 80 	movl   $0x80,0x15067c
  10001e:	00 00 00 
        KERN_PANIC("More than 128 E820 entries.\n");
  100021:	c7 44 24 08 82 be 10 	movl   $0x10be82,0x8(%esp)
  100028:	00 
  100029:	c7 44 24 04 3c 00 00 	movl   $0x3c,0x4(%esp)
  100030:	00 
  100031:	c7 04 24 9f be 10 00 	movl   $0x10be9f,(%esp)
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
  100089:	c7 04 24 80 bd 10 00 	movl   $0x10bd80,(%esp)
        addr_6845 = MONO_BASE;
  100090:	b8 b4 03 00 00       	mov    $0x3b4,%eax
        cp = (uint16_t *) MONO_BUF;
  100095:	be 00 00 0b 00       	mov    $0xb0000,%esi
        addr_6845 = MONO_BASE;
  10009a:	a3 0c 00 15 00       	mov    %eax,0x15000c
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
  1000b6:	a1 0c 00 15 00       	mov    0x15000c,%eax
  1000bb:	89 04 24             	mov    %eax,(%esp)
  1000be:	e8 dd 55 00 00       	call   1056a0 <outb>
    pos = inb(addr_6845 + 1) << 8;
  1000c3:	a1 0c 00 15 00       	mov    0x15000c,%eax
  1000c8:	40                   	inc    %eax
  1000c9:	89 04 24             	mov    %eax,(%esp)
  1000cc:	e8 9f 55 00 00       	call   105670 <inb>
    outb(addr_6845, 15);
  1000d1:	ba 0f 00 00 00       	mov    $0xf,%edx
  1000d6:	89 54 24 04          	mov    %edx,0x4(%esp)
    pos = inb(addr_6845 + 1) << 8;
  1000da:	0f b6 d8             	movzbl %al,%ebx
    outb(addr_6845, 15);
  1000dd:	a1 0c 00 15 00       	mov    0x15000c,%eax
    pos = inb(addr_6845 + 1) << 8;
  1000e2:	c1 e3 08             	shl    $0x8,%ebx
    outb(addr_6845, 15);
  1000e5:	89 04 24             	mov    %eax,(%esp)
  1000e8:	e8 b3 55 00 00       	call   1056a0 <outb>
    pos |= inb(addr_6845 + 1);
  1000ed:	a1 0c 00 15 00       	mov    0x15000c,%eax
  1000f2:	8d 50 01             	lea    0x1(%eax),%edx
  1000f5:	89 14 24             	mov    %edx,(%esp)
  1000f8:	e8 73 55 00 00       	call   105670 <inb>

    terminal.crt_buf = (uint16_t *) cp;
    terminal.crt_pos = pos;
    terminal.active_console = 0;
  1000fd:	31 c9                	xor    %ecx,%ecx
    terminal.crt_buf = (uint16_t *) cp;
  1000ff:	89 35 00 00 15 00    	mov    %esi,0x150000
    terminal.active_console = 0;
  100105:	89 0d 08 00 15 00    	mov    %ecx,0x150008
    pos |= inb(addr_6845 + 1);
  10010b:	0f b6 c0             	movzbl %al,%eax
  10010e:	09 d8                	or     %ebx,%eax
    terminal.crt_pos = pos;
  100110:	66 a3 04 00 15 00    	mov    %ax,0x150004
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
  10013a:	c7 04 24 80 bd 10 00 	movl   $0x10bd80,(%esp)
        addr_6845 = CGA_BASE;
  100141:	89 1d 0c 00 15 00    	mov    %ebx,0x15000c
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
  1001d7:	0f b7 15 04 00 15 00 	movzwl 0x150004,%edx
  1001de:	81 fa cf 07 00 00    	cmp    $0x7cf,%edx
  1001e4:	0f 87 96 00 00 00    	ja     100280 <video_putc+0x120>
            terminal.crt_buf[i] = 0x0700 | ' ';
        terminal.crt_pos -= CRT_COLS;
    }

    /* move that little blinky thing */
    outb(addr_6845, 14);
  1001ea:	b8 0e 00 00 00       	mov    $0xe,%eax
  1001ef:	89 44 24 04          	mov    %eax,0x4(%esp)
  1001f3:	a1 0c 00 15 00       	mov    0x15000c,%eax
  1001f8:	89 04 24             	mov    %eax,(%esp)
  1001fb:	e8 a0 54 00 00       	call   1056a0 <outb>
    outb(addr_6845 + 1, terminal.crt_pos >> 8);
  100200:	0f b6 05 05 00 15 00 	movzbl 0x150005,%eax
  100207:	89 44 24 04          	mov    %eax,0x4(%esp)
  10020b:	a1 0c 00 15 00       	mov    0x15000c,%eax
  100210:	40                   	inc    %eax
  100211:	89 04 24             	mov    %eax,(%esp)
  100214:	e8 87 54 00 00       	call   1056a0 <outb>
    outb(addr_6845, 15);
  100219:	a1 0c 00 15 00       	mov    0x15000c,%eax
  10021e:	ba 0f 00 00 00       	mov    $0xf,%edx
  100223:	89 54 24 04          	mov    %edx,0x4(%esp)
  100227:	89 04 24             	mov    %eax,(%esp)
  10022a:	e8 71 54 00 00       	call   1056a0 <outb>
    outb(addr_6845 + 1, terminal.crt_pos);
  10022f:	0f b6 05 04 00 15 00 	movzbl 0x150004,%eax
  100236:	89 44 24 04          	mov    %eax,0x4(%esp)
  10023a:	a1 0c 00 15 00       	mov    0x15000c,%eax
  10023f:	40                   	inc    %eax
  100240:	89 04 24             	mov    %eax,(%esp)
  100243:	e8 58 54 00 00       	call   1056a0 <outb>
}
  100248:	83 c4 10             	add    $0x10,%esp
  10024b:	c3                   	ret
        if (terminal.crt_pos > 0) {
  10024c:	0f b7 15 04 00 15 00 	movzwl 0x150004,%edx
  100253:	85 d2                	test   %edx,%edx
  100255:	74 93                	je     1001ea <video_putc+0x8a>
            terminal.crt_buf[terminal.crt_pos] = (c & ~0xff) | ' ';
  100257:	8b 0d 00 00 15 00    	mov    0x150000,%ecx
            terminal.crt_pos--;
  10025d:	4a                   	dec    %edx
            terminal.crt_buf[terminal.crt_pos] = (c & ~0xff) | ' ';
  10025e:	25 00 ff ff ff       	and    $0xffffff00,%eax
            terminal.crt_pos--;
  100263:	0f b7 d2             	movzwl %dx,%edx
            terminal.crt_buf[terminal.crt_pos] = (c & ~0xff) | ' ';
  100266:	83 c8 20             	or     $0x20,%eax
            terminal.crt_pos--;
  100269:	66 89 15 04 00 15 00 	mov    %dx,0x150004
    if (terminal.crt_pos >= CRT_SIZE) {
  100270:	81 fa cf 07 00 00    	cmp    $0x7cf,%edx
            terminal.crt_buf[terminal.crt_pos] = (c & ~0xff) | ' ';
  100276:	66 89 04 51          	mov    %ax,(%ecx,%edx,2)
    if (terminal.crt_pos >= CRT_SIZE) {
  10027a:	0f 86 6a ff ff ff    	jbe    1001ea <video_putc+0x8a>
        memmove(terminal.crt_buf, terminal.crt_buf + CRT_COLS,
  100280:	a1 00 00 15 00       	mov    0x150000,%eax
  100285:	b9 00 0f 00 00       	mov    $0xf00,%ecx
  10028a:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  10028e:	89 04 24             	mov    %eax,(%esp)
  100291:	8d 90 a0 00 00 00    	lea    0xa0(%eax),%edx
  100297:	89 54 24 04          	mov    %edx,0x4(%esp)
  10029b:	e8 e0 41 00 00       	call   104480 <memmove>
        for (i = CRT_SIZE - CRT_COLS; i < CRT_SIZE; i++)
  1002a0:	8b 15 00 00 15 00    	mov    0x150000,%edx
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
  1002d2:	66 83 2d 04 00 15 00 	subw   $0x50,0x150004
  1002d9:	50 
  1002da:	e9 0b ff ff ff       	jmp    1001ea <video_putc+0x8a>
  1002df:	90                   	nop
    switch (c & 0xff) {
  1002e0:	83 fa 0d             	cmp    $0xd,%edx
  1002e3:	75 26                	jne    10030b <video_putc+0x1ab>
        if (terminal.crt_pos > 0) {
  1002e5:	0f b7 15 04 00 15 00 	movzwl 0x150004,%edx
        terminal.crt_pos -= (terminal.crt_pos % CRT_COLS);
  1002ec:	b8 cd cc cc cc       	mov    $0xcccccccd,%eax
  1002f1:	f7 e2                	mul    %edx
  1002f3:	c1 ea 06             	shr    $0x6,%edx
  1002f6:	8d 14 92             	lea    (%edx,%edx,4),%edx
  1002f9:	c1 e2 04             	shl    $0x4,%edx
  1002fc:	0f b7 d2             	movzwl %dx,%edx
  1002ff:	66 89 15 04 00 15 00 	mov    %dx,0x150004
        break;
  100306:	e9 d3 fe ff ff       	jmp    1001de <video_putc+0x7e>
  10030b:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
        terminal.crt_buf[terminal.crt_pos++] = c;  /* write the character */
  10030f:	0f b7 0d 04 00 15 00 	movzwl 0x150004,%ecx
  100316:	8b 1d 00 00 15 00    	mov    0x150000,%ebx
  10031c:	8d 51 01             	lea    0x1(%ecx),%edx
  10031f:	66 89 04 4b          	mov    %ax,(%ebx,%ecx,2)
  100323:	0f b7 d2             	movzwl %dx,%edx
  100326:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
  10032a:	66 89 15 04 00 15 00 	mov    %dx,0x150004
        break;
  100331:	e9 a8 fe ff ff       	jmp    1001de <video_putc+0x7e>
        terminal.crt_pos += CRT_COLS;
  100336:	8b 15 04 00 15 00    	mov    0x150004,%edx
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
  100360:	66 a3 04 00 15 00    	mov    %ax,0x150004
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
  100370:	a1 00 00 15 00       	mov    0x150000,%eax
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
  1003b2:	c7 04 24 20 00 15 00 	movl   $0x150020,(%esp)
  1003b9:	e8 82 40 00 00       	call   104440 <memset>
    serial_init();
  1003be:	e8 8d 03 00 00       	call   100750 <serial_init>
    video_init();
  1003c3:	e8 98 fc ff ff       	call   100060 <video_init>
    spinlock_init(&cons_lk);
  1003c8:	c7 04 24 28 02 15 00 	movl   $0x150228,(%esp)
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
  1003e7:	c7 04 24 28 02 15 00 	movl   $0x150228,(%esp)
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
  100402:	8b 0d 24 02 15 00    	mov    0x150224,%ecx
  100408:	88 81 20 00 15 00    	mov    %al,0x150020(%ecx)
  10040e:	8d 51 01             	lea    0x1(%ecx),%edx
            cons.wpos = 0;
  100411:	81 f9 ff 01 00 00    	cmp    $0x1ff,%ecx
  100417:	0f 44 d6             	cmove  %esi,%edx
  10041a:	89 15 24 02 15 00    	mov    %edx,0x150224
    while ((c = (*proc)()) != -1) {
  100420:	ff d3                	call   *%ebx
  100422:	83 f8 ff             	cmp    $0xffffffff,%eax
  100425:	75 d7                	jne    1003fe <cons_intr+0x1e>
    }
    spinlock_release(&cons_lk);
  100427:	b8 28 02 15 00       	mov    $0x150228,%eax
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
  10044d:	c7 04 24 28 02 15 00 	movl   $0x150228,(%esp)
  100454:	e8 47 5c 00 00       	call   1060a0 <spinlock_acquire>

    // grab the next character from the input buffer.
    if (cons.rpos != cons.wpos) {
  100459:	8b 15 20 02 15 00    	mov    0x150220,%edx
  10045f:	3b 15 24 02 15 00    	cmp    0x150224,%edx
  100465:	74 39                	je     1004a0 <cons_getc+0x60>
        c = cons.buf[cons.rpos++];
  100467:	0f b6 82 20 00 15 00 	movzbl 0x150020(%edx),%eax
  10046e:	8d 4a 01             	lea    0x1(%edx),%ecx
        if (cons.rpos == CONSOLE_BUFFER_SIZE)
            cons.rpos = 0;
  100471:	81 fa ff 01 00 00    	cmp    $0x1ff,%edx
        spinlock_release(&cons_lk);
  100477:	c7 04 24 28 02 15 00 	movl   $0x150228,(%esp)
            cons.rpos = 0;
  10047e:	ba 00 00 00 00       	mov    $0x0,%edx
  100483:	0f 44 ca             	cmove  %edx,%ecx
  100486:	89 0d 20 02 15 00    	mov    %ecx,0x150220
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
  1004a0:	c7 04 24 28 02 15 00 	movl   $0x150228,(%esp)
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
  100541:	c7 04 24 8e bd 10 00 	movl   $0x10bd8e,(%esp)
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
  10059a:	88 83 3f 02 15 00    	mov    %al,0x15023f(%ebx)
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
  1005c8:	b8 40 02 15 00       	mov    $0x150240,%eax
            linebuf[i] = 0;
  1005cd:	c6 83 40 02 15 00 00 	movb   $0x0,0x150240(%ebx)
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
  1005fe:	c7 04 24 91 bd 10 00 	movl   $0x10bd91,(%esp)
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
  100650:	80 3d 40 06 15 00 00 	cmpb   $0x0,0x150640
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
  100680:	80 3d 40 06 15 00 00 	cmpb   $0x0,0x150640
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
  1007f5:	0f 95 05 40 06 15 00 	setne  0x150640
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
  100820:	80 3d 40 06 15 00 00 	cmpb   $0x0,0x150640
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
  100848:	80 3d 40 06 15 00 00 	cmpb   $0x0,0x150640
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
  100893:	8b 0d 44 06 15 00    	mov    0x150644,%ecx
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
  1008ae:	0f b6 90 a0 cb 10 00 	movzbl 0x10cba0(%eax),%edx
  1008b5:	09 ca                	or     %ecx,%edx
    shift ^= togglecode[data];
  1008b7:	0f b6 88 a0 ca 10 00 	movzbl 0x10caa0(%eax),%ecx
  1008be:	31 ca                	xor    %ecx,%edx
  1008c0:	89 15 44 06 15 00    	mov    %edx,0x150644

    c = charcode[shift & (CTL | SHIFT)][data];
  1008c6:	89 d1                	mov    %edx,%ecx
  1008c8:	83 e1 03             	and    $0x3,%ecx
    if (shift & CAPSLOCK) {
  1008cb:	f6 c2 08             	test   $0x8,%dl
    c = charcode[shift & (CTL | SHIFT)][data];
  1008ce:	8b 0c 8d 80 ca 10 00 	mov    0x10ca80(,%ecx,4),%ecx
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
  10090b:	89 0d 44 06 15 00    	mov    %ecx,0x150644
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
  10092a:	0f b6 80 a0 cb 10 00 	movzbl 0x10cba0(%eax),%eax
  100931:	0c 40                	or     $0x40,%al
  100933:	0f b6 c0             	movzbl %al,%eax
  100936:	f7 d0                	not    %eax
  100938:	21 c8                	and    %ecx,%eax
        return 0;
  10093a:	31 c9                	xor    %ecx,%ecx
        shift &= ~(shiftcode[data] | E0ESC);
  10093c:	a3 44 06 15 00       	mov    %eax,0x150644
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
  100968:	c7 04 24 a1 bd 10 00 	movl   $0x10bda1,(%esp)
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
  1009f6:	c7 04 24 ad bd 10 00 	movl   $0x10bdad,(%esp)
  1009fd:	e8 9e 3d 00 00       	call   1047a0 <debug_info>
    KERN_INFO("[BSP KERN] devinit mbi_addr: %d\n", mbi_addr);
  100a02:	89 5c 24 04          	mov    %ebx,0x4(%esp)
  100a06:	c7 04 24 a0 cc 10 00 	movl   $0x10cca0,(%esp)
  100a0d:	e8 8e 3d 00 00       	call   1047a0 <debug_info>

    /* pcpu init codes */
    pcpu_init();
  100a12:	e8 59 5a 00 00       	call   106470 <pcpu_init>
    KERN_INFO("[BSP KERN] PCPU initialized\n");
  100a17:	c7 04 24 cb bd 10 00 	movl   $0x10bdcb,(%esp)
  100a1e:	e8 7d 3d 00 00       	call   1047a0 <debug_info>

    tsc_init();
  100a23:	e8 68 11 00 00       	call   101b90 <tsc_init>
    KERN_INFO("[BSP KERN] TSC initialized\n");
  100a28:	c7 04 24 e8 bd 10 00 	movl   $0x10bde8,(%esp)
  100a2f:	e8 6c 3d 00 00       	call   1047a0 <debug_info>

    intr_init();
  100a34:	e8 37 06 00 00       	call   101070 <intr_init>
    KERN_INFO("[BSP KERN] INTR initialized\n");
  100a39:	c7 04 24 04 be 10 00 	movl   $0x10be04,(%esp)
  100a40:	e8 5b 3d 00 00       	call   1047a0 <debug_info>

    trap_init(0);
  100a45:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
  100a4c:	e8 0f 8c 00 00       	call   109660 <trap_init>

    pmmap_init(mbi_addr);
  100a51:	89 1c 24             	mov    %ebx,(%esp)
  100a54:	e8 67 01 00 00       	call   100bc0 <pmmap_init>

    bufcache_init();  // buffer cache
  100a59:	e8 72 8e 00 00       	call   1098d0 <bufcache_init>
    file_init();      // file table
  100a5e:	e8 3d a3 00 00       	call   10ada0 <file_init>
    inode_init();     // inode cache
  100a63:	e8 98 98 00 00       	call   10a300 <inode_init>
    ide_init();
  100a68:	e8 83 34 00 00       	call   103ef0 <ide_init>
    KERN_INFO("[BSP KERN] IDE disk driver initialized\n");
}
  100a6d:	8b 5c 24 08          	mov    0x8(%esp),%ebx
    KERN_INFO("[BSP KERN] IDE disk driver initialized\n");
  100a71:	b8 c4 cc 10 00       	mov    $0x10ccc4,%eax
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
  100ad0:	c7 04 24 5c be 10 00 	movl   $0x10be5c,(%esp)
  100ad7:	89 44 24 04          	mov    %eax,0x4(%esp)
  100adb:	e8 c0 3c 00 00       	call   1047a0 <debug_info>

    intr_init();
  100ae0:	e8 8b 05 00 00       	call   101070 <intr_init>
    KERN_INFO("[AP%d KERN] INTR initialized.\n", ks->cpu_idx);
  100ae5:	8b 83 1c 01 00 00    	mov    0x11c(%ebx),%eax
  100aeb:	c7 04 24 10 cd 10 00 	movl   $0x10cd10,(%esp)
  100af2:	89 44 24 04          	mov    %eax,0x4(%esp)
  100af6:	e8 a5 3c 00 00       	call   1047a0 <debug_info>

    trap_init(ks->cpu_idx);
  100afb:	8b 83 1c 01 00 00    	mov    0x11c(%ebx),%eax
  100b01:	89 04 24             	mov    %eax,(%esp)
  100b04:	e8 57 8b 00 00       	call   109660 <trap_init>

    paging_init_ap();
}
  100b09:	8b 5c 24 10          	mov    0x10(%esp),%ebx
  100b0d:	83 c4 14             	add    $0x14,%esp
    paging_init_ap();
  100b10:	e9 1b 6f 00 00       	jmp    107a30 <paging_init_ap>
  100b15:	8d 76 00             	lea    0x0(%esi),%esi
    KERN_ASSERT(ks != NULL);
  100b18:	c7 04 24 49 be 10 00 	movl   $0x10be49,(%esp)
  100b1f:	b8 21 be 10 00       	mov    $0x10be21,%eax
  100b24:	89 44 24 0c          	mov    %eax,0xc(%esp)
  100b28:	b8 2c be 10 00       	mov    $0x10be2c,%eax
  100b2d:	89 44 24 08          	mov    %eax,0x8(%esp)
  100b31:	b8 3d 00 00 00       	mov    $0x3d,%eax
  100b36:	89 44 24 04          	mov    %eax,0x4(%esp)
  100b3a:	e8 f1 3c 00 00       	call   104830 <debug_panic>
    KERN_ASSERT(1 <= ks->cpu_idx && ks->cpu_idx < 8);
  100b3f:	8b 83 1c 01 00 00    	mov    0x11c(%ebx),%eax
  100b45:	8d 50 ff             	lea    -0x1(%eax),%edx
  100b48:	83 fa 06             	cmp    $0x6,%edx
  100b4b:	0f 86 6c ff ff ff    	jbe    100abd <devinit_ap+0x2d>
  100b51:	b8 ec cc 10 00       	mov    $0x10ccec,%eax
  100b56:	ba 2c be 10 00       	mov    $0x10be2c,%edx
  100b5b:	89 44 24 0c          	mov    %eax,0xc(%esp)
  100b5f:	b9 3e 00 00 00       	mov    $0x3e,%ecx
  100b64:	89 54 24 08          	mov    %edx,0x8(%esp)
  100b68:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  100b6c:	c7 04 24 49 be 10 00 	movl   $0x10be49,(%esp)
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
  100b90:	a1 7c 06 15 00       	mov    0x15067c,%eax
  100b95:	3d 80 00 00 00       	cmp    $0x80,%eax
  100b9a:	74 14                	je     100bb0 <pmmap_alloc_slot+0x20>
    return &pmmap_slots[pmmap_slots_next_free++];
  100b9c:	8d 50 01             	lea    0x1(%eax),%edx
  100b9f:	89 15 7c 06 15 00    	mov    %edx,0x15067c
  100ba5:	8d 04 80             	lea    (%eax,%eax,4),%eax
  100ba8:	8d 04 85 80 06 15 00 	lea    0x150680(,%eax,4),%eax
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
  100bd1:	c7 04 24 b4 c3 10 00 	movl   $0x10c3b4,(%esp)
  100bd8:	e8 c3 3b 00 00       	call   1047a0 <debug_info>
    SLIST_INIT(&pmmap_sublist[PMMAP_USABLE]);
  100bdd:	31 d2                	xor    %edx,%edx
    SLIST_INIT(&pmmap_sublist[PMMAP_RESV]);
  100bdf:	31 c9                	xor    %ecx,%ecx
    SLIST_INIT(&pmmap_list);
  100be1:	89 3d 78 06 15 00    	mov    %edi,0x150678
    SLIST_INIT(&pmmap_sublist[PMMAP_ACPI]);
  100be7:	31 ff                	xor    %edi,%edi
    mboot_mmap_t *p = (mboot_mmap_t *) mbi->mmap_addr;
  100be9:	8b 43 30             	mov    0x30(%ebx),%eax
    SLIST_INIT(&pmmap_sublist[PMMAP_ACPI]);
  100bec:	89 3d 70 06 15 00    	mov    %edi,0x150670
    SLIST_INIT(&pmmap_sublist[PMMAP_NVS]);

    /*
     * Copy memory map information from multiboot information mbi to pmmap.
     */
    while ((uintptr_t) p - (uintptr_t) mbi->mmap_addr < mbi->mmap_length) {
  100bf2:	8b 7b 2c             	mov    0x2c(%ebx),%edi
    SLIST_INIT(&pmmap_sublist[PMMAP_USABLE]);
  100bf5:	89 15 68 06 15 00    	mov    %edx,0x150668
    SLIST_INIT(&pmmap_sublist[PMMAP_NVS]);
  100bfb:	31 d2                	xor    %edx,%edx
    SLIST_INIT(&pmmap_sublist[PMMAP_RESV]);
  100bfd:	89 0d 6c 06 15 00    	mov    %ecx,0x15066c
    SLIST_INIT(&pmmap_sublist[PMMAP_NVS]);
  100c03:	89 15 74 06 15 00    	mov    %edx,0x150674
    while ((uintptr_t) p - (uintptr_t) mbi->mmap_addr < mbi->mmap_length) {
  100c09:	89 7c 24 1c          	mov    %edi,0x1c(%esp)
  100c0d:	85 ff                	test   %edi,%edi
  100c0f:	0f 84 93 02 00 00    	je     100ea8 <pmmap_init+0x2e8>
  100c15:	89 6c 24 44          	mov    %ebp,0x44(%esp)
  100c19:	8b 2d 7c 06 15 00    	mov    0x15067c,%ebp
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
  100c9b:	89 0c 85 80 06 15 00 	mov    %ecx,0x150680(,%eax,4)
    return &pmmap_slots[pmmap_slots_next_free++];
  100ca2:	8d 34 85 80 06 15 00 	lea    0x150680(,%eax,4),%esi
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
  100ce6:	89 0c 95 8c 06 15 00 	mov    %ecx,0x15068c(,%edx,4)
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
  100d16:	a3 78 06 15 00       	mov    %eax,0x150678
  100d1b:	80 7c 24 10 00       	cmpb   $0x0,0x10(%esp)
  100d20:	74 06                	je     100d28 <pmmap_init+0x168>
  100d22:	89 2d 7c 06 15 00    	mov    %ebp,0x15067c
    SLIST_FOREACH(slot, &pmmap_list, next) {
  100d28:	8b 1d 78 06 15 00    	mov    0x150678,%ebx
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
  100d82:	8b 1d 78 06 15 00    	mov    0x150678,%ebx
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
  100dbd:	ba b0 be 10 00       	mov    $0x10beb0,%edx
  100dc2:	b9 2c be 10 00       	mov    $0x10be2c,%ecx
  100dc7:	89 54 24 0c          	mov    %edx,0xc(%esp)
  100dcb:	be 6b 00 00 00       	mov    $0x6b,%esi
  100dd0:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  100dd4:	89 74 24 04          	mov    %esi,0x4(%esp)
  100dd8:	c7 04 24 9f be 10 00 	movl   $0x10be9f,(%esp)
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
  100df5:	8b 14 85 68 06 15 00 	mov    0x150668(,%eax,4),%edx
  100dfc:	89 1c 85 68 06 15 00 	mov    %ebx,0x150668(,%eax,4)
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
  100e18:	a3 64 06 15 00       	mov    %eax,0x150664
    SLIST_FOREACH(slot, &pmmap_list, next) {
  100e1d:	8b 1d 78 06 15 00    	mov    0x150678,%ebx
  100e23:	85 db                	test   %ebx,%ebx
  100e25:	0f 84 f7 00 00 00    	je     100f22 <pmmap_init+0x362>
  100e2b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
        KERN_INFO("BIOS-e820: 0x%08x - 0x%08x (%s)\n",
  100e30:	8b 43 08             	mov    0x8(%ebx),%eax
  100e33:	be 7a be 10 00       	mov    $0x10be7a,%esi
  100e38:	48                   	dec    %eax
  100e39:	83 f8 03             	cmp    $0x3,%eax
  100e3c:	77 07                	ja     100e45 <pmmap_init+0x285>
  100e3e:	8b 34 85 80 df 10 00 	mov    0x10df80(,%eax,4),%esi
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
  100e64:	c7 04 24 30 cd 10 00 	movl   $0x10cd30,(%esp)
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
  100e77:	8b 15 78 06 15 00    	mov    0x150678,%edx
  100e7d:	85 d2                	test   %edx,%edx
  100e7f:	0f 84 9d 00 00 00    	je     100f22 <pmmap_init+0x362>
  100e85:	a1 60 06 15 00       	mov    0x150660,%eax
  100e8a:	40                   	inc    %eax
  100e8b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  100e90:	8b 52 0c             	mov    0xc(%edx),%edx
  100e93:	89 c1                	mov    %eax,%ecx
  100e95:	40                   	inc    %eax
  100e96:	85 d2                	test   %edx,%edx
  100e98:	75 f6                	jne    100e90 <pmmap_init+0x2d0>
  100e9a:	89 0d 60 06 15 00    	mov    %ecx,0x150660
  100ea0:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  100ea4:	8b 6c 24 44          	mov    0x44(%esp),%ebp
        pmmap_nentries++;
    }

    /* Calculate the maximum page number */
    mem_npages = rounddown(max_usable_memory, PAGESIZE) / PAGESIZE;
  100ea8:	b8 00 10 00 00       	mov    $0x1000,%eax
  100ead:	89 44 24 04          	mov    %eax,0x4(%esp)
  100eb1:	a1 64 06 15 00       	mov    0x150664,%eax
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
  100ee3:	89 04 ad 8c 06 15 00 	mov    %eax,0x15068c(,%ebp,4)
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
  100f30:	a1 60 06 15 00       	mov    0x150660,%eax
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
  100f40:	a1 78 06 15 00       	mov    0x150678,%eax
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
  100f6c:	39 0d 60 06 15 00    	cmp    %ecx,0x150660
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
  100f90:	8b 15 78 06 15 00    	mov    0x150678,%edx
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
  100fbc:	39 0d 60 06 15 00    	cmp    %ecx,0x150660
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
  100fe0:	a1 78 06 15 00       	mov    0x150678,%eax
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
  10100c:	39 0d 60 06 15 00    	cmp    %ecx,0x150660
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
  1010a0:	a2 80 18 15 00       	mov    %al,0x151880
    KERN_ASSERT(using_apic == TRUE);
  1010a5:	80 3d 80 18 15 00 01 	cmpb   $0x1,0x151880
  1010ac:	74 27                	je     1010d5 <intr_init+0x65>
  1010ae:	b8 e4 be 10 00       	mov    $0x10bee4,%eax
  1010b3:	ba 2c be 10 00       	mov    $0x10be2c,%edx
  1010b8:	89 44 24 0c          	mov    %eax,0xc(%esp)
  1010bc:	b9 63 00 00 00       	mov    $0x63,%ecx
  1010c1:	89 54 24 08          	mov    %edx,0x8(%esp)
  1010c5:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  1010c9:	c7 04 24 f7 be 10 00 	movl   $0x10bef7,(%esp)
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
  1010de:	80 3d 80 18 15 00 00 	cmpb   $0x0,0x151880
  1010e5:	0f 85 c5 04 00 00    	jne    1015b0 <intr_init+0x540>
    asm volatile ("lidt %0" :: "m" (idt_pd));
  1010eb:	0f 01 1d 00 33 11 00 	lidtl  0x113300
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
  101105:	80 3d 80 18 15 00 00 	cmpb   $0x0,0x151880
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
  101120:	66 89 14 c5 80 10 15 	mov    %dx,0x151080(,%eax,8)
  101127:	00 
  101128:	c7 04 c5 82 10 15 00 	movl   $0x8e000008,0x151082(,%eax,8)
  10112f:	08 00 00 8e 
  101133:	66 89 0c c5 86 10 15 	mov    %cx,0x151086(,%eax,8)
  10113a:	00 
    for (i = 0; i < sizeof(idt) / sizeof(idt[0]); i++)
  10113b:	40                   	inc    %eax
  10113c:	3d 00 01 00 00       	cmp    $0x100,%eax
  101141:	75 dd                	jne    101120 <intr_init+0xb0>
    SETGATE(idt[T_DIVIDE],                  0, CPU_GDT_KCODE, &Xdivide,         0);
  101143:	c7 05 82 10 15 00 08 	movl   $0x8e000008,0x151082
  10114a:	00 00 8e 
  10114d:	b8 80 20 10 00       	mov    $0x102080,%eax
  101152:	66 a3 80 10 15 00    	mov    %ax,0x151080
  101158:	c1 e8 10             	shr    $0x10,%eax
  10115b:	66 a3 86 10 15 00    	mov    %ax,0x151086
    SETGATE(idt[T_DEBUG],                   0, CPU_GDT_KCODE, &Xdebug,          0);
  101161:	b8 8a 20 10 00       	mov    $0x10208a,%eax
  101166:	66 a3 88 10 15 00    	mov    %ax,0x151088
  10116c:	c1 e8 10             	shr    $0x10,%eax
  10116f:	66 a3 8e 10 15 00    	mov    %ax,0x15108e
    SETGATE(idt[T_NMI],                     0, CPU_GDT_KCODE, &Xnmi,            0);
  101175:	b8 94 20 10 00       	mov    $0x102094,%eax
  10117a:	66 a3 90 10 15 00    	mov    %ax,0x151090
  101180:	c1 e8 10             	shr    $0x10,%eax
  101183:	66 a3 96 10 15 00    	mov    %ax,0x151096
    SETGATE(idt[T_BRKPT],                   0, CPU_GDT_KCODE, &Xbrkpt,          3);
  101189:	b8 9e 20 10 00       	mov    $0x10209e,%eax
  10118e:	66 a3 98 10 15 00    	mov    %ax,0x151098
  101194:	c1 e8 10             	shr    $0x10,%eax
  101197:	66 a3 9e 10 15 00    	mov    %ax,0x15109e
    SETGATE(idt[T_OFLOW],                   0, CPU_GDT_KCODE, &Xoflow,          3);
  10119d:	b8 a8 20 10 00       	mov    $0x1020a8,%eax
  1011a2:	66 a3 a0 10 15 00    	mov    %ax,0x1510a0
  1011a8:	c1 e8 10             	shr    $0x10,%eax
  1011ab:	66 a3 a6 10 15 00    	mov    %ax,0x1510a6
    SETGATE(idt[T_BOUND],                   0, CPU_GDT_KCODE, &Xbound,          0);
  1011b1:	b8 b2 20 10 00       	mov    $0x1020b2,%eax
  1011b6:	66 a3 a8 10 15 00    	mov    %ax,0x1510a8
  1011bc:	c1 e8 10             	shr    $0x10,%eax
  1011bf:	66 a3 ae 10 15 00    	mov    %ax,0x1510ae
    SETGATE(idt[T_ILLOP],                   0, CPU_GDT_KCODE, &Xillop,          0);
  1011c5:	b8 bc 20 10 00       	mov    $0x1020bc,%eax
  1011ca:	66 a3 b0 10 15 00    	mov    %ax,0x1510b0
  1011d0:	c1 e8 10             	shr    $0x10,%eax
  1011d3:	66 a3 b6 10 15 00    	mov    %ax,0x1510b6
    SETGATE(idt[T_DEVICE],                  0, CPU_GDT_KCODE, &Xdevice,         0);
  1011d9:	b8 c6 20 10 00       	mov    $0x1020c6,%eax
  1011de:	66 a3 b8 10 15 00    	mov    %ax,0x1510b8
  1011e4:	c1 e8 10             	shr    $0x10,%eax
  1011e7:	66 a3 be 10 15 00    	mov    %ax,0x1510be
    SETGATE(idt[T_DBLFLT],                  0, CPU_GDT_KCODE, &Xdblflt,         0);
  1011ed:	b8 d0 20 10 00       	mov    $0x1020d0,%eax
  1011f2:	66 a3 c0 10 15 00    	mov    %ax,0x1510c0
  1011f8:	c1 e8 10             	shr    $0x10,%eax
  1011fb:	66 a3 c6 10 15 00    	mov    %ax,0x1510c6
    SETGATE(idt[T_TSS],                     0, CPU_GDT_KCODE, &Xtss,            0);
  101201:	b8 e2 20 10 00       	mov    $0x1020e2,%eax
  101206:	66 a3 d0 10 15 00    	mov    %ax,0x1510d0
  10120c:	c1 e8 10             	shr    $0x10,%eax
  10120f:	66 a3 d6 10 15 00    	mov    %ax,0x1510d6
    SETGATE(idt[T_SEGNP],                   0, CPU_GDT_KCODE, &Xsegnp,          0);
  101215:	b8 ea 20 10 00       	mov    $0x1020ea,%eax
  10121a:	66 a3 d8 10 15 00    	mov    %ax,0x1510d8
  101220:	c1 e8 10             	shr    $0x10,%eax
    SETGATE(idt[T_DEBUG],                   0, CPU_GDT_KCODE, &Xdebug,          0);
  101223:	c7 05 8a 10 15 00 08 	movl   $0x8e000008,0x15108a
  10122a:	00 00 8e 
    SETGATE(idt[T_NMI],                     0, CPU_GDT_KCODE, &Xnmi,            0);
  10122d:	c7 05 92 10 15 00 08 	movl   $0x8e000008,0x151092
  101234:	00 00 8e 
    SETGATE(idt[T_BRKPT],                   0, CPU_GDT_KCODE, &Xbrkpt,          3);
  101237:	c7 05 9a 10 15 00 08 	movl   $0xee000008,0x15109a
  10123e:	00 00 ee 
    SETGATE(idt[T_OFLOW],                   0, CPU_GDT_KCODE, &Xoflow,          3);
  101241:	c7 05 a2 10 15 00 08 	movl   $0xee000008,0x1510a2
  101248:	00 00 ee 
    SETGATE(idt[T_BOUND],                   0, CPU_GDT_KCODE, &Xbound,          0);
  10124b:	c7 05 aa 10 15 00 08 	movl   $0x8e000008,0x1510aa
  101252:	00 00 8e 
    SETGATE(idt[T_ILLOP],                   0, CPU_GDT_KCODE, &Xillop,          0);
  101255:	c7 05 b2 10 15 00 08 	movl   $0x8e000008,0x1510b2
  10125c:	00 00 8e 
    SETGATE(idt[T_DEVICE],                  0, CPU_GDT_KCODE, &Xdevice,         0);
  10125f:	c7 05 ba 10 15 00 08 	movl   $0x8e000008,0x1510ba
  101266:	00 00 8e 
    SETGATE(idt[T_DBLFLT],                  0, CPU_GDT_KCODE, &Xdblflt,         0);
  101269:	c7 05 c2 10 15 00 08 	movl   $0x8e000008,0x1510c2
  101270:	00 00 8e 
    SETGATE(idt[T_TSS],                     0, CPU_GDT_KCODE, &Xtss,            0);
  101273:	c7 05 d2 10 15 00 08 	movl   $0x8e000008,0x1510d2
  10127a:	00 00 8e 
    SETGATE(idt[T_SEGNP],                   0, CPU_GDT_KCODE, &Xsegnp,          0);
  10127d:	c7 05 da 10 15 00 08 	movl   $0x8e000008,0x1510da
  101284:	00 00 8e 
  101287:	66 a3 de 10 15 00    	mov    %ax,0x1510de
    SETGATE(idt[T_STACK],                   0, CPU_GDT_KCODE, &Xstack,          0);
  10128d:	b8 f2 20 10 00       	mov    $0x1020f2,%eax
  101292:	66 a3 e0 10 15 00    	mov    %ax,0x1510e0
  101298:	c1 e8 10             	shr    $0x10,%eax
  10129b:	66 a3 e6 10 15 00    	mov    %ax,0x1510e6
    SETGATE(idt[T_GPFLT],                   0, CPU_GDT_KCODE, &Xgpflt,          0);
  1012a1:	b8 fa 20 10 00       	mov    $0x1020fa,%eax
  1012a6:	66 a3 e8 10 15 00    	mov    %ax,0x1510e8
  1012ac:	c1 e8 10             	shr    $0x10,%eax
  1012af:	66 a3 ee 10 15 00    	mov    %ax,0x1510ee
    SETGATE(idt[T_PGFLT],                   0, CPU_GDT_KCODE, &Xpgflt,          0);
  1012b5:	b8 02 21 10 00       	mov    $0x102102,%eax
  1012ba:	66 a3 f0 10 15 00    	mov    %ax,0x1510f0
  1012c0:	c1 e8 10             	shr    $0x10,%eax
  1012c3:	66 a3 f6 10 15 00    	mov    %ax,0x1510f6
    SETGATE(idt[T_FPERR],                   0, CPU_GDT_KCODE, &Xfperr,          0);
  1012c9:	b8 14 21 10 00       	mov    $0x102114,%eax
  1012ce:	66 a3 00 11 15 00    	mov    %ax,0x151100
  1012d4:	c1 e8 10             	shr    $0x10,%eax
  1012d7:	66 a3 06 11 15 00    	mov    %ax,0x151106
    SETGATE(idt[T_ALIGN],                   0, CPU_GDT_KCODE, &Xalign,          0);
  1012dd:	b8 1e 21 10 00       	mov    $0x10211e,%eax
  1012e2:	66 a3 08 11 15 00    	mov    %ax,0x151108
  1012e8:	c1 e8 10             	shr    $0x10,%eax
  1012eb:	66 a3 0e 11 15 00    	mov    %ax,0x15110e
    SETGATE(idt[T_MCHK],                    0, CPU_GDT_KCODE, &Xmchk,           0);
  1012f1:	b8 22 21 10 00       	mov    $0x102122,%eax
  1012f6:	66 a3 10 11 15 00    	mov    %ax,0x151110
  1012fc:	c1 e8 10             	shr    $0x10,%eax
  1012ff:	66 a3 16 11 15 00    	mov    %ax,0x151116
    SETGATE(idt[T_IRQ0 + IRQ_TIMER],        0, CPU_GDT_KCODE, &Xirq_timer,      0);
  101305:	b8 28 21 10 00       	mov    $0x102128,%eax
  10130a:	66 a3 80 11 15 00    	mov    %ax,0x151180
  101310:	c1 e8 10             	shr    $0x10,%eax
  101313:	66 a3 86 11 15 00    	mov    %ax,0x151186
    SETGATE(idt[T_IRQ0 + IRQ_KBD],          0, CPU_GDT_KCODE, &Xirq_kbd,        0);
  101319:	b8 2e 21 10 00       	mov    $0x10212e,%eax
  10131e:	66 a3 88 11 15 00    	mov    %ax,0x151188
  101324:	c1 e8 10             	shr    $0x10,%eax
  101327:	66 a3 8e 11 15 00    	mov    %ax,0x15118e
    SETGATE(idt[T_IRQ0 + IRQ_SLAVE],        0, CPU_GDT_KCODE, &Xirq_slave,      0);
  10132d:	b8 34 21 10 00       	mov    $0x102134,%eax
  101332:	66 a3 90 11 15 00    	mov    %ax,0x151190
  101338:	c1 e8 10             	shr    $0x10,%eax
  10133b:	66 a3 96 11 15 00    	mov    %ax,0x151196
    SETGATE(idt[T_IRQ0 + IRQ_SERIAL24],     0, CPU_GDT_KCODE, &Xirq_serial2,    0);
  101341:	b8 3a 21 10 00       	mov    $0x10213a,%eax
  101346:	66 a3 98 11 15 00    	mov    %ax,0x151198
  10134c:	c1 e8 10             	shr    $0x10,%eax
  10134f:	66 a3 9e 11 15 00    	mov    %ax,0x15119e
    SETGATE(idt[T_IRQ0 + IRQ_SERIAL13],     0, CPU_GDT_KCODE, &Xirq_serial1,    0);
  101355:	b8 40 21 10 00       	mov    $0x102140,%eax
  10135a:	89 44 24 14          	mov    %eax,0x14(%esp)
    SETGATE(idt[T_STACK],                   0, CPU_GDT_KCODE, &Xstack,          0);
  10135e:	c7 05 e2 10 15 00 08 	movl   $0x8e000008,0x1510e2
  101365:	00 00 8e 
    SETGATE(idt[T_GPFLT],                   0, CPU_GDT_KCODE, &Xgpflt,          0);
  101368:	c7 05 ea 10 15 00 08 	movl   $0x8e000008,0x1510ea
  10136f:	00 00 8e 
    SETGATE(idt[T_PGFLT],                   0, CPU_GDT_KCODE, &Xpgflt,          0);
  101372:	c7 05 f2 10 15 00 08 	movl   $0x8e000008,0x1510f2
  101379:	00 00 8e 
    SETGATE(idt[T_FPERR],                   0, CPU_GDT_KCODE, &Xfperr,          0);
  10137c:	66 c7 05 02 11 15 00 	movw   $0x8,0x151102
  101383:	08 00 
  101385:	66 c7 05 04 11 15 00 	movw   $0x8e00,0x151104
  10138c:	00 8e 
    SETGATE(idt[T_ALIGN],                   0, CPU_GDT_KCODE, &Xalign,          0);
  10138e:	c7 05 0a 11 15 00 08 	movl   $0x8e000008,0x15110a
  101395:	00 00 8e 
    SETGATE(idt[T_MCHK],                    0, CPU_GDT_KCODE, &Xmchk,           0);
  101398:	c7 05 12 11 15 00 08 	movl   $0x8e000008,0x151112
  10139f:	00 00 8e 
    SETGATE(idt[T_IRQ0 + IRQ_TIMER],        0, CPU_GDT_KCODE, &Xirq_timer,      0);
  1013a2:	c7 05 82 11 15 00 08 	movl   $0x8e000008,0x151182
  1013a9:	00 00 8e 
    SETGATE(idt[T_IRQ0 + IRQ_KBD],          0, CPU_GDT_KCODE, &Xirq_kbd,        0);
  1013ac:	c7 05 8a 11 15 00 08 	movl   $0x8e000008,0x15118a
  1013b3:	00 00 8e 
    SETGATE(idt[T_IRQ0 + IRQ_SLAVE],        0, CPU_GDT_KCODE, &Xirq_slave,      0);
  1013b6:	c7 05 92 11 15 00 08 	movl   $0x8e000008,0x151192
  1013bd:	00 00 8e 
    SETGATE(idt[T_IRQ0 + IRQ_SERIAL24],     0, CPU_GDT_KCODE, &Xirq_serial2,    0);
  1013c0:	c7 05 9a 11 15 00 08 	movl   $0x8e000008,0x15119a
  1013c7:	00 00 8e 
    SETGATE(idt[T_IRQ0 + IRQ_SERIAL13],     0, CPU_GDT_KCODE, &Xirq_serial1,    0);
  1013ca:	8b 44 24 14          	mov    0x14(%esp),%eax
    SETGATE(idt[T_IRQ0 + IRQ_LPT2],         0, CPU_GDT_KCODE, &Xirq_lpt,        0);
  1013ce:	c7 05 aa 11 15 00 08 	movl   $0x8e000008,0x1511aa
  1013d5:	00 00 8e 
    SETGATE(idt[T_IRQ0 + IRQ_FLOPPY],       0, CPU_GDT_KCODE, &Xirq_floppy,     0);
  1013d8:	c7 05 b2 11 15 00 08 	movl   $0x8e000008,0x1511b2
  1013df:	00 00 8e 
    SETGATE(idt[T_IRQ0 + IRQ_SPURIOUS],     0, CPU_GDT_KCODE, &Xirq_spurious,   0);
  1013e2:	c7 05 ba 11 15 00 08 	movl   $0x8e000008,0x1511ba
  1013e9:	00 00 8e 
    SETGATE(idt[T_IRQ0 + IRQ_SERIAL13],     0, CPU_GDT_KCODE, &Xirq_serial1,    0);
  1013ec:	66 a3 a0 11 15 00    	mov    %ax,0x1511a0
  1013f2:	a1 a2 11 15 00       	mov    0x1511a2,%eax
    SETGATE(idt[T_IRQ0 + IRQ_RTC],          0, CPU_GDT_KCODE, &Xirq_rtc,        0);
  1013f7:	c7 05 c2 11 15 00 08 	movl   $0x8e000008,0x1511c2
  1013fe:	00 00 8e 
    SETGATE(idt[T_IRQ0 + 9],                0, CPU_GDT_KCODE, &Xirq9,           0);
  101401:	c7 05 ca 11 15 00 08 	movl   $0x8e000008,0x1511ca
  101408:	00 00 8e 
    SETGATE(idt[T_IRQ0 + 10],               0, CPU_GDT_KCODE, &Xirq10,          0);
  10140b:	c7 05 d2 11 15 00 08 	movl   $0x8e000008,0x1511d2
  101412:	00 00 8e 
    SETGATE(idt[T_IRQ0 + IRQ_SERIAL13],     0, CPU_GDT_KCODE, &Xirq_serial1,    0);
  101415:	25 00 00 e0 ff       	and    $0xffe00000,%eax
  10141a:	83 c8 08             	or     $0x8,%eax
  10141d:	a3 a2 11 15 00       	mov    %eax,0x1511a2
  101422:	b8 00 8e ff ff       	mov    $0xffff8e00,%eax
  101427:	66 a3 a4 11 15 00    	mov    %ax,0x1511a4
  10142d:	b8 40 21 10 00       	mov    $0x102140,%eax
  101432:	c1 e8 10             	shr    $0x10,%eax
  101435:	66 a3 a6 11 15 00    	mov    %ax,0x1511a6
    SETGATE(idt[T_IRQ0 + IRQ_LPT2],         0, CPU_GDT_KCODE, &Xirq_lpt,        0);
  10143b:	b8 46 21 10 00       	mov    $0x102146,%eax
  101440:	66 a3 a8 11 15 00    	mov    %ax,0x1511a8
  101446:	c1 e8 10             	shr    $0x10,%eax
  101449:	66 a3 ae 11 15 00    	mov    %ax,0x1511ae
    SETGATE(idt[T_IRQ0 + IRQ_FLOPPY],       0, CPU_GDT_KCODE, &Xirq_floppy,     0);
  10144f:	b8 4c 21 10 00       	mov    $0x10214c,%eax
  101454:	66 a3 b0 11 15 00    	mov    %ax,0x1511b0
  10145a:	c1 e8 10             	shr    $0x10,%eax
  10145d:	66 a3 b6 11 15 00    	mov    %ax,0x1511b6
    SETGATE(idt[T_IRQ0 + IRQ_SPURIOUS],     0, CPU_GDT_KCODE, &Xirq_spurious,   0);
  101463:	b8 52 21 10 00       	mov    $0x102152,%eax
  101468:	66 a3 b8 11 15 00    	mov    %ax,0x1511b8
  10146e:	c1 e8 10             	shr    $0x10,%eax
  101471:	66 a3 be 11 15 00    	mov    %ax,0x1511be
    SETGATE(idt[T_IRQ0 + IRQ_RTC],          0, CPU_GDT_KCODE, &Xirq_rtc,        0);
  101477:	b8 58 21 10 00       	mov    $0x102158,%eax
  10147c:	66 a3 c0 11 15 00    	mov    %ax,0x1511c0
  101482:	c1 e8 10             	shr    $0x10,%eax
  101485:	66 a3 c6 11 15 00    	mov    %ax,0x1511c6
    SETGATE(idt[T_IRQ0 + 9],                0, CPU_GDT_KCODE, &Xirq9,           0);
  10148b:	b8 5e 21 10 00       	mov    $0x10215e,%eax
  101490:	66 a3 c8 11 15 00    	mov    %ax,0x1511c8
  101496:	c1 e8 10             	shr    $0x10,%eax
  101499:	66 a3 ce 11 15 00    	mov    %ax,0x1511ce
    SETGATE(idt[T_IRQ0 + 10],               0, CPU_GDT_KCODE, &Xirq10,          0);
  10149f:	b8 64 21 10 00       	mov    $0x102164,%eax
  1014a4:	66 a3 d0 11 15 00    	mov    %ax,0x1511d0
  1014aa:	c1 e8 10             	shr    $0x10,%eax
  1014ad:	66 a3 d6 11 15 00    	mov    %ax,0x1511d6
    SETGATE(idt[T_IRQ0 + 11],               0, CPU_GDT_KCODE, &Xirq11,          0);
  1014b3:	b8 6a 21 10 00       	mov    $0x10216a,%eax
  1014b8:	89 44 24 14          	mov    %eax,0x14(%esp)
  1014bc:	8b 44 24 14          	mov    0x14(%esp),%eax
  1014c0:	66 a3 d8 11 15 00    	mov    %ax,0x1511d8
  1014c6:	a1 da 11 15 00       	mov    0x1511da,%eax
  1014cb:	25 00 00 00 ff       	and    $0xff000000,%eax
  1014d0:	83 c8 08             	or     $0x8,%eax
  1014d3:	a3 da 11 15 00       	mov    %eax,0x1511da
  1014d8:	b0 8e                	mov    $0x8e,%al
  1014da:	a2 dd 11 15 00       	mov    %al,0x1511dd
  1014df:	b8 6a 21 10 00       	mov    $0x10216a,%eax
  1014e4:	c1 e8 10             	shr    $0x10,%eax
  1014e7:	66 a3 de 11 15 00    	mov    %ax,0x1511de
    SETGATE(idt[T_IRQ0 + IRQ_MOUSE],        0, CPU_GDT_KCODE, &Xirq_mouse,      0);
  1014ed:	b8 70 21 10 00       	mov    $0x102170,%eax
  1014f2:	66 a3 e0 11 15 00    	mov    %ax,0x1511e0
  1014f8:	c1 e8 10             	shr    $0x10,%eax
  1014fb:	c7 05 e2 11 15 00 08 	movl   $0x8e000008,0x1511e2
  101502:	00 00 8e 
  101505:	66 a3 e6 11 15 00    	mov    %ax,0x1511e6
    SETGATE(idt[T_IRQ0 + IRQ_COPROCESSOR],  0, CPU_GDT_KCODE, &Xirq_coproc,     0);
  10150b:	b8 76 21 10 00       	mov    $0x102176,%eax
  101510:	66 a3 e8 11 15 00    	mov    %ax,0x1511e8
  101516:	c1 e8 10             	shr    $0x10,%eax
  101519:	66 a3 ee 11 15 00    	mov    %ax,0x1511ee
    SETGATE(idt[T_IRQ0 + IRQ_IDE1],         0, CPU_GDT_KCODE, &Xirq_ide1,       0);
  10151f:	b8 7c 21 10 00       	mov    $0x10217c,%eax
  101524:	66 a3 f0 11 15 00    	mov    %ax,0x1511f0
  10152a:	c1 e8 10             	shr    $0x10,%eax
  10152d:	66 a3 f6 11 15 00    	mov    %ax,0x1511f6
    SETGATE(idt[T_IRQ0 + IRQ_IDE2],         0, CPU_GDT_KCODE, &Xirq_ide2,       0);
  101533:	b8 82 21 10 00       	mov    $0x102182,%eax
  101538:	66 a3 f8 11 15 00    	mov    %ax,0x1511f8
  10153e:	c1 e8 10             	shr    $0x10,%eax
  101541:	66 a3 fe 11 15 00    	mov    %ax,0x1511fe
    SETGATE(idt[T_SYSCALL], 0, CPU_GDT_KCODE, &Xsyscall, 3);
  101547:	b8 88 21 10 00       	mov    $0x102188,%eax
  10154c:	66 a3 00 12 15 00    	mov    %ax,0x151200
  101552:	c1 e8 10             	shr    $0x10,%eax
    if (using_apic)
  101555:	80 3d 80 18 15 00 00 	cmpb   $0x0,0x151880
    SETGATE(idt[T_SYSCALL], 0, CPU_GDT_KCODE, &Xsyscall, 3);
  10155c:	66 a3 06 12 15 00    	mov    %ax,0x151206
    SETGATE(idt[T_DEFAULT], 0, CPU_GDT_KCODE, &Xdefault, 0);
  101562:	b8 08 00 00 8e       	mov    $0x8e000008,%eax
    SETGATE(idt[T_IRQ0 + IRQ_COPROCESSOR],  0, CPU_GDT_KCODE, &Xirq_coproc,     0);
  101567:	c7 05 ea 11 15 00 08 	movl   $0x8e000008,0x1511ea
  10156e:	00 00 8e 
    SETGATE(idt[T_IRQ0 + IRQ_IDE1],         0, CPU_GDT_KCODE, &Xirq_ide1,       0);
  101571:	c7 05 f2 11 15 00 08 	movl   $0x8e000008,0x1511f2
  101578:	00 00 8e 
    SETGATE(idt[T_IRQ0 + IRQ_IDE2],         0, CPU_GDT_KCODE, &Xirq_ide2,       0);
  10157b:	c7 05 fa 11 15 00 08 	movl   $0x8e000008,0x1511fa
  101582:	00 00 8e 
    SETGATE(idt[T_SYSCALL], 0, CPU_GDT_KCODE, &Xsyscall, 3);
  101585:	c7 05 02 12 15 00 08 	movl   $0xee000008,0x151202
  10158c:	00 00 ee 
    SETGATE(idt[T_DEFAULT], 0, CPU_GDT_KCODE, &Xdefault, 0);
  10158f:	66 89 15 70 18 15 00 	mov    %dx,0x151870
  101596:	a3 72 18 15 00       	mov    %eax,0x151872
  10159b:	66 89 0d 76 18 15 00 	mov    %cx,0x151876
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
  1015ed:	c7 04 24 f7 be 10 00 	movl   $0x10bef7,(%esp)
  1015f4:	b8 2c be 10 00       	mov    $0x10be2c,%eax
  1015f9:	b9 54 cd 10 00       	mov    $0x10cd54,%ecx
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
  101619:	80 3d 80 18 15 00 01 	cmpb   $0x1,0x151880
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
  101645:	80 3d 80 18 15 00 01 	cmpb   $0x1,0x151880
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
  101685:	80 3d 80 18 15 00 01 	cmpb   $0x1,0x151880
  10168c:	75 94                	jne    101622 <intr_enable+0x62>
        ioapic_enable(irq, (cpunum == 0xff) ?  0xff : pcpu_cpu_lapicid(cpunum), 0, 0);
  10168e:	89 34 24             	mov    %esi,(%esp)
  101691:	e8 3a 24 00 00       	call   103ad0 <pcpu_cpu_lapicid>
  101696:	eb b8                	jmp    101650 <intr_enable+0x90>
  101698:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10169f:	00 
        KERN_ASSERT(irq < 16);
  1016a0:	b8 07 bf 10 00       	mov    $0x10bf07,%eax
  1016a5:	ba 2c be 10 00       	mov    $0x10be2c,%edx
  1016aa:	89 44 24 0c          	mov    %eax,0xc(%esp)
  1016ae:	b9 82 00 00 00       	mov    $0x82,%ecx
  1016b3:	89 54 24 08          	mov    %edx,0x8(%esp)
  1016b7:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  1016bb:	c7 04 24 f7 be 10 00 	movl   $0x10bef7,(%esp)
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
  1016e0:	80 3d 80 18 15 00 01 	cmpb   $0x1,0x151880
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
  101724:	ba 2c be 10 00       	mov    $0x10be2c,%edx
  101729:	b8 07 bf 10 00       	mov    $0x10bf07,%eax
  10172e:	89 44 24 0c          	mov    %eax,0xc(%esp)
  101732:	b9 8f 00 00 00       	mov    $0x8f,%ecx
  101737:	89 54 24 08          	mov    %edx,0x8(%esp)
  10173b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  10173f:	c7 04 24 f7 be 10 00 	movl   $0x10bef7,(%esp)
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
  101760:	80 3d 80 18 15 00 01 	cmpb   $0x1,0x151880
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
  1017a0:	80 3d 81 18 15 00 01 	cmpb   $0x1,0x151881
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
  1017c2:	a2 81 18 15 00       	mov    %al,0x151881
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
  101933:	66 89 1d 06 33 11 00 	mov    %bx,0x113306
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
  101987:	0f b7 05 06 33 11 00 	movzwl 0x113306,%eax
  10198e:	d3 c3                	rol    %cl,%ebx
  101990:	21 c3                	and    %eax,%ebx
  101992:	0f b7 db             	movzwl %bx,%ebx
    irqmask = mask;
  101995:	66 89 1d 06 33 11 00 	mov    %bx,0x113306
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
  101ba6:	a3 88 18 15 00       	mov    %eax,0x151888
  101bab:	31 c0                	xor    %eax,%eax
  101bad:	a3 8c 18 15 00       	mov    %eax,0x15188c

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
  101cd9:	c7 04 24 10 bf 10 00 	movl   $0x10bf10,(%esp)
  101ce0:	89 44 24 18          	mov    %eax,0x18(%esp)
  101ce4:	8b 44 24 34          	mov    0x34(%esp),%eax
  101ce8:	89 44 24 0c          	mov    %eax,0xc(%esp)
  101cec:	b8 b0 cd 10 00       	mov    $0x10cdb0,%eax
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
  101d95:	a3 88 18 15 00       	mov    %eax,0x151888
    return delta / ms;
  101d9a:	d1 ea                	shr    $1,%edx
        tsc_per_ms = ret;
  101d9c:	89 15 8c 18 15 00    	mov    %edx,0x15188c
        KERN_DEBUG("TSC freq = %u.%03u MHz.\n",tsc_per_ms / 1000, tsc_per_ms % 1000);
  101da2:	a1 88 18 15 00       	mov    0x151888,%eax
  101da7:	8b 15 8c 18 15 00    	mov    0x15188c,%edx
  101dad:	8b 35 88 18 15 00    	mov    0x151888,%esi
  101db3:	8b 3d 8c 18 15 00    	mov    0x15188c,%edi
  101db9:	89 04 24             	mov    %eax,(%esp)
  101dbc:	89 54 24 04          	mov    %edx,0x4(%esp)
  101dc0:	e8 6b 9e 00 00       	call   10bc30 <__umoddi3>
  101dc5:	89 34 24             	mov    %esi,(%esp)
  101dc8:	89 7c 24 04          	mov    %edi,0x4(%esp)
  101dcc:	89 44 24 14          	mov    %eax,0x14(%esp)
  101dd0:	b8 e8 03 00 00       	mov    $0x3e8,%eax
  101dd5:	89 44 24 08          	mov    %eax,0x8(%esp)
  101dd9:	31 c0                	xor    %eax,%eax
  101ddb:	89 44 24 0c          	mov    %eax,0xc(%esp)
  101ddf:	89 54 24 18          	mov    %edx,0x18(%esp)
  101de3:	e8 28 9d 00 00       	call   10bb10 <__udivdi3>
  101de8:	c7 04 24 10 bf 10 00 	movl   $0x10bf10,(%esp)
  101def:	89 44 24 0c          	mov    %eax,0xc(%esp)
  101df3:	b8 1f bf 10 00       	mov    $0x10bf1f,%eax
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
  101e30:	c7 04 24 10 bf 10 00 	movl   $0x10bf10,(%esp)
  101e37:	b8 38 bf 10 00       	mov    $0x10bf38,%eax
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
  101e5c:	c7 04 24 10 bf 10 00 	movl   $0x10bf10,(%esp)
  101e63:	b8 56 bf 10 00       	mov    $0x10bf56,%eax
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
  101e8b:	b9 6f bf 10 00       	mov    $0x10bf6f,%ecx
  101e90:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  101e94:	89 5c 24 04          	mov    %ebx,0x4(%esp)
  101e98:	c7 04 24 10 bf 10 00 	movl   $0x10bf10,(%esp)
  101e9f:	e8 3c 29 00 00       	call   1047e0 <debug_normal>
        tsc_per_ms = 1000000;
  101ea4:	89 35 88 18 15 00    	mov    %esi,0x151888
  101eaa:	89 3d 8c 18 15 00    	mov    %edi,0x15188c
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
  101edf:	e8 2c 9c 00 00       	call   10bb10 <__udivdi3>
		KERN_INFO ("TSC read from KVM: %u.%03u MHz.\n",
  101ee4:	89 74 24 0c          	mov    %esi,0xc(%esp)
		tsc_per_ms = kvm_get_tsc_hz() / 1000llu;
  101ee8:	a3 88 18 15 00       	mov    %eax,0x151888
  101eed:	89 15 8c 18 15 00    	mov    %edx,0x15188c
		KERN_INFO ("TSC read from KVM: %u.%03u MHz.\n",
  101ef3:	a1 88 18 15 00       	mov    0x151888,%eax
  101ef8:	8b 15 8c 18 15 00    	mov    0x15188c,%edx
  101efe:	8b 0d 88 18 15 00    	mov    0x151888,%ecx
  101f04:	8b 1d 8c 18 15 00    	mov    0x15188c,%ebx
  101f0a:	89 04 24             	mov    %eax,(%esp)
  101f0d:	89 54 24 04          	mov    %edx,0x4(%esp)
  101f11:	89 4c 24 20          	mov    %ecx,0x20(%esp)
  101f15:	89 5c 24 24          	mov    %ebx,0x24(%esp)
  101f19:	bb e8 03 00 00       	mov    $0x3e8,%ebx
  101f1e:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  101f22:	e8 09 9d 00 00       	call   10bc30 <__umoddi3>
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
  101f51:	e8 ba 9b 00 00       	call   10bb10 <__udivdi3>
  101f56:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  101f5a:	c7 04 24 8c cd 10 00 	movl   $0x10cd8c,(%esp)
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
  101f97:	8b 15 88 18 15 00    	mov    0x151888,%edx
{
  101f9d:	8b 44 24 18          	mov    0x18(%esp),%eax
    volatile uint64_t ticks = tsc_per_ms * ms;
  101fa1:	8b 1d 8c 18 15 00    	mov    0x15188c,%ebx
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
  10200c:	a1 88 18 15 00       	mov    0x151888,%eax
  102011:	31 c9                	xor    %ecx,%ecx
  102013:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  102017:	8b 15 8c 18 15 00    	mov    0x15188c,%edx
{
  10201d:	89 5c 24 20          	mov    %ebx,0x20(%esp)
  102021:	8b 5c 24 28          	mov    0x28(%esp),%ebx
    volatile uint64_t ticks = tsc_per_ms / 1000 * us;
  102025:	89 04 24             	mov    %eax,(%esp)
  102028:	89 54 24 04          	mov    %edx,0x4(%esp)
  10202c:	e8 df 9a 00 00       	call   10bb10 <__udivdi3>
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
  1021af:	e8 dc 72 00 00       	call   109490 <trap>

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
  102340:	b8 89 bf 10 00       	mov    $0x10bf89,%eax
  102345:	ba 2c be 10 00       	mov    $0x10be2c,%edx
  10234a:	89 44 24 0c          	mov    %eax,0xc(%esp)
  10234e:	b9 34 00 00 00       	mov    $0x34,%ecx
  102353:	89 54 24 08          	mov    %edx,0x8(%esp)
  102357:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  10235b:	c7 04 24 96 bf 10 00 	movl   $0x10bf96,(%esp)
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
  102408:	b8 a6 bf 10 00       	mov    $0x10bfa6,%eax
  10240d:	ba 2c be 10 00       	mov    $0x10be2c,%edx
  102412:	89 44 24 0c          	mov    %eax,0xc(%esp)
  102416:	b9 42 00 00 00       	mov    $0x42,%ecx
  10241b:	89 54 24 08          	mov    %edx,0x8(%esp)
  10241f:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  102423:	c7 04 24 96 bf 10 00 	movl   $0x10bf96,(%esp)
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
  1024a0:	b8 89 bf 10 00       	mov    $0x10bf89,%eax
  1024a5:	ba 2c be 10 00       	mov    $0x10be2c,%edx
  1024aa:	89 44 24 0c          	mov    %eax,0xc(%esp)
  1024ae:	b9 55 00 00 00       	mov    $0x55,%ecx
  1024b3:	89 54 24 08          	mov    %edx,0x8(%esp)
  1024b7:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  1024bb:	c7 04 24 96 bf 10 00 	movl   $0x10bf96,(%esp)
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
  102568:	b8 b3 bf 10 00       	mov    $0x10bfb3,%eax
  10256d:	ba 2c be 10 00       	mov    $0x10be2c,%edx
  102572:	89 44 24 0c          	mov    %eax,0xc(%esp)
  102576:	b9 63 00 00 00       	mov    $0x63,%ecx
  10257b:	89 54 24 08          	mov    %edx,0x8(%esp)
  10257f:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  102583:	c7 04 24 96 bf 10 00 	movl   $0x10bf96,(%esp)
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
  1025a4:	a3 90 18 15 00       	mov    %eax,0x151890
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
  1025b7:	a1 90 18 15 00       	mov    0x151890,%eax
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
  10266d:	a1 90 18 15 00       	mov    0x151890,%eax
  102672:	8b 80 90 03 00 00    	mov    0x390(%eax),%eax
  102678:	89 44 24 18          	mov    %eax,0x18(%esp)
    timer = timer1 = timer2 = lapic_read(LAPIC_TCCR);
  10267c:	89 c3                	mov    %eax,%ebx
    while ((inb(0x61) & 0x20) == 0) {
  10267e:	eb 1a                	jmp    10269a <lapic_init+0xea>
    return lapic[index];
  102680:	a1 90 18 15 00       	mov    0x151890,%eax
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
  1026c4:	c7 04 24 c9 bf 10 00 	movl   $0x10bfc9,(%esp)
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
  1026e8:	b8 da bf 10 00       	mov    $0x10bfda,%eax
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
  10271e:	bd f7 bf 10 00       	mov    $0x10bff7,%ebp
  102723:	89 44 24 04          	mov    %eax,0x4(%esp)
  102727:	89 6c 24 08          	mov    %ebp,0x8(%esp)
  10272b:	c7 04 24 c9 bf 10 00 	movl   $0x10bfc9,(%esp)
  102732:	e8 a9 20 00 00       	call   1047e0 <debug_normal>
    lapic[index] = value;
  102737:	a1 90 18 15 00       	mov    0x151890,%eax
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
  102800:	c7 04 24 c9 bf 10 00 	movl   $0x10bfc9,(%esp)
  102807:	8b 74 24 14          	mov    0x14(%esp),%esi
  10280b:	b8 d8 cd 10 00       	mov    $0x10cdd8,%eax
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
  102832:	a1 90 18 15 00       	mov    0x151890,%eax
  102837:	e9 b8 fd ff ff       	jmp    1025f4 <lapic_init+0x44>
  10283c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        KERN_WARN("Failed to calibrate internal timer of LAPIC.\n");
  102840:	bb 0c ce 10 00       	mov    $0x10ce0c,%ebx
  102845:	be 79 00 00 00       	mov    $0x79,%esi
  10284a:	89 5c 24 08          	mov    %ebx,0x8(%esp)
        KERN_DEBUG("Assume LAPIC timer freq = 0.5 GHz.\n");
  10284e:	bf 3c ce 10 00       	mov    $0x10ce3c,%edi
  102853:	bd 7a 00 00 00       	mov    $0x7a,%ebp
        KERN_WARN("Failed to calibrate internal timer of LAPIC.\n");
  102858:	89 74 24 04          	mov    %esi,0x4(%esp)
  10285c:	c7 04 24 c9 bf 10 00 	movl   $0x10bfc9,(%esp)
  102863:	e8 e8 20 00 00       	call   104950 <debug_warn>
        KERN_DEBUG("Assume LAPIC timer freq = 0.5 GHz.\n");
  102868:	89 7c 24 08          	mov    %edi,0x8(%esp)
  10286c:	bf 20 a1 07 00       	mov    $0x7a120,%edi
  102871:	89 6c 24 04          	mov    %ebp,0x4(%esp)
  102875:	c7 04 24 c9 bf 10 00 	movl   $0x10bfc9,(%esp)
  10287c:	e8 5f 1f 00 00       	call   1047e0 <debug_normal>
        lapic_ticks_per_ms = 500000;
  102881:	e9 8f fe ff ff       	jmp    102715 <lapic_init+0x165>
        KERN_PANIC("NO LAPIC");
  102886:	c7 04 24 c9 bf 10 00 	movl   $0x10bfc9,(%esp)
  10288d:	bb c0 bf 10 00       	mov    $0x10bfc0,%ebx
  102892:	be 62 00 00 00       	mov    $0x62,%esi
  102897:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  10289b:	89 74 24 04          	mov    %esi,0x4(%esp)
  10289f:	e8 8c 1f 00 00       	call   104830 <debug_panic>
    lapic[index] = value;
  1028a4:	a1 90 18 15 00       	mov    0x151890,%eax
  1028a9:	e9 16 fd ff ff       	jmp    1025c4 <lapic_init+0x14>
  1028ae:	66 90                	xchg   %ax,%ax

001028b0 <lapic_eoi>:
/*
 * Acknowledge the end of interrupts.
 */
void lapic_eoi(void)
{
    if (lapic)
  1028b0:	a1 90 18 15 00       	mov    0x151890,%eax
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
  102924:	a1 90 18 15 00       	mov    0x151890,%eax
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
  102984:	a1 90 18 15 00       	mov    0x151890,%eax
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
  1029b5:	a1 90 18 15 00       	mov    0x151890,%eax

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
  1029d5:	a1 90 18 15 00       	mov    0x151890,%eax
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
  102a18:	c7 04 24 c9 bf 10 00 	movl   $0x10bfc9,(%esp)
  102a1f:	b8 60 ce 10 00       	mov    $0x10ce60,%eax
  102a24:	89 44 24 0c          	mov    %eax,0xc(%esp)
  102a28:	b8 2c be 10 00       	mov    $0x10be2c,%eax
  102a2d:	89 44 24 08          	mov    %eax,0x8(%esp)
  102a31:	b8 e4 00 00 00       	mov    $0xe4,%eax
  102a36:	89 44 24 04          	mov    %eax,0x4(%esp)
  102a3a:	e8 f1 1d 00 00       	call   104830 <debug_panic>
    KERN_ASSERT(vector >= T_IPI0);
  102a3f:	80 7c 24 20 3e       	cmpb   $0x3e,0x20(%esp)
  102a44:	0f 87 6b ff ff ff    	ja     1029b5 <lapic_send_ipi+0x25>
  102a4a:	b8 0d c0 10 00       	mov    $0x10c00d,%eax
  102a4f:	ba 2c be 10 00       	mov    $0x10be2c,%edx
  102a54:	89 44 24 0c          	mov    %eax,0xc(%esp)
  102a58:	b9 e6 00 00 00       	mov    $0xe6,%ecx
  102a5d:	89 54 24 08          	mov    %edx,0x8(%esp)
  102a61:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  102a65:	c7 04 24 c9 bf 10 00 	movl   $0x10bfc9,(%esp)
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
  102a83:	83 3d a0 18 15 00 0f 	cmpl   $0xf,0x1518a0
  102a8a:	7f 44                	jg     102ad0 <ioapic_register+0x50>
        KERN_WARN("CertiKOS cannot manipulate more than %d IOAPICs.\n", MAX_IOAPIC);
        return;
    }

    ioapics[ioapic_num] = (ioapic_t *) addr;
  102a8c:	a1 a0 18 15 00       	mov    0x1518a0,%eax
  102a91:	8b 54 24 14          	mov    0x14(%esp),%edx
    ioapicid[ioapic_num] = id;
  102a95:	0f b6 4c 24 18       	movzbl 0x18(%esp),%ecx
    ioapics[ioapic_num] = (ioapic_t *) addr;
  102a9a:	89 14 85 20 19 15 00 	mov    %edx,0x151920(,%eax,4)
    ioapicid[ioapic_num] = id;
  102aa1:	a1 a0 18 15 00       	mov    0x1518a0,%eax
    gsi[ioapic_num] = g;
  102aa6:	8b 54 24 1c          	mov    0x1c(%esp),%edx
    ioapicid[ioapic_num] = id;
  102aaa:	88 88 00 19 15 00    	mov    %cl,0x151900(%eax)
    gsi[ioapic_num] = g;
  102ab0:	a1 a0 18 15 00       	mov    0x1518a0,%eax
  102ab5:	89 14 85 c0 18 15 00 	mov    %edx,0x1518c0(,%eax,4)

    ioapic_num++;
  102abc:	ff 05 a0 18 15 00    	incl   0x1518a0
}
  102ac2:	83 c4 10             	add    $0x10,%esp
  102ac5:	c3                   	ret
  102ac6:	66 90                	xchg   %ax,%ax
  102ac8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  102acf:	00 
        KERN_WARN("CertiKOS cannot manipulate more than %d IOAPICs.\n", MAX_IOAPIC);
  102ad0:	b8 10 00 00 00       	mov    $0x10,%eax
  102ad5:	ba a8 ce 10 00       	mov    $0x10cea8,%edx
  102ada:	89 44 24 0c          	mov    %eax,0xc(%esp)
  102ade:	b9 1f 00 00 00       	mov    $0x1f,%ecx
  102ae3:	89 54 24 08          	mov    %edx,0x8(%esp)
  102ae7:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  102aeb:	c7 04 24 1e c0 10 00 	movl   $0x10c01e,(%esp)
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
  102b00:	a1 a0 18 15 00       	mov    0x1518a0,%eax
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
  102b20:	8b 1c bd 20 19 15 00 	mov    0x151920(,%edi,4),%ebx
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
  102b3d:	0f b6 87 00 19 15 00 	movzbl 0x151900(%edi),%eax
    base->reg = reg;
  102b44:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
            ioapic_write(ioapic, IOAPIC_ID, ioapicid[i] << 24);
  102b4a:	c1 e0 18             	shl    $0x18,%eax
    base->data = data;
  102b4d:	89 43 10             	mov    %eax,0x10(%ebx)
            id = ioapicid[i];
  102b50:	0f b6 87 00 19 15 00 	movzbl 0x151900(%edi),%eax
        }

        if (id != ioapicid[i])
  102b57:	38 87 00 19 15 00    	cmp    %al,0x151900(%edi)
  102b5d:	74 30                	je     102b8f <ioapic_init+0x8f>
            KERN_WARN("ioapic_init: id %d != ioapicid %d\n", id, ioapicid[i]);
  102b5f:	0f b6 97 00 19 15 00 	movzbl 0x151900(%edi),%edx
  102b66:	0f b6 c0             	movzbl %al,%eax
  102b69:	89 44 24 0c          	mov    %eax,0xc(%esp)
  102b6d:	b8 dc ce 10 00       	mov    $0x10cedc,%eax
  102b72:	89 44 24 08          	mov    %eax,0x8(%esp)
  102b76:	c7 04 24 1e c0 10 00 	movl   $0x10c01e,(%esp)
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
  102bd5:	39 3d a0 18 15 00    	cmp    %edi,0x1518a0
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
  102bf0:	b9 30 c0 10 00       	mov    $0x10c030,%ecx
  102bf5:	be 2c be 10 00       	mov    $0x10be2c,%esi
  102bfa:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  102bfe:	bd 2f 00 00 00       	mov    $0x2f,%ebp
  102c03:	89 74 24 08          	mov    %esi,0x8(%esp)
  102c07:	89 6c 24 04          	mov    %ebp,0x4(%esp)
  102c0b:	c7 04 24 1e c0 10 00 	movl   $0x10c01e,(%esp)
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
  102c43:	a1 a0 18 15 00       	mov    0x1518a0,%eax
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
  102c60:	8b 3c b5 20 19 15 00 	mov    0x151920(,%esi,4),%edi
    base->reg = reg;
  102c67:	c7 07 01 00 00 00    	movl   $0x1,(%edi)
    return base->data;
  102c6d:	8b 47 10             	mov    0x10(%edi),%eax
        if (irq >= gsi[i] && irq <= gsi[i] + maxintr) {
  102c70:	3b 2c b5 c0 18 15 00 	cmp    0x1518c0(,%esi,4),%ebp
  102c77:	7c 11                	jl     102c8a <ioapic_enable+0x6a>
        int maxintr = (ioapic_read(ioapic, IOAPIC_VER) >> 16) & 0xFF;
  102c79:	c1 e8 10             	shr    $0x10,%eax
  102c7c:	0f b6 c0             	movzbl %al,%eax
        if (irq >= gsi[i] && irq <= gsi[i] + maxintr) {
  102c7f:	03 04 b5 c0 18 15 00 	add    0x1518c0(,%esi,4),%eax
  102c86:	39 c5                	cmp    %eax,%ebp
  102c88:	7e 26                	jle    102cb0 <ioapic_enable+0x90>
    for (i = 0; i < ioapic_num; i++) {
  102c8a:	46                   	inc    %esi
  102c8b:	39 35 a0 18 15 00    	cmp    %esi,0x1518a0
  102c91:	7f cd                	jg     102c60 <ioapic_enable+0x40>
  102c93:	8b 7c 24 0c          	mov    0xc(%esp),%edi
  102c97:	8b 6c 24 10          	mov    0x10(%esp),%ebp
                         apicid << 24);
            break;
        }
    }

    if (i == ioapic_num)
  102c9b:	39 35 a0 18 15 00    	cmp    %esi,0x1518a0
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
  102cbb:	8b 0c b5 c0 18 15 00 	mov    0x1518c0(,%esi,4),%ecx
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
  102cd6:	8b 14 b5 c0 18 15 00 	mov    0x1518c0(,%esi,4),%edx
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
  102cf3:	39 35 a0 18 15 00    	cmp    %esi,0x1518a0
  102cf9:	75 a8                	jne    102ca3 <ioapic_enable+0x83>
        KERN_PANIC("Cannot enable IRQ %d on IOAPIC.\n", irq);
  102cfb:	89 5c 24 24          	mov    %ebx,0x24(%esp)
}
  102cff:	8b 74 24 08          	mov    0x8(%esp),%esi
        KERN_PANIC("Cannot enable IRQ %d on IOAPIC.\n", irq);
  102d03:	b8 00 cf 10 00       	mov    $0x10cf00,%eax
}
  102d08:	8b 5c 24 04          	mov    0x4(%esp),%ebx
        KERN_PANIC("Cannot enable IRQ %d on IOAPIC.\n", irq);
  102d0c:	ba 5d 00 00 00       	mov    $0x5d,%edx
  102d11:	b9 1e c0 10 00       	mov    $0x10c01e,%ecx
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
  102d40:	a1 a0 18 15 00       	mov    0x1518a0,%eax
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
  102d54:	3b 05 a0 18 15 00    	cmp    0x1518a0,%eax
  102d5a:	73 0c                	jae    102d68 <ioapic_get+0x18>
        return NULL;
    return ioapics[idx];
  102d5c:	8b 04 85 20 19 15 00 	mov    0x151920(,%eax,4),%eax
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
  102d99:	ba 3f c0 10 00       	mov    $0x10c03f,%edx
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
  102e00:	0f b6 05 61 19 15 00 	movzbl 0x151961,%eax
  102e07:	3c 01                	cmp    $0x1,%al
  102e09:	0f 84 b9 01 00 00    	je     102fc8 <pcpu_mp_init+0x1c8>
{
  102e0f:	83 ec 24             	sub    $0x24,%esp
        return TRUE;

    KERN_INFO("\n");
  102e12:	c7 04 24 b4 c3 10 00 	movl   $0x10c3b4,(%esp)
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
  102e69:	a2 60 19 15 00       	mov    %al,0x151960
    lapic_register(madt->lapic_addr);
  102e6e:	8b 46 24             	mov    0x24(%esi),%eax
  102e71:	89 04 24             	mov    %eax,(%esp)
  102e74:	e8 27 f7 ff ff       	call   1025a0 <lapic_register>
    e = (uint8_t *) madt + madt->length;
  102e79:	8b 5e 04             	mov    0x4(%esi),%ebx
    ncpu = 0;
  102e7c:	31 c0                	xor    %eax,%eax
  102e7e:	a3 64 19 15 00       	mov    %eax,0x151964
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
  102eac:	c7 04 24 68 cf 10 00 	movl   $0x10cf68,(%esp)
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
  102ed3:	c7 04 24 79 c0 10 00 	movl   $0x10c079,(%esp)
  102eda:	89 44 24 08          	mov    %eax,0x8(%esp)
  102ede:	a1 64 19 15 00       	mov    0x151964,%eax
  102ee3:	89 44 24 04          	mov    %eax,0x4(%esp)
  102ee7:	e8 b4 18 00 00       	call   1047a0 <debug_info>
            if (!found_bsp) {
  102eec:	80 7c 24 10 00       	cmpb   $0x0,0x10(%esp)
  102ef1:	0f 85 d9 00 00 00    	jne    102fd0 <pcpu_mp_init+0x1d0>
                KERN_INFO("BSP\n");
  102ef7:	c7 04 24 90 c0 10 00 	movl   $0x10c090,(%esp)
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
  102f2d:	ff 05 64 19 15 00    	incl   0x151964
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
  102f5a:	bb 0a 33 11 00       	mov    $0x11330a,%ebx
  102f5f:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  102f63:	89 5c 24 04          	mov    %ebx,0x4(%esp)
  102f67:	e8 14 15 00 00       	call   104480 <memmove>
            _binary___obj_kern_init_boot_ap_start,
            (size_t) _binary___obj_kern_init_boot_ap_size);

    mp_inited = TRUE;
  102f6c:	b0 01                	mov    $0x1,%al
  102f6e:	a2 61 19 15 00       	mov    %al,0x151961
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
  102f93:	c7 04 24 44 cf 10 00 	movl   $0x10cf44,(%esp)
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
  102fd0:	c7 04 24 95 c0 10 00 	movl   $0x10c095,(%esp)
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
  103070:	c7 04 24 55 c0 10 00 	movl   $0x10c055,(%esp)
  103077:	b8 44 c0 10 00       	mov    $0x10c044,%eax
  10307c:	89 44 24 08          	mov    %eax,0x8(%esp)
  103080:	b8 4f 01 00 00       	mov    $0x14f,%eax
  103085:	89 44 24 04          	mov    %eax,0x4(%esp)
  103089:	e8 52 17 00 00       	call   1047e0 <debug_normal>
    KERN_DEBUG("Use the fallback multiprocessor initialization.\n");
  10308e:	c7 04 24 55 c0 10 00 	movl   $0x10c055,(%esp)
  103095:	b8 8c cf 10 00       	mov    $0x10cf8c,%eax
  10309a:	ba ac 01 00 00       	mov    $0x1ac,%edx
  10309f:	89 44 24 08          	mov    %eax,0x8(%esp)
  1030a3:	89 54 24 04          	mov    %edx,0x4(%esp)
  1030a7:	e8 34 17 00 00       	call   1047e0 <debug_normal>
    if (mp_inited == TRUE)
  1030ac:	0f b6 05 61 19 15 00 	movzbl 0x151961,%eax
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
  10311d:	b8 99 c0 10 00       	mov    $0x10c099,%eax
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
  103179:	89 1d 64 19 15 00    	mov    %ebx,0x151964
    for (p = (uint8_t *) (conf + 1), e = (uint8_t *) conf + conf->length; p < e;) {
  10317f:	8d 5d 2c             	lea    0x2c(%ebp),%ebx
    ismp = 1;
  103182:	88 0d 60 19 15 00    	mov    %cl,0x151960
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
  1031db:	c7 04 24 44 cf 10 00 	movl   $0x10cf44,(%esp)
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
  10321f:	a2 60 19 15 00       	mov    %al,0x151960
}
  103224:	8b 74 24 18          	mov    0x18(%esp),%esi
        return FALSE;
  103228:	31 c0                	xor    %eax,%eax
        ncpu = 1;
  10322a:	89 15 64 19 15 00    	mov    %edx,0x151964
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
  103262:	b8 c0 cf 10 00       	mov    $0x10cfc0,%eax
  103267:	89 44 24 08          	mov    %eax,0x8(%esp)
  10326b:	b8 28 01 00 00       	mov    $0x128,%eax
  103270:	89 44 24 04          	mov    %eax,0x4(%esp)
  103274:	c7 04 24 55 c0 10 00 	movl   $0x10c055,(%esp)
  10327b:	e8 d0 16 00 00       	call   104950 <debug_warn>
  103280:	e9 38 ff ff ff       	jmp    1031bd <pcpu_mp_init+0x3bd>
  103285:	8d 76 00             	lea    0x0(%esi),%esi
    if (mp->imcrp) {
  103288:	80 7e 0c 00          	cmpb   $0x0,0xc(%esi)
  10328c:	0f 85 48 01 00 00    	jne    1033da <pcpu_mp_init+0x5da>
    memcpy((uint8_t *) 0x8000,
  103292:	c7 04 24 00 80 00 00 	movl   $0x8000,(%esp)
  103299:	b9 62 00 00 00       	mov    $0x62,%ecx
  10329e:	bb 0a 33 11 00       	mov    $0x11330a,%ebx
  1032a3:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  1032a7:	89 5c 24 04          	mov    %ebx,0x4(%esp)
  1032ab:	e8 70 12 00 00       	call   104520 <memcpy>
    mp_inited = TRUE;
  1032b0:	b0 01                	mov    $0x1,%al
  1032b2:	8b 6c 24 20          	mov    0x20(%esp),%ebp
  1032b6:	a2 61 19 15 00       	mov    %al,0x151961
    return TRUE;
  1032bb:	e9 b3 fc ff ff       	jmp    102f73 <pcpu_mp_init+0x173>
        KERN_DEBUG("Not found MADT.\n");
  1032c0:	c7 04 24 55 c0 10 00 	movl   $0x10c055,(%esp)
  1032c7:	b8 68 c0 10 00       	mov    $0x10c068,%eax
  1032cc:	ba 5e 01 00 00       	mov    $0x15e,%edx
  1032d1:	89 44 24 08          	mov    %eax,0x8(%esp)
  1032d5:	89 54 24 04          	mov    %edx,0x4(%esp)
  1032d9:	e8 02 15 00 00       	call   1047e0 <debug_normal>
        goto fallback;
  1032de:	e9 ab fd ff ff       	jmp    10308e <pcpu_mp_init+0x28e>
  1032e3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
            KERN_INFO("\tCPU%d: APIC id = %x, ", ncpu, proc->apicid);
  1032e8:	0f b6 43 01          	movzbl 0x1(%ebx),%eax
  1032ec:	c7 04 24 79 c0 10 00 	movl   $0x10c079,(%esp)
  1032f3:	89 44 24 08          	mov    %eax,0x8(%esp)
  1032f7:	a1 64 19 15 00       	mov    0x151964,%eax
  1032fc:	89 44 24 04          	mov    %eax,0x4(%esp)
  103300:	e8 9b 14 00 00       	call   1047a0 <debug_info>
            if (proc->flags & MPBOOT) {
  103305:	f6 43 03 02          	testb  $0x2,0x3(%ebx)
  103309:	0f 85 a4 00 00 00    	jne    1033b3 <pcpu_mp_init+0x5b3>
                KERN_INFO("AP.\n");
  10330f:	c7 04 24 a4 c0 10 00 	movl   $0x10c0a4,(%esp)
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
  10333a:	ff 05 64 19 15 00    	incl   0x151964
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
  10337d:	b8 3f c0 10 00       	mov    $0x10c03f,%eax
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
  1033b3:	c7 04 24 9e c0 10 00 	movl   $0x10c09e,(%esp)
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
  103415:	c7 04 24 55 c0 10 00 	movl   $0x10c055,(%esp)
  10341c:	be 24 cf 10 00       	mov    $0x10cf24,%esi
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
  10344f:	3b 1d 64 19 15 00    	cmp    0x151964,%ebx
  103455:	73 69                	jae    1034c0 <pcpu_boot_ap+0x80>
    KERN_ASSERT(get_pcpu_inited_info(cpu_idx) == TRUE);
  103457:	89 1c 24             	mov    %ebx,(%esp)
  10345a:	e8 f1 2f 00 00       	call   106450 <get_pcpu_inited_info>
  10345f:	fe c8                	dec    %al
  103461:	74 27                	je     10348a <pcpu_boot_ap+0x4a>
  103463:	c7 04 24 55 c0 10 00 	movl   $0x10c055,(%esp)
  10346a:	b8 08 d0 10 00       	mov    $0x10d008,%eax
  10346f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  103473:	b8 2c be 10 00       	mov    $0x10be2c,%eax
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
  1034a3:	80 3d 61 19 15 00 01 	cmpb   $0x1,0x151961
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
  1034c0:	c7 04 24 55 c0 10 00 	movl   $0x10c055,(%esp)
  1034c7:	b8 e0 cf 10 00       	mov    $0x10cfe0,%eax
  1034cc:	ba b7 01 00 00       	mov    $0x1b7,%edx
  1034d1:	89 44 24 0c          	mov    %eax,0xc(%esp)
  1034d5:	b8 2c be 10 00       	mov    $0x10be2c,%eax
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
  10351c:	b8 10 66 10 00       	mov    $0x106610,%eax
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
  103532:	3b 1d 64 19 15 00    	cmp    0x151964,%ebx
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
  103580:	b8 50 d0 10 00       	mov    $0x10d050,%eax
  103585:	ba 2c be 10 00       	mov    $0x10be2c,%edx
  10358a:	89 44 24 0c          	mov    %eax,0xc(%esp)
  10358e:	b9 cd 01 00 00       	mov    $0x1cd,%ecx
  103593:	89 54 24 08          	mov    %edx,0x8(%esp)
  103597:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  10359b:	c7 04 24 55 c0 10 00 	movl   $0x10c055,(%esp)
  1035a2:	e8 89 12 00 00       	call   104830 <debug_panic>
        return 0;
  1035a7:	31 c0                	xor    %eax,%eax
  1035a9:	eb c4                	jmp    10356f <pcpu_boot_ap+0x12f>
  1035ab:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  1035b0:	89 44 24 10          	mov    %eax,0x10(%esp)
    KERN_ASSERT(0 <= cpu_idx && cpu_idx < ncpu);
  1035b4:	b8 2c be 10 00       	mov    $0x10be2c,%eax
  1035b9:	b9 30 d0 10 00       	mov    $0x10d030,%ecx
  1035be:	89 44 24 08          	mov    %eax,0x8(%esp)
  1035c2:	b8 ea 01 00 00       	mov    $0x1ea,%eax
  1035c7:	89 44 24 04          	mov    %eax,0x4(%esp)
  1035cb:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  1035cf:	c7 04 24 55 c0 10 00 	movl   $0x10c055,(%esp)
  1035d6:	e8 55 12 00 00       	call   104830 <debug_panic>
  1035db:	8b 44 24 10          	mov    0x10(%esp),%eax
  1035df:	e9 56 ff ff ff       	jmp    10353a <pcpu_boot_ap+0xfa>
  1035e4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    KERN_ASSERT(f != NULL);
  1035e8:	c7 04 24 55 c0 10 00 	movl   $0x10c055,(%esp)
  1035ef:	b8 a9 c0 10 00       	mov    $0x10c0a9,%eax
  1035f4:	ba b9 01 00 00       	mov    $0x1b9,%edx
  1035f9:	89 44 24 0c          	mov    %eax,0xc(%esp)
  1035fd:	b8 2c be 10 00       	mov    $0x10be2c,%eax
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
  10368c:	b9 e8 c0 10 00       	mov    $0x10c0e8,%ecx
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
  10378b:	bf bc c0 10 00       	mov    $0x10c0bc,%edi
    cpuid(0x80000000, &eax, &ebx, &ecx, &edx);
  103790:	89 44 24 0c          	mov    %eax,0xc(%esp)
  103794:	8d 44 24 6c          	lea    0x6c(%esp),%eax
  103798:	89 44 24 08          	mov    %eax,0x8(%esp)
  10379c:	89 6c 24 04          	mov    %ebp,0x4(%esp)
    KERN_INFO("CPU%d: %s, FAMILY %d(%d), MODEL %d(%d), STEP %d, "
  1037a0:	bd cc c0 10 00       	mov    $0x10c0cc,%ebp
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
  1037c0:	b9 b3 c0 10 00       	mov    $0x10c0b3,%ecx
  1037c5:	8b 73 38             	mov    0x38(%ebx),%esi
  1037c8:	f7 c2 00 00 80 00    	test   $0x800000,%edx
  1037ce:	89 74 24 4c          	mov    %esi,0x4c(%esp)
  1037d2:	be db c0 10 00       	mov    $0x10c0db,%esi
    pcpu_print_cpuinfo(get_pcpu_idx(), cpuinfo);
  1037d7:	89 44 24 64          	mov    %eax,0x64(%esp)
    KERN_INFO("CPU%d: %s, FAMILY %d(%d), MODEL %d(%d), STEP %d, "
  1037db:	b8 b5 c3 10 00       	mov    $0x10c3b5,%eax
  1037e0:	0f 44 c8             	cmove  %eax,%ecx
  1037e3:	f7 c2 00 00 10 00    	test   $0x100000,%edx
  1037e9:	89 4c 24 60          	mov    %ecx,0x60(%esp)
  1037ed:	0f 44 f8             	cmove  %eax,%edi
  1037f0:	b9 c4 c0 10 00       	mov    $0x10c0c4,%ecx
  1037f5:	89 7c 24 5c          	mov    %edi,0x5c(%esp)
  1037f9:	f7 c2 00 00 08 00    	test   $0x80000,%edx
  1037ff:	bf d4 c0 10 00       	mov    $0x10c0d4,%edi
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
  10382d:	be e2 c0 10 00       	mov    $0x10c0e2,%esi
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
  1038a4:	c7 04 24 74 d0 10 00 	movl   $0x10d074,(%esp)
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
  10395c:	8b 14 d5 a0 df 10 00 	mov    0x10dfa0(,%edx,8),%edx
  103963:	89 53 38             	mov    %edx,0x38(%ebx)
                cpuinfo->l1_cache_line_size = intel_cache_info[desc[j]][1];
  103966:	0f b6 48 ff          	movzbl -0x1(%eax),%ecx
            for (j = 0; j < 4; j++) {
  10396a:	39 f8                	cmp    %edi,%eax
                cpuinfo->l1_cache_line_size = intel_cache_info[desc[j]][1];
  10396c:	8b 0c cd a4 df 10 00 	mov    0x10dfa4(,%ecx,8),%ecx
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
  1039d0:	c7 04 24 55 c0 10 00 	movl   $0x10c055,(%esp)
  1039d7:	b8 e4 d0 10 00       	mov    $0x10d0e4,%eax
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
  103a01:	bf f5 c0 10 00       	mov    $0x10c0f5,%edi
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
  103a80:	a1 64 19 15 00       	mov    0x151964,%eax
  103a85:	c3                   	ret
  103a86:	66 90                	xchg   %ax,%ax
  103a88:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  103a8f:	00 

00103a90 <pcpu_is_smp>:
}
  103a90:	0f b6 05 60 19 15 00 	movzbl 0x151960,%eax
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
  103ab0:	80 3d 61 19 15 00 01 	cmpb   $0x1,0x151961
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
  103ae7:	3b 1d 64 19 15 00    	cmp    0x151964,%ebx
  103aed:	72 2f                	jb     103b1e <pcpu_cpu_lapicid+0x4e>
  103aef:	89 44 24 10          	mov    %eax,0x10(%esp)
  103af3:	ba 2c be 10 00       	mov    $0x10be2c,%edx
  103af8:	b8 30 d0 10 00       	mov    $0x10d030,%eax
  103afd:	89 44 24 0c          	mov    %eax,0xc(%esp)
  103b01:	b9 ea 01 00 00       	mov    $0x1ea,%ecx
  103b06:	89 54 24 08          	mov    %edx,0x8(%esp)
  103b0a:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  103b0e:	c7 04 24 55 c0 10 00 	movl   $0x10c055,(%esp)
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
  103b3d:	89 1d 68 19 15 00    	mov    %ebx,0x151968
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
  103bab:	a1 68 19 15 00       	mov    0x151968,%eax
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
  103be7:	0f b7 05 08 33 11 00 	movzwl 0x113308,%eax
  103bee:	d3 c3                	rol    %cl,%ebx
  103bf0:	21 c3                	and    %eax,%ebx
  103bf2:	0f b7 db             	movzwl %bx,%ebx
    irqmask = mask;
  103bf5:	66 89 1d 08 33 11 00 	mov    %bx,0x113308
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
  103d59:	0f b7 05 08 33 11 00 	movzwl 0x113308,%eax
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
  103ec0:	c7 04 24 0c c1 10 00 	movl   $0x10c10c,(%esp)
  103ec7:	b8 02 c1 10 00       	mov    $0x10c102,%eax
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
  103ef3:	c7 04 24 74 19 15 00 	movl   $0x151974,(%esp)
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
  103f78:	89 15 6c 19 15 00    	mov    %edx,0x15196c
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
  103fa3:	c7 04 24 74 19 15 00 	movl   $0x151974,(%esp)
{
  103faa:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
    spinlock_acquire(&ide_lk);
  103fae:	e8 ed 20 00 00       	call   1060a0 <spinlock_acquire>
    if ((b = idequeue) == 0) {
  103fb3:	8b 1d 70 19 15 00    	mov    0x151970,%ebx
  103fb9:	85 db                	test   %ebx,%ebx
  103fbb:	0f 84 87 00 00 00    	je     104048 <ide_intr+0xa8>
        spinlock_release(&ide_lk);
        KERN_INFO("spurious IDE interrupt\n");
        return;
    }
    idequeue = b->qnext;
  103fc1:	8b 43 14             	mov    0x14(%ebx),%eax
  103fc4:	a3 70 19 15 00       	mov    %eax,0x151970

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
  103fda:	e8 51 44 00 00       	call   108430 <thread_wakeup>

    // Start disk on next buf in queue.
    if (idequeue != 0)
  103fdf:	a1 70 19 15 00       	mov    0x151970,%eax
  103fe4:	85 c0                	test   %eax,%eax
  103fe6:	74 05                	je     103fed <ide_intr+0x4d>
        ide_start(idequeue);
  103fe8:	e8 b3 fd ff ff       	call   103da0 <ide_start>

    spinlock_release(&ide_lk);
  103fed:	c7 04 24 74 19 15 00 	movl   $0x151974,(%esp)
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
  104048:	c7 04 24 74 19 15 00 	movl   $0x151974,(%esp)
  10404f:	e8 cc 20 00 00       	call   106120 <spinlock_release>
        KERN_INFO("spurious IDE interrupt\n");
  104054:	c7 04 24 20 c1 10 00 	movl   $0x10c120,(%esp)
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
  104098:	a1 6c 19 15 00       	mov    0x15196c,%eax
  10409d:	85 c0                	test   %eax,%eax
  10409f:	0f 84 db 00 00 00    	je     104180 <ide_rw+0x110>
        KERN_PANIC("ide_rw: ide disk 1 not present");

    spinlock_acquire(&ide_lk);
  1040a5:	c7 04 24 74 19 15 00 	movl   $0x151974,(%esp)
  1040ac:	e8 ef 1f 00 00       	call   1060a0 <spinlock_acquire>

    // Append b to idequeue.
    b->qnext = 0;
    for (pp = &idequeue; *pp; pp = &(*pp)->qnext)
  1040b1:	a1 70 19 15 00       	mov    0x151970,%eax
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
  1040de:	39 1d 70 19 15 00    	cmp    %ebx,0x151970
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
  104103:	ba 74 19 15 00       	mov    $0x151974,%edx
  104108:	89 54 24 04          	mov    %edx,0x4(%esp)
  10410c:	e8 ef 42 00 00       	call   108400 <thread_sleep>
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
  10411f:	b8 74 19 15 00       	mov    $0x151974,%eax
  104124:	89 44 24 14          	mov    %eax,0x14(%esp)
}
  104128:	83 c4 10             	add    $0x10,%esp
    spinlock_release(&ide_lk);
  10412b:	e9 f0 1f 00 00       	jmp    106120 <spinlock_release>
        KERN_PANIC("ide_rw: buf not busy");
  104130:	c7 04 24 0c c1 10 00 	movl   $0x10c10c,(%esp)
  104137:	ba 38 c1 10 00       	mov    $0x10c138,%edx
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
  10415c:	c7 04 24 0c c1 10 00 	movl   $0x10c10c,(%esp)
  104163:	b8 4d c1 10 00       	mov    $0x10c14d,%eax
  104168:	89 44 24 08          	mov    %eax,0x8(%esp)
  10416c:	b8 7b 00 00 00       	mov    $0x7b,%eax
  104171:	89 44 24 04          	mov    %eax,0x4(%esp)
  104175:	e8 b6 06 00 00       	call   104830 <debug_panic>
  10417a:	e9 12 ff ff ff       	jmp    104091 <ide_rw+0x21>
  10417f:	90                   	nop
        KERN_PANIC("ide_rw: ide disk 1 not present");
  104180:	c7 04 24 0c c1 10 00 	movl   $0x10c10c,(%esp)
  104187:	b9 08 d1 10 00       	mov    $0x10d108,%ecx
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
  1041b8:	ba 70 19 15 00       	mov    $0x151970,%edx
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
  10422d:	c7 04 24 63 c1 10 00 	movl   $0x10c163,(%esp)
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
  104397:	bb 80 19 15 00       	mov    $0x151980,%ebx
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
  1043b4:	8b 35 98 19 15 00    	mov    0x151998,%esi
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
  104743:	c7 04 24 a0 19 15 00 	movl   $0x1519a0,(%esp)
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
  104763:	c7 04 24 a0 19 15 00 	movl   $0x1519a0,(%esp)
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
  104783:	c7 04 24 a0 19 15 00 	movl   $0x1519a0,(%esp)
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
  1047a3:	c7 04 24 a0 19 15 00 	movl   $0x1519a0,(%esp)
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
  1047c3:	c7 04 24 a0 19 15 00 	movl   $0x1519a0,(%esp)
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
  1047e3:	c7 04 24 a0 19 15 00 	movl   $0x1519a0,(%esp)
  1047ea:	e8 41 1a 00 00       	call   106230 <reentrantlock_acquire>
    debug_lock();
    dprintf("[D] %s:%d: ", file, line);
  1047ef:	8b 44 24 14          	mov    0x14(%esp),%eax
  1047f3:	c7 04 24 6d c1 10 00 	movl   $0x10c16d,(%esp)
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
  10481f:	c7 04 24 a0 19 15 00 	movl   $0x1519a0,(%esp)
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
  104833:	c7 04 24 a0 19 15 00 	movl   $0x1519a0,(%esp)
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
  10484b:	c7 04 24 79 c1 10 00 	movl   $0x10c179,(%esp)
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
  10490d:	c7 04 24 85 c1 10 00 	movl   $0x10c185,(%esp)
  104914:	e8 97 01 00 00       	call   104ab0 <dprintf>
    for (i = 0; i < DEBUG_TRACEFRAMES && eips[i] != 0; i++)
  104919:	8d 44 24 34          	lea    0x34(%esp),%eax
  10491d:	39 d8                	cmp    %ebx,%eax
  10491f:	75 df                	jne    104900 <debug_panic+0xd0>

    dprintf("Kernel Panic !!!\n");
  104921:	c7 04 24 93 c1 10 00 	movl   $0x10c193,(%esp)
  104928:	e8 83 01 00 00       	call   104ab0 <dprintf>
    reentrantlock_release(&debug_lk);
  10492d:	c7 04 24 a0 19 15 00 	movl   $0x1519a0,(%esp)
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
  104953:	c7 04 24 a0 19 15 00 	movl   $0x1519a0,(%esp)
  10495a:	e8 d1 18 00 00       	call   106230 <reentrantlock_acquire>
    debug_lock();
    dprintf("[W] %s:%d: ", file, line);
  10495f:	8b 44 24 14          	mov    0x14(%esp),%eax
  104963:	c7 04 24 a5 c1 10 00 	movl   $0x10c1a5,(%esp)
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
  10498f:	c7 04 24 a0 19 15 00 	movl   $0x1519a0,(%esp)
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
  104b5f:	e8 cc 70 00 00       	call   10bc30 <__umoddi3>
  104b64:	0f be 80 b1 c1 10 00 	movsbl 0x10c1b1(%eax),%eax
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
  104bbf:	e8 4c 6f 00 00       	call   10bb10 <__udivdi3>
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
  104c70:	ff 24 85 98 e7 10 00 	jmp    *0x10e798(,%eax,4)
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
  104faa:	bb c3 c1 10 00       	mov    $0x10c1c3,%ebx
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
  105020:	c7 04 24 c2 c1 10 00 	movl   $0x10c1c2,(%esp)
  105027:	89 4c 24 2c          	mov    %ecx,0x2c(%esp)
  10502b:	e8 40 f5 ff ff       	call   104570 <strnlen>
                p = "(null)";
  105030:	ba c2 c1 10 00       	mov    $0x10c1c2,%edx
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
  105096:	8d 88 00 20 15 00    	lea    0x152000(%eax),%ecx
        SEGDESC16(STS_T32A, (uint32_t) &proc_kstack[pid].tss, sizeof(tss_t) - 1, 0);
  10509c:	05 30 10 15 00       	add    $0x151030,%eax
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
  1050ef:	c7 81 00 20 19 00 00 	movl   $0x0,0x192000(%ecx)
  1050f6:	00 00 00 
    bsp_kstack[cpu_idx].tss.ts_esp0 = (uint32_t) bsp_kstack[cpu_idx].kstack_hi;
  1050f9:	8d 81 00 20 19 00    	lea    0x192000(%ecx),%eax
    bsp_kstack[cpu_idx].gdt[0] = SEGDESC_NULL;
  1050ff:	c7 81 04 20 19 00 00 	movl   $0x0,0x192004(%ecx)
  105106:	00 00 00 
    bsp_kstack[cpu_idx].tss.ts_esp0 = (uint32_t) bsp_kstack[cpu_idx].kstack_hi;
  105109:	8d 91 00 30 19 00    	lea    0x193000(%ecx),%edx
  10510f:	89 50 34             	mov    %edx,0x34(%eax)
        SEGDESC16(STS_T32A, (uint32_t) &bsp_kstack[cpu_idx].tss, sizeof(tss_t) - 1, 0);
  105112:	8d 91 30 20 19 00    	lea    0x192030(%ecx),%edx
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
  1051d4:	0f 01 1d 00 33 11 00 	lidtl  0x113300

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
  1051f0:	c7 04 24 74 fb 14 00 	movl   $0x14fb74,(%esp)
  1051f7:	b8 00 20 19 00       	mov    $0x192000,%eax
  1051fc:	2d 74 fb 14 00       	sub    $0x14fb74,%eax
  105201:	89 44 24 04          	mov    %eax,0x4(%esp)
  105205:	e8 26 f4 ff ff       	call   104630 <memzero>
        memzero(((uint8_t *) &bsp_kstack[0]) + 4096, end - ((uint8_t *) &bsp_kstack[0]) - 4096);
  10520a:	b8 b8 2f e2 00       	mov    $0xe22fb8,%eax
  10520f:	c7 04 24 00 30 19 00 	movl   $0x193000,(%esp)
  105216:	2d 00 30 19 00       	sub    $0x193000,%eax
  10521b:	89 44 24 04          	mov    %eax,0x4(%esp)
  10521f:	e8 0c f4 ff ff       	call   104630 <memzero>
  105224:	e9 ba fe ff ff       	jmp    1050e3 <seg_init+0x13>
  105229:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        memzero(&bsp_kstack[1], sizeof(struct kstack) * 7);
  105230:	c7 04 24 00 30 19 00 	movl   $0x193000,(%esp)
  105237:	b8 00 70 00 00       	mov    $0x7000,%eax
  10523c:	89 44 24 04          	mov    %eax,0x4(%esp)
  105240:	e8 eb f3 ff ff       	call   104630 <memzero>
        memzero(proc_kstack, sizeof(struct kstack) * 64);
  105245:	ba 00 00 04 00       	mov    $0x40000,%edx
  10524a:	89 54 24 04          	mov    %edx,0x4(%esp)
  10524e:	c7 04 24 00 20 15 00 	movl   $0x152000,(%esp)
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
  105287:	89 83 00 20 15 00    	mov    %eax,0x152000(%ebx)
    proc_kstack[pid].gdt[CPU_GDT_KCODE >> 3] =
  10528d:	b8 00 9a cf 00       	mov    $0xcf9a00,%eax
  105292:	89 83 0c 20 15 00    	mov    %eax,0x15200c(%ebx)
        SEGDESC32(STA_X | STA_R, 0x0, 0xffffffff, 0);
    /* 0x10: kernel data */
    proc_kstack[pid].gdt[CPU_GDT_KDATA >> 3] =
  105298:	b8 ff ff 00 00       	mov    $0xffff,%eax
  10529d:	89 83 10 20 15 00    	mov    %eax,0x152010(%ebx)
  1052a3:	b8 00 92 cf 00       	mov    $0xcf9200,%eax
  1052a8:	89 83 14 20 15 00    	mov    %eax,0x152014(%ebx)
        SEGDESC32(STA_W, 0x0, 0xffffffff, 0);
    /* 0x18: user code */
    proc_kstack[pid].gdt[CPU_GDT_UCODE >> 3] =
  1052ae:	b8 ff ff 00 00       	mov    $0xffff,%eax
  1052b3:	89 83 18 20 15 00    	mov    %eax,0x152018(%ebx)
  1052b9:	b8 00 fa cf 00       	mov    $0xcffa00,%eax
  1052be:	89 83 1c 20 15 00    	mov    %eax,0x15201c(%ebx)
    /* 0x20: user data */
    proc_kstack[pid].gdt[CPU_GDT_UDATA >> 3] =
        SEGDESC32(STA_W, 0x00000000, 0xffffffff, 3);

    /* setup TSS */
    proc_kstack[pid].tss.ts_esp0 = (uint32_t) proc_kstack[pid].kstack_hi;
  1052c4:	8d 83 00 30 15 00    	lea    0x153000(%ebx),%eax
  1052ca:	89 83 34 20 15 00    	mov    %eax,0x152034(%ebx)
    proc_kstack[pid].tss.ts_ss0 = CPU_GDT_KDATA;
  1052d0:	b8 10 00 00 00       	mov    $0x10,%eax
  1052d5:	66 89 83 38 20 15 00 	mov    %ax,0x152038(%ebx)
    proc_kstack[pid].tss.ts_iomb = offsetof(tss_t, ts_iopm);
  1052dc:	b8 68 00 00 00       	mov    $0x68,%eax
    proc_kstack[pid].gdt[0] = SEGDESC_NULL;
  1052e1:	89 93 04 20 15 00    	mov    %edx,0x152004(%ebx)
    proc_kstack[pid].gdt[CPU_GDT_UDATA >> 3] =
  1052e7:	ba ff ff 00 00       	mov    $0xffff,%edx
    proc_kstack[pid].gdt[CPU_GDT_KCODE >> 3] =
  1052ec:	89 8b 08 20 15 00    	mov    %ecx,0x152008(%ebx)
    proc_kstack[pid].gdt[CPU_GDT_UDATA >> 3] =
  1052f2:	b9 00 f2 cf 00       	mov    $0xcff200,%ecx
    proc_kstack[pid].tss.ts_iomb = offsetof(tss_t, ts_iopm);
  1052f7:	66 89 83 96 20 15 00 	mov    %ax,0x152096(%ebx)
    memzero (proc_kstack[pid].tss.ts_iopm, sizeof(uint8_t) * 128);
  1052fe:	b8 80 00 00 00       	mov    $0x80,%eax
    proc_kstack[pid].gdt[CPU_GDT_UDATA >> 3] =
  105303:	89 93 20 20 15 00    	mov    %edx,0x152020(%ebx)
  105309:	89 8b 24 20 15 00    	mov    %ecx,0x152024(%ebx)
    memzero (proc_kstack[pid].tss.ts_iopm, sizeof(uint8_t) * 128);
  10530f:	89 44 24 04          	mov    %eax,0x4(%esp)
  105313:	8d 83 98 20 15 00    	lea    0x152098(%ebx),%eax
  105319:	89 04 24             	mov    %eax,(%esp)
  10531c:	e8 0f f3 ff ff       	call   104630 <memzero>
    proc_kstack[pid].tss.ts_iopm[128] = 0xff;

    proc_kstack[pid].gdt[CPU_GDT_TSS >> 3] =
        SEGDESC16(STS_T32A, (uint32_t) &proc_kstack[pid].tss, sizeof(tss_t) - 1, 0);
  105321:	8d 83 30 20 15 00    	lea    0x152030(%ebx),%eax
    proc_kstack[pid].gdt[CPU_GDT_TSS >> 3] =
  105327:	ba eb 00 00 00       	mov    $0xeb,%edx
  10532c:	66 89 93 28 20 15 00 	mov    %dx,0x152028(%ebx)
        SEGDESC16(STS_T32A, (uint32_t) &proc_kstack[pid].tss, sizeof(tss_t) - 1, 0);
  105333:	89 c2                	mov    %eax,%edx
    proc_kstack[pid].gdt[CPU_GDT_TSS >> 3] =
  105335:	b9 89 40 00 00       	mov    $0x4089,%ecx
  10533a:	66 89 83 2a 20 15 00 	mov    %ax,0x15202a(%ebx)
        SEGDESC16(STS_T32A, (uint32_t) &proc_kstack[pid].tss, sizeof(tss_t) - 1, 0);
  105341:	c1 e8 18             	shr    $0x18,%eax
    proc_kstack[pid].gdt[CPU_GDT_TSS >> 3] =
  105344:	88 83 2f 20 15 00    	mov    %al,0x15202f(%ebx)
        SEGDESC16(STS_T32A, (uint32_t) &proc_kstack[pid].tss, sizeof(tss_t) - 1, 0);
  10534a:	c1 ea 10             	shr    $0x10,%edx
    proc_kstack[pid].gdt[CPU_GDT_TSS >> 3].sd_s = 0;

    /* other fields */
    proc_kstack[pid].magic = KSTACK_MAGIC;
  10534d:	b8 32 54 76 98       	mov    $0x98765432,%eax
  105352:	89 83 20 21 15 00    	mov    %eax,0x152120(%ebx)
    proc_kstack[pid].cpu_idx = cpu_idx;
  105358:	8b 44 24 10          	mov    0x10(%esp),%eax
    proc_kstack[pid].tss.ts_iopm[128] = 0xff;
  10535c:	c6 83 18 21 15 00 ff 	movb   $0xff,0x152118(%ebx)
    proc_kstack[pid].gdt[CPU_GDT_TSS >> 3] =
  105363:	88 93 2c 20 15 00    	mov    %dl,0x15202c(%ebx)
  105369:	66 89 8b 2d 20 15 00 	mov    %cx,0x15202d(%ebx)
    proc_kstack[pid].cpu_idx = cpu_idx;
  105370:	89 83 1c 21 15 00    	mov    %eax,0x15211c(%ebx)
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
  105707:	bb 00 e9 10 00       	mov    $0x10e900,%ebx
        dprintf("%s - %s\n", commands[i].name, commands[i].desc);
  10570c:	8b 43 04             	mov    0x4(%ebx),%eax
    for (i = 0; i < NCOMMANDS; i++)
  10570f:	83 c3 0c             	add    $0xc,%ebx
        dprintf("%s - %s\n", commands[i].name, commands[i].desc);
  105712:	89 44 24 08          	mov    %eax,0x8(%esp)
  105716:	8b 43 f4             	mov    -0xc(%ebx),%eax
  105719:	c7 04 24 c9 c1 10 00 	movl   $0x10c1c9,(%esp)
  105720:	89 44 24 04          	mov    %eax,0x4(%esp)
  105724:	e8 87 f3 ff ff       	call   104ab0 <dprintf>
    for (i = 0; i < NCOMMANDS; i++)
  105729:	81 fb 30 e9 10 00    	cmp    $0x10e930,%ebx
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
  105743:	c7 04 24 d2 c1 10 00 	movl   $0x10c1d2,(%esp)
  10574a:	e8 61 f3 ff ff       	call   104ab0 <dprintf>
    dprintf("  start  %08x\n", start);
  10574f:	b8 2c 66 10 00       	mov    $0x10662c,%eax
  105754:	89 44 24 04          	mov    %eax,0x4(%esp)
  105758:	c7 04 24 eb c1 10 00 	movl   $0x10c1eb,(%esp)
  10575f:	e8 4c f3 ff ff       	call   104ab0 <dprintf>
    dprintf("  etext  %08x\n", etext);
  105764:	ba 76 bd 10 00       	mov    $0x10bd76,%edx
  105769:	89 54 24 04          	mov    %edx,0x4(%esp)
  10576d:	c7 04 24 fa c1 10 00 	movl   $0x10c1fa,(%esp)
  105774:	e8 37 f3 ff ff       	call   104ab0 <dprintf>
    dprintf("  edata  %08x\n", edata);
  105779:	b9 74 fb 14 00       	mov    $0x14fb74,%ecx
  10577e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  105782:	c7 04 24 09 c2 10 00 	movl   $0x10c209,(%esp)
  105789:	e8 22 f3 ff ff       	call   104ab0 <dprintf>
    dprintf("  end    %08x\n", end);
  10578e:	b8 b8 2f e2 00       	mov    $0xe22fb8,%eax
  105793:	89 44 24 04          	mov    %eax,0x4(%esp)
  105797:	c7 04 24 18 c2 10 00 	movl   $0x10c218,(%esp)
  10579e:	e8 0d f3 ff ff       	call   104ab0 <dprintf>
            ROUNDUP(end - start, 1024) / 1024);
  1057a3:	b8 b8 2f e2 00       	mov    $0xe22fb8,%eax
    dprintf("Kernel executable memory footprint: %dKB\n",
  1057a8:	c7 04 24 28 d1 10 00 	movl   $0x10d128,(%esp)
            ROUNDUP(end - start, 1024) / 1024);
  1057af:	2d 2d 62 10 00       	sub    $0x10622d,%eax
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
  1057fc:	c7 04 24 6c 33 11 00 	movl   $0x11336c,(%esp)
{
  105803:	89 5c 24 10          	mov    %ebx,0x10(%esp)
    idle_pid = proc_create(_binary___obj_user_idle_idle_start, 10000);
  105807:	e8 b4 2e 00 00       	call   1086c0 <proc_create>
    KERN_DEBUG("process idle %d is created.\n", idle_pid);
  10580c:	ba 27 c2 10 00       	mov    $0x10c227,%edx
  105811:	b9 4c 00 00 00       	mov    $0x4c,%ecx
  105816:	89 54 24 08          	mov    %edx,0x8(%esp)
  10581a:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  10581e:	c7 04 24 44 c2 10 00 	movl   $0x10c244,(%esp)
  105825:	89 44 24 0c          	mov    %eax,0xc(%esp)
    idle_pid = proc_create(_binary___obj_user_idle_idle_start, 10000);
  105829:	89 c3                	mov    %eax,%ebx
    KERN_DEBUG("process idle %d is created.\n", idle_pid);
  10582b:	e8 b0 ef ff ff       	call   1047e0 <debug_normal>

    KERN_INFO("Start user-space ... \n");
  105830:	c7 04 24 57 c2 10 00 	movl   $0x10c257,(%esp)
  105837:	e8 64 ef ff ff       	call   1047a0 <debug_info>

    tqueue_remove(NUM_IDS, idle_pid);
  10583c:	89 5c 24 04          	mov    %ebx,0x4(%esp)
  105840:	c7 04 24 40 00 00 00 	movl   $0x40,(%esp)
  105847:	e8 34 27 00 00       	call   107f80 <tqueue_remove>
    tcb_set_state(idle_pid, TSTATE_RUN);
  10584c:	b8 01 00 00 00       	mov    $0x1,%eax
  105851:	89 44 24 04          	mov    %eax,0x4(%esp)
  105855:	89 1c 24             	mov    %ebx,(%esp)
  105858:	e8 83 24 00 00       	call   107ce0 <tcb_set_state>
    set_curid(idle_pid);
  10585d:	89 1c 24             	mov    %ebx,(%esp)
  105860:	e8 6b 2a 00 00       	call   1082d0 <set_curid>
    kctx_switch(0, idle_pid);
  105865:	89 5c 24 04          	mov    %ebx,0x4(%esp)
  105869:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
  105870:	e8 4b 23 00 00       	call   107bc0 <kctx_switch>

    KERN_PANIC("mon_start_user() should never reach here.\n");
  105875:	b8 54 d1 10 00       	mov    $0x10d154,%eax
  10587a:	89 44 24 08          	mov    %eax,0x8(%esp)
  10587e:	b8 55 00 00 00       	mov    $0x55,%eax
  105883:	89 44 24 04          	mov    %eax,0x4(%esp)
  105887:	c7 04 24 44 c2 10 00 	movl   $0x10c244,(%esp)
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
  1058a7:	c7 04 24 80 d1 10 00 	movl   $0x10d180,(%esp)
  1058ae:	8d 74 24 0c          	lea    0xc(%esp),%esi
  1058b2:	e8 f9 f1 ff ff       	call   104ab0 <dprintf>
    dprintf("Welcome to the mCertiKOS kernel monitor!\n");
  1058b7:	c7 04 24 ac d1 10 00 	movl   $0x10d1ac,(%esp)
  1058be:	e8 ed f1 ff ff       	call   104ab0 <dprintf>
    dprintf("\n****************************************\n\n");
  1058c3:	c7 04 24 80 d1 10 00 	movl   $0x10d180,(%esp)
  1058ca:	e8 e1 f1 ff ff       	call   104ab0 <dprintf>
    dprintf("Type 'help' for a list of commands.\n");
  1058cf:	c7 04 24 d8 d1 10 00 	movl   $0x10d1d8,(%esp)
  1058d6:	e8 d5 f1 ff ff       	call   104ab0 <dprintf>
  1058db:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

    while (1) {
        buf = (char *) readline("$> ");
  1058e0:	c7 04 24 6e c2 10 00 	movl   $0x10c26e,(%esp)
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
  105916:	8b 87 00 e9 10 00    	mov    0x10e900(%edi),%eax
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
  10593a:	c7 04 24 94 c2 10 00 	movl   $0x10c294,(%esp)
  105941:	8b 44 24 0c          	mov    0xc(%esp),%eax
  105945:	89 44 24 04          	mov    %eax,0x4(%esp)
  105949:	e8 62 f1 ff ff       	call   104ab0 <dprintf>
    return 0;
  10594e:	eb 90                	jmp    1058e0 <monitor+0x40>
        while (*buf && strchr(WHITESPACE, *buf))
  105950:	89 44 24 04          	mov    %eax,0x4(%esp)
  105954:	c7 04 24 72 c2 10 00 	movl   $0x10c272,(%esp)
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
  10599d:	c7 04 24 72 c2 10 00 	movl   $0x10c272,(%esp)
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
  1059c7:	c7 04 24 77 c2 10 00 	movl   $0x10c277,(%esp)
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
  1059f0:	ff 97 08 e9 10 00    	call   *0x10e908(%edi)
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
  105ab6:	e8 15 19 00 00       	call   1073d0 <get_ptbl_entry_by_va>
        if ((uva_pa & PTE_P) == 0) {
  105abb:	a8 01                	test   $0x1,%al
  105abd:	75 b1                	jne    105a70 <pt_copyin+0x60>
            alloc_page(pmap_id, uva, PTE_P | PTE_U | PTE_W);
  105abf:	89 6c 24 04          	mov    %ebp,0x4(%esp)
  105ac3:	b8 07 00 00 00       	mov    $0x7,%eax
  105ac8:	89 44 24 08          	mov    %eax,0x8(%esp)
  105acc:	89 1c 24             	mov    %ebx,(%esp)
  105acf:	e8 6c 1f 00 00       	call   107a40 <alloc_page>
            uva_pa = get_ptbl_entry_by_va(pmap_id, uva);
  105ad4:	89 6c 24 04          	mov    %ebp,0x4(%esp)
  105ad8:	89 1c 24             	mov    %ebx,(%esp)
  105adb:	e8 f0 18 00 00       	call   1073d0 <get_ptbl_entry_by_va>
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
  105bb6:	e8 15 18 00 00       	call   1073d0 <get_ptbl_entry_by_va>
        if ((uva_pa & PTE_P) == 0) {
  105bbb:	a8 01                	test   $0x1,%al
  105bbd:	75 b1                	jne    105b70 <pt_copyout+0x60>
            alloc_page(pmap_id, uva, PTE_P | PTE_U | PTE_W);
  105bbf:	89 6c 24 04          	mov    %ebp,0x4(%esp)
  105bc3:	b8 07 00 00 00       	mov    $0x7,%eax
  105bc8:	89 44 24 08          	mov    %eax,0x8(%esp)
  105bcc:	89 1c 24             	mov    %ebx,(%esp)
  105bcf:	e8 6c 1e 00 00       	call   107a40 <alloc_page>
            uva_pa = get_ptbl_entry_by_va(pmap_id, uva);
  105bd4:	89 6c 24 04          	mov    %ebp,0x4(%esp)
  105bd8:	89 1c 24             	mov    %ebx,(%esp)
  105bdb:	e8 f0 17 00 00       	call   1073d0 <get_ptbl_entry_by_va>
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
  105c92:	e8 39 17 00 00       	call   1073d0 <get_ptbl_entry_by_va>
        if ((pa & PTE_P) == 0) {
  105c97:	a8 01                	test   $0x1,%al
  105c99:	75 b5                	jne    105c50 <pt_memset+0x40>
            alloc_page(pmap_id, va, PTE_P | PTE_U | PTE_W);
  105c9b:	89 74 24 04          	mov    %esi,0x4(%esp)
  105c9f:	ba 07 00 00 00       	mov    $0x7,%edx
  105ca4:	89 54 24 08          	mov    %edx,0x8(%esp)
  105ca8:	89 3c 24             	mov    %edi,(%esp)
  105cab:	e8 90 1d 00 00       	call   107a40 <alloc_page>
            pa = get_ptbl_entry_by_va(pmap_id, va);
  105cb0:	89 74 24 04          	mov    %esi,0x4(%esp)
  105cb4:	89 3c 24             	mov    %edi,(%esp)
  105cb7:	e8 14 17 00 00       	call   1073d0 <get_ptbl_entry_by_va>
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
  105d0b:	c7 04 24 03 c3 10 00 	movl   $0x10c303,(%esp)
  105d12:	b8 ea c2 10 00       	mov    $0x10c2ea,%eax
  105d17:	89 44 24 0c          	mov    %eax,0xc(%esp)
  105d1b:	b8 2c be 10 00       	mov    $0x10be2c,%eax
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
  105d57:	c7 04 24 03 c3 10 00 	movl   $0x10c303,(%esp)
  105d5e:	b8 94 d2 10 00       	mov    $0x10d294,%eax
  105d63:	ba 25 00 00 00       	mov    $0x25,%edx
  105d68:	89 44 24 0c          	mov    %eax,0xc(%esp)
  105d6c:	b8 2c be 10 00       	mov    $0x10be2c,%eax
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
  105eaf:	e8 8c 1b 00 00       	call   107a40 <alloc_page>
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
  105f58:	c7 04 24 03 c3 10 00 	movl   $0x10c303,(%esp)
  105f5f:	b8 2c be 10 00       	mov    $0x10be2c,%eax
  105f64:	be 74 d2 10 00       	mov    $0x10d274,%esi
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
  105f9f:	b8 ea c2 10 00       	mov    $0x10c2ea,%eax
  105fa4:	ba 2c be 10 00       	mov    $0x10be2c,%edx
  105fa9:	89 44 24 0c          	mov    %eax,0xc(%esp)
  105fad:	b9 50 00 00 00       	mov    $0x50,%ecx
  105fb2:	89 54 24 08          	mov    %edx,0x8(%esp)
  105fb6:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  105fba:	c7 04 24 03 c3 10 00 	movl   $0x10c303,(%esp)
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
  106062:	ba 2c be 10 00       	mov    $0x10be2c,%edx
  106067:	b8 12 c3 10 00       	mov    $0x10c312,%eax
  10606c:	89 44 24 0c          	mov    %eax,0xc(%esp)
  106070:	b9 16 00 00 00       	mov    $0x16,%ecx
  106075:	89 54 24 08          	mov    %edx,0x8(%esp)
  106079:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  10607d:	c7 04 24 30 c3 10 00 	movl   $0x10c330,(%esp)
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
  1060e2:	b8 12 c3 10 00       	mov    $0x10c312,%eax
  1060e7:	ba 2c be 10 00       	mov    $0x10be2c,%edx
  1060ec:	89 44 24 0c          	mov    %eax,0xc(%esp)
  1060f0:	b9 2f 00 00 00       	mov    $0x2f,%ecx
  1060f5:	89 54 24 08          	mov    %edx,0x8(%esp)
  1060f9:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  1060fd:	c7 04 24 30 c3 10 00 	movl   $0x10c330,(%esp)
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
  1061b9:	ba 2c be 10 00       	mov    $0x10be2c,%edx
  1061be:	89 44 24 10          	mov    %eax,0x10(%esp)
  1061c2:	b8 12 c3 10 00       	mov    $0x10c312,%eax
  1061c7:	89 44 24 0c          	mov    %eax,0xc(%esp)
  1061cb:	89 54 24 08          	mov    %edx,0x8(%esp)
  1061cf:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  1061d3:	c7 04 24 30 c3 10 00 	movl   $0x10c330,(%esp)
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
  106305:	68 00 a0 19 00       	push   $0x19a000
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
  10632a:	c6 80 00 a0 19 00 01 	movb   $0x1,0x19a000(%eax)
    pcpu[cpu_idx].cpu_idx = cpu_idx;
  106331:	89 90 4c a0 19 00    	mov    %edx,0x19a04c(%eax)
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
  10634b:	05 00 a0 19 00       	add    $0x19a000,%eax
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
  10636b:	8b 80 4c a0 19 00    	mov    0x19a04c(%eax),%eax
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
  10638e:	89 90 4c a0 19 00    	mov    %edx,0x19a04c(%eax)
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
  1063aa:	8b 80 04 a0 19 00    	mov    0x19a004(%eax),%eax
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
  1063ce:	89 90 04 a0 19 00    	mov    %edx,0x19a004(%eax)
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
  1063ea:	0f b6 80 01 a0 19 00 	movzbl 0x19a001(%eax),%eax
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
  10640f:	88 90 01 a0 19 00    	mov    %dl,0x19a001(%eax)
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
  10642a:	8b 80 28 a0 19 00    	mov    0x19a028(%eax),%eax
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
  10644a:	05 08 a0 19 00       	add    $0x19a008,%eax
}
  10644f:	c3                   	ret

00106450 <get_pcpu_inited_info>:

bool get_pcpu_inited_info(int cpu_idx)
{
  106450:	8b 44 24 04          	mov    0x4(%esp),%eax
    return pcpu[cpu_idx].inited;
  106454:	8d 04 80             	lea    (%eax,%eax,4),%eax
  106457:	c1 e0 04             	shl    $0x4,%eax
  10645a:	0f b6 80 00 a0 19 00 	movzbl 0x19a000(%eax),%eax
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
  106491:	80 3d 80 a2 19 00 01 	cmpb   $0x1,0x19a280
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
  1064bf:	c6 05 80 a2 19 00 01 	movb   $0x1,0x19a280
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
  106504:	68 44 c3 10 00       	push   $0x10c344
  106509:	e8 a2 e5 ff ff       	call   104ab0 <dprintf>
    tests_run++;
  10650e:	83 05 88 a2 19 00 01 	addl   $0x1,0x19a288
    if (test() == 0) {
  106515:	ff d3                	call   *%ebx
  106517:	5b                   	pop    %ebx
  106518:	5a                   	pop    %edx
  106519:	84 c0                	test   %al,%al
  10651b:	75 23                	jne    106540 <run_test+0x40>
        tests_passed++;
        dprintf("All tests passed.\n");
  10651d:	68 5d c3 10 00       	push   $0x10c35d
        tests_passed++;
  106522:	83 05 84 a2 19 00 01 	addl   $0x1,0x19a284
        dprintf("All tests passed.\n");
  106529:	e8 82 e5 ff ff       	call   104ab0 <dprintf>
  10652e:	59                   	pop    %ecx
    } else {
        dprintf("Test failed.\n");
    }
    dprintf("\n");
  10652f:	68 b4 c3 10 00       	push   $0x10c3b4
  106534:	e8 77 e5 ff ff       	call   104ab0 <dprintf>
}
  106539:	58                   	pop    %eax
  10653a:	5b                   	pop    %ebx
  10653b:	c3                   	ret
  10653c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        dprintf("Test failed.\n");
  106540:	68 70 c3 10 00       	push   $0x10c370
  106545:	e8 66 e5 ff ff       	call   104ab0 <dprintf>
  10654a:	5a                   	pop    %edx
    dprintf("\n");
  10654b:	68 b4 c3 10 00       	push   $0x10c3b4
  106550:	e8 5b e5 ff ff       	call   104ab0 <dprintf>
}
  106555:	58                   	pop    %eax
  106556:	5b                   	pop    %ebx
  106557:	c3                   	ret
  106558:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10655f:	00 

00106560 <kern_init>:
}

void kern_init(uintptr_t mbi_addr)
{
#if LAB == 1
    pmem_init(mbi_addr);
  106560:	ff 74 24 04          	push   0x4(%esp)
  106564:	e8 c7 04 00 00       	call   106a30 <pmem_init>
#endif
#else
    thread_init(mbi_addr);
#endif

    KERN_DEBUG("Kernel initialized.\n");
  106569:	68 7e c3 10 00       	push   $0x10c37e
  10656e:	68 90 00 00 00       	push   $0x90
  106573:	68 93 c3 10 00       	push   $0x10c393
  106578:	e8 63 e2 ff ff       	call   1047e0 <debug_normal>
    KERN_DEBUG("In kernel main.\n\n");
  10657d:	68 a4 c3 10 00       	push   $0x10c3a4
  106582:	6a 76                	push   $0x76
  106584:	68 93 c3 10 00       	push   $0x10c393
  106589:	e8 52 e2 ff ff       	call   1047e0 <debug_normal>
    run_test("MATIntro", test_MATIntro);
  10658e:	ba 10 6a 10 00       	mov    $0x106a10,%edx
  106593:	b8 b6 c3 10 00       	mov    $0x10c3b6,%eax
    tests_run = tests_passed = 0;
  106598:	c7 05 84 a2 19 00 00 	movl   $0x0,0x19a284
  10659f:	00 00 00 
  1065a2:	c7 05 88 a2 19 00 00 	movl   $0x0,0x19a288
  1065a9:	00 00 00 
    run_test("MATIntro", test_MATIntro);
  1065ac:	e8 4f ff ff ff       	call   106500 <run_test>
    run_test("MATInit", test_MATInit);
  1065b1:	ba 50 6c 10 00       	mov    $0x106c50,%edx
  1065b6:	b8 bf c3 10 00       	mov    $0x10c3bf,%eax
  1065bb:	e8 40 ff ff ff       	call   106500 <run_test>
    run_test("MATOp", test_MATOp);
  1065c0:	ba 70 6d 10 00       	mov    $0x106d70,%edx
  1065c5:	b8 c7 c3 10 00       	mov    $0x10c3c7,%eax
  1065ca:	e8 31 ff ff ff       	call   106500 <run_test>
    dprintf("==================================================\n");
  1065cf:	68 c4 d2 10 00       	push   $0x10d2c4
  1065d4:	e8 d7 e4 ff ff       	call   104ab0 <dprintf>
    dprintf("LAB %d RESULT: %d / %d test groups passed.\n", LAB, tests_passed, tests_run);
  1065d9:	83 c4 20             	add    $0x20,%esp
  1065dc:	ff 35 88 a2 19 00    	push   0x19a288
  1065e2:	ff 35 84 a2 19 00    	push   0x19a284
  1065e8:	6a 01                	push   $0x1
  1065ea:	68 f8 d2 10 00       	push   $0x10d2f8
  1065ef:	e8 bc e4 ff ff       	call   104ab0 <dprintf>
    dprintf("==================================================\n");
  1065f4:	68 c4 d2 10 00       	push   $0x10d2c4
  1065f9:	e8 b2 e4 ff ff       	call   104ab0 <dprintf>
    dprintf("\nTest complete. Please Use Ctrl-a x to exit qemu.");
  1065fe:	83 c4 14             	add    $0x14,%esp
  106601:	c7 44 24 04 24 d3 10 	movl   $0x10d324,0x4(%esp)
  106608:	00 
  106609:	e9 a2 e4 ff ff       	jmp    104ab0 <dprintf>
  10660e:	66 90                	xchg   %ax,%ax

00106610 <kern_init_ap>:

    kern_main();
}

void kern_init_ap(void (*f)(void))
{
  106610:	53                   	push   %ebx
  106611:	8b 5c 24 08          	mov    0x8(%esp),%ebx
    devinit_ap();
  106615:	e8 76 a4 ff ff       	call   100a90 <devinit_ap>
    f();
  10661a:	89 d8                	mov    %ebx,%eax
}
  10661c:	5b                   	pop    %ebx
    f();
  10661d:	ff e0                	jmp    *%eax
  10661f:	90                   	nop
  106620:	02 b0 ad 1b 03 00    	add    0x31bad(%eax),%dh
  106626:	00 00                	add    %al,(%eax)
  106628:	fb                   	sti
  106629:	4f                   	dec    %edi
  10662a:	52                   	push   %edx
  10662b:	e4                   	.byte 0xe4

0010662c <start>:
	.long CHECKSUM

	/* this is the entry of the kernel */
	.globl start
start:
	cli
  10662c:	fa                   	cli

	/* check whether the bootloader provide multiboot information */
	cmpl	$MULTIBOOT_BOOTLOADER_MAGIC, %eax
  10662d:	3d 02 b0 ad 2b       	cmp    $0x2badb002,%eax
	jne	spin
  106632:	75 27                	jne    10665b <spin>
	movl	%ebx, multiboot_ptr
  106634:	89 1d 5c 66 10 00    	mov    %ebx,0x10665c

	/* tell BIOS to warmboot next time */
	movw	$0x1234, 0x472
  10663a:	66 c7 05 72 04 00 00 	movw   $0x1234,0x472
  106641:	34 12 

	/* clear EFLAGS */
	pushl	$0x2
  106643:	6a 02                	push   $0x2
	popfl
  106645:	9d                   	popf

	/* prepare the kernel stack */
	movl	$0x0, %ebp
  106646:	bd 00 00 00 00       	mov    $0x0,%ebp
	movl	$(bsp_kstack + 4096), %esp
  10664b:	bc 00 30 19 00       	mov    $0x193000,%esp

	/* jump to the C code */
	push	multiboot_ptr
  106650:	ff 35 5c 66 10 00    	push   0x10665c
	call	kern_init
  106656:	e8 05 ff ff ff       	call   106560 <kern_init>

0010665b <spin>:

	/* should not be here */
spin:
	hlt
  10665b:	f4                   	hlt

0010665c <multiboot_ptr>:
  10665c:	00 00                	add    %al,(%eax)
	...

00106660 <mem_spinlock_init>:
 * with the page size being 4KB.
 */
static struct ATStruct AT[1 << 20];

void mem_spinlock_init(void) {
    spinlock_init(&mem_lk);
  106660:	68 a4 a2 99 00       	push   $0x99a2a4
  106665:	e8 a6 f9 ff ff       	call   106010 <spinlock_init>
}
  10666a:	58                   	pop    %eax
  10666b:	c3                   	ret
  10666c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

00106670 <mem_lock>:

void mem_lock(void) {
    spinlock_acquire(&mem_lk);
  106670:	68 a4 a2 99 00       	push   $0x99a2a4
  106675:	e8 26 fa ff ff       	call   1060a0 <spinlock_acquire>
}
  10667a:	58                   	pop    %eax
  10667b:	c3                   	ret
  10667c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

00106680 <mem_unlock>:

void mem_unlock(void) {
    spinlock_release(&mem_lk);
  106680:	68 a4 a2 99 00       	push   $0x99a2a4
  106685:	e8 96 fa ff ff       	call   106120 <spinlock_release>
}
  10668a:	58                   	pop    %eax
  10668b:	c3                   	ret
  10668c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

00106690 <get_nps>:

// The getter function for NUM_PAGES.
unsigned int get_nps(void)
{
    return NUM_PAGES;
}
  106690:	a1 a0 a2 99 00       	mov    0x99a2a0,%eax
  106695:	c3                   	ret
  106696:	66 90                	xchg   %ax,%ax
  106698:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10669f:	00 

001066a0 <set_nps>:

// The setter function for NUM_PAGES.
void set_nps(unsigned int nps)
{
    NUM_PAGES = nps;
  1066a0:	8b 44 24 04          	mov    0x4(%esp),%eax
  1066a4:	a3 a0 a2 99 00       	mov    %eax,0x99a2a0
}
  1066a9:	c3                   	ret
  1066aa:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

001066b0 <at_is_norm>:
 * If the page with the given index has the normal permission,
 * then returns 1, otherwise returns 0.
 */
unsigned int at_is_norm(unsigned int page_index)
{
    if (AT[page_index].perm > 1)
  1066b0:	8b 44 24 04          	mov    0x4(%esp),%eax
  1066b4:	83 3c c5 a0 a2 19 00 	cmpl   $0x1,0x19a2a0(,%eax,8)
  1066bb:	01 
  1066bc:	0f 97 c0             	seta   %al
  1066bf:	0f b6 c0             	movzbl %al,%eax
        return 1;
    return 0;
}
  1066c2:	c3                   	ret
  1066c3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  1066c8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1066cf:	00 

001066d0 <at_set_perm>:
 * The setter function for the physical page permission.
 * Sets the permission of the page with given index.
 * It also marks the page as unallocated.
 */
void at_set_perm(unsigned int page_index, unsigned int perm)
{
  1066d0:	8b 44 24 04          	mov    0x4(%esp),%eax
    AT[page_index].perm = perm;
  1066d4:	8b 54 24 08          	mov    0x8(%esp),%edx
    AT[page_index].allocated = 0;
  1066d8:	c7 04 c5 a4 a2 19 00 	movl   $0x0,0x19a2a4(,%eax,8)
  1066df:	00 00 00 00 
    AT[page_index].perm = perm;
  1066e3:	89 14 c5 a0 a2 19 00 	mov    %edx,0x19a2a0(,%eax,8)
}
  1066ea:	c3                   	ret
  1066eb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

001066f0 <at_is_allocated>:
 * The getter function for the physical page allocation flag.
 * Returns 0 if the page is not allocated, otherwise returns 1.
 */
unsigned int at_is_allocated(unsigned int page_index)
{
    if (AT[page_index].allocated > 0)  return 1;
  1066f0:	8b 44 24 04          	mov    0x4(%esp),%eax
  1066f4:	8b 04 c5 a4 a2 19 00 	mov    0x19a2a4(,%eax,8),%eax
  1066fb:	85 c0                	test   %eax,%eax
  1066fd:	0f 95 c0             	setne  %al
  106700:	0f b6 c0             	movzbl %al,%eax
    return 0;
}
  106703:	c3                   	ret
  106704:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  106708:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10670f:	00 

00106710 <at_set_allocated>:
 * The setter function for the physical page allocation flag.
 * Set the flag of the page with given index to the given value.
 */
void at_set_allocated(unsigned int page_index, unsigned int allocated)
{
    AT[page_index].allocated = allocated;
  106710:	8b 44 24 04          	mov    0x4(%esp),%eax
  106714:	8b 54 24 08          	mov    0x8(%esp),%edx
  106718:	89 14 c5 a4 a2 19 00 	mov    %edx,0x19a2a4(,%eax,8)
  10671f:	c3                   	ret

00106720 <MATIntro_test1>:
#include <lib/debug.h>
#include "export.h"

int MATIntro_test1()
{
  106720:	55                   	push   %ebp
  106721:	57                   	push   %edi
  106722:	56                   	push   %esi
  106723:	53                   	push   %ebx
    int rn10[] = { 1, 3, 5, 6, 78, 3576, 32, 8, 0, 100 };
    int i;
    int nps = get_nps();
    for (i = 0; i < 10; i++) {
  106724:	31 db                	xor    %ebx,%ebx
{
  106726:	83 ec 28             	sub    $0x28,%esp
    int rn10[] = { 1, 3, 5, 6, 78, 3576, 32, 8, 0, 100 };
  106729:	c7 04 24 01 00 00 00 	movl   $0x1,(%esp)
  106730:	89 e7                	mov    %esp,%edi
  106732:	c7 44 24 04 03 00 00 	movl   $0x3,0x4(%esp)
  106739:	00 
  10673a:	c7 44 24 08 05 00 00 	movl   $0x5,0x8(%esp)
  106741:	00 
  106742:	c7 44 24 0c 06 00 00 	movl   $0x6,0xc(%esp)
  106749:	00 
  10674a:	c7 44 24 10 4e 00 00 	movl   $0x4e,0x10(%esp)
  106751:	00 
  106752:	c7 44 24 14 f8 0d 00 	movl   $0xdf8,0x14(%esp)
  106759:	00 
  10675a:	c7 44 24 18 20 00 00 	movl   $0x20,0x18(%esp)
  106761:	00 
  106762:	c7 44 24 1c 08 00 00 	movl   $0x8,0x1c(%esp)
  106769:	00 
  10676a:	c7 44 24 20 00 00 00 	movl   $0x0,0x20(%esp)
  106771:	00 
  106772:	c7 44 24 24 64 00 00 	movl   $0x64,0x24(%esp)
  106779:	00 
    int nps = get_nps();
  10677a:	e8 11 ff ff ff       	call   106690 <get_nps>
  10677f:	89 c5                	mov    %eax,%ebp
    for (i = 0; i < 10; i++) {
  106781:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  106788:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10678f:	00 
        set_nps(rn10[i]);
  106790:	8b 34 9f             	mov    (%edi,%ebx,4),%esi
  106793:	56                   	push   %esi
  106794:	e8 07 ff ff ff       	call   1066a0 <set_nps>
        if (get_nps() != rn10[i]) {
  106799:	e8 f2 fe ff ff       	call   106690 <get_nps>
  10679e:	59                   	pop    %ecx
  10679f:	39 c6                	cmp    %eax,%esi
  1067a1:	75 2d                	jne    1067d0 <MATIntro_test1+0xb0>
    for (i = 0; i < 10; i++) {
  1067a3:	83 c3 01             	add    $0x1,%ebx
  1067a6:	83 fb 0a             	cmp    $0xa,%ebx
  1067a9:	75 e5                	jne    106790 <MATIntro_test1+0x70>
            dprintf("test 1.1 failed (i = %d): (%d != %d)\n", i, get_nps(), rn10[i]);
            set_nps(nps);
            return 1;
        }
    }
    set_nps(nps);
  1067ab:	55                   	push   %ebp
  1067ac:	e8 ef fe ff ff       	call   1066a0 <set_nps>
    dprintf("test 1 passed.\n");
  1067b1:	68 cd c3 10 00       	push   $0x10c3cd
  1067b6:	e8 f5 e2 ff ff       	call   104ab0 <dprintf>
    return 0;
  1067bb:	58                   	pop    %eax
  1067bc:	5a                   	pop    %edx
  1067bd:	31 c0                	xor    %eax,%eax
}
  1067bf:	83 c4 28             	add    $0x28,%esp
  1067c2:	5b                   	pop    %ebx
  1067c3:	5e                   	pop    %esi
  1067c4:	5f                   	pop    %edi
  1067c5:	5d                   	pop    %ebp
  1067c6:	c3                   	ret
  1067c7:	90                   	nop
  1067c8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1067cf:	00 
            dprintf("test 1.1 failed (i = %d): (%d != %d)\n", i, get_nps(), rn10[i]);
  1067d0:	e8 bb fe ff ff       	call   106690 <get_nps>
  1067d5:	56                   	push   %esi
  1067d6:	50                   	push   %eax
  1067d7:	53                   	push   %ebx
  1067d8:	68 58 d3 10 00       	push   $0x10d358
  1067dd:	e8 ce e2 ff ff       	call   104ab0 <dprintf>
            set_nps(nps);
  1067e2:	55                   	push   %ebp
  1067e3:	e8 b8 fe ff ff       	call   1066a0 <set_nps>
            return 1;
  1067e8:	83 c4 14             	add    $0x14,%esp
  1067eb:	b8 01 00 00 00       	mov    $0x1,%eax
}
  1067f0:	83 c4 28             	add    $0x28,%esp
  1067f3:	5b                   	pop    %ebx
  1067f4:	5e                   	pop    %esi
  1067f5:	5f                   	pop    %edi
  1067f6:	5d                   	pop    %ebp
  1067f7:	c3                   	ret
  1067f8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1067ff:	00 

00106800 <MATIntro_test2>:

int MATIntro_test2()
{
  106800:	53                   	push   %ebx
    at_set_perm(0, 0);
  106801:	6a 00                	push   $0x0
  106803:	6a 00                	push   $0x0
  106805:	e8 c6 fe ff ff       	call   1066d0 <at_set_perm>
    if (at_is_norm(0) != 0 || at_is_allocated(0) != 0) {
  10680a:	6a 00                	push   $0x0
  10680c:	e8 9f fe ff ff       	call   1066b0 <at_is_norm>
  106811:	83 c4 0c             	add    $0xc,%esp
  106814:	85 c0                	test   %eax,%eax
  106816:	75 0c                	jne    106824 <MATIntro_test2+0x24>
  106818:	6a 00                	push   $0x0
  10681a:	e8 d1 fe ff ff       	call   1066f0 <at_is_allocated>
  10681f:	5a                   	pop    %edx
  106820:	85 c0                	test   %eax,%eax
  106822:	74 34                	je     106858 <MATIntro_test2+0x58>
        dprintf("test 2.1 failed: (%d != 0 || %d != 0)\n", at_is_norm(0), at_is_allocated(0));
  106824:	6a 00                	push   $0x0
  106826:	e8 c5 fe ff ff       	call   1066f0 <at_is_allocated>
  10682b:	6a 00                	push   $0x0
  10682d:	89 c3                	mov    %eax,%ebx
  10682f:	e8 7c fe ff ff       	call   1066b0 <at_is_norm>
  106834:	53                   	push   %ebx
  106835:	50                   	push   %eax
  106836:	68 80 d3 10 00       	push   $0x10d380
  10683b:	e8 70 e2 ff ff       	call   104ab0 <dprintf>
        at_set_perm(0, 0);
  106840:	6a 00                	push   $0x0
  106842:	6a 00                	push   $0x0
  106844:	e8 87 fe ff ff       	call   1066d0 <at_set_perm>
        return 1;
  106849:	83 c4 1c             	add    $0x1c,%esp
  10684c:	b8 01 00 00 00       	mov    $0x1,%eax
        return 1;
    }
    at_set_perm(0, 0);
    dprintf("test 2 passed.\n");
    return 0;
}
  106851:	5b                   	pop    %ebx
  106852:	c3                   	ret
  106853:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    at_set_perm(0, 1);
  106858:	6a 01                	push   $0x1
  10685a:	6a 00                	push   $0x0
  10685c:	e8 6f fe ff ff       	call   1066d0 <at_set_perm>
    if (at_is_norm(0) != 0 || at_is_allocated(0) != 0) {
  106861:	6a 00                	push   $0x0
  106863:	e8 48 fe ff ff       	call   1066b0 <at_is_norm>
  106868:	83 c4 0c             	add    $0xc,%esp
  10686b:	85 c0                	test   %eax,%eax
  10686d:	75 0c                	jne    10687b <MATIntro_test2+0x7b>
  10686f:	6a 00                	push   $0x0
  106871:	e8 7a fe ff ff       	call   1066f0 <at_is_allocated>
  106876:	5b                   	pop    %ebx
  106877:	85 c0                	test   %eax,%eax
  106879:	74 1d                	je     106898 <MATIntro_test2+0x98>
        dprintf("test 2.2 failed: (%d != 0 || %d != 0)\n", at_is_norm(0), at_is_allocated(0));
  10687b:	6a 00                	push   $0x0
  10687d:	e8 6e fe ff ff       	call   1066f0 <at_is_allocated>
  106882:	6a 00                	push   $0x0
  106884:	89 c3                	mov    %eax,%ebx
  106886:	e8 25 fe ff ff       	call   1066b0 <at_is_norm>
  10688b:	53                   	push   %ebx
  10688c:	50                   	push   %eax
  10688d:	68 a8 d3 10 00       	push   $0x10d3a8
  106892:	eb a7                	jmp    10683b <MATIntro_test2+0x3b>
  106894:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    at_set_perm(0, 2);
  106898:	6a 02                	push   $0x2
  10689a:	6a 00                	push   $0x0
  10689c:	e8 2f fe ff ff       	call   1066d0 <at_set_perm>
    if (at_is_norm(0) != 1 || at_is_allocated(0) != 0) {
  1068a1:	6a 00                	push   $0x0
  1068a3:	e8 08 fe ff ff       	call   1066b0 <at_is_norm>
  1068a8:	83 c4 0c             	add    $0xc,%esp
  1068ab:	83 f8 01             	cmp    $0x1,%eax
  1068ae:	75 0c                	jne    1068bc <MATIntro_test2+0xbc>
  1068b0:	6a 00                	push   $0x0
  1068b2:	e8 39 fe ff ff       	call   1066f0 <at_is_allocated>
  1068b7:	59                   	pop    %ecx
  1068b8:	85 c0                	test   %eax,%eax
  1068ba:	74 24                	je     1068e0 <MATIntro_test2+0xe0>
        dprintf("test 2.3 failed: (%d != 1 || %d != 0)\n", at_is_norm(0), at_is_allocated(0));
  1068bc:	6a 00                	push   $0x0
  1068be:	e8 2d fe ff ff       	call   1066f0 <at_is_allocated>
  1068c3:	6a 00                	push   $0x0
  1068c5:	89 c3                	mov    %eax,%ebx
  1068c7:	e8 e4 fd ff ff       	call   1066b0 <at_is_norm>
  1068cc:	53                   	push   %ebx
  1068cd:	50                   	push   %eax
  1068ce:	68 d0 d3 10 00       	push   $0x10d3d0
  1068d3:	e9 63 ff ff ff       	jmp    10683b <MATIntro_test2+0x3b>
  1068d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1068df:	00 
    at_set_perm(0, 100);
  1068e0:	6a 64                	push   $0x64
  1068e2:	6a 00                	push   $0x0
  1068e4:	e8 e7 fd ff ff       	call   1066d0 <at_set_perm>
    if (at_is_norm(0) != 1 || at_is_allocated(0) != 0) {
  1068e9:	6a 00                	push   $0x0
  1068eb:	e8 c0 fd ff ff       	call   1066b0 <at_is_norm>
  1068f0:	83 c4 0c             	add    $0xc,%esp
  1068f3:	83 f8 01             	cmp    $0x1,%eax
  1068f6:	75 28                	jne    106920 <MATIntro_test2+0x120>
  1068f8:	6a 00                	push   $0x0
  1068fa:	e8 f1 fd ff ff       	call   1066f0 <at_is_allocated>
  1068ff:	5a                   	pop    %edx
  106900:	85 c0                	test   %eax,%eax
  106902:	75 1c                	jne    106920 <MATIntro_test2+0x120>
    at_set_perm(0, 0);
  106904:	6a 00                	push   $0x0
  106906:	6a 00                	push   $0x0
  106908:	e8 c3 fd ff ff       	call   1066d0 <at_set_perm>
    dprintf("test 2 passed.\n");
  10690d:	68 dd c3 10 00       	push   $0x10c3dd
  106912:	e8 99 e1 ff ff       	call   104ab0 <dprintf>
    return 0;
  106917:	83 c4 0c             	add    $0xc,%esp
  10691a:	31 c0                	xor    %eax,%eax
}
  10691c:	5b                   	pop    %ebx
  10691d:	c3                   	ret
  10691e:	66 90                	xchg   %ax,%ax
        dprintf("test 2.4 failed: (%d != 1 || %d != 0)\n", at_is_norm(0), at_is_allocated(0));
  106920:	6a 00                	push   $0x0
  106922:	e8 c9 fd ff ff       	call   1066f0 <at_is_allocated>
  106927:	6a 00                	push   $0x0
  106929:	89 c3                	mov    %eax,%ebx
  10692b:	e8 80 fd ff ff       	call   1066b0 <at_is_norm>
  106930:	53                   	push   %ebx
  106931:	50                   	push   %eax
  106932:	68 f8 d3 10 00       	push   $0x10d3f8
  106937:	e9 ff fe ff ff       	jmp    10683b <MATIntro_test2+0x3b>
  10693c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

00106940 <MATIntro_test3>:

int MATIntro_test3()
{
    at_set_allocated(1, 0);
  106940:	6a 00                	push   $0x0
  106942:	6a 01                	push   $0x1
  106944:	e8 c7 fd ff ff       	call   106710 <at_set_allocated>
    if (at_is_allocated(1) != 0) {
  106949:	6a 01                	push   $0x1
  10694b:	e8 a0 fd ff ff       	call   1066f0 <at_is_allocated>
  106950:	83 c4 0c             	add    $0xc,%esp
  106953:	85 c0                	test   %eax,%eax
  106955:	0f 85 95 00 00 00    	jne    1069f0 <MATIntro_test3+0xb0>
        dprintf("test 3.1 failed: (%d != 0)\n", at_is_allocated(1));
        at_set_allocated(1, 0);
        return 1;
    }
    at_set_allocated(1, 1);
  10695b:	6a 01                	push   $0x1
  10695d:	6a 01                	push   $0x1
  10695f:	e8 ac fd ff ff       	call   106710 <at_set_allocated>
    if (at_is_allocated(1) != 1) {
  106964:	6a 01                	push   $0x1
  106966:	e8 85 fd ff ff       	call   1066f0 <at_is_allocated>
  10696b:	83 c4 0c             	add    $0xc,%esp
  10696e:	83 f8 01             	cmp    $0x1,%eax
  106971:	74 2d                	je     1069a0 <MATIntro_test3+0x60>
        dprintf("test 3.2 failed: (%d != 1)\n", at_is_allocated(1));
  106973:	6a 01                	push   $0x1
  106975:	e8 76 fd ff ff       	call   1066f0 <at_is_allocated>
  10697a:	50                   	push   %eax
  10697b:	68 09 c4 10 00       	push   $0x10c409
        dprintf("test 3.1 failed: (%d != 0)\n", at_is_allocated(1));
  106980:	e8 2b e1 ff ff       	call   104ab0 <dprintf>
        at_set_allocated(1, 0);
  106985:	6a 00                	push   $0x0
  106987:	6a 01                	push   $0x1
  106989:	e8 82 fd ff ff       	call   106710 <at_set_allocated>
        return 1;
  10698e:	83 c4 14             	add    $0x14,%esp
  106991:	b8 01 00 00 00       	mov    $0x1,%eax
  106996:	c3                   	ret
  106997:	90                   	nop
  106998:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10699f:	00 
        at_set_allocated(1, 0);
        return 1;
    }
    at_set_allocated(1, 100);
  1069a0:	6a 64                	push   $0x64
  1069a2:	6a 01                	push   $0x1
  1069a4:	e8 67 fd ff ff       	call   106710 <at_set_allocated>
    if (at_is_allocated(1) != 1) {
  1069a9:	6a 01                	push   $0x1
  1069ab:	e8 40 fd ff ff       	call   1066f0 <at_is_allocated>
  1069b0:	83 c4 0c             	add    $0xc,%esp
  1069b3:	83 f8 01             	cmp    $0x1,%eax
  1069b6:	74 18                	je     1069d0 <MATIntro_test3+0x90>
        dprintf("test 3.3 failed: (%d != 1)\n", at_is_allocated(1));
  1069b8:	6a 01                	push   $0x1
  1069ba:	e8 31 fd ff ff       	call   1066f0 <at_is_allocated>
  1069bf:	50                   	push   %eax
  1069c0:	68 25 c4 10 00       	push   $0x10c425
  1069c5:	eb b9                	jmp    106980 <MATIntro_test3+0x40>
  1069c7:	90                   	nop
  1069c8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1069cf:	00 
        at_set_allocated(1, 0);
        return 1;
    }
    at_set_allocated(1, 0);
  1069d0:	6a 00                	push   $0x0
  1069d2:	6a 01                	push   $0x1
  1069d4:	e8 37 fd ff ff       	call   106710 <at_set_allocated>
    dprintf("test 3 passed.\n");
  1069d9:	68 41 c4 10 00       	push   $0x10c441
  1069de:	e8 cd e0 ff ff       	call   104ab0 <dprintf>
    return 0;
  1069e3:	83 c4 0c             	add    $0xc,%esp
  1069e6:	31 c0                	xor    %eax,%eax
}
  1069e8:	c3                   	ret
  1069e9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        dprintf("test 3.1 failed: (%d != 0)\n", at_is_allocated(1));
  1069f0:	6a 01                	push   $0x1
  1069f2:	e8 f9 fc ff ff       	call   1066f0 <at_is_allocated>
  1069f7:	50                   	push   %eax
  1069f8:	68 ed c3 10 00       	push   $0x10c3ed
  1069fd:	eb 81                	jmp    106980 <MATIntro_test3+0x40>
  1069ff:	90                   	nop

00106a00 <MATIntro_test_own>:
int MATIntro_test_own()
{
    // TODO [Lab 1] (optional)
    // dprintf("own test passed.\n");
    return 0;
}
  106a00:	31 c0                	xor    %eax,%eax
  106a02:	c3                   	ret
  106a03:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  106a08:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  106a0f:	00 

00106a10 <test_MATIntro>:

int test_MATIntro()
{
  106a10:	53                   	push   %ebx
    return MATIntro_test1() + MATIntro_test2() + MATIntro_test3() + MATIntro_test_own();
  106a11:	e8 0a fd ff ff       	call   106720 <MATIntro_test1>
  106a16:	89 c3                	mov    %eax,%ebx
  106a18:	e8 e3 fd ff ff       	call   106800 <MATIntro_test2>
  106a1d:	01 c3                	add    %eax,%ebx
  106a1f:	e8 1c ff ff ff       	call   106940 <MATIntro_test3>
  106a24:	01 d8                	add    %ebx,%eax
}
  106a26:	5b                   	pop    %ebx
  106a27:	c3                   	ret
  106a28:	66 90                	xchg   %ax,%ax
  106a2a:	66 90                	xchg   %ax,%ax
  106a2c:	66 90                	xchg   %ax,%ax
  106a2e:	66 90                	xchg   %ax,%ax

00106a30 <pmem_init>:
 *    based on the information available in the physical memory map table.
 *    Review import.h in the current directory for the list of available
 *    getter and setter functions.
 */
void pmem_init(unsigned int mbi_addr)
{
  106a30:	83 ec 20             	sub    $0x20,%esp
    // TODO [Lab 1]: Define your local variables here.
    nps = 0;

    // Calls the lower layer initialization primitive.
    // The parameter mbi_addr should not be used in the further code.
    devinit(mbi_addr);
  106a33:	ff 74 24 24          	push   0x24(%esp)
  106a37:	e8 94 9f ff ff       	call   1009d0 <devinit>
    mem_spinlock_init();
  106a3c:	e8 1f fc ff ff       	call   106660 <mem_spinlock_init>

    unsigned int size = get_size(); //it gives number of memory ranges
  106a41:	e8 ea a4 ff ff       	call   100f30 <get_size>
     *       divided by the page size.
     */
    // TODO [Lab 1]
    //It walks through every row of the BIOS memory map one by one. It calculates the end address of each row (start + length) and keeps track of the highest number it sees.
    //This loop is necessary because the kernel needs to know exactly how much physical memory the machine has.
    for(unsigned int i = 0; i < size; i++){
  106a46:	5a                   	pop    %edx
  106a47:	85 c0                	test   %eax,%eax
  106a49:	0f 84 18 01 00 00    	je     106b67 <pmem_init+0x137>
  106a4f:	89 5c 24 10          	mov    %ebx,0x10(%esp)
  106a53:	89 74 24 14          	mov    %esi,0x14(%esp)
  106a57:	31 f6                	xor    %esi,%esi
  106a59:	89 7c 24 18          	mov    %edi,0x18(%esp)
    nps = 0;
  106a5d:	31 ff                	xor    %edi,%edi
  106a5f:	89 6c 24 1c          	mov    %ebp,0x1c(%esp)
  106a63:	89 c5                	mov    %eax,%ebp
  106a65:	8d 76 00             	lea    0x0(%esi),%esi
  106a68:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  106a6f:	00 
        unsigned int end = get_mms(i) + get_mml(i);
  106a70:	56                   	push   %esi
  106a71:	e8 ca a4 ff ff       	call   100f40 <get_mms>
  106a76:	56                   	push   %esi
  106a77:	89 c3                	mov    %eax,%ebx
  106a79:	e8 12 a5 ff ff       	call   100f90 <get_mml>
  106a7e:	01 d8                	add    %ebx,%eax
    for(unsigned int i = 0; i < size; i++){
  106a80:	5b                   	pop    %ebx

        if(end > nps)  nps = end;
  106a81:	39 c7                	cmp    %eax,%edi
  106a83:	0f 42 f8             	cmovb  %eax,%edi
    for(unsigned int i = 0; i < size; i++){
  106a86:	83 c6 01             	add    $0x1,%esi
  106a89:	58                   	pop    %eax
  106a8a:	39 f5                	cmp    %esi,%ebp
  106a8c:	75 e2                	jne    106a70 <pmem_init+0x40>
    }

    nps /= PAGESIZE;
  106a8e:	c1 ef 0c             	shr    $0xc,%edi
  106a91:	89 3c 24             	mov    %edi,(%esp)

    set_nps(nps);  // Setting the value computed above to NUM_PAGES.
  106a94:	57                   	push   %edi
  106a95:	e8 06 fc ff ff       	call   1066a0 <set_nps>
     *    not aligned by pages, so it may be possible that for some pages, only some of
     *    the addresses are in a usable range. Currently, we do not utilize partial pages,
     *    so in that case, you should consider those pages as unavailable.
     */
    // TODO [Lab 1]
    for(unsigned int i = 0; i < nps; i++){//Go through every page. For each page, check every memory row. Once we figure out if the page is usable or not based on those rows, we set the permission for that page
  106a9a:	59                   	pop    %ecx
  106a9b:	85 ff                	test   %edi,%edi
  106a9d:	0f 84 94 00 00 00    	je     106b37 <pmem_init+0x107>
  106aa3:	31 ed                	xor    %ebp,%ebp
  106aa5:	eb 18                	jmp    106abf <pmem_init+0x8f>
  106aa7:	90                   	nop
  106aa8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  106aaf:	00 
        if(i < VM_USERLO_PI || i >= VM_USERHI_PI)   at_set_perm(i, 1);
  106ab0:	6a 01                	push   $0x1
  106ab2:	52                   	push   %edx
  106ab3:	e8 18 fc ff ff       	call   1066d0 <at_set_perm>
  106ab8:	58                   	pop    %eax
  106ab9:	5a                   	pop    %edx
    for(unsigned int i = 0; i < nps; i++){//Go through every page. For each page, check every memory row. Once we figure out if the page is usable or not based on those rows, we set the permission for that page
  106aba:	3b 2c 24             	cmp    (%esp),%ebp
  106abd:	74 78                	je     106b37 <pmem_init+0x107>
        if(i < VM_USERLO_PI || i >= VM_USERHI_PI)   at_set_perm(i, 1);
  106abf:	89 ea                	mov    %ebp,%edx
    for(unsigned int i = 0; i < nps; i++){//Go through every page. For each page, check every memory row. Once we figure out if the page is usable or not based on those rows, we set the permission for that page
  106ac1:	83 c5 01             	add    $0x1,%ebp
        if(i < VM_USERLO_PI || i >= VM_USERHI_PI)   at_set_perm(i, 1);
  106ac4:	8d 82 00 00 fc ff    	lea    -0x40000(%edx),%eax
  106aca:	3d ff ff 0a 00       	cmp    $0xaffff,%eax
  106acf:	77 df                	ja     106ab0 <pmem_init+0x80>
  106ad1:	89 e8                	mov    %ebp,%eax
  106ad3:	89 d7                	mov    %edx,%edi
  106ad5:	89 6c 24 08          	mov    %ebp,0x8(%esp)
        else{
            unsigned int usable = 0;
            
            for(unsigned int j = 0 ; j < size; j++){ //For our current page i, we now have to check the BIOS memory map to see if there is actual RAM there. We use j to loop through every row of the BIOS memory map.
  106ad9:	31 db                	xor    %ebx,%ebx
  106adb:	c1 e0 0c             	shl    $0xc,%eax
  106ade:	89 54 24 0c          	mov    %edx,0xc(%esp)
  106ae2:	c1 e7 0c             	shl    $0xc,%edi
  106ae5:	89 44 24 04          	mov    %eax,0x4(%esp)
  106ae9:	eb 0e                	jmp    106af9 <pmem_init+0xc9>
  106aeb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  106af0:	8d 53 01             	lea    0x1(%ebx),%edx
  106af3:	39 d6                	cmp    %edx,%esi
  106af5:	74 59                	je     106b50 <pmem_init+0x120>
  106af7:	89 d3                	mov    %edx,%ebx
                if (is_usable(j)){    
  106af9:	53                   	push   %ebx
  106afa:	e8 e1 a4 ff ff       	call   100fe0 <is_usable>
  106aff:	5d                   	pop    %ebp
  106b00:	85 c0                	test   %eax,%eax
  106b02:	74 ec                	je     106af0 <pmem_init+0xc0>
                    unsigned int start = get_mms(j);
  106b04:	53                   	push   %ebx
  106b05:	e8 36 a4 ff ff       	call   100f40 <get_mms>
                    unsigned int end = get_mml(j) + start;
  106b0a:	53                   	push   %ebx
                    unsigned int start = get_mms(j);
  106b0b:	89 c5                	mov    %eax,%ebp
                    unsigned int end = get_mml(j) + start;
  106b0d:	e8 7e a4 ff ff       	call   100f90 <get_mml>

                    if(start <= i * PAGESIZE && (i+1) * PAGESIZE <= end){
  106b12:	5a                   	pop    %edx
  106b13:	59                   	pop    %ecx
  106b14:	39 ef                	cmp    %ebp,%edi
  106b16:	72 d8                	jb     106af0 <pmem_init+0xc0>
                    unsigned int end = get_mml(j) + start;
  106b18:	01 e8                	add    %ebp,%eax
                    if(start <= i * PAGESIZE && (i+1) * PAGESIZE <= end){
  106b1a:	3b 44 24 04          	cmp    0x4(%esp),%eax
  106b1e:	72 d0                	jb     106af0 <pmem_init+0xc0>
                        break;
                    }
                }
            }

            if(usable)  at_set_perm(i, 2);
  106b20:	8b 54 24 0c          	mov    0xc(%esp),%edx
  106b24:	8b 6c 24 08          	mov    0x8(%esp),%ebp
  106b28:	6a 02                	push   $0x2
  106b2a:	52                   	push   %edx
  106b2b:	e8 a0 fb ff ff       	call   1066d0 <at_set_perm>
  106b30:	58                   	pop    %eax
  106b31:	5a                   	pop    %edx
    for(unsigned int i = 0; i < nps; i++){//Go through every page. For each page, check every memory row. Once we figure out if the page is usable or not based on those rows, we set the permission for that page
  106b32:	3b 2c 24             	cmp    (%esp),%ebp
  106b35:	75 88                	jne    106abf <pmem_init+0x8f>
  106b37:	8b 5c 24 10          	mov    0x10(%esp),%ebx
  106b3b:	8b 74 24 14          	mov    0x14(%esp),%esi
  106b3f:	8b 7c 24 18          	mov    0x18(%esp),%edi
  106b43:	8b 6c 24 1c          	mov    0x1c(%esp),%ebp
            else        at_set_perm(i, 0);
        }
    }
}
  106b47:	83 c4 20             	add    $0x20,%esp
  106b4a:	c3                   	ret
  106b4b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  106b50:	8b 54 24 0c          	mov    0xc(%esp),%edx
            else        at_set_perm(i, 0);
  106b54:	8b 6c 24 08          	mov    0x8(%esp),%ebp
  106b58:	6a 00                	push   $0x0
  106b5a:	52                   	push   %edx
  106b5b:	e8 70 fb ff ff       	call   1066d0 <at_set_perm>
  106b60:	59                   	pop    %ecx
  106b61:	5b                   	pop    %ebx
  106b62:	e9 53 ff ff ff       	jmp    106aba <pmem_init+0x8a>
    set_nps(nps);  // Setting the value computed above to NUM_PAGES.
  106b67:	c7 44 24 24 00 00 00 	movl   $0x0,0x24(%esp)
  106b6e:	00 
}
  106b6f:	83 c4 20             	add    $0x20,%esp
    set_nps(nps);  // Setting the value computed above to NUM_PAGES.
  106b72:	e9 29 fb ff ff       	jmp    1066a0 <set_nps>
  106b77:	66 90                	xchg   %ax,%ax
  106b79:	66 90                	xchg   %ax,%ax
  106b7b:	66 90                	xchg   %ax,%ax
  106b7d:	66 90                	xchg   %ax,%ax
  106b7f:	90                   	nop

00106b80 <MATInit_test1>:
#define VM_USERHI    0xF0000000
#define VM_USERLO_PI (VM_USERLO / PAGESIZE)
#define VM_USERHI_PI (VM_USERHI / PAGESIZE)

int MATInit_test1()
{
  106b80:	83 ec 08             	sub    $0x8,%esp
  106b83:	89 74 24 04          	mov    %esi,0x4(%esp)
    int i;
    int nps = get_nps();
  106b87:	e8 04 fb ff ff       	call   106690 <get_nps>
  106b8c:	89 c6                	mov    %eax,%esi
    if (nps <= 1000) {
  106b8e:	3d e8 03 00 00       	cmp    $0x3e8,%eax
  106b93:	0f 8e 8f 00 00 00    	jle    106c28 <MATInit_test1+0xa8>
  106b99:	89 1c 24             	mov    %ebx,(%esp)
  106b9c:	31 db                	xor    %ebx,%ebx
  106b9e:	eb 07                	jmp    106ba7 <MATInit_test1+0x27>
        dprintf("test 1.1 failed: (%d <= 1000)\n", nps);
        return 1;
    }
    for (i = 0; i < nps; i++) {
  106ba0:	83 c3 01             	add    $0x1,%ebx
  106ba3:	39 de                	cmp    %ebx,%esi
  106ba5:	74 41                	je     106be8 <MATInit_test1+0x68>
        if (at_is_allocated(i) != 0) {
  106ba7:	53                   	push   %ebx
  106ba8:	e8 43 fb ff ff       	call   1066f0 <at_is_allocated>
  106bad:	59                   	pop    %ecx
  106bae:	85 c0                	test   %eax,%eax
  106bb0:	75 4e                	jne    106c00 <MATInit_test1+0x80>
            dprintf("test 1.2 failed (i = %d): (%d != 0)\n", i, at_is_allocated(i));
            return 1;
        }
        if ((i < VM_USERLO_PI || VM_USERHI_PI <= i)
  106bb2:	8d 83 00 00 fc ff    	lea    -0x40000(%ebx),%eax
  106bb8:	3d ff ff 0a 00       	cmp    $0xaffff,%eax
  106bbd:	76 e1                	jbe    106ba0 <MATInit_test1+0x20>
            && at_is_norm(i) != 0) {
  106bbf:	53                   	push   %ebx
  106bc0:	e8 eb fa ff ff       	call   1066b0 <at_is_norm>
  106bc5:	5a                   	pop    %edx
  106bc6:	85 c0                	test   %eax,%eax
  106bc8:	74 d6                	je     106ba0 <MATInit_test1+0x20>
            dprintf("test 1.3 failed (i = %d): (%d != 0)\n", i, at_is_norm(i));
  106bca:	53                   	push   %ebx
  106bcb:	e8 e0 fa ff ff       	call   1066b0 <at_is_norm>
  106bd0:	50                   	push   %eax
  106bd1:	53                   	push   %ebx
  106bd2:	68 68 d4 10 00       	push   $0x10d468
  106bd7:	e8 d4 de ff ff       	call   104ab0 <dprintf>
            return 1;
  106bdc:	83 c4 10             	add    $0x10,%esp
  106bdf:	8b 1c 24             	mov    (%esp),%ebx
  106be2:	eb 34                	jmp    106c18 <MATInit_test1+0x98>
  106be4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        }
    }
    dprintf("test 1 passed.\n");
  106be8:	68 cd c3 10 00       	push   $0x10c3cd
  106bed:	e8 be de ff ff       	call   104ab0 <dprintf>
    return 0;
  106bf2:	58                   	pop    %eax
  106bf3:	31 c0                	xor    %eax,%eax
  106bf5:	8b 1c 24             	mov    (%esp),%ebx
}
  106bf8:	8b 74 24 04          	mov    0x4(%esp),%esi
  106bfc:	83 c4 08             	add    $0x8,%esp
  106bff:	c3                   	ret
            dprintf("test 1.2 failed (i = %d): (%d != 0)\n", i, at_is_allocated(i));
  106c00:	53                   	push   %ebx
  106c01:	e8 ea fa ff ff       	call   1066f0 <at_is_allocated>
  106c06:	50                   	push   %eax
  106c07:	53                   	push   %ebx
  106c08:	68 40 d4 10 00       	push   $0x10d440
  106c0d:	e8 9e de ff ff       	call   104ab0 <dprintf>
            return 1;
  106c12:	83 c4 10             	add    $0x10,%esp
  106c15:	8b 1c 24             	mov    (%esp),%ebx
}
  106c18:	8b 74 24 04          	mov    0x4(%esp),%esi
        return 1;
  106c1c:	b8 01 00 00 00       	mov    $0x1,%eax
}
  106c21:	83 c4 08             	add    $0x8,%esp
  106c24:	c3                   	ret
  106c25:	8d 76 00             	lea    0x0(%esi),%esi
        dprintf("test 1.1 failed: (%d <= 1000)\n", nps);
  106c28:	50                   	push   %eax
  106c29:	68 20 d4 10 00       	push   $0x10d420
  106c2e:	e8 7d de ff ff       	call   104ab0 <dprintf>
        return 1;
  106c33:	5e                   	pop    %esi
  106c34:	58                   	pop    %eax
  106c35:	eb e1                	jmp    106c18 <MATInit_test1+0x98>
  106c37:	90                   	nop
  106c38:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  106c3f:	00 

00106c40 <MATInit_test_own>:
int MATInit_test_own()
{
    // TODO [Lab 1] (optional)
    // dprintf("own test passed.\n");
    return 0;
}
  106c40:	31 c0                	xor    %eax,%eax
  106c42:	c3                   	ret
  106c43:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  106c48:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  106c4f:	00 

00106c50 <test_MATInit>:

int test_MATInit()
{
    return MATInit_test1() + MATInit_test_own();
  106c50:	e9 2b ff ff ff       	jmp    106b80 <MATInit_test1>
  106c55:	66 90                	xchg   %ax,%ax
  106c57:	66 90                	xchg   %ax,%ax
  106c59:	66 90                	xchg   %ax,%ax
  106c5b:	66 90                	xchg   %ax,%ax
  106c5d:	66 90                	xchg   %ax,%ax
  106c5f:	90                   	nop

00106c60 <palloc>:
unsigned int palloc()
{
    unsigned int palloc_free_index = 0;
    static unsigned int last_index = VM_USERLO_PI;

    mem_lock();
  106c60:	e8 0b fa ff ff       	call   106670 <mem_lock>

    //     if(last_index >= VM_USERHI_PI)
    //         last_index = VM_USERLO_PI;
    // } while (i != start);

    mem_unlock();
  106c65:	e8 16 fa ff ff       	call   106680 <mem_unlock>

    return palloc_free_index;
}
  106c6a:	31 c0                	xor    %eax,%eax
  106c6c:	c3                   	ret
  106c6d:	8d 76 00             	lea    0x0(%esi),%esi

00106c70 <pfree>:
 * in the allocation table.
 *
 * Hint: Simple.
 */
void pfree(unsigned int pfree_index)
{
  106c70:	53                   	push   %ebx
  106c71:	8b 5c 24 08          	mov    0x8(%esp),%ebx
    mem_lock();
  106c75:	e8 f6 f9 ff ff       	call   106670 <mem_lock>
    // TODO [Lab 1]
    at_set_allocated(pfree_index, 0);
  106c7a:	6a 00                	push   $0x0
  106c7c:	53                   	push   %ebx
  106c7d:	e8 8e fa ff ff       	call   106710 <at_set_allocated>
    mem_unlock();
  106c82:	58                   	pop    %eax
  106c83:	5a                   	pop    %edx
}
  106c84:	5b                   	pop    %ebx
    mem_unlock();
  106c85:	e9 f6 f9 ff ff       	jmp    106680 <mem_unlock>
  106c8a:	66 90                	xchg   %ax,%ax
  106c8c:	66 90                	xchg   %ax,%ax
  106c8e:	66 90                	xchg   %ax,%ax

00106c90 <MATOp_test1>:
#define VM_USERHI    0xF0000000
#define VM_USERLO_PI (VM_USERLO / PAGESIZE)
#define VM_USERHI_PI (VM_USERHI / PAGESIZE)

int MATOp_test1()
{
  106c90:	53                   	push   %ebx
    int page_index = palloc();
  106c91:	e8 ca ff ff ff       	call   106c60 <palloc>
  106c96:	89 c3                	mov    %eax,%ebx
    if (page_index < VM_USERLO_PI || VM_USERHI_PI <= page_index) {
  106c98:	2d 00 00 04 00       	sub    $0x40000,%eax
  106c9d:	3d ff ff 0a 00       	cmp    $0xaffff,%eax
  106ca2:	77 64                	ja     106d08 <MATOp_test1+0x78>
        dprintf("test 1.1 failed: (%d < VM_USERLO_PI || VM_USERHI_PI <= %d)\n", page_index, page_index);
        pfree(page_index);
        return 1;
    }
    if (at_is_norm(page_index) != 1) {
  106ca4:	53                   	push   %ebx
  106ca5:	e8 06 fa ff ff       	call   1066b0 <at_is_norm>
  106caa:	59                   	pop    %ecx
  106cab:	83 f8 01             	cmp    $0x1,%eax
  106cae:	74 28                	je     106cd8 <MATOp_test1+0x48>
        dprintf("test 1.2 failed: (%d != 1)\n", at_is_norm(page_index));
  106cb0:	53                   	push   %ebx
  106cb1:	e8 fa f9 ff ff       	call   1066b0 <at_is_norm>
  106cb6:	50                   	push   %eax
  106cb7:	68 51 c4 10 00       	push   $0x10c451
  106cbc:	e8 ef dd ff ff       	call   104ab0 <dprintf>
        pfree(page_index);
  106cc1:	53                   	push   %ebx
  106cc2:	e8 a9 ff ff ff       	call   106c70 <pfree>
        return 1;
  106cc7:	83 c4 10             	add    $0x10,%esp
        return 1;
  106cca:	b8 01 00 00 00       	mov    $0x1,%eax
        dprintf("test 1.4 failed: (%d != 0)\n", at_is_allocated(page_index));
        return 1;
    }
    dprintf("test 1 passed.\n");
    return 0;
}
  106ccf:	5b                   	pop    %ebx
  106cd0:	c3                   	ret
  106cd1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    if (at_is_allocated(page_index) != 1) {
  106cd8:	53                   	push   %ebx
  106cd9:	e8 12 fa ff ff       	call   1066f0 <at_is_allocated>
  106cde:	5a                   	pop    %edx
  106cdf:	83 f8 01             	cmp    $0x1,%eax
  106ce2:	75 3c                	jne    106d20 <MATOp_test1+0x90>
    pfree(page_index);
  106ce4:	53                   	push   %ebx
  106ce5:	e8 86 ff ff ff       	call   106c70 <pfree>
    if (at_is_allocated(page_index) != 0) {
  106cea:	53                   	push   %ebx
  106ceb:	e8 00 fa ff ff       	call   1066f0 <at_is_allocated>
  106cf0:	5a                   	pop    %edx
  106cf1:	59                   	pop    %ecx
  106cf2:	85 c0                	test   %eax,%eax
  106cf4:	75 4a                	jne    106d40 <MATOp_test1+0xb0>
    dprintf("test 1 passed.\n");
  106cf6:	68 cd c3 10 00       	push   $0x10c3cd
  106cfb:	e8 b0 dd ff ff       	call   104ab0 <dprintf>
    return 0;
  106d00:	58                   	pop    %eax
  106d01:	31 c0                	xor    %eax,%eax
}
  106d03:	5b                   	pop    %ebx
  106d04:	c3                   	ret
  106d05:	8d 76 00             	lea    0x0(%esi),%esi
        dprintf("test 1.1 failed: (%d < VM_USERLO_PI || VM_USERHI_PI <= %d)\n", page_index, page_index);
  106d08:	53                   	push   %ebx
  106d09:	53                   	push   %ebx
  106d0a:	68 90 d4 10 00       	push   $0x10d490
  106d0f:	e8 9c dd ff ff       	call   104ab0 <dprintf>
        pfree(page_index);
  106d14:	53                   	push   %ebx
  106d15:	e8 56 ff ff ff       	call   106c70 <pfree>
        return 1;
  106d1a:	83 c4 10             	add    $0x10,%esp
  106d1d:	eb ab                	jmp    106cca <MATOp_test1+0x3a>
  106d1f:	90                   	nop
        dprintf("test 1.3 failed: (%d != 1)\n", at_is_allocated(page_index));
  106d20:	53                   	push   %ebx
  106d21:	e8 ca f9 ff ff       	call   1066f0 <at_is_allocated>
  106d26:	50                   	push   %eax
  106d27:	68 6d c4 10 00       	push   $0x10c46d
  106d2c:	e8 7f dd ff ff       	call   104ab0 <dprintf>
        pfree(page_index);
  106d31:	53                   	push   %ebx
  106d32:	e8 39 ff ff ff       	call   106c70 <pfree>
        return 1;
  106d37:	83 c4 10             	add    $0x10,%esp
  106d3a:	eb 8e                	jmp    106cca <MATOp_test1+0x3a>
  106d3c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        dprintf("test 1.4 failed: (%d != 0)\n", at_is_allocated(page_index));
  106d40:	53                   	push   %ebx
  106d41:	e8 aa f9 ff ff       	call   1066f0 <at_is_allocated>
  106d46:	50                   	push   %eax
  106d47:	68 89 c4 10 00       	push   $0x10c489
  106d4c:	e8 5f dd ff ff       	call   104ab0 <dprintf>
        return 1;
  106d51:	83 c4 0c             	add    $0xc,%esp
  106d54:	e9 71 ff ff ff       	jmp    106cca <MATOp_test1+0x3a>
  106d59:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

00106d60 <MATOp_test_own>:
int MATOp_test_own()
{
    // TODO [Lab 1] (optional)
    // dprintf("own test passed.\n");
    return 0;
}
  106d60:	31 c0                	xor    %eax,%eax
  106d62:	c3                   	ret
  106d63:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  106d68:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  106d6f:	00 

00106d70 <test_MATOp>:

int test_MATOp()
{
    return MATOp_test1() + MATOp_test_own();
  106d70:	e9 1b ff ff ff       	jmp    106c90 <MATOp_test1>
  106d75:	66 90                	xchg   %ax,%ax
  106d77:	66 90                	xchg   %ax,%ax
  106d79:	66 90                	xchg   %ax,%ax
  106d7b:	66 90                	xchg   %ax,%ax
  106d7d:	66 90                	xchg   %ax,%ax
  106d7f:	90                   	nop

00106d80 <container_init>:
/**
 * Initializes the container data for the root process (the one with index 0).
 * The root process is the one that gets spawned first by the kernel.
 */
void container_init(unsigned int mbi_addr)
{
  106d80:	53                   	push   %ebx
  106d81:	bb c0 a2 99 00       	mov    $0x99a2c0,%ebx
    unsigned int real_quota;
    unsigned int idx;
    // TODO [Lab 2]: define your local variables here.

    pmem_init(mbi_addr);
  106d86:	ff 74 24 08          	push   0x8(%esp)
  106d8a:	e8 a1 fc ff ff       	call   106a30 <pmem_init>
     * TODO [Lab 2]: Compute the available quota and store it into the variable real_quota.
     * It should be the number of the unallocated pages with the normal permission
     * in the physical memory allocation table.
     */

    KERN_DEBUG("\nreal quota: %d\n\n", real_quota);
  106d8f:	6a 00                	push   $0x0
  106d91:	68 a5 c4 10 00       	push   $0x10c4a5
  106d96:	6a 25                	push   $0x25
  106d98:	68 cc d4 10 00       	push   $0x10d4cc
  106d9d:	e8 3e da ff ff       	call   1047e0 <debug_normal>

    CONTAINER[0].quota = real_quota;
  106da2:	83 c4 14             	add    $0x14,%esp
  106da5:	c7 05 c0 a4 99 00 00 	movl   $0x0,0x99a4c0
  106dac:	00 00 00 
    CONTAINER[0].usage = 0;
  106daf:	c7 05 c4 a4 99 00 00 	movl   $0x0,0x99a4c4
  106db6:	00 00 00 
    CONTAINER[0].parent = 0;
  106db9:	c7 05 c8 a4 99 00 00 	movl   $0x0,0x99a4c8
  106dc0:	00 00 00 
    CONTAINER[0].nchildren = 0;
  106dc3:	c7 05 cc a4 99 00 00 	movl   $0x0,0x99a4cc
  106dca:	00 00 00 
    CONTAINER[0].used = 1;
  106dcd:	c7 05 d0 a4 99 00 01 	movl   $0x1,0x99a4d0
  106dd4:	00 00 00 

    for (idx = 0; idx < NUM_IDS; idx++) {
  106dd7:	90                   	nop
  106dd8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  106ddf:	00 
        spinlock_init(&container_lks[idx]);
  106de0:	53                   	push   %ebx
    for (idx = 0; idx < NUM_IDS; idx++) {
  106de1:	83 c3 08             	add    $0x8,%ebx
        spinlock_init(&container_lks[idx]);
  106de4:	e8 27 f2 ff ff       	call   106010 <spinlock_init>
    for (idx = 0; idx < NUM_IDS; idx++) {
  106de9:	58                   	pop    %eax
  106dea:	81 fb c0 a4 99 00    	cmp    $0x99a4c0,%ebx
  106df0:	75 ee                	jne    106de0 <container_init+0x60>
    }
}
  106df2:	5b                   	pop    %ebx
  106df3:	c3                   	ret
  106df4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  106df8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  106dff:	00 

00106e00 <container_get_parent>:
// Get the id of parent process of process # [id].
unsigned int container_get_parent(unsigned int id)
{
    // TODO [Lab 2]
    return 0;
}
  106e00:	31 c0                	xor    %eax,%eax
  106e02:	c3                   	ret
  106e03:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  106e08:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  106e0f:	00 

00106e10 <container_get_nchildren>:

// Get the number of children of process # [id].
unsigned int container_get_nchildren(unsigned int id)
  106e10:	31 c0                	xor    %eax,%eax
  106e12:	c3                   	ret
  106e13:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  106e18:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  106e1f:	00 

00106e20 <container_get_quota>:
    // TODO [Lab 2]
    return 0;
}

// Get the maximum memory quota of process # [id].
unsigned int container_get_quota(unsigned int id)
  106e20:	31 c0                	xor    %eax,%eax
  106e22:	c3                   	ret
  106e23:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  106e28:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  106e2f:	00 

00106e30 <container_get_usage>:
    // TODO [Lab 2]
    return 0;
}

// Get the current memory usage of process # [id].
unsigned int container_get_usage(unsigned int id)
  106e30:	31 c0                	xor    %eax,%eax
  106e32:	c3                   	ret
  106e33:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  106e38:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  106e3f:	00 

00106e40 <container_can_consume>:
// [n] pages of memory. If so, returns 1, otherwise, returns 0.
unsigned int container_can_consume(unsigned int id, unsigned int n)
{
    // TODO [Lab 2]
    return 0;
}
  106e40:	31 c0                	xor    %eax,%eax
  106e42:	c3                   	ret
  106e43:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  106e48:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  106e4f:	00 

00106e50 <container_split>:
 * You can assume it is safe to allocate [quota] pages
 * (the check is already done outside before calling this function).
 * Returns the container index for the new child process.
 */
unsigned int container_split(unsigned int id, unsigned int quota)
{
  106e50:	56                   	push   %esi
  106e51:	53                   	push   %ebx
  106e52:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
    unsigned int child, nc;

    spinlock_acquire(&container_lks[id]);
  106e56:	8d 34 dd c0 a2 99 00 	lea    0x99a2c0(,%ebx,8),%esi
  106e5d:	56                   	push   %esi
  106e5e:	e8 3d f2 ff ff       	call   1060a0 <spinlock_acquire>

    nc = CONTAINER[id].nchildren;
  106e63:	8d 14 9b             	lea    (%ebx,%ebx,4),%edx
    child = id * MAX_CHILDREN + 1 + nc;  // container index for the child process
  106e66:	8d 44 5b 01          	lea    0x1(%ebx,%ebx,2),%eax

    if (NUM_IDS <= child) {
  106e6a:	59                   	pop    %ecx
    child = id * MAX_CHILDREN + 1 + nc;  // container index for the child process
  106e6b:	03 04 95 cc a4 99 00 	add    0x99a4cc(,%edx,4),%eax
    if (NUM_IDS <= child) {
  106e72:	83 f8 3f             	cmp    $0x3f,%eax
  106e75:	77 11                	ja     106e88 <container_split+0x38>

    /**
     * TODO [Lab 2]: Update the container structure of both parent and child process appropriately.
     */

    spinlock_release(&container_lks[id]);
  106e77:	56                   	push   %esi
  106e78:	89 c3                	mov    %eax,%ebx
  106e7a:	e8 a1 f2 ff ff       	call   106120 <spinlock_release>

    return child;
  106e7f:	58                   	pop    %eax
}
  106e80:	89 d8                	mov    %ebx,%eax
  106e82:	5b                   	pop    %ebx
  106e83:	5e                   	pop    %esi
  106e84:	c3                   	ret
  106e85:	8d 76 00             	lea    0x0(%esi),%esi
        spinlock_release(&container_lks[id]);
  106e88:	56                   	push   %esi
        return NUM_IDS;
  106e89:	bb 40 00 00 00       	mov    $0x40,%ebx
        spinlock_release(&container_lks[id]);
  106e8e:	e8 8d f2 ff ff       	call   106120 <spinlock_release>
        return NUM_IDS;
  106e93:	5a                   	pop    %edx
}
  106e94:	89 d8                	mov    %ebx,%eax
  106e96:	5b                   	pop    %ebx
  106e97:	5e                   	pop    %esi
  106e98:	c3                   	ret
  106e99:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

00106ea0 <container_alloc>:
 *
 * Note: the container of process # [id] is protected by container_lks[id]
 * (lab 6); keep your code between the acquire and the release.
 */
unsigned int container_alloc(unsigned int id)
{
  106ea0:	53                   	push   %ebx
    unsigned int page_index = 0;

    spinlock_acquire(&container_lks[id]);
  106ea1:	8b 44 24 08          	mov    0x8(%esp),%eax
  106ea5:	8d 1c c5 c0 a2 99 00 	lea    0x99a2c0(,%eax,8),%ebx
  106eac:	53                   	push   %ebx
  106ead:	e8 ee f1 ff ff       	call   1060a0 <spinlock_acquire>

    /*
     * TODO [Lab 2]: Implement the function here.
     */

    spinlock_release(&container_lks[id]);
  106eb2:	53                   	push   %ebx
  106eb3:	e8 68 f2 ff ff       	call   106120 <spinlock_release>

    return page_index;
  106eb8:	58                   	pop    %eax
}
  106eb9:	31 c0                	xor    %eax,%eax
    return page_index;
  106ebb:	5a                   	pop    %edx
}
  106ebc:	5b                   	pop    %ebx
  106ebd:	c3                   	ret
  106ebe:	66 90                	xchg   %ax,%ax

00106ec0 <container_free>:

// Frees the physical page and reduces the usage by 1.
void container_free(unsigned int id, unsigned int page_index)
{
  106ec0:	53                   	push   %ebx
    spinlock_acquire(&container_lks[id]);
  106ec1:	8b 44 24 08          	mov    0x8(%esp),%eax
  106ec5:	8d 1c c5 c0 a2 99 00 	lea    0x99a2c0(,%eax,8),%ebx
  106ecc:	53                   	push   %ebx
  106ecd:	e8 ce f1 ff ff       	call   1060a0 <spinlock_acquire>

    // TODO [Lab 2]

    spinlock_release(&container_lks[id]);
  106ed2:	58                   	pop    %eax
  106ed3:	89 5c 24 08          	mov    %ebx,0x8(%esp)
}
  106ed7:	5b                   	pop    %ebx
    spinlock_release(&container_lks[id]);
  106ed8:	e9 43 f2 ff ff       	jmp    106120 <spinlock_release>
  106edd:	66 90                	xchg   %ax,%ax
  106edf:	90                   	nop

00106ee0 <MContainer_test1>:
#include <lib/debug.h>
#include "export.h"

int MContainer_test1()
{
    if (container_get_quota(0) <= 10000) {
  106ee0:	6a 00                	push   $0x0
  106ee2:	e8 39 ff ff ff       	call   106e20 <container_get_quota>
  106ee7:	5a                   	pop    %edx
  106ee8:	3d 10 27 00 00       	cmp    $0x2710,%eax
  106eed:	76 61                	jbe    106f50 <MContainer_test1+0x70>
        dprintf("test 1.1 failed: (%d <= 10000)\n", container_get_quota(0));
        return 1;
    }
    if (container_can_consume(0, 10000) != 1) {
  106eef:	68 10 27 00 00       	push   $0x2710
  106ef4:	6a 00                	push   $0x0
  106ef6:	e8 45 ff ff ff       	call   106e40 <container_can_consume>
  106efb:	5a                   	pop    %edx
  106efc:	59                   	pop    %ecx
  106efd:	83 f8 01             	cmp    $0x1,%eax
  106f00:	74 26                	je     106f28 <MContainer_test1+0x48>
        dprintf("test 1.2 failed: (%d != 1)\n", container_can_consume(0, 10000));
  106f02:	68 10 27 00 00       	push   $0x2710
  106f07:	6a 00                	push   $0x0
  106f09:	e8 32 ff ff ff       	call   106e40 <container_can_consume>
  106f0e:	50                   	push   %eax
  106f0f:	68 51 c4 10 00       	push   $0x10c451
  106f14:	e8 97 db ff ff       	call   104ab0 <dprintf>
        return 1;
  106f19:	83 c4 10             	add    $0x10,%esp
        return 1;
  106f1c:	b8 01 00 00 00       	mov    $0x1,%eax
  106f21:	c3                   	ret
  106f22:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    }
    if (container_can_consume(0, 10000000) != 0) {
  106f28:	68 80 96 98 00       	push   $0x989680
  106f2d:	6a 00                	push   $0x0
  106f2f:	e8 0c ff ff ff       	call   106e40 <container_can_consume>
  106f34:	5a                   	pop    %edx
  106f35:	59                   	pop    %ecx
  106f36:	85 c0                	test   %eax,%eax
  106f38:	75 36                	jne    106f70 <MContainer_test1+0x90>
        dprintf("test 1.3 failed: (%d != 0)\n", container_can_consume(0, 10000000));
        return 1;
    }
    dprintf("test 1 passed.\n");
  106f3a:	68 cd c3 10 00       	push   $0x10c3cd
  106f3f:	e8 6c db ff ff       	call   104ab0 <dprintf>
    return 0;
  106f44:	58                   	pop    %eax
  106f45:	31 c0                	xor    %eax,%eax
}
  106f47:	c3                   	ret
  106f48:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  106f4f:	00 
        dprintf("test 1.1 failed: (%d <= 10000)\n", container_get_quota(0));
  106f50:	6a 00                	push   $0x0
  106f52:	e8 c9 fe ff ff       	call   106e20 <container_get_quota>
  106f57:	50                   	push   %eax
  106f58:	68 f0 d4 10 00       	push   $0x10d4f0
  106f5d:	e8 4e db ff ff       	call   104ab0 <dprintf>
        return 1;
  106f62:	83 c4 0c             	add    $0xc,%esp
  106f65:	b8 01 00 00 00       	mov    $0x1,%eax
  106f6a:	c3                   	ret
  106f6b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
        dprintf("test 1.3 failed: (%d != 0)\n", container_can_consume(0, 10000000));
  106f70:	68 80 96 98 00       	push   $0x989680
  106f75:	6a 00                	push   $0x0
  106f77:	e8 c4 fe ff ff       	call   106e40 <container_can_consume>
  106f7c:	50                   	push   %eax
  106f7d:	68 b7 c4 10 00       	push   $0x10c4b7
  106f82:	e8 29 db ff ff       	call   104ab0 <dprintf>
        return 1;
  106f87:	83 c4 10             	add    $0x10,%esp
        return 1;
  106f8a:	b8 01 00 00 00       	mov    $0x1,%eax
  106f8f:	c3                   	ret

00106f90 <MContainer_test2>:

int MContainer_test2()
{
  106f90:	83 ec 20             	sub    $0x20,%esp
  106f93:	89 5c 24 10          	mov    %ebx,0x10(%esp)
  106f97:	89 74 24 14          	mov    %esi,0x14(%esp)
  106f9b:	89 7c 24 18          	mov    %edi,0x18(%esp)
    unsigned int old_usage = container_get_usage(0);
  106f9f:	6a 00                	push   $0x0
  106fa1:	e8 8a fe ff ff       	call   106e30 <container_get_usage>
    unsigned int old_nchildren = container_get_nchildren(0);
  106fa6:	6a 00                	push   $0x0
    unsigned int chid = container_split(0, 100);
    if (container_get_quota(chid) != 100
        || container_get_parent(chid) != 0
        || container_get_usage(chid) != 0
        || container_get_nchildren(chid) != 0
        || container_get_usage(0) != old_usage + 100
  106fa8:	8d 78 64             	lea    0x64(%eax),%edi
    unsigned int old_nchildren = container_get_nchildren(0);
  106fab:	e8 60 fe ff ff       	call   106e10 <container_get_nchildren>
    unsigned int chid = container_split(0, 100);
  106fb0:	6a 64                	push   $0x64
  106fb2:	6a 00                	push   $0x0
    unsigned int old_nchildren = container_get_nchildren(0);
  106fb4:	89 c6                	mov    %eax,%esi
    unsigned int chid = container_split(0, 100);
  106fb6:	e8 95 fe ff ff       	call   106e50 <container_split>
    if (container_get_quota(chid) != 100
  106fbb:	50                   	push   %eax
    unsigned int chid = container_split(0, 100);
  106fbc:	89 c3                	mov    %eax,%ebx
    if (container_get_quota(chid) != 100
  106fbe:	e8 5d fe ff ff       	call   106e20 <container_get_quota>
        || container_get_nchildren(0) != old_nchildren + 1) {
  106fc3:	8d 56 01             	lea    0x1(%esi),%edx
        || container_get_usage(0) != old_usage + 100
  106fc6:	89 7c 24 18          	mov    %edi,0x18(%esp)
        || container_get_nchildren(0) != old_nchildren + 1) {
  106fca:	89 54 24 14          	mov    %edx,0x14(%esp)
    if (container_get_quota(chid) != 100
  106fce:	83 c4 14             	add    $0x14,%esp
  106fd1:	83 f8 64             	cmp    $0x64,%eax
  106fd4:	75 0b                	jne    106fe1 <MContainer_test2+0x51>
        || container_get_parent(chid) != 0
  106fd6:	53                   	push   %ebx
  106fd7:	e8 24 fe ff ff       	call   106e00 <container_get_parent>
  106fdc:	5a                   	pop    %edx
  106fdd:	85 c0                	test   %eax,%eax
  106fdf:	74 77                	je     107058 <MContainer_test2+0xc8>
  106fe1:	89 6c 24 1c          	mov    %ebp,0x1c(%esp)
        dprintf("test 2.1 failed:\n"
  106fe5:	6a 00                	push   $0x0
  106fe7:	e8 24 fe ff ff       	call   106e10 <container_get_nchildren>
  106fec:	89 44 24 10          	mov    %eax,0x10(%esp)
  106ff0:	6a 00                	push   $0x0
  106ff2:	e8 39 fe ff ff       	call   106e30 <container_get_usage>
  106ff7:	89 44 24 10          	mov    %eax,0x10(%esp)
  106ffb:	53                   	push   %ebx
  106ffc:	e8 0f fe ff ff       	call   106e10 <container_get_nchildren>
  107001:	53                   	push   %ebx
  107002:	89 c5                	mov    %eax,%ebp
  107004:	e8 27 fe ff ff       	call   106e30 <container_get_usage>
  107009:	53                   	push   %ebx
  10700a:	89 c7                	mov    %eax,%edi
  10700c:	e8 ef fd ff ff       	call   106e00 <container_get_parent>
  107011:	53                   	push   %ebx
  107012:	89 c6                	mov    %eax,%esi
  107014:	e8 07 fe ff ff       	call   106e20 <container_get_quota>
  107019:	ff 74 24 18          	push   0x18(%esp)
  10701d:	8b 4c 24 28          	mov    0x28(%esp),%ecx
  107021:	51                   	push   %ecx
  107022:	ff 74 24 24          	push   0x24(%esp)
  107026:	8b 54 24 2c          	mov    0x2c(%esp),%edx
  10702a:	52                   	push   %edx
  10702b:	55                   	push   %ebp
  10702c:	57                   	push   %edi
  10702d:	56                   	push   %esi
  10702e:	50                   	push   %eax
  10702f:	68 10 d5 10 00       	push   $0x10d510
  107034:	e8 77 da ff ff       	call   104ab0 <dprintf>
                container_get_parent(chid),
                container_get_usage(chid),
                container_get_nchildren(chid),
                container_get_usage(0), old_usage + 100,
                container_get_nchildren(0), old_nchildren + 1);
        return 1;
  107039:	83 c4 3c             	add    $0x3c,%esp
  10703c:	8b 6c 24 1c          	mov    0x1c(%esp),%ebp
  107040:	b8 01 00 00 00       	mov    $0x1,%eax
        dprintf("test 2.2 failed: (%d != 1)\n", container_get_usage(chid));
        return 1;
    }
    dprintf("test 2 passed.\n");
    return 0;
}
  107045:	8b 5c 24 10          	mov    0x10(%esp),%ebx
  107049:	8b 74 24 14          	mov    0x14(%esp),%esi
  10704d:	8b 7c 24 18          	mov    0x18(%esp),%edi
  107051:	83 c4 20             	add    $0x20,%esp
  107054:	c3                   	ret
  107055:	8d 76 00             	lea    0x0(%esi),%esi
        || container_get_usage(chid) != 0
  107058:	53                   	push   %ebx
  107059:	e8 d2 fd ff ff       	call   106e30 <container_get_usage>
  10705e:	5e                   	pop    %esi
  10705f:	85 c0                	test   %eax,%eax
  107061:	0f 85 7a ff ff ff    	jne    106fe1 <MContainer_test2+0x51>
        || container_get_nchildren(chid) != 0
  107067:	53                   	push   %ebx
  107068:	e8 a3 fd ff ff       	call   106e10 <container_get_nchildren>
  10706d:	59                   	pop    %ecx
  10706e:	85 c0                	test   %eax,%eax
  107070:	0f 85 6b ff ff ff    	jne    106fe1 <MContainer_test2+0x51>
        || container_get_usage(0) != old_usage + 100
  107076:	6a 00                	push   $0x0
  107078:	e8 b3 fd ff ff       	call   106e30 <container_get_usage>
  10707d:	5a                   	pop    %edx
  10707e:	39 f8                	cmp    %edi,%eax
  107080:	0f 85 5b ff ff ff    	jne    106fe1 <MContainer_test2+0x51>
        || container_get_nchildren(0) != old_nchildren + 1) {
  107086:	6a 00                	push   $0x0
  107088:	e8 83 fd ff ff       	call   106e10 <container_get_nchildren>
  10708d:	5e                   	pop    %esi
  10708e:	3b 04 24             	cmp    (%esp),%eax
  107091:	0f 85 4a ff ff ff    	jne    106fe1 <MContainer_test2+0x51>
    container_alloc(chid);
  107097:	53                   	push   %ebx
  107098:	e8 03 fe ff ff       	call   106ea0 <container_alloc>
    if (container_get_usage(chid) != 1) {
  10709d:	53                   	push   %ebx
  10709e:	e8 8d fd ff ff       	call   106e30 <container_get_usage>
  1070a3:	5a                   	pop    %edx
  1070a4:	59                   	pop    %ecx
  1070a5:	83 f8 01             	cmp    $0x1,%eax
  1070a8:	74 16                	je     1070c0 <MContainer_test2+0x130>
        dprintf("test 2.2 failed: (%d != 1)\n", container_get_usage(chid));
  1070aa:	53                   	push   %ebx
  1070ab:	e8 80 fd ff ff       	call   106e30 <container_get_usage>
  1070b0:	50                   	push   %eax
  1070b1:	68 d3 c4 10 00       	push   $0x10c4d3
  1070b6:	e8 f5 d9 ff ff       	call   104ab0 <dprintf>
        return 1;
  1070bb:	83 c4 0c             	add    $0xc,%esp
  1070be:	eb 80                	jmp    107040 <MContainer_test2+0xb0>
    dprintf("test 2 passed.\n");
  1070c0:	68 dd c3 10 00       	push   $0x10c3dd
  1070c5:	e8 e6 d9 ff ff       	call   104ab0 <dprintf>
    return 0;
  1070ca:	58                   	pop    %eax
  1070cb:	31 c0                	xor    %eax,%eax
  1070cd:	e9 73 ff ff ff       	jmp    107045 <MContainer_test2+0xb5>
  1070d2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  1070d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1070df:	00 

001070e0 <MContainer_test_own>:
int MContainer_test_own()
{
    // TODO [Lab 2] (optional)
    // dprintf("own test passed.\n");
    return 0;
}
  1070e0:	31 c0                	xor    %eax,%eax
  1070e2:	c3                   	ret
  1070e3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  1070e8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1070ef:	00 

001070f0 <test_MContainer>:

int test_MContainer()
{
  1070f0:	53                   	push   %ebx
    return MContainer_test1() + MContainer_test2() + MContainer_test_own();
  1070f1:	e8 ea fd ff ff       	call   106ee0 <MContainer_test1>
  1070f6:	89 c3                	mov    %eax,%ebx
  1070f8:	e8 93 fe ff ff       	call   106f90 <MContainer_test2>
  1070fd:	01 d8                	add    %ebx,%eax
}
  1070ff:	5b                   	pop    %ebx
  107100:	c3                   	ret
  107101:	66 90                	xchg   %ax,%ax
  107103:	66 90                	xchg   %ax,%ax
  107105:	66 90                	xchg   %ax,%ax
  107107:	66 90                	xchg   %ax,%ax
  107109:	66 90                	xchg   %ax,%ax
  10710b:	66 90                	xchg   %ax,%ax
  10710d:	66 90                	xchg   %ax,%ax
  10710f:	90                   	nop

00107110 <set_pdir_base>:

// Sets the CR3 register with the start address of the page structure for process # [index].
void set_pdir_base(unsigned int index)
{
    // TODO [Lab 2]
}
  107110:	c3                   	ret
  107111:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  107118:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10711f:	00 

00107120 <get_pdir_entry>:
// This can be used to test whether the page directory entry is mapped.
unsigned int get_pdir_entry(unsigned int proc_index, unsigned int pde_index)
{
    // TODO [Lab 2]
    return 0;
}
  107120:	31 c0                	xor    %eax,%eax
  107122:	c3                   	ret
  107123:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  107128:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10712f:	00 

00107130 <set_pdir_entry>:
// You should also set the permissions PTE_P, PTE_W, and PTE_U.
void set_pdir_entry(unsigned int proc_index, unsigned int pde_index,
                    unsigned int page_index)
{
    // TODO [Lab 2]
}
  107130:	c3                   	ret
  107131:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  107138:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10713f:	00 

00107140 <set_pdir_entry_identity>:
// You should also set the permissions PTE_P, PTE_W, and PTE_U.
// This will be used to map a page directory entry to an identity page table.
void set_pdir_entry_identity(unsigned int proc_index, unsigned int pde_index)
{
    // TODO [Lab 2]
}
  107140:	c3                   	ret
  107141:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  107148:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10714f:	00 

00107150 <rmv_pdir_entry>:

// Removes the specified page directory entry (sets the page directory entry to 0).
// Don't forget to cast the value to (unsigned int *).
void rmv_pdir_entry(unsigned int proc_index, unsigned int pde_index)
  107150:	c3                   	ret
  107151:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  107158:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10715f:	00 

00107160 <get_ptbl_entry>:
unsigned int get_ptbl_entry(unsigned int proc_index, unsigned int pde_index,
                            unsigned int pte_index)
{
    // TODO [Lab 2]
    return 0;
}
  107160:	31 c0                	xor    %eax,%eax
  107162:	c3                   	ret
  107163:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  107168:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10716f:	00 

00107170 <set_ptbl_entry>:
void set_ptbl_entry(unsigned int proc_index, unsigned int pde_index,
                    unsigned int pte_index, unsigned int page_index,
                    unsigned int perm)
{
    // TODO [Lab 2]
}
  107170:	c3                   	ret
  107171:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  107178:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10717f:	00 

00107180 <set_ptbl_entry_identity>:

// Sets up the specified page table entry in IDPTbl as the identity map.
// You should also set the given permission.
void set_ptbl_entry_identity(unsigned int pde_index, unsigned int pte_index,
  107180:	c3                   	ret
  107181:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  107188:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10718f:	00 

00107190 <rmv_ptbl_entry>:
{
    // TODO [Lab 2]
}

// Sets the specified page table entry to 0.
void rmv_ptbl_entry(unsigned int proc_index, unsigned int pde_index,
  107190:	c3                   	ret
  107191:	66 90                	xchg   %ax,%ax
  107193:	66 90                	xchg   %ax,%ax
  107195:	66 90                	xchg   %ax,%ax
  107197:	66 90                	xchg   %ax,%ax
  107199:	66 90                	xchg   %ax,%ax
  10719b:	66 90                	xchg   %ax,%ax
  10719d:	66 90                	xchg   %ax,%ax
  10719f:	90                   	nop

001071a0 <MPTIntro_test1>:

extern char *PDirPool[NUM_IDS][1024];
extern unsigned int IDPTbl[1024][1024];

int MPTIntro_test1()
{
  1071a0:	83 ec 04             	sub    $0x4,%esp
    set_pdir_base(0);
  1071a3:	6a 00                	push   $0x0
  1071a5:	e8 66 ff ff ff       	call   107110 <set_pdir_base>
    if ((unsigned int) PDirPool[0] != rcr3()) {
  1071aa:	e8 11 e4 ff ff       	call   1055c0 <rcr3>
  1071af:	5a                   	pop    %edx
  1071b0:	3d 00 b0 d9 00       	cmp    $0xd9b000,%eax
  1071b5:	74 29                	je     1071e0 <MPTIntro_test1+0x40>
        dprintf("test 1.1 failed: (%d != %d)\n",
  1071b7:	e8 04 e4 ff ff       	call   1055c0 <rcr3>
  1071bc:	50                   	push   %eax
  1071bd:	68 00 b0 d9 00       	push   $0xd9b000
  1071c2:	68 ef c4 10 00       	push   $0x10c4ef
  1071c7:	e8 e4 d8 ff ff       	call   104ab0 <dprintf>
                (unsigned int) PDirPool[0], rcr3());
        return 1;
  1071cc:	83 c4 0c             	add    $0xc,%esp
  1071cf:	b8 01 00 00 00       	mov    $0x1,%eax
                get_pdir_entry(1, 1), get_pdir_entry(1, 2));
        return 1;
    }
    dprintf("test 1 passed.\n");
    return 0;
}
  1071d4:	83 c4 04             	add    $0x4,%esp
  1071d7:	c3                   	ret
  1071d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1071df:	00 
    set_pdir_entry_identity(1, 1);
  1071e0:	6a 01                	push   $0x1
  1071e2:	6a 01                	push   $0x1
  1071e4:	e8 57 ff ff ff       	call   107140 <set_pdir_entry_identity>
    set_pdir_entry(1, 2, 100);
  1071e9:	6a 64                	push   $0x64
  1071eb:	6a 02                	push   $0x2
  1071ed:	6a 01                	push   $0x1
  1071ef:	e8 3c ff ff ff       	call   107130 <set_pdir_entry>
    if (get_pdir_entry(1, 1) != (unsigned int) IDPTbl[1] + 7) {
  1071f4:	6a 01                	push   $0x1
  1071f6:	6a 01                	push   $0x1
  1071f8:	e8 23 ff ff ff       	call   107120 <get_pdir_entry>
  1071fd:	83 c4 1c             	add    $0x1c,%esp
  107200:	3d 07 c0 99 00       	cmp    $0x99c007,%eax
  107205:	74 21                	je     107228 <MPTIntro_test1+0x88>
        dprintf("test 1.2 failed: (%d != %d)\n",
  107207:	6a 01                	push   $0x1
  107209:	6a 01                	push   $0x1
  10720b:	e8 10 ff ff ff       	call   107120 <get_pdir_entry>
  107210:	68 07 c0 99 00       	push   $0x99c007
  107215:	50                   	push   %eax
  107216:	68 0c c5 10 00       	push   $0x10c50c
  10721b:	e8 90 d8 ff ff       	call   104ab0 <dprintf>
        return 1;
  107220:	83 c4 14             	add    $0x14,%esp
  107223:	eb aa                	jmp    1071cf <MPTIntro_test1+0x2f>
  107225:	8d 76 00             	lea    0x0(%esi),%esi
    if (get_pdir_entry(1, 2) != 409607) {
  107228:	6a 02                	push   $0x2
  10722a:	6a 01                	push   $0x1
  10722c:	e8 ef fe ff ff       	call   107120 <get_pdir_entry>
  107231:	5a                   	pop    %edx
  107232:	59                   	pop    %ecx
  107233:	3d 07 40 06 00       	cmp    $0x64007,%eax
  107238:	75 66                	jne    1072a0 <MPTIntro_test1+0x100>
    rmv_pdir_entry(1, 1);
  10723a:	6a 01                	push   $0x1
  10723c:	6a 01                	push   $0x1
  10723e:	e8 0d ff ff ff       	call   107150 <rmv_pdir_entry>
    rmv_pdir_entry(1, 2);
  107243:	6a 02                	push   $0x2
  107245:	6a 01                	push   $0x1
  107247:	e8 04 ff ff ff       	call   107150 <rmv_pdir_entry>
    if (get_pdir_entry(1, 1) != 0 || get_pdir_entry(1, 2) != 0) {
  10724c:	6a 01                	push   $0x1
  10724e:	6a 01                	push   $0x1
  107250:	e8 cb fe ff ff       	call   107120 <get_pdir_entry>
  107255:	83 c4 18             	add    $0x18,%esp
  107258:	85 c0                	test   %eax,%eax
  10725a:	75 0f                	jne    10726b <MPTIntro_test1+0xcb>
  10725c:	6a 02                	push   $0x2
  10725e:	6a 01                	push   $0x1
  107260:	e8 bb fe ff ff       	call   107120 <get_pdir_entry>
  107265:	5a                   	pop    %edx
  107266:	59                   	pop    %ecx
  107267:	85 c0                	test   %eax,%eax
  107269:	74 55                	je     1072c0 <MPTIntro_test1+0x120>
        dprintf("test 1.4 failed: (%d != 0 || %d != 0)\n",
  10726b:	6a 02                	push   $0x2
  10726d:	6a 01                	push   $0x1
  10726f:	e8 ac fe ff ff       	call   107120 <get_pdir_entry>
  107274:	89 44 24 08          	mov    %eax,0x8(%esp)
  107278:	6a 01                	push   $0x1
  10727a:	6a 01                	push   $0x1
  10727c:	e8 9f fe ff ff       	call   107120 <get_pdir_entry>
  107281:	8b 54 24 10          	mov    0x10(%esp),%edx
  107285:	52                   	push   %edx
  107286:	50                   	push   %eax
  107287:	68 8c d5 10 00       	push   $0x10d58c
  10728c:	e8 1f d8 ff ff       	call   104ab0 <dprintf>
        return 1;
  107291:	83 c4 1c             	add    $0x1c,%esp
  107294:	e9 36 ff ff ff       	jmp    1071cf <MPTIntro_test1+0x2f>
  107299:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        dprintf("test 1.3 failed: (%d != 409607)\n", get_pdir_entry(1, 2));
  1072a0:	6a 02                	push   $0x2
  1072a2:	6a 01                	push   $0x1
  1072a4:	e8 77 fe ff ff       	call   107120 <get_pdir_entry>
  1072a9:	50                   	push   %eax
  1072aa:	68 68 d5 10 00       	push   $0x10d568
  1072af:	e8 fc d7 ff ff       	call   104ab0 <dprintf>
        return 1;
  1072b4:	83 c4 10             	add    $0x10,%esp
  1072b7:	e9 13 ff ff ff       	jmp    1071cf <MPTIntro_test1+0x2f>
  1072bc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    dprintf("test 1 passed.\n");
  1072c0:	68 cd c3 10 00       	push   $0x10c3cd
  1072c5:	e8 e6 d7 ff ff       	call   104ab0 <dprintf>
    return 0;
  1072ca:	58                   	pop    %eax
  1072cb:	31 c0                	xor    %eax,%eax
  1072cd:	e9 02 ff ff ff       	jmp    1071d4 <MPTIntro_test1+0x34>
  1072d2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  1072d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1072df:	00 

001072e0 <MPTIntro_test2>:

int MPTIntro_test2()
{
    set_pdir_entry(1, 1, 10000);
  1072e0:	68 10 27 00 00       	push   $0x2710
  1072e5:	6a 01                	push   $0x1
  1072e7:	6a 01                	push   $0x1
  1072e9:	e8 42 fe ff ff       	call   107130 <set_pdir_entry>
    set_ptbl_entry(1, 1, 1, 10000, 259);
  1072ee:	68 03 01 00 00       	push   $0x103
  1072f3:	68 10 27 00 00       	push   $0x2710
  1072f8:	6a 01                	push   $0x1
  1072fa:	6a 01                	push   $0x1
  1072fc:	6a 01                	push   $0x1
  1072fe:	e8 6d fe ff ff       	call   107170 <set_ptbl_entry>
    if (get_ptbl_entry(1, 1, 1) != 40960259) {
  107303:	83 c4 20             	add    $0x20,%esp
  107306:	6a 01                	push   $0x1
  107308:	6a 01                	push   $0x1
  10730a:	6a 01                	push   $0x1
  10730c:	e8 4f fe ff ff       	call   107160 <get_ptbl_entry>
  107311:	83 c4 0c             	add    $0xc,%esp
  107314:	3d 03 01 71 02       	cmp    $0x2710103,%eax
  107319:	74 25                	je     107340 <MPTIntro_test2+0x60>
        dprintf("test 2.1 failed: (%d != 40960259)\n", get_ptbl_entry(1, 1, 1));
  10731b:	6a 01                	push   $0x1
  10731d:	6a 01                	push   $0x1
  10731f:	6a 01                	push   $0x1
  107321:	e8 3a fe ff ff       	call   107160 <get_ptbl_entry>
  107326:	50                   	push   %eax
  107327:	68 b4 d5 10 00       	push   $0x10d5b4
  10732c:	e8 7f d7 ff ff       	call   104ab0 <dprintf>
        return 1;
  107331:	83 c4 14             	add    $0x14,%esp
  107334:	b8 01 00 00 00       	mov    $0x1,%eax
  107339:	c3                   	ret
  10733a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    }
    rmv_ptbl_entry(1, 1, 1);
  107340:	6a 01                	push   $0x1
  107342:	6a 01                	push   $0x1
  107344:	6a 01                	push   $0x1
  107346:	e8 45 fe ff ff       	call   107190 <rmv_ptbl_entry>
    if (get_ptbl_entry(1, 1, 1) != 0) {
  10734b:	6a 01                	push   $0x1
  10734d:	6a 01                	push   $0x1
  10734f:	6a 01                	push   $0x1
  107351:	e8 0a fe ff ff       	call   107160 <get_ptbl_entry>
  107356:	83 c4 18             	add    $0x18,%esp
  107359:	85 c0                	test   %eax,%eax
  10735b:	75 23                	jne    107380 <MPTIntro_test2+0xa0>
        dprintf("test 2.2 failed: (%d != 0)\n", get_ptbl_entry(1, 1, 1));
        return 1;
    }
    rmv_pdir_entry(1, 1);
  10735d:	6a 01                	push   $0x1
  10735f:	6a 01                	push   $0x1
  107361:	e8 ea fd ff ff       	call   107150 <rmv_pdir_entry>
    dprintf("test 2 passed.\n");
  107366:	68 dd c3 10 00       	push   $0x10c3dd
  10736b:	e8 40 d7 ff ff       	call   104ab0 <dprintf>
    return 0;
  107370:	83 c4 0c             	add    $0xc,%esp
  107373:	31 c0                	xor    %eax,%eax
}
  107375:	c3                   	ret
  107376:	66 90                	xchg   %ax,%ax
  107378:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10737f:	00 
        dprintf("test 2.2 failed: (%d != 0)\n", get_ptbl_entry(1, 1, 1));
  107380:	6a 01                	push   $0x1
  107382:	6a 01                	push   $0x1
  107384:	6a 01                	push   $0x1
  107386:	e8 d5 fd ff ff       	call   107160 <get_ptbl_entry>
  10738b:	50                   	push   %eax
  10738c:	68 29 c5 10 00       	push   $0x10c529
  107391:	e8 1a d7 ff ff       	call   104ab0 <dprintf>
        return 1;
  107396:	83 c4 14             	add    $0x14,%esp
        return 1;
  107399:	b8 01 00 00 00       	mov    $0x1,%eax
  10739e:	c3                   	ret
  10739f:	90                   	nop

001073a0 <MPTIntro_test_own>:
int MPTIntro_test_own()
{
    // TODO [Lab 2] (optional)
    // dprintf("own test passed.\n");
    return 0;
}
  1073a0:	31 c0                	xor    %eax,%eax
  1073a2:	c3                   	ret
  1073a3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  1073a8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1073af:	00 

001073b0 <test_MPTIntro>:

int test_MPTIntro()
{
  1073b0:	53                   	push   %ebx
    return MPTIntro_test1() + MPTIntro_test2() + MPTIntro_test_own();
  1073b1:	e8 ea fd ff ff       	call   1071a0 <MPTIntro_test1>
  1073b6:	89 c3                	mov    %eax,%ebx
  1073b8:	e8 23 ff ff ff       	call   1072e0 <MPTIntro_test2>
  1073bd:	01 d8                	add    %ebx,%eax
}
  1073bf:	5b                   	pop    %ebx
  1073c0:	c3                   	ret
  1073c1:	66 90                	xchg   %ax,%ax
  1073c3:	66 90                	xchg   %ax,%ax
  1073c5:	66 90                	xchg   %ax,%ax
  1073c7:	66 90                	xchg   %ax,%ax
  1073c9:	66 90                	xchg   %ax,%ax
  1073cb:	66 90                	xchg   %ax,%ax
  1073cd:	66 90                	xchg   %ax,%ax
  1073cf:	90                   	nop

001073d0 <get_ptbl_entry_by_va>:
 */
unsigned int get_ptbl_entry_by_va(unsigned int proc_index, unsigned int vaddr)
{
    // TODO [Lab 3]
    return 0;
}
  1073d0:	31 c0                	xor    %eax,%eax
  1073d2:	c3                   	ret
  1073d3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  1073d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1073df:	00 

001073e0 <get_pdir_entry_by_va>:

// Returns the page directory entry corresponding to the given virtual address.
unsigned int get_pdir_entry_by_va(unsigned int proc_index, unsigned int vaddr)
  1073e0:	31 c0                	xor    %eax,%eax
  1073e2:	c3                   	ret
  1073e3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  1073e8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1073ef:	00 

001073f0 <rmv_ptbl_entry_by_va>:

// Removes the page table entry for the given virtual address.
void rmv_ptbl_entry_by_va(unsigned int proc_index, unsigned int vaddr)
{
    // TODO [Lab 3]
}
  1073f0:	c3                   	ret
  1073f1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  1073f8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1073ff:	00 

00107400 <rmv_pdir_entry_by_va>:

// Removes the page directory entry for the given virtual address.
void rmv_pdir_entry_by_va(unsigned int proc_index, unsigned int vaddr)
  107400:	c3                   	ret
  107401:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  107408:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10740f:	00 

00107410 <set_ptbl_entry_by_va>:
// You do not need to worry about the page directory entry. just map the page table entry.
void set_ptbl_entry_by_va(unsigned int proc_index, unsigned int vaddr,
                          unsigned int page_index, unsigned int perm)
{
    // TODO [Lab 3]
}
  107410:	c3                   	ret
  107411:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  107418:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10741f:	00 

00107420 <set_pdir_entry_by_va>:
// Registers the mapping from [vaddr] to physical page # [page_index] in the page directory.
void set_pdir_entry_by_va(unsigned int proc_index, unsigned int vaddr,
                          unsigned int page_index)
{
    // TODO [Lab 3]
}
  107420:	c3                   	ret
  107421:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  107428:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10742f:	00 

00107430 <idptbl_init>:
// While the permission for the rest should be PTE_P and PTE_W.
void idptbl_init(unsigned int mbi_addr)
{
    // TODO [Lab 3]: Define your local variables here.

    container_init(mbi_addr);
  107430:	e9 4b f9 ff ff       	jmp    106d80 <container_init>
  107435:	66 90                	xchg   %ax,%ax
  107437:	66 90                	xchg   %ax,%ax
  107439:	66 90                	xchg   %ax,%ax
  10743b:	66 90                	xchg   %ax,%ax
  10743d:	66 90                	xchg   %ax,%ax
  10743f:	90                   	nop

00107440 <MPTOp_test1.part.0>:
    unsigned int vaddr = 4096 * 1024 * 300;
    if (get_ptbl_entry_by_va(10, vaddr) != 0) {
        dprintf("test 1.1 failed: (%d != 0)\n", get_ptbl_entry_by_va(10, vaddr));
        return 1;
    }
    if (get_pdir_entry_by_va(10, vaddr) != 0) {
  107440:	68 00 00 00 4b       	push   $0x4b000000
  107445:	6a 0a                	push   $0xa
  107447:	e8 94 ff ff ff       	call   1073e0 <get_pdir_entry_by_va>
  10744c:	5a                   	pop    %edx
  10744d:	59                   	pop    %ecx
  10744e:	85 c0                	test   %eax,%eax
  107450:	0f 85 ba 00 00 00    	jne    107510 <MPTOp_test1.part.0+0xd0>
        dprintf("test 1.2 failed: (%d != 0)\n", get_pdir_entry_by_va(10, vaddr));
        return 1;
    }
    set_pdir_entry_by_va(10, vaddr, 100);
  107456:	6a 64                	push   $0x64
  107458:	68 00 00 00 4b       	push   $0x4b000000
  10745d:	6a 0a                	push   $0xa
  10745f:	e8 bc ff ff ff       	call   107420 <set_pdir_entry_by_va>
    set_ptbl_entry_by_va(10, vaddr, 100, 259);
  107464:	68 03 01 00 00       	push   $0x103
  107469:	6a 64                	push   $0x64
  10746b:	68 00 00 00 4b       	push   $0x4b000000
  107470:	6a 0a                	push   $0xa
  107472:	e8 99 ff ff ff       	call   107410 <set_ptbl_entry_by_va>
    if (get_ptbl_entry_by_va(10, vaddr) == 0) {
  107477:	68 00 00 00 4b       	push   $0x4b000000
  10747c:	6a 0a                	push   $0xa
  10747e:	e8 4d ff ff ff       	call   1073d0 <get_ptbl_entry_by_va>
  107483:	83 c4 24             	add    $0x24,%esp
  107486:	85 c0                	test   %eax,%eax
  107488:	74 66                	je     1074f0 <MPTOp_test1.part.0+0xb0>
        dprintf("test 1.3 failed: (%d == 0)\n", get_ptbl_entry_by_va(10, vaddr));
        return 1;
    }
    if (get_pdir_entry_by_va(10, vaddr) == 0) {
  10748a:	68 00 00 00 4b       	push   $0x4b000000
  10748f:	6a 0a                	push   $0xa
  107491:	e8 4a ff ff ff       	call   1073e0 <get_pdir_entry_by_va>
  107496:	5a                   	pop    %edx
  107497:	59                   	pop    %ecx
  107498:	85 c0                	test   %eax,%eax
  10749a:	0f 84 b0 00 00 00    	je     107550 <MPTOp_test1.part.0+0x110>
        dprintf("test 1.4 failed: (%d == 0)\n", get_pdir_entry_by_va(10, vaddr));
        return 1;
    }
    rmv_ptbl_entry_by_va(10, vaddr);
  1074a0:	68 00 00 00 4b       	push   $0x4b000000
  1074a5:	6a 0a                	push   $0xa
  1074a7:	e8 44 ff ff ff       	call   1073f0 <rmv_ptbl_entry_by_va>
    rmv_pdir_entry_by_va(10, vaddr);
  1074ac:	68 00 00 00 4b       	push   $0x4b000000
  1074b1:	6a 0a                	push   $0xa
  1074b3:	e8 48 ff ff ff       	call   107400 <rmv_pdir_entry_by_va>
    if (get_ptbl_entry_by_va(10, vaddr) != 0) {
  1074b8:	68 00 00 00 4b       	push   $0x4b000000
  1074bd:	6a 0a                	push   $0xa
  1074bf:	e8 0c ff ff ff       	call   1073d0 <get_ptbl_entry_by_va>
  1074c4:	83 c4 18             	add    $0x18,%esp
  1074c7:	85 c0                	test   %eax,%eax
  1074c9:	75 65                	jne    107530 <MPTOp_test1.part.0+0xf0>
        dprintf("test 1.5 failed: (%d != 0)\n", get_ptbl_entry_by_va(10, vaddr));
        return 1;
    }
    if (get_pdir_entry_by_va(10, vaddr) != 0) {
  1074cb:	68 00 00 00 4b       	push   $0x4b000000
  1074d0:	6a 0a                	push   $0xa
  1074d2:	e8 09 ff ff ff       	call   1073e0 <get_pdir_entry_by_va>
  1074d7:	5a                   	pop    %edx
  1074d8:	59                   	pop    %ecx
  1074d9:	85 c0                	test   %eax,%eax
  1074db:	0f 85 8f 00 00 00    	jne    107570 <MPTOp_test1.part.0+0x130>
        dprintf("test 1.6 failed: (%d != 0)\n", get_pdir_entry_by_va(10, vaddr));
        return 1;
    }
    dprintf("test 1 passed.\n");
  1074e1:	68 cd c3 10 00       	push   $0x10c3cd
  1074e6:	e8 c5 d5 ff ff       	call   104ab0 <dprintf>
    return 0;
  1074eb:	58                   	pop    %eax
  1074ec:	31 c0                	xor    %eax,%eax
}
  1074ee:	c3                   	ret
  1074ef:	90                   	nop
        dprintf("test 1.3 failed: (%d == 0)\n", get_ptbl_entry_by_va(10, vaddr));
  1074f0:	68 00 00 00 4b       	push   $0x4b000000
  1074f5:	6a 0a                	push   $0xa
  1074f7:	e8 d4 fe ff ff       	call   1073d0 <get_ptbl_entry_by_va>
  1074fc:	50                   	push   %eax
  1074fd:	68 61 c5 10 00       	push   $0x10c561
  107502:	e8 a9 d5 ff ff       	call   104ab0 <dprintf>
        return 1;
  107507:	83 c4 10             	add    $0x10,%esp
        return 1;
  10750a:	b8 01 00 00 00       	mov    $0x1,%eax
  10750f:	c3                   	ret
        dprintf("test 1.2 failed: (%d != 0)\n", get_pdir_entry_by_va(10, vaddr));
  107510:	68 00 00 00 4b       	push   $0x4b000000
  107515:	6a 0a                	push   $0xa
  107517:	e8 c4 fe ff ff       	call   1073e0 <get_pdir_entry_by_va>
  10751c:	50                   	push   %eax
  10751d:	68 45 c5 10 00       	push   $0x10c545
  107522:	e8 89 d5 ff ff       	call   104ab0 <dprintf>
        return 1;
  107527:	83 c4 10             	add    $0x10,%esp
        return 1;
  10752a:	b8 01 00 00 00       	mov    $0x1,%eax
  10752f:	c3                   	ret
        dprintf("test 1.5 failed: (%d != 0)\n", get_ptbl_entry_by_va(10, vaddr));
  107530:	68 00 00 00 4b       	push   $0x4b000000
  107535:	6a 0a                	push   $0xa
  107537:	e8 94 fe ff ff       	call   1073d0 <get_ptbl_entry_by_va>
  10753c:	50                   	push   %eax
  10753d:	68 99 c5 10 00       	push   $0x10c599
  107542:	e8 69 d5 ff ff       	call   104ab0 <dprintf>
        return 1;
  107547:	83 c4 10             	add    $0x10,%esp
  10754a:	eb be                	jmp    10750a <MPTOp_test1.part.0+0xca>
  10754c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        dprintf("test 1.4 failed: (%d == 0)\n", get_pdir_entry_by_va(10, vaddr));
  107550:	68 00 00 00 4b       	push   $0x4b000000
  107555:	6a 0a                	push   $0xa
  107557:	e8 84 fe ff ff       	call   1073e0 <get_pdir_entry_by_va>
  10755c:	50                   	push   %eax
  10755d:	68 7d c5 10 00       	push   $0x10c57d
  107562:	e8 49 d5 ff ff       	call   104ab0 <dprintf>
        return 1;
  107567:	83 c4 10             	add    $0x10,%esp
        return 1;
  10756a:	b8 01 00 00 00       	mov    $0x1,%eax
  10756f:	c3                   	ret
        dprintf("test 1.6 failed: (%d != 0)\n", get_pdir_entry_by_va(10, vaddr));
  107570:	68 00 00 00 4b       	push   $0x4b000000
  107575:	6a 0a                	push   $0xa
  107577:	e8 64 fe ff ff       	call   1073e0 <get_pdir_entry_by_va>
  10757c:	50                   	push   %eax
  10757d:	68 b5 c5 10 00       	push   $0x10c5b5
  107582:	e8 29 d5 ff ff       	call   104ab0 <dprintf>
        return 1;
  107587:	83 c4 10             	add    $0x10,%esp
  10758a:	e9 7b ff ff ff       	jmp    10750a <MPTOp_test1.part.0+0xca>
  10758f:	90                   	nop

00107590 <MPTOp_test1>:
    if (get_ptbl_entry_by_va(10, vaddr) != 0) {
  107590:	68 00 00 00 4b       	push   $0x4b000000
  107595:	6a 0a                	push   $0xa
  107597:	e8 34 fe ff ff       	call   1073d0 <get_ptbl_entry_by_va>
  10759c:	5a                   	pop    %edx
  10759d:	59                   	pop    %ecx
  10759e:	85 c0                	test   %eax,%eax
  1075a0:	75 0e                	jne    1075b0 <MPTOp_test1+0x20>
    if (get_pdir_entry_by_va(10, vaddr) != 0) {
  1075a2:	e9 99 fe ff ff       	jmp    107440 <MPTOp_test1.part.0>
  1075a7:	90                   	nop
  1075a8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1075af:	00 
        dprintf("test 1.1 failed: (%d != 0)\n", get_ptbl_entry_by_va(10, vaddr));
  1075b0:	68 00 00 00 4b       	push   $0x4b000000
  1075b5:	6a 0a                	push   $0xa
  1075b7:	e8 14 fe ff ff       	call   1073d0 <get_ptbl_entry_by_va>
  1075bc:	50                   	push   %eax
  1075bd:	68 d1 c5 10 00       	push   $0x10c5d1
  1075c2:	e8 e9 d4 ff ff       	call   104ab0 <dprintf>
        return 1;
  1075c7:	83 c4 10             	add    $0x10,%esp
}
  1075ca:	b8 01 00 00 00       	mov    $0x1,%eax
  1075cf:	c3                   	ret

001075d0 <MPTOp_test_own>:
int MPTOp_test_own()
{
    // TODO [Lab 3] (optional)
    // dprintf("own test passed.\n");
    return 0;
}
  1075d0:	31 c0                	xor    %eax,%eax
  1075d2:	c3                   	ret
  1075d3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  1075d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1075df:	00 

001075e0 <test_MPTOp>:
    if (get_ptbl_entry_by_va(10, vaddr) != 0) {
  1075e0:	68 00 00 00 4b       	push   $0x4b000000
  1075e5:	6a 0a                	push   $0xa
  1075e7:	e8 e4 fd ff ff       	call   1073d0 <get_ptbl_entry_by_va>
  1075ec:	5a                   	pop    %edx
  1075ed:	59                   	pop    %ecx
  1075ee:	85 c0                	test   %eax,%eax
  1075f0:	75 0e                	jne    107600 <test_MPTOp+0x20>
    if (get_pdir_entry_by_va(10, vaddr) != 0) {
  1075f2:	e9 49 fe ff ff       	jmp    107440 <MPTOp_test1.part.0>
  1075f7:	90                   	nop
  1075f8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1075ff:	00 
        dprintf("test 1.1 failed: (%d != 0)\n", get_ptbl_entry_by_va(10, vaddr));
  107600:	68 00 00 00 4b       	push   $0x4b000000
  107605:	6a 0a                	push   $0xa
  107607:	e8 c4 fd ff ff       	call   1073d0 <get_ptbl_entry_by_va>
  10760c:	50                   	push   %eax
  10760d:	68 d1 c5 10 00       	push   $0x10c5d1
  107612:	e8 99 d4 ff ff       	call   104ab0 <dprintf>
        return 1;
  107617:	83 c4 10             	add    $0x10,%esp

int test_MPTOp()
{
    return MPTOp_test1() + MPTOp_test_own();
}
  10761a:	b8 01 00 00 00       	mov    $0x1,%eax
  10761f:	c3                   	ret

00107620 <pdir_init>:
 */
void pdir_init(unsigned int mbi_addr)
{
    // TODO [Lab 3]: Define your local variables here.

    idptbl_init(mbi_addr);
  107620:	e9 0b fe ff ff       	jmp    107430 <idptbl_init>
  107625:	8d 76 00             	lea    0x0(%esi),%esi
  107628:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10762f:	00 

00107630 <alloc_ptbl>:
 */
unsigned int alloc_ptbl(unsigned int proc_index, unsigned int vaddr)
{
    // TODO [Lab 3]
    return 0;
}
  107630:	31 c0                	xor    %eax,%eax
  107632:	c3                   	ret
  107633:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  107638:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10763f:	00 

00107640 <free_ptbl>:
// Removes corresponding the page directory entry,
// and frees the page for the page table entries (with container_free).
void free_ptbl(unsigned int proc_index, unsigned int vaddr)
{
    // TODO [Lab 3]
}
  107640:	c3                   	ret
  107641:	66 90                	xchg   %ax,%ax
  107643:	66 90                	xchg   %ax,%ax
  107645:	66 90                	xchg   %ax,%ax
  107647:	66 90                	xchg   %ax,%ax
  107649:	66 90                	xchg   %ax,%ax
  10764b:	66 90                	xchg   %ax,%ax
  10764d:	66 90                	xchg   %ax,%ax
  10764f:	66 90                	xchg   %ax,%ax
  107651:	66 90                	xchg   %ax,%ax
  107653:	66 90                	xchg   %ax,%ax
  107655:	66 90                	xchg   %ax,%ax
  107657:	66 90                	xchg   %ax,%ax
  107659:	66 90                	xchg   %ax,%ax
  10765b:	66 90                	xchg   %ax,%ax
  10765d:	66 90                	xchg   %ax,%ax
  10765f:	90                   	nop

00107660 <MPTComm_test1>:
#include <pmm/MContainer/export.h>
#include <vmm/MPTOp/export.h>
#include "export.h"

int MPTComm_test1()
{
  107660:	53                   	push   %ebx
  107661:	b9 03 01 00 00       	mov    $0x103,%ecx
    unsigned int i;
    for (i = 0; i < 1024; i++) {
  107666:	31 d2                	xor    %edx,%edx
{
  107668:	83 ec 08             	sub    $0x8,%esp
  10766b:	eb 1c                	jmp    107689 <MPTComm_test1+0x29>
  10766d:	8d 76 00             	lea    0x0(%esi),%esi
  107670:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  107677:	00 
  107678:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10767f:	00 
    for (i = 0; i < 1024; i++) {
  107680:	83 c2 01             	add    $0x1,%edx
  107683:	81 c1 00 00 40 00    	add    $0x400000,%ecx
        if (i < 256 || i >= 960) {
  107689:	8d 82 00 ff ff ff    	lea    -0x100(%edx),%eax
  10768f:	3d bf 02 00 00       	cmp    $0x2bf,%eax
  107694:	76 ea                	jbe    107680 <MPTComm_test1+0x20>
  107696:	89 d0                	mov    %edx,%eax
  107698:	89 4c 24 04          	mov    %ecx,0x4(%esp)
            if (get_ptbl_entry_by_va(10, i * 4096 * 1024) !=
  10769c:	c1 e0 16             	shl    $0x16,%eax
  10769f:	89 14 24             	mov    %edx,(%esp)
  1076a2:	50                   	push   %eax
  1076a3:	89 c3                	mov    %eax,%ebx
  1076a5:	6a 0a                	push   $0xa
  1076a7:	e8 24 fd ff ff       	call   1073d0 <get_ptbl_entry_by_va>
  1076ac:	5a                   	pop    %edx
  1076ad:	59                   	pop    %ecx
  1076ae:	8b 4c 24 04          	mov    0x4(%esp),%ecx
  1076b2:	8b 14 24             	mov    (%esp),%edx
  1076b5:	39 c8                	cmp    %ecx,%eax
  1076b7:	75 29                	jne    1076e2 <MPTComm_test1+0x82>
    for (i = 0; i < 1024; i++) {
  1076b9:	83 c2 01             	add    $0x1,%edx
  1076bc:	81 fa 00 04 00 00    	cmp    $0x400,%edx
  1076c2:	74 0c                	je     1076d0 <MPTComm_test1+0x70>
  1076c4:	81 c1 00 00 40 00    	add    $0x400000,%ecx
  1076ca:	eb bd                	jmp    107689 <MPTComm_test1+0x29>
  1076cc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
                        i * 4096 * 1024 + 259);
                return 1;
            }
        }
    }
    dprintf("test 1 passed.\n");
  1076d0:	68 cd c3 10 00       	push   $0x10c3cd
  1076d5:	e8 d6 d3 ff ff       	call   104ab0 <dprintf>
    return 0;
  1076da:	58                   	pop    %eax
  1076db:	31 c0                	xor    %eax,%eax
}
  1076dd:	83 c4 08             	add    $0x8,%esp
  1076e0:	5b                   	pop    %ebx
  1076e1:	c3                   	ret
                dprintf("test 1.1 failed (i = %d): (%d != %d)\n",
  1076e2:	53                   	push   %ebx
  1076e3:	6a 0a                	push   $0xa
  1076e5:	e8 e6 fc ff ff       	call   1073d0 <get_ptbl_entry_by_va>
  1076ea:	8b 4c 24 0c          	mov    0xc(%esp),%ecx
  1076ee:	51                   	push   %ecx
  1076ef:	50                   	push   %eax
  1076f0:	8b 54 24 10          	mov    0x10(%esp),%edx
  1076f4:	52                   	push   %edx
  1076f5:	68 58 d3 10 00       	push   $0x10d358
  1076fa:	e8 b1 d3 ff ff       	call   104ab0 <dprintf>
                return 1;
  1076ff:	83 c4 18             	add    $0x18,%esp
  107702:	b8 01 00 00 00       	mov    $0x1,%eax
  107707:	eb d4                	jmp    1076dd <MPTComm_test1+0x7d>
  107709:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

00107710 <MPTComm_test2>:

int MPTComm_test2()
{
    unsigned int vaddr = 300 * 4096 * 1024;
    container_split(0, 100);
  107710:	6a 64                	push   $0x64
  107712:	6a 00                	push   $0x0
  107714:	e8 37 f7 ff ff       	call   106e50 <container_split>
    alloc_ptbl(1, vaddr);
  107719:	68 00 00 00 4b       	push   $0x4b000000
  10771e:	6a 01                	push   $0x1
  107720:	e8 0b ff ff ff       	call   107630 <alloc_ptbl>
    if (get_pdir_entry_by_va(1, vaddr) == 0) {
  107725:	68 00 00 00 4b       	push   $0x4b000000
  10772a:	6a 01                	push   $0x1
  10772c:	e8 af fc ff ff       	call   1073e0 <get_pdir_entry_by_va>
  107731:	83 c4 18             	add    $0x18,%esp
  107734:	85 c0                	test   %eax,%eax
  107736:	74 68                	je     1077a0 <MPTComm_test2+0x90>
        dprintf("test 2.1 failed: (%d == 0)\n", get_pdir_entry_by_va(1, vaddr));
        return 1;
    }
    if (get_ptbl_entry_by_va(1, vaddr) != 0) {
  107738:	68 00 00 00 4b       	push   $0x4b000000
  10773d:	6a 01                	push   $0x1
  10773f:	e8 8c fc ff ff       	call   1073d0 <get_ptbl_entry_by_va>
  107744:	5a                   	pop    %edx
  107745:	59                   	pop    %ecx
  107746:	85 c0                	test   %eax,%eax
  107748:	75 36                	jne    107780 <MPTComm_test2+0x70>
        dprintf("test 2.2 failed: (%d != 0)\n", get_ptbl_entry_by_va(1, vaddr));
        return 1;
    }
    free_ptbl(1, vaddr);
  10774a:	68 00 00 00 4b       	push   $0x4b000000
  10774f:	6a 01                	push   $0x1
  107751:	e8 ea fe ff ff       	call   107640 <free_ptbl>
    if (get_pdir_entry_by_va(1, vaddr) != 0) {
  107756:	68 00 00 00 4b       	push   $0x4b000000
  10775b:	6a 01                	push   $0x1
  10775d:	e8 7e fc ff ff       	call   1073e0 <get_pdir_entry_by_va>
  107762:	83 c4 10             	add    $0x10,%esp
  107765:	85 c0                	test   %eax,%eax
  107767:	75 57                	jne    1077c0 <MPTComm_test2+0xb0>
        dprintf("test 2.3 failed: (%d != 0)\n", get_pdir_entry_by_va(1, vaddr));
        return 1;
    }
    dprintf("test 2 passed.\n");
  107769:	68 dd c3 10 00       	push   $0x10c3dd
  10776e:	e8 3d d3 ff ff       	call   104ab0 <dprintf>
    return 0;
  107773:	58                   	pop    %eax
  107774:	31 c0                	xor    %eax,%eax
}
  107776:	c3                   	ret
  107777:	90                   	nop
  107778:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10777f:	00 
        dprintf("test 2.2 failed: (%d != 0)\n", get_ptbl_entry_by_va(1, vaddr));
  107780:	68 00 00 00 4b       	push   $0x4b000000
  107785:	6a 01                	push   $0x1
  107787:	e8 44 fc ff ff       	call   1073d0 <get_ptbl_entry_by_va>
  10778c:	50                   	push   %eax
  10778d:	68 29 c5 10 00       	push   $0x10c529
  107792:	e8 19 d3 ff ff       	call   104ab0 <dprintf>
        return 1;
  107797:	83 c4 10             	add    $0x10,%esp
        return 1;
  10779a:	b8 01 00 00 00       	mov    $0x1,%eax
  10779f:	c3                   	ret
        dprintf("test 2.1 failed: (%d == 0)\n", get_pdir_entry_by_va(1, vaddr));
  1077a0:	68 00 00 00 4b       	push   $0x4b000000
  1077a5:	6a 01                	push   $0x1
  1077a7:	e8 34 fc ff ff       	call   1073e0 <get_pdir_entry_by_va>
  1077ac:	50                   	push   %eax
  1077ad:	68 ed c5 10 00       	push   $0x10c5ed
  1077b2:	e8 f9 d2 ff ff       	call   104ab0 <dprintf>
        return 1;
  1077b7:	83 c4 10             	add    $0x10,%esp
  1077ba:	b8 01 00 00 00       	mov    $0x1,%eax
  1077bf:	c3                   	ret
        dprintf("test 2.3 failed: (%d != 0)\n", get_pdir_entry_by_va(1, vaddr));
  1077c0:	68 00 00 00 4b       	push   $0x4b000000
  1077c5:	6a 01                	push   $0x1
  1077c7:	e8 14 fc ff ff       	call   1073e0 <get_pdir_entry_by_va>
  1077cc:	50                   	push   %eax
  1077cd:	68 09 c6 10 00       	push   $0x10c609
  1077d2:	e8 d9 d2 ff ff       	call   104ab0 <dprintf>
        return 1;
  1077d7:	83 c4 10             	add    $0x10,%esp
        return 1;
  1077da:	b8 01 00 00 00       	mov    $0x1,%eax
  1077df:	c3                   	ret

001077e0 <MPTComm_test_own>:
int MPTComm_test_own()
{
    // TODO [Lab 3] (optional)
    // dprintf("own test passed.\n");
    return 0;
}
  1077e0:	31 c0                	xor    %eax,%eax
  1077e2:	c3                   	ret
  1077e3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  1077e8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1077ef:	00 

001077f0 <test_MPTComm>:

int test_MPTComm()
{
  1077f0:	53                   	push   %ebx
    return MPTComm_test1() + MPTComm_test2() + MPTComm_test_own();
  1077f1:	e8 6a fe ff ff       	call   107660 <MPTComm_test1>
  1077f6:	89 c3                	mov    %eax,%ebx
  1077f8:	e8 13 ff ff ff       	call   107710 <MPTComm_test2>
  1077fd:	01 d8                	add    %ebx,%eax
}
  1077ff:	5b                   	pop    %ebx
  107800:	c3                   	ret
  107801:	66 90                	xchg   %ax,%ax
  107803:	66 90                	xchg   %ax,%ax
  107805:	66 90                	xchg   %ax,%ax
  107807:	66 90                	xchg   %ax,%ax
  107809:	66 90                	xchg   %ax,%ax
  10780b:	66 90                	xchg   %ax,%ax
  10780d:	66 90                	xchg   %ax,%ax
  10780f:	90                   	nop

00107810 <pdir_init_kern>:
 */
void pdir_init_kern(unsigned int mbi_addr)
{
    // TODO [Lab 3]: Define your local variables here.

    pdir_init(mbi_addr);
  107810:	e9 0b fe ff ff       	jmp    107620 <pdir_init>
  107815:	8d 76 00             	lea    0x0(%esi),%esi
  107818:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10781f:	00 

00107820 <map_page>:
unsigned int map_page(unsigned int proc_index, unsigned int vaddr,
                      unsigned int page_index, unsigned int perm)
{
    // TODO [Lab 3]
    return 0;
}
  107820:	31 c0                	xor    %eax,%eax
  107822:	c3                   	ret
  107823:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  107828:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10782f:	00 

00107830 <unmap_page>:
 */
unsigned int unmap_page(unsigned int proc_index, unsigned int vaddr)
{
    // TODO [Lab 3]
    return 0;
}
  107830:	31 c0                	xor    %eax,%eax
  107832:	c3                   	ret
  107833:	66 90                	xchg   %ax,%ax
  107835:	66 90                	xchg   %ax,%ax
  107837:	66 90                	xchg   %ax,%ax
  107839:	66 90                	xchg   %ax,%ax
  10783b:	66 90                	xchg   %ax,%ax
  10783d:	66 90                	xchg   %ax,%ax
  10783f:	90                   	nop

00107840 <MPTKern_test1>:
#include "export.h"

int MPTKern_test1()
{
    unsigned int vaddr = 4096 * 1024 * 300;
    container_split(0, 100);
  107840:	6a 64                	push   $0x64
  107842:	6a 00                	push   $0x0
  107844:	e8 07 f6 ff ff       	call   106e50 <container_split>
    if (get_ptbl_entry_by_va(1, vaddr) != 0) {
  107849:	68 00 00 00 4b       	push   $0x4b000000
  10784e:	6a 01                	push   $0x1
  107850:	e8 7b fb ff ff       	call   1073d0 <get_ptbl_entry_by_va>
  107855:	83 c4 10             	add    $0x10,%esp
  107858:	85 c0                	test   %eax,%eax
  10785a:	0f 85 a0 00 00 00    	jne    107900 <MPTKern_test1+0xc0>
        dprintf("test 1.1 failed: (%d != 0)\n", get_ptbl_entry_by_va(1, vaddr));
        return 1;
    }
    if (get_pdir_entry_by_va(1, vaddr) != 0) {
  107860:	68 00 00 00 4b       	push   $0x4b000000
  107865:	6a 01                	push   $0x1
  107867:	e8 74 fb ff ff       	call   1073e0 <get_pdir_entry_by_va>
  10786c:	5a                   	pop    %edx
  10786d:	59                   	pop    %ecx
  10786e:	85 c0                	test   %eax,%eax
  107870:	75 6e                	jne    1078e0 <MPTKern_test1+0xa0>
        dprintf("test 1.2 failed: (%d != 0)\n", get_pdir_entry_by_va(1, vaddr));
        return 1;
    }
    map_page(1, vaddr, 100, 7);
  107872:	6a 07                	push   $0x7
  107874:	6a 64                	push   $0x64
  107876:	68 00 00 00 4b       	push   $0x4b000000
  10787b:	6a 01                	push   $0x1
  10787d:	e8 9e ff ff ff       	call   107820 <map_page>
    if (get_ptbl_entry_by_va(1, vaddr) == 0) {
  107882:	68 00 00 00 4b       	push   $0x4b000000
  107887:	6a 01                	push   $0x1
  107889:	e8 42 fb ff ff       	call   1073d0 <get_ptbl_entry_by_va>
  10788e:	83 c4 18             	add    $0x18,%esp
  107891:	85 c0                	test   %eax,%eax
  107893:	0f 84 a7 00 00 00    	je     107940 <MPTKern_test1+0x100>
        dprintf("test 1.3 failed: (%d == 0)\n", get_ptbl_entry_by_va(1, vaddr));
        return 1;
    }
    if (get_pdir_entry_by_va(1, vaddr) == 0) {
  107899:	68 00 00 00 4b       	push   $0x4b000000
  10789e:	6a 01                	push   $0x1
  1078a0:	e8 3b fb ff ff       	call   1073e0 <get_pdir_entry_by_va>
  1078a5:	5a                   	pop    %edx
  1078a6:	59                   	pop    %ecx
  1078a7:	85 c0                	test   %eax,%eax
  1078a9:	74 75                	je     107920 <MPTKern_test1+0xe0>
        dprintf("test 1.4 failed: (%d == 0)\n", get_pdir_entry_by_va(1, vaddr));
        return 1;
    }
    unmap_page(1, vaddr);
  1078ab:	68 00 00 00 4b       	push   $0x4b000000
  1078b0:	6a 01                	push   $0x1
  1078b2:	e8 79 ff ff ff       	call   107830 <unmap_page>
    if (get_ptbl_entry_by_va(1, vaddr) != 0) {
  1078b7:	68 00 00 00 4b       	push   $0x4b000000
  1078bc:	6a 01                	push   $0x1
  1078be:	e8 0d fb ff ff       	call   1073d0 <get_ptbl_entry_by_va>
  1078c3:	83 c4 10             	add    $0x10,%esp
  1078c6:	85 c0                	test   %eax,%eax
  1078c8:	0f 85 92 00 00 00    	jne    107960 <MPTKern_test1+0x120>
        dprintf("test 1.5 failed: (%d != 0)\n", get_ptbl_entry_by_va(1, vaddr));
        return 1;
    }
    dprintf("test 1 passed.\n");
  1078ce:	68 cd c3 10 00       	push   $0x10c3cd
  1078d3:	e8 d8 d1 ff ff       	call   104ab0 <dprintf>
    return 0;
  1078d8:	58                   	pop    %eax
  1078d9:	31 c0                	xor    %eax,%eax
}
  1078db:	c3                   	ret
  1078dc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        dprintf("test 1.2 failed: (%d != 0)\n", get_pdir_entry_by_va(1, vaddr));
  1078e0:	68 00 00 00 4b       	push   $0x4b000000
  1078e5:	6a 01                	push   $0x1
  1078e7:	e8 f4 fa ff ff       	call   1073e0 <get_pdir_entry_by_va>
  1078ec:	50                   	push   %eax
  1078ed:	68 45 c5 10 00       	push   $0x10c545
  1078f2:	e8 b9 d1 ff ff       	call   104ab0 <dprintf>
        return 1;
  1078f7:	83 c4 10             	add    $0x10,%esp
        return 1;
  1078fa:	b8 01 00 00 00       	mov    $0x1,%eax
  1078ff:	c3                   	ret
        dprintf("test 1.1 failed: (%d != 0)\n", get_ptbl_entry_by_va(1, vaddr));
  107900:	68 00 00 00 4b       	push   $0x4b000000
  107905:	6a 01                	push   $0x1
  107907:	e8 c4 fa ff ff       	call   1073d0 <get_ptbl_entry_by_va>
  10790c:	50                   	push   %eax
  10790d:	68 d1 c5 10 00       	push   $0x10c5d1
  107912:	e8 99 d1 ff ff       	call   104ab0 <dprintf>
        return 1;
  107917:	83 c4 10             	add    $0x10,%esp
  10791a:	b8 01 00 00 00       	mov    $0x1,%eax
  10791f:	c3                   	ret
        dprintf("test 1.4 failed: (%d == 0)\n", get_pdir_entry_by_va(1, vaddr));
  107920:	68 00 00 00 4b       	push   $0x4b000000
  107925:	6a 01                	push   $0x1
  107927:	e8 b4 fa ff ff       	call   1073e0 <get_pdir_entry_by_va>
  10792c:	50                   	push   %eax
  10792d:	68 7d c5 10 00       	push   $0x10c57d
  107932:	e8 79 d1 ff ff       	call   104ab0 <dprintf>
        return 1;
  107937:	83 c4 10             	add    $0x10,%esp
  10793a:	eb be                	jmp    1078fa <MPTKern_test1+0xba>
  10793c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        dprintf("test 1.3 failed: (%d == 0)\n", get_ptbl_entry_by_va(1, vaddr));
  107940:	68 00 00 00 4b       	push   $0x4b000000
  107945:	6a 01                	push   $0x1
  107947:	e8 84 fa ff ff       	call   1073d0 <get_ptbl_entry_by_va>
  10794c:	50                   	push   %eax
  10794d:	68 61 c5 10 00       	push   $0x10c561
  107952:	e8 59 d1 ff ff       	call   104ab0 <dprintf>
        return 1;
  107957:	83 c4 10             	add    $0x10,%esp
        return 1;
  10795a:	b8 01 00 00 00       	mov    $0x1,%eax
  10795f:	c3                   	ret
        dprintf("test 1.5 failed: (%d != 0)\n", get_ptbl_entry_by_va(1, vaddr));
  107960:	68 00 00 00 4b       	push   $0x4b000000
  107965:	6a 01                	push   $0x1
  107967:	e8 64 fa ff ff       	call   1073d0 <get_ptbl_entry_by_va>
  10796c:	50                   	push   %eax
  10796d:	68 99 c5 10 00       	push   $0x10c599
  107972:	e8 39 d1 ff ff       	call   104ab0 <dprintf>
        return 1;
  107977:	83 c4 10             	add    $0x10,%esp
  10797a:	e9 7b ff ff ff       	jmp    1078fa <MPTKern_test1+0xba>
  10797f:	90                   	nop

00107980 <MPTKern_test2>:

int MPTKern_test2()
{
  107980:	56                   	push   %esi
  107981:	53                   	push   %ebx
  107982:	bb 03 00 00 40       	mov    $0x40000003,%ebx
  107987:	eb 15                	jmp    10799e <MPTKern_test2+0x1e>
  107989:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    unsigned int i;
    for (i = 256; i < 960; i++) {
  107990:	81 c3 00 00 40 00    	add    $0x400000,%ebx
  107996:	81 fb 03 00 00 f0    	cmp    $0xf0000003,%ebx
  10799c:	74 32                	je     1079d0 <MPTKern_test2+0x50>
        if (get_ptbl_entry_by_va(0, i * 4096 * 1024L) !=
  10799e:	8d 73 fd             	lea    -0x3(%ebx),%esi
  1079a1:	56                   	push   %esi
  1079a2:	6a 00                	push   $0x0
  1079a4:	e8 27 fa ff ff       	call   1073d0 <get_ptbl_entry_by_va>
  1079a9:	5a                   	pop    %edx
  1079aa:	59                   	pop    %ecx
  1079ab:	39 d8                	cmp    %ebx,%eax
  1079ad:	74 e1                	je     107990 <MPTKern_test2+0x10>
            i * 4096 * 1024L + 3) {
            dprintf("test 2.1 failed (i = %d): (%d != %d)\n",
  1079af:	56                   	push   %esi
  1079b0:	6a 00                	push   $0x0
  1079b2:	e8 19 fa ff ff       	call   1073d0 <get_ptbl_entry_by_va>
  1079b7:	53                   	push   %ebx
  1079b8:	50                   	push   %eax
  1079b9:	68 d8 d5 10 00       	push   $0x10d5d8
  1079be:	e8 ed d0 ff ff       	call   104ab0 <dprintf>
                    get_ptbl_entry_by_va(0, i * 4096 * 1024L),
                    i * 4096 * 1024L + 3);
            return 1;
  1079c3:	83 c4 14             	add    $0x14,%esp
  1079c6:	b8 01 00 00 00       	mov    $0x1,%eax
        }
    }
    dprintf("test 2 passed.\n");
    return 0;
}
  1079cb:	5b                   	pop    %ebx
  1079cc:	5e                   	pop    %esi
  1079cd:	c3                   	ret
  1079ce:	66 90                	xchg   %ax,%ax
    dprintf("test 2 passed.\n");
  1079d0:	68 dd c3 10 00       	push   $0x10c3dd
  1079d5:	e8 d6 d0 ff ff       	call   104ab0 <dprintf>
    return 0;
  1079da:	58                   	pop    %eax
  1079db:	31 c0                	xor    %eax,%eax
}
  1079dd:	5b                   	pop    %ebx
  1079de:	5e                   	pop    %esi
  1079df:	c3                   	ret

001079e0 <MPTKern_test_own>:
int MPTKern_test_own()
{
    // TODO [Lab 3] (optional)
    // dprintf("own test passed.\n");
    return 0;
}
  1079e0:	31 c0                	xor    %eax,%eax
  1079e2:	c3                   	ret
  1079e3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  1079e8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1079ef:	00 

001079f0 <test_MPTKern>:

int test_MPTKern()
{
  1079f0:	53                   	push   %ebx
    return MPTKern_test1() + MPTKern_test2() + MPTKern_test_own();
  1079f1:	e8 4a fe ff ff       	call   107840 <MPTKern_test1>
  1079f6:	89 c3                	mov    %eax,%ebx
  1079f8:	e8 83 ff ff ff       	call   107980 <MPTKern_test2>
  1079fd:	01 d8                	add    %ebx,%eax
}
  1079ff:	5b                   	pop    %ebx
  107a00:	c3                   	ret
  107a01:	66 90                	xchg   %ax,%ax
  107a03:	66 90                	xchg   %ax,%ax
  107a05:	66 90                	xchg   %ax,%ax
  107a07:	66 90                	xchg   %ax,%ax
  107a09:	66 90                	xchg   %ax,%ax
  107a0b:	66 90                	xchg   %ax,%ax
  107a0d:	66 90                	xchg   %ax,%ax
  107a0f:	90                   	nop

00107a10 <paging_init>:
 * Initializes the page structures, moves to the kernel page structure (0),
 * and turns on the paging.
 */
void paging_init(unsigned int mbi_addr)
{
    pdir_init_kern(mbi_addr);
  107a10:	ff 74 24 04          	push   0x4(%esp)
  107a14:	e8 f7 fd ff ff       	call   107810 <pdir_init_kern>
    set_pdir_base(0);
  107a19:	6a 00                	push   $0x0
  107a1b:	e8 f0 f6 ff ff       	call   107110 <set_pdir_base>
    enable_paging();
  107a20:	58                   	pop    %eax
  107a21:	5a                   	pop    %edx
  107a22:	e9 19 96 ff ff       	jmp    101040 <enable_paging>
  107a27:	90                   	nop
  107a28:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  107a2f:	00 

00107a30 <paging_init_ap>:
}

void paging_init_ap(void)
{
    set_pdir_base(0);
  107a30:	6a 00                	push   $0x0
  107a32:	e8 d9 f6 ff ff       	call   107110 <set_pdir_base>
    enable_paging();
  107a37:	58                   	pop    %eax
  107a38:	e9 03 96 ff ff       	jmp    101040 <enable_paging>
  107a3d:	66 90                	xchg   %ax,%ax
  107a3f:	90                   	nop

00107a40 <alloc_page>:
unsigned int alloc_page(unsigned int proc_index, unsigned int vaddr,
                        unsigned int perm)
{
    // TODO [Lab 3]
    return 0;
}
  107a40:	31 c0                	xor    %eax,%eax
  107a42:	c3                   	ret
  107a43:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  107a48:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  107a4f:	00 

00107a50 <alloc_mem_quota>:
 * Designate some memory quota for the next child process.
 */
unsigned int alloc_mem_quota(unsigned int id, unsigned int quota)
{
    unsigned int child;
    child = container_split(id, quota);
  107a50:	e9 fb f3 ff ff       	jmp    106e50 <container_split>
  107a55:	66 90                	xchg   %ax,%ax
  107a57:	66 90                	xchg   %ax,%ax
  107a59:	66 90                	xchg   %ax,%ax
  107a5b:	66 90                	xchg   %ax,%ax
  107a5d:	66 90                	xchg   %ax,%ax
  107a5f:	90                   	nop

00107a60 <MPTNew_test1>:
#include "export.h"

int MPTNew_test1()
{
    unsigned int vaddr = 4096 * 1024 * 400;
    container_split(0, 100);
  107a60:	6a 64                	push   $0x64
  107a62:	6a 00                	push   $0x0
  107a64:	e8 e7 f3 ff ff       	call   106e50 <container_split>
    if (get_ptbl_entry_by_va(1, vaddr) != 0) {
  107a69:	68 00 00 00 64       	push   $0x64000000
  107a6e:	6a 01                	push   $0x1
  107a70:	e8 5b f9 ff ff       	call   1073d0 <get_ptbl_entry_by_va>
  107a75:	83 c4 10             	add    $0x10,%esp
  107a78:	85 c0                	test   %eax,%eax
  107a7a:	0f 85 80 00 00 00    	jne    107b00 <MPTNew_test1+0xa0>
        dprintf("test 1.1 failed: (%d != 0)\n", get_ptbl_entry_by_va(1, vaddr));
        return 1;
    }
    if (get_pdir_entry_by_va(1, vaddr) != 0) {
  107a80:	68 00 00 00 64       	push   $0x64000000
  107a85:	6a 01                	push   $0x1
  107a87:	e8 54 f9 ff ff       	call   1073e0 <get_pdir_entry_by_va>
  107a8c:	5a                   	pop    %edx
  107a8d:	59                   	pop    %ecx
  107a8e:	85 c0                	test   %eax,%eax
  107a90:	75 4e                	jne    107ae0 <MPTNew_test1+0x80>
        dprintf("test 1.2 failed: (%d != 0)\n", get_pdir_entry_by_va(1, vaddr));
        return 1;
    }
    alloc_page(1, vaddr, 7);
  107a92:	6a 07                	push   $0x7
  107a94:	68 00 00 00 64       	push   $0x64000000
  107a99:	6a 01                	push   $0x1
  107a9b:	e8 a0 ff ff ff       	call   107a40 <alloc_page>
    if (get_ptbl_entry_by_va(1, vaddr) == 0) {
  107aa0:	68 00 00 00 64       	push   $0x64000000
  107aa5:	6a 01                	push   $0x1
  107aa7:	e8 24 f9 ff ff       	call   1073d0 <get_ptbl_entry_by_va>
  107aac:	83 c4 14             	add    $0x14,%esp
  107aaf:	85 c0                	test   %eax,%eax
  107ab1:	0f 84 89 00 00 00    	je     107b40 <MPTNew_test1+0xe0>
        dprintf("test 1.3 failed: (%d == 0)\n", get_ptbl_entry_by_va(1, vaddr));
        return 1;
    }
    if (get_pdir_entry_by_va(1, vaddr) == 0) {
  107ab7:	68 00 00 00 64       	push   $0x64000000
  107abc:	6a 01                	push   $0x1
  107abe:	e8 1d f9 ff ff       	call   1073e0 <get_pdir_entry_by_va>
  107ac3:	5a                   	pop    %edx
  107ac4:	59                   	pop    %ecx
  107ac5:	85 c0                	test   %eax,%eax
  107ac7:	74 57                	je     107b20 <MPTNew_test1+0xc0>
        dprintf("test 1.4 failed: (%d == 0)\n", get_pdir_entry_by_va(1, vaddr));
        return 1;
    }
    dprintf("test 1 passed.\n");
  107ac9:	68 cd c3 10 00       	push   $0x10c3cd
  107ace:	e8 dd cf ff ff       	call   104ab0 <dprintf>
    return 0;
  107ad3:	58                   	pop    %eax
  107ad4:	31 c0                	xor    %eax,%eax
}
  107ad6:	c3                   	ret
  107ad7:	90                   	nop
  107ad8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  107adf:	00 
        dprintf("test 1.2 failed: (%d != 0)\n", get_pdir_entry_by_va(1, vaddr));
  107ae0:	68 00 00 00 64       	push   $0x64000000
  107ae5:	6a 01                	push   $0x1
  107ae7:	e8 f4 f8 ff ff       	call   1073e0 <get_pdir_entry_by_va>
  107aec:	50                   	push   %eax
  107aed:	68 45 c5 10 00       	push   $0x10c545
  107af2:	e8 b9 cf ff ff       	call   104ab0 <dprintf>
        return 1;
  107af7:	83 c4 10             	add    $0x10,%esp
        return 1;
  107afa:	b8 01 00 00 00       	mov    $0x1,%eax
  107aff:	c3                   	ret
        dprintf("test 1.1 failed: (%d != 0)\n", get_ptbl_entry_by_va(1, vaddr));
  107b00:	68 00 00 00 64       	push   $0x64000000
  107b05:	6a 01                	push   $0x1
  107b07:	e8 c4 f8 ff ff       	call   1073d0 <get_ptbl_entry_by_va>
  107b0c:	50                   	push   %eax
  107b0d:	68 d1 c5 10 00       	push   $0x10c5d1
  107b12:	e8 99 cf ff ff       	call   104ab0 <dprintf>
        return 1;
  107b17:	83 c4 10             	add    $0x10,%esp
  107b1a:	b8 01 00 00 00       	mov    $0x1,%eax
  107b1f:	c3                   	ret
        dprintf("test 1.4 failed: (%d == 0)\n", get_pdir_entry_by_va(1, vaddr));
  107b20:	68 00 00 00 64       	push   $0x64000000
  107b25:	6a 01                	push   $0x1
  107b27:	e8 b4 f8 ff ff       	call   1073e0 <get_pdir_entry_by_va>
  107b2c:	50                   	push   %eax
  107b2d:	68 7d c5 10 00       	push   $0x10c57d
  107b32:	e8 79 cf ff ff       	call   104ab0 <dprintf>
        return 1;
  107b37:	83 c4 10             	add    $0x10,%esp
  107b3a:	eb be                	jmp    107afa <MPTNew_test1+0x9a>
  107b3c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        dprintf("test 1.3 failed: (%d == 0)\n", get_ptbl_entry_by_va(1, vaddr));
  107b40:	68 00 00 00 64       	push   $0x64000000
  107b45:	6a 01                	push   $0x1
  107b47:	e8 84 f8 ff ff       	call   1073d0 <get_ptbl_entry_by_va>
  107b4c:	50                   	push   %eax
  107b4d:	68 61 c5 10 00       	push   $0x10c561
  107b52:	e8 59 cf ff ff       	call   104ab0 <dprintf>
        return 1;
  107b57:	83 c4 10             	add    $0x10,%esp
        return 1;
  107b5a:	b8 01 00 00 00       	mov    $0x1,%eax
  107b5f:	c3                   	ret

00107b60 <MPTNew_test_own>:
int MPTNew_test_own()
{
    // TODO [Lab 3] (optional)
    // dprintf("own test passed.\n");
    return 0;
}
  107b60:	31 c0                	xor    %eax,%eax
  107b62:	c3                   	ret
  107b63:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  107b68:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  107b6f:	00 

00107b70 <test_MPTNew>:

int test_MPTNew()
{
    return MPTNew_test1() + MPTNew_test_own();
  107b70:	e9 eb fe ff ff       	jmp    107a60 <MPTNew_test1>
  107b75:	66 90                	xchg   %ax,%ax
  107b77:	66 90                	xchg   %ax,%ax
  107b79:	66 90                	xchg   %ax,%ax
  107b7b:	66 90                	xchg   %ax,%ax
  107b7d:	66 90                	xchg   %ax,%ax
  107b7f:	90                   	nop

00107b80 <kctx_set_esp>:

// Memory to save the NUM_IDS kernel thread states.
struct kctx kctx_pool[NUM_IDS];

void kctx_set_esp(unsigned int pid, void *esp)
{
  107b80:	8b 44 24 04          	mov    0x4(%esp),%eax
    kctx_pool[pid].esp = esp;
  107b84:	8b 54 24 08          	mov    0x8(%esp),%edx
  107b88:	8d 04 40             	lea    (%eax,%eax,2),%eax
  107b8b:	89 14 c5 00 b0 dd 00 	mov    %edx,0xddb000(,%eax,8)
}
  107b92:	c3                   	ret
  107b93:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  107b98:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  107b9f:	00 

00107ba0 <kctx_set_eip>:

void kctx_set_eip(unsigned int pid, void *eip)
{
  107ba0:	8b 44 24 04          	mov    0x4(%esp),%eax
    kctx_pool[pid].eip = eip;
  107ba4:	8b 54 24 08          	mov    0x8(%esp),%edx
  107ba8:	8d 04 40             	lea    (%eax,%eax,2),%eax
  107bab:	89 14 c5 14 b0 dd 00 	mov    %edx,0xddb014(,%eax,8)
}
  107bb2:	c3                   	ret
  107bb3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  107bb8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  107bbf:	00 

00107bc0 <kctx_switch>:
/**
 * Saves the states for thread # [from_pid] and restores the states
 * for thread # [to_pid].
 */
void kctx_switch(unsigned int from_pid, unsigned int to_pid)
{
  107bc0:	8b 44 24 04          	mov    0x4(%esp),%eax
  107bc4:	8b 54 24 08          	mov    0x8(%esp),%edx
    cswitch(&kctx_pool[from_pid], &kctx_pool[to_pid]);
  107bc8:	8d 04 40             	lea    (%eax,%eax,2),%eax
  107bcb:	8d 14 52             	lea    (%edx,%edx,2),%edx
  107bce:	8d 14 d5 00 b0 dd 00 	lea    0xddb000(,%edx,8),%edx
  107bd5:	8d 04 c5 00 b0 dd 00 	lea    0xddb000(,%eax,8),%eax
  107bdc:	89 54 24 08          	mov    %edx,0x8(%esp)
  107be0:	89 44 24 04          	mov    %eax,0x4(%esp)
  107be4:	e9 00 00 00 00       	jmp    107be9 <cswitch>

00107be9 <cswitch>:
/*
 * void cswitch(struct kctx *from, struct kctx *to);
 */
	.globl cswitch
cswitch:
	movl	4(%esp), %eax	/* %eax <- from */
  107be9:	8b 44 24 04          	mov    0x4(%esp),%eax
	movl	8(%esp), %edx	/* %edx <- to */
  107bed:	8b 54 24 08          	mov    0x8(%esp),%edx

	/* save the old kernel context */
	movl	0(%esp), %ecx
  107bf1:	8b 0c 24             	mov    (%esp),%ecx
	movl	%ecx, 20(%eax)
  107bf4:	89 48 14             	mov    %ecx,0x14(%eax)
	movl	%ebp, 16(%eax)
  107bf7:	89 68 10             	mov    %ebp,0x10(%eax)
	movl	%ebx, 12(%eax)
  107bfa:	89 58 0c             	mov    %ebx,0xc(%eax)
	movl	%esi, 8(%eax)
  107bfd:	89 70 08             	mov    %esi,0x8(%eax)
	movl	%edi, 4(%eax)
  107c00:	89 78 04             	mov    %edi,0x4(%eax)
	movl	%esp, 0(%eax)
  107c03:	89 20                	mov    %esp,(%eax)

	/* load the new kernel context */
	movl	0(%edx), %esp
  107c05:	8b 22                	mov    (%edx),%esp
	movl	4(%edx), %edi
  107c07:	8b 7a 04             	mov    0x4(%edx),%edi
	movl	8(%edx), %esi
  107c0a:	8b 72 08             	mov    0x8(%edx),%esi
	movl	12(%edx), %ebx
  107c0d:	8b 5a 0c             	mov    0xc(%edx),%ebx
	movl	16(%edx), %ebp
  107c10:	8b 6a 10             	mov    0x10(%edx),%ebp
	movl	20(%edx), %ecx
  107c13:	8b 4a 14             	mov    0x14(%edx),%ecx
	movl	%ecx, 0(%esp)
  107c16:	89 0c 24             	mov    %ecx,(%esp)

	xor	%eax, %eax
  107c19:	31 c0                	xor    %eax,%eax
	ret
  107c1b:	c3                   	ret
  107c1c:	66 90                	xchg   %ax,%ax
  107c1e:	66 90                	xchg   %ax,%ax

00107c20 <kctx_new>:
 */
unsigned int kctx_new(void *entry, unsigned int id, unsigned int quota)
{
    // TODO [Lab 4]
    return 0;
}
  107c20:	31 c0                	xor    %eax,%eax
  107c22:	c3                   	ret
  107c23:	66 90                	xchg   %ax,%ax
  107c25:	66 90                	xchg   %ax,%ax
  107c27:	66 90                	xchg   %ax,%ax
  107c29:	66 90                	xchg   %ax,%ax
  107c2b:	66 90                	xchg   %ax,%ax
  107c2d:	66 90                	xchg   %ax,%ax
  107c2f:	90                   	nop

00107c30 <PKCtxNew_test1>:
    void *eip;
} kctx;
extern kctx kctx_pool[NUM_IDS];

int PKCtxNew_test1()
{
  107c30:	53                   	push   %ebx
    void *dummy_addr = (void *) 0;
    unsigned int chid = kctx_new(dummy_addr, 0, 1000);
  107c31:	68 e8 03 00 00       	push   $0x3e8
  107c36:	6a 00                	push   $0x0
  107c38:	6a 00                	push   $0x0
  107c3a:	e8 e1 ff ff ff       	call   107c20 <kctx_new>
    if (container_get_quota(chid) != 1000) {
  107c3f:	50                   	push   %eax
    unsigned int chid = kctx_new(dummy_addr, 0, 1000);
  107c40:	89 c3                	mov    %eax,%ebx
    if (container_get_quota(chid) != 1000) {
  107c42:	e8 d9 f1 ff ff       	call   106e20 <container_get_quota>
  107c47:	83 c4 10             	add    $0x10,%esp
  107c4a:	3d e8 03 00 00       	cmp    $0x3e8,%eax
  107c4f:	75 3f                	jne    107c90 <PKCtxNew_test1+0x60>
        dprintf("test 1.1 failed: (%d != 1000)\n", container_get_quota(chid));
        return 1;
    }
    if (kctx_pool[chid].eip != dummy_addr) {
  107c51:	8d 04 5b             	lea    (%ebx,%ebx,2),%eax
  107c54:	8b 04 c5 14 b0 dd 00 	mov    0xddb014(,%eax,8),%eax
  107c5b:	85 c0                	test   %eax,%eax
  107c5d:	74 21                	je     107c80 <PKCtxNew_test1+0x50>
        dprintf("test 1.2 failed: (%d != %d)\n", kctx_pool[chid].eip, dummy_addr);
  107c5f:	6a 00                	push   $0x0
  107c61:	50                   	push   %eax
  107c62:	68 0c c5 10 00       	push   $0x10c50c
  107c67:	e8 44 ce ff ff       	call   104ab0 <dprintf>
        return 1;
  107c6c:	83 c4 0c             	add    $0xc,%esp
        return 1;
  107c6f:	b8 01 00 00 00       	mov    $0x1,%eax
    }
    dprintf("test 1 passed.\n");
    return 0;
}
  107c74:	5b                   	pop    %ebx
  107c75:	c3                   	ret
  107c76:	66 90                	xchg   %ax,%ax
  107c78:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  107c7f:	00 
    dprintf("test 1 passed.\n");
  107c80:	68 cd c3 10 00       	push   $0x10c3cd
  107c85:	e8 26 ce ff ff       	call   104ab0 <dprintf>
    return 0;
  107c8a:	58                   	pop    %eax
  107c8b:	31 c0                	xor    %eax,%eax
}
  107c8d:	5b                   	pop    %ebx
  107c8e:	c3                   	ret
  107c8f:	90                   	nop
        dprintf("test 1.1 failed: (%d != 1000)\n", container_get_quota(chid));
  107c90:	53                   	push   %ebx
  107c91:	e8 8a f1 ff ff       	call   106e20 <container_get_quota>
  107c96:	50                   	push   %eax
  107c97:	68 00 d6 10 00       	push   $0x10d600
  107c9c:	e8 0f ce ff ff       	call   104ab0 <dprintf>
        return 1;
  107ca1:	83 c4 0c             	add    $0xc,%esp
  107ca4:	eb c9                	jmp    107c6f <PKCtxNew_test1+0x3f>
  107ca6:	66 90                	xchg   %ax,%ax
  107ca8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  107caf:	00 

00107cb0 <PKCtxNew_test_own>:
int PKCtxNew_test_own()
{
    // TODO [Lab 4] (optional)
    // dprintf("own test passed.\n");
    return 0;
}
  107cb0:	31 c0                	xor    %eax,%eax
  107cb2:	c3                   	ret
  107cb3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  107cb8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  107cbf:	00 

00107cc0 <test_PKCtxNew>:

int test_PKCtxNew()
{
    return PKCtxNew_test1() + PKCtxNew_test_own();
  107cc0:	e9 6b ff ff ff       	jmp    107c30 <PKCtxNew_test1>
  107cc5:	66 90                	xchg   %ax,%ax
  107cc7:	66 90                	xchg   %ax,%ax
  107cc9:	66 90                	xchg   %ax,%ax
  107ccb:	66 90                	xchg   %ax,%ax
  107ccd:	66 90                	xchg   %ax,%ax
  107ccf:	90                   	nop

00107cd0 <tcb_get_state>:

struct TCB TCBPool[NUM_IDS];

unsigned int tcb_get_state(unsigned int pid)
{
    return TCBPool[pid].state;
  107cd0:	6b 44 24 04 58       	imul   $0x58,0x4(%esp),%eax
  107cd5:	8b 80 00 b6 dd 00    	mov    0xddb600(%eax),%eax
}
  107cdb:	c3                   	ret
  107cdc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

00107ce0 <tcb_set_state>:

void tcb_set_state(unsigned int pid, unsigned int state)
{
    TCBPool[pid].state = state;
  107ce0:	6b 44 24 04 58       	imul   $0x58,0x4(%esp),%eax
  107ce5:	8b 54 24 08          	mov    0x8(%esp),%edx
  107ce9:	89 90 00 b6 dd 00    	mov    %edx,0xddb600(%eax)
}
  107cef:	c3                   	ret

00107cf0 <tcb_get_cpu>:

unsigned int tcb_get_cpu(unsigned int pid)
{
    return TCBPool[pid].cpuid;
  107cf0:	6b 44 24 04 58       	imul   $0x58,0x4(%esp),%eax
  107cf5:	8b 80 04 b6 dd 00    	mov    0xddb604(%eax),%eax
}
  107cfb:	c3                   	ret
  107cfc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

00107d00 <tcb_set_cpu>:

void tcb_set_cpu(unsigned int pid, unsigned int cpu)
{
    TCBPool[pid].cpuid = cpu;
  107d00:	6b 44 24 04 58       	imul   $0x58,0x4(%esp),%eax
  107d05:	8b 54 24 08          	mov    0x8(%esp),%edx
  107d09:	89 90 04 b6 dd 00    	mov    %edx,0xddb604(%eax)
}
  107d0f:	c3                   	ret

00107d10 <tcb_get_prev>:

unsigned int tcb_get_prev(unsigned int pid)
{
    return TCBPool[pid].prev;
  107d10:	6b 44 24 04 58       	imul   $0x58,0x4(%esp),%eax
  107d15:	8b 80 08 b6 dd 00    	mov    0xddb608(%eax),%eax
}
  107d1b:	c3                   	ret
  107d1c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

00107d20 <tcb_set_prev>:

void tcb_set_prev(unsigned int pid, unsigned int prev_pid)
{
    TCBPool[pid].prev = prev_pid;
  107d20:	6b 44 24 04 58       	imul   $0x58,0x4(%esp),%eax
  107d25:	8b 54 24 08          	mov    0x8(%esp),%edx
  107d29:	89 90 08 b6 dd 00    	mov    %edx,0xddb608(%eax)
}
  107d2f:	c3                   	ret

00107d30 <tcb_get_next>:

unsigned int tcb_get_next(unsigned int pid)
{
    return TCBPool[pid].next;
  107d30:	6b 44 24 04 58       	imul   $0x58,0x4(%esp),%eax
  107d35:	8b 80 0c b6 dd 00    	mov    0xddb60c(%eax),%eax
}
  107d3b:	c3                   	ret
  107d3c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

00107d40 <tcb_set_next>:

void tcb_set_next(unsigned int pid, unsigned int next_pid)
{
    TCBPool[pid].next = next_pid;
  107d40:	6b 44 24 04 58       	imul   $0x58,0x4(%esp),%eax
  107d45:	8b 54 24 08          	mov    0x8(%esp),%edx
  107d49:	89 90 0c b6 dd 00    	mov    %edx,0xddb60c(%eax)
}
  107d4f:	c3                   	ret

00107d50 <tcb_init_at_id>:

void tcb_init_at_id(unsigned int pid)
{
  107d50:	53                   	push   %ebx
    TCBPool[pid].state = TSTATE_DEAD;
  107d51:	6b 5c 24 08 58       	imul   $0x58,0x8(%esp),%ebx
  107d56:	c7 83 00 b6 dd 00 03 	movl   $0x3,0xddb600(%ebx)
  107d5d:	00 00 00 
    TCBPool[pid].cpuid = NUM_CPUS;
    TCBPool[pid].prev = NUM_IDS;
    TCBPool[pid].next = NUM_IDS;
    TCBPool[pid].channel = 0;
    memzero(TCBPool[pid].openfiles, sizeof *TCBPool[pid].openfiles);
  107d60:	8d 83 14 b6 dd 00    	lea    0xddb614(%ebx),%eax
    TCBPool[pid].cpuid = NUM_CPUS;
  107d66:	c7 83 04 b6 dd 00 08 	movl   $0x8,0xddb604(%ebx)
  107d6d:	00 00 00 
    TCBPool[pid].prev = NUM_IDS;
  107d70:	c7 83 08 b6 dd 00 40 	movl   $0x40,0xddb608(%ebx)
  107d77:	00 00 00 
    TCBPool[pid].next = NUM_IDS;
  107d7a:	c7 83 0c b6 dd 00 40 	movl   $0x40,0xddb60c(%ebx)
  107d81:	00 00 00 
    TCBPool[pid].channel = 0;
  107d84:	c7 83 10 b6 dd 00 00 	movl   $0x0,0xddb610(%ebx)
  107d8b:	00 00 00 
    memzero(TCBPool[pid].openfiles, sizeof *TCBPool[pid].openfiles);
  107d8e:	6a 04                	push   $0x4
  107d90:	50                   	push   %eax
  107d91:	e8 9a c8 ff ff       	call   104630 <memzero>
    TCBPool[pid].cwd = namei("/");
  107d96:	68 25 c6 10 00       	push   $0x10c625
  107d9b:	e8 50 2f 00 00       	call   10acf0 <namei>
}
  107da0:	83 c4 0c             	add    $0xc,%esp
    TCBPool[pid].cwd = namei("/");
  107da3:	89 83 54 b6 dd 00    	mov    %eax,0xddb654(%ebx)
}
  107da9:	5b                   	pop    %ebx
  107daa:	c3                   	ret
  107dab:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

00107db0 <tcb_get_chan>:

void *tcb_get_chan(unsigned int pid)
{
    return TCBPool[pid].channel;
  107db0:	6b 44 24 04 58       	imul   $0x58,0x4(%esp),%eax
  107db5:	8b 80 10 b6 dd 00    	mov    0xddb610(%eax),%eax
}
  107dbb:	c3                   	ret
  107dbc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

00107dc0 <tcb_set_chan>:

void tcb_set_chan(unsigned int pid, void *chan)
{
    TCBPool[pid].channel = chan;
  107dc0:	6b 44 24 04 58       	imul   $0x58,0x4(%esp),%eax
  107dc5:	8b 54 24 08          	mov    0x8(%esp),%edx
  107dc9:	89 90 10 b6 dd 00    	mov    %edx,0xddb610(%eax)
}
  107dcf:	c3                   	ret

00107dd0 <tcb_get_openfiles>:

struct file **tcb_get_openfiles(unsigned int pid)
{
    return TCBPool[pid].openfiles;
  107dd0:	6b 44 24 04 58       	imul   $0x58,0x4(%esp),%eax
  107dd5:	05 14 b6 dd 00       	add    $0xddb614,%eax
}
  107dda:	c3                   	ret
  107ddb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

00107de0 <tcb_set_openfiles>:

void tcb_set_openfiles(unsigned int pid, int fd, struct file *f)
{
    TCBPool[pid].openfiles[fd] = f;
  107de0:	8b 54 24 0c          	mov    0xc(%esp),%edx
  107de4:	6b 44 24 04 16       	imul   $0x16,0x4(%esp),%eax
  107de9:	03 44 24 08          	add    0x8(%esp),%eax
  107ded:	89 14 85 14 b6 dd 00 	mov    %edx,0xddb614(,%eax,4)
}
  107df4:	c3                   	ret
  107df5:	8d 76 00             	lea    0x0(%esi),%esi
  107df8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  107dff:	00 

00107e00 <tcb_get_cwd>:

struct inode *tcb_get_cwd(unsigned int pid)
{
    return TCBPool[pid].cwd;
  107e00:	6b 44 24 04 58       	imul   $0x58,0x4(%esp),%eax
  107e05:	8b 80 54 b6 dd 00    	mov    0xddb654(%eax),%eax
}
  107e0b:	c3                   	ret
  107e0c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

00107e10 <tcb_set_cwd>:

void tcb_set_cwd(unsigned int pid, struct inode *d)
{
    TCBPool[pid].cwd = d;
  107e10:	6b 44 24 04 58       	imul   $0x58,0x4(%esp),%eax
  107e15:	8b 54 24 08          	mov    0x8(%esp),%edx
  107e19:	89 90 54 b6 dd 00    	mov    %edx,0xddb654(%eax)
}
  107e1f:	c3                   	ret

00107e20 <tcb_init>:
 */
void tcb_init(unsigned int mbi_addr)
{
    // TODO [Lab 4]: define your local variables here.

    paging_init(mbi_addr);
  107e20:	e9 eb fb ff ff       	jmp    107a10 <paging_init>
  107e25:	66 90                	xchg   %ax,%ax
  107e27:	66 90                	xchg   %ax,%ax
  107e29:	66 90                	xchg   %ax,%ax
  107e2b:	66 90                	xchg   %ax,%ax
  107e2d:	66 90                	xchg   %ax,%ax
  107e2f:	90                   	nop

00107e30 <PTCBInit_test1>:
#include <lib/thread.h>
#include <thread/PTCBIntro/export.h>
#include "export.h"

int PTCBInit_test1()
{
  107e30:	83 ec 0c             	sub    $0xc,%esp
  107e33:	89 1c 24             	mov    %ebx,(%esp)
    unsigned int i;
    for (i = 1; i < NUM_IDS; i++) {
  107e36:	bb 01 00 00 00       	mov    $0x1,%ebx
  107e3b:	eb 23                	jmp    107e60 <PTCBInit_test1+0x30>
  107e3d:	8d 76 00             	lea    0x0(%esi),%esi
        if (tcb_get_state(i) != TSTATE_DEAD || tcb_get_prev(i) != NUM_IDS
  107e40:	53                   	push   %ebx
  107e41:	e8 ca fe ff ff       	call   107d10 <tcb_get_prev>
  107e46:	59                   	pop    %ecx
  107e47:	83 f8 40             	cmp    $0x40,%eax
  107e4a:	75 20                	jne    107e6c <PTCBInit_test1+0x3c>
            || tcb_get_next(i) != NUM_IDS) {
  107e4c:	53                   	push   %ebx
  107e4d:	e8 de fe ff ff       	call   107d30 <tcb_get_next>
  107e52:	5a                   	pop    %edx
  107e53:	83 f8 40             	cmp    $0x40,%eax
  107e56:	75 14                	jne    107e6c <PTCBInit_test1+0x3c>
    for (i = 1; i < NUM_IDS; i++) {
  107e58:	83 c3 01             	add    $0x1,%ebx
  107e5b:	83 fb 40             	cmp    $0x40,%ebx
  107e5e:	74 58                	je     107eb8 <PTCBInit_test1+0x88>
        if (tcb_get_state(i) != TSTATE_DEAD || tcb_get_prev(i) != NUM_IDS
  107e60:	53                   	push   %ebx
  107e61:	e8 6a fe ff ff       	call   107cd0 <tcb_get_state>
  107e66:	5a                   	pop    %edx
  107e67:	83 f8 03             	cmp    $0x3,%eax
  107e6a:	74 d4                	je     107e40 <PTCBInit_test1+0x10>
  107e6c:	89 74 24 04          	mov    %esi,0x4(%esp)
  107e70:	89 7c 24 08          	mov    %edi,0x8(%esp)
            dprintf("test 1.1 failed (i = %d): "
  107e74:	53                   	push   %ebx
  107e75:	e8 b6 fe ff ff       	call   107d30 <tcb_get_next>
  107e7a:	53                   	push   %ebx
  107e7b:	89 c7                	mov    %eax,%edi
  107e7d:	e8 8e fe ff ff       	call   107d10 <tcb_get_prev>
  107e82:	53                   	push   %ebx
  107e83:	89 c6                	mov    %eax,%esi
  107e85:	e8 46 fe ff ff       	call   107cd0 <tcb_get_state>
  107e8a:	6a 40                	push   $0x40
  107e8c:	57                   	push   %edi
  107e8d:	6a 40                	push   $0x40
  107e8f:	56                   	push   %esi
  107e90:	6a 03                	push   $0x3
  107e92:	50                   	push   %eax
  107e93:	53                   	push   %ebx
  107e94:	68 20 d6 10 00       	push   $0x10d620
  107e99:	e8 12 cc ff ff       	call   104ab0 <dprintf>
                    "(%d != %d || %d != %d || %d != %d)\n",
                    i, tcb_get_state(i), TSTATE_DEAD,
                    tcb_get_prev(i), NUM_IDS,
                    tcb_get_next(i), NUM_IDS);
            return 1;
  107e9e:	83 c4 2c             	add    $0x2c,%esp
  107ea1:	b8 01 00 00 00       	mov    $0x1,%eax
        }
    }
    dprintf("test 1 passed.\n");
    return 0;
}
  107ea6:	8b 1c 24             	mov    (%esp),%ebx
            return 1;
  107ea9:	8b 74 24 04          	mov    0x4(%esp),%esi
  107ead:	8b 7c 24 08          	mov    0x8(%esp),%edi
}
  107eb1:	83 c4 0c             	add    $0xc,%esp
  107eb4:	c3                   	ret
  107eb5:	8d 76 00             	lea    0x0(%esi),%esi
    dprintf("test 1 passed.\n");
  107eb8:	68 cd c3 10 00       	push   $0x10c3cd
  107ebd:	e8 ee cb ff ff       	call   104ab0 <dprintf>
    return 0;
  107ec2:	58                   	pop    %eax
  107ec3:	31 c0                	xor    %eax,%eax
}
  107ec5:	8b 1c 24             	mov    (%esp),%ebx
  107ec8:	83 c4 0c             	add    $0xc,%esp
  107ecb:	c3                   	ret
  107ecc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

00107ed0 <PTCBInit_test_own>:
int PTCBInit_test_own()
{
    // TODO [Lab 4] (optional)
    // dprintf("own test passed.\n");
    return 0;
}
  107ed0:	31 c0                	xor    %eax,%eax
  107ed2:	c3                   	ret
  107ed3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  107ed8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  107edf:	00 

00107ee0 <test_PTCBInit>:

int test_PTCBInit()
{
    return PTCBInit_test1() + PTCBInit_test_own();
  107ee0:	e9 4b ff ff ff       	jmp    107e30 <PTCBInit_test1>
  107ee5:	66 90                	xchg   %ax,%ax
  107ee7:	66 90                	xchg   %ax,%ax
  107ee9:	66 90                	xchg   %ax,%ax
  107eeb:	66 90                	xchg   %ax,%ax
  107eed:	66 90                	xchg   %ax,%ax
  107eef:	90                   	nop

00107ef0 <tqueue_get_head>:
 */
struct TQueue TQueuePool[NUM_IDS + NUM_CPUS];

unsigned int tqueue_get_head(unsigned int chid)
{
    return TQueuePool[chid].head;
  107ef0:	8b 44 24 04          	mov    0x4(%esp),%eax
  107ef4:	8b 04 c5 60 cc dd 00 	mov    0xddcc60(,%eax,8),%eax
}
  107efb:	c3                   	ret
  107efc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

00107f00 <tqueue_set_head>:

void tqueue_set_head(unsigned int chid, unsigned int head)
{
    TQueuePool[chid].head = head;
  107f00:	8b 44 24 04          	mov    0x4(%esp),%eax
  107f04:	8b 54 24 08          	mov    0x8(%esp),%edx
  107f08:	89 14 c5 60 cc dd 00 	mov    %edx,0xddcc60(,%eax,8)
}
  107f0f:	c3                   	ret

00107f10 <tqueue_get_tail>:

unsigned int tqueue_get_tail(unsigned int chid)
{
    return TQueuePool[chid].tail;
  107f10:	8b 44 24 04          	mov    0x4(%esp),%eax
  107f14:	8b 04 c5 64 cc dd 00 	mov    0xddcc64(,%eax,8),%eax
}
  107f1b:	c3                   	ret
  107f1c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

00107f20 <tqueue_set_tail>:

void tqueue_set_tail(unsigned int chid, unsigned int tail)
{
    TQueuePool[chid].tail = tail;
  107f20:	8b 44 24 04          	mov    0x4(%esp),%eax
  107f24:	8b 54 24 08          	mov    0x8(%esp),%edx
  107f28:	89 14 c5 64 cc dd 00 	mov    %edx,0xddcc64(,%eax,8)
}
  107f2f:	c3                   	ret

00107f30 <tqueue_init_at_id>:

void tqueue_init_at_id(unsigned int chid)
{
  107f30:	8b 44 24 04          	mov    0x4(%esp),%eax
    TQueuePool[chid].head = NUM_IDS;
  107f34:	c7 04 c5 60 cc dd 00 	movl   $0x40,0xddcc60(,%eax,8)
  107f3b:	40 00 00 00 
    TQueuePool[chid].tail = NUM_IDS;
  107f3f:	c7 04 c5 64 cc dd 00 	movl   $0x40,0xddcc64(,%eax,8)
  107f46:	40 00 00 00 
}
  107f4a:	c3                   	ret
  107f4b:	66 90                	xchg   %ax,%ax
  107f4d:	66 90                	xchg   %ax,%ax
  107f4f:	90                   	nop

00107f50 <tqueue_init>:
 */
void tqueue_init(unsigned int mbi_addr)
{
    // TODO [Lab 4]: define your local variables here.

    tcb_init(mbi_addr);
  107f50:	e9 cb fe ff ff       	jmp    107e20 <tcb_init>
  107f55:	8d 76 00             	lea    0x0(%esi),%esi
  107f58:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  107f5f:	00 

00107f60 <tqueue_enqueue>:
 * Hint: there are multiple cases in this function.
 */
void tqueue_enqueue(unsigned int chid, unsigned int pid)
{
    // TODO [Lab 4]
}
  107f60:	c3                   	ret
  107f61:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  107f68:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  107f6f:	00 

00107f70 <tqueue_dequeue>:
 */
unsigned int tqueue_dequeue(unsigned int chid)
{
    // TODO [Lab 4]
    return 0;
}
  107f70:	31 c0                	xor    %eax,%eax
  107f72:	c3                   	ret
  107f73:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  107f78:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  107f7f:	00 

00107f80 <tqueue_remove>:

/**
 * Removes the TCB #pid from the queue #chid.
 * Hint: there are many cases in this function.
 */
void tqueue_remove(unsigned int chid, unsigned int pid)
  107f80:	c3                   	ret
  107f81:	66 90                	xchg   %ax,%ax
  107f83:	66 90                	xchg   %ax,%ax
  107f85:	66 90                	xchg   %ax,%ax
  107f87:	66 90                	xchg   %ax,%ax
  107f89:	66 90                	xchg   %ax,%ax
  107f8b:	66 90                	xchg   %ax,%ax
  107f8d:	66 90                	xchg   %ax,%ax
  107f8f:	90                   	nop

00107f90 <PTQueueInit_test1>:
#include <thread/PTCBIntro/export.h>
#include <thread/PTQueueIntro/export.h>
#include "export.h"

int PTQueueInit_test1()
{
  107f90:	83 ec 08             	sub    $0x8,%esp
  107f93:	89 1c 24             	mov    %ebx,(%esp)
    unsigned int i;
    for (i = 0; i < NUM_IDS; i++) {
  107f96:	31 db                	xor    %ebx,%ebx
  107f98:	eb 1a                	jmp    107fb4 <PTQueueInit_test1+0x24>
  107f9a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
        if (tqueue_get_head(i) != NUM_IDS || tqueue_get_tail(i) != NUM_IDS) {
  107fa0:	53                   	push   %ebx
  107fa1:	e8 6a ff ff ff       	call   107f10 <tqueue_get_tail>
  107fa6:	5a                   	pop    %edx
  107fa7:	83 f8 40             	cmp    $0x40,%eax
  107faa:	75 14                	jne    107fc0 <PTQueueInit_test1+0x30>
    for (i = 0; i < NUM_IDS; i++) {
  107fac:	83 c3 01             	add    $0x1,%ebx
  107faf:	83 fb 40             	cmp    $0x40,%ebx
  107fb2:	74 4c                	je     108000 <PTQueueInit_test1+0x70>
        if (tqueue_get_head(i) != NUM_IDS || tqueue_get_tail(i) != NUM_IDS) {
  107fb4:	53                   	push   %ebx
  107fb5:	e8 36 ff ff ff       	call   107ef0 <tqueue_get_head>
  107fba:	59                   	pop    %ecx
  107fbb:	83 f8 40             	cmp    $0x40,%eax
  107fbe:	74 e0                	je     107fa0 <PTQueueInit_test1+0x10>
  107fc0:	89 74 24 04          	mov    %esi,0x4(%esp)
            dprintf("test 1.1 failed (i = %d): "
  107fc4:	53                   	push   %ebx
  107fc5:	e8 46 ff ff ff       	call   107f10 <tqueue_get_tail>
  107fca:	53                   	push   %ebx
  107fcb:	89 c6                	mov    %eax,%esi
  107fcd:	e8 1e ff ff ff       	call   107ef0 <tqueue_get_head>
  107fd2:	6a 40                	push   $0x40
  107fd4:	56                   	push   %esi
  107fd5:	6a 40                	push   $0x40
  107fd7:	50                   	push   %eax
  107fd8:	53                   	push   %ebx
  107fd9:	68 60 d6 10 00       	push   $0x10d660
  107fde:	e8 cd ca ff ff       	call   104ab0 <dprintf>
                    "(%d != %d || %d != %d)\n",
                    i, tqueue_get_head(i), NUM_IDS,
                    tqueue_get_tail(i), NUM_IDS);
            return 1;
  107fe3:	83 c4 20             	add    $0x20,%esp
  107fe6:	b8 01 00 00 00       	mov    $0x1,%eax
        }
    }
    dprintf("test 1 passed.\n");
    return 0;
}
  107feb:	8b 1c 24             	mov    (%esp),%ebx
            return 1;
  107fee:	8b 74 24 04          	mov    0x4(%esp),%esi
}
  107ff2:	83 c4 08             	add    $0x8,%esp
  107ff5:	c3                   	ret
  107ff6:	66 90                	xchg   %ax,%ax
  107ff8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  107fff:	00 
    dprintf("test 1 passed.\n");
  108000:	68 cd c3 10 00       	push   $0x10c3cd
  108005:	e8 a6 ca ff ff       	call   104ab0 <dprintf>
    return 0;
  10800a:	58                   	pop    %eax
  10800b:	31 c0                	xor    %eax,%eax
}
  10800d:	8b 1c 24             	mov    (%esp),%ebx
  108010:	83 c4 08             	add    $0x8,%esp
  108013:	c3                   	ret
  108014:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  108018:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10801f:	00 

00108020 <PTQueueInit_test2>:

int PTQueueInit_test2()
{
  108020:	83 ec 10             	sub    $0x10,%esp
  108023:	89 5c 24 08          	mov    %ebx,0x8(%esp)
    unsigned int pid;
    tqueue_enqueue(0, 2);
  108027:	6a 02                	push   $0x2
  108029:	6a 00                	push   $0x0
  10802b:	e8 30 ff ff ff       	call   107f60 <tqueue_enqueue>
    tqueue_enqueue(0, 3);
  108030:	6a 03                	push   $0x3
  108032:	6a 00                	push   $0x0
  108034:	e8 27 ff ff ff       	call   107f60 <tqueue_enqueue>
    tqueue_enqueue(0, 4);
  108039:	6a 04                	push   $0x4
  10803b:	6a 00                	push   $0x0
  10803d:	e8 1e ff ff ff       	call   107f60 <tqueue_enqueue>
    if (tcb_get_prev(2) != NUM_IDS || tcb_get_next(2) != 3) {
  108042:	6a 02                	push   $0x2
  108044:	e8 c7 fc ff ff       	call   107d10 <tcb_get_prev>
  108049:	83 c4 1c             	add    $0x1c,%esp
  10804c:	83 f8 40             	cmp    $0x40,%eax
  10804f:	75 0d                	jne    10805e <PTQueueInit_test2+0x3e>
  108051:	6a 02                	push   $0x2
  108053:	e8 d8 fc ff ff       	call   107d30 <tcb_get_next>
  108058:	5a                   	pop    %edx
  108059:	83 f8 03             	cmp    $0x3,%eax
  10805c:	74 32                	je     108090 <PTQueueInit_test2+0x70>
        dprintf("test 2.1 failed: (%d != %d || %d != 3)\n",
  10805e:	6a 02                	push   $0x2
  108060:	e8 cb fc ff ff       	call   107d30 <tcb_get_next>
  108065:	6a 02                	push   $0x2
  108067:	89 c3                	mov    %eax,%ebx
  108069:	e8 a2 fc ff ff       	call   107d10 <tcb_get_prev>
  10806e:	53                   	push   %ebx
  10806f:	6a 40                	push   $0x40
  108071:	50                   	push   %eax
  108072:	68 94 d6 10 00       	push   $0x10d694
  108077:	e8 34 ca ff ff       	call   104ab0 <dprintf>
                tcb_get_prev(2), NUM_IDS, tcb_get_next(2));
        return 1;
  10807c:	83 c4 18             	add    $0x18,%esp
  10807f:	b8 01 00 00 00       	mov    $0x1,%eax
                tqueue_get_head(0), tqueue_get_tail(0));
        return 1;
    }
    dprintf("test 2 passed.\n");
    return 0;
}
  108084:	8b 5c 24 08          	mov    0x8(%esp),%ebx
  108088:	83 c4 10             	add    $0x10,%esp
  10808b:	c3                   	ret
  10808c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    if (tcb_get_prev(3) != 2 || tcb_get_next(3) != 4) {
  108090:	6a 03                	push   $0x3
  108092:	e8 79 fc ff ff       	call   107d10 <tcb_get_prev>
  108097:	5b                   	pop    %ebx
  108098:	83 f8 02             	cmp    $0x2,%eax
  10809b:	75 0d                	jne    1080aa <PTQueueInit_test2+0x8a>
  10809d:	6a 03                	push   $0x3
  10809f:	e8 8c fc ff ff       	call   107d30 <tcb_get_next>
  1080a4:	59                   	pop    %ecx
  1080a5:	83 f8 04             	cmp    $0x4,%eax
  1080a8:	74 26                	je     1080d0 <PTQueueInit_test2+0xb0>
        dprintf("test 2.2 failed: (%d != 2 || %d != 4)\n",
  1080aa:	6a 03                	push   $0x3
  1080ac:	e8 7f fc ff ff       	call   107d30 <tcb_get_next>
  1080b1:	6a 03                	push   $0x3
  1080b3:	89 c3                	mov    %eax,%ebx
  1080b5:	e8 56 fc ff ff       	call   107d10 <tcb_get_prev>
  1080ba:	53                   	push   %ebx
  1080bb:	50                   	push   %eax
  1080bc:	68 bc d6 10 00       	push   $0x10d6bc
  1080c1:	e8 ea c9 ff ff       	call   104ab0 <dprintf>
        return 1;
  1080c6:	83 c4 14             	add    $0x14,%esp
  1080c9:	eb b4                	jmp    10807f <PTQueueInit_test2+0x5f>
  1080cb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    if (tcb_get_prev(4) != 3 || tcb_get_next(4) != NUM_IDS) {
  1080d0:	6a 04                	push   $0x4
  1080d2:	e8 39 fc ff ff       	call   107d10 <tcb_get_prev>
  1080d7:	5a                   	pop    %edx
  1080d8:	83 f8 03             	cmp    $0x3,%eax
  1080db:	75 0d                	jne    1080ea <PTQueueInit_test2+0xca>
  1080dd:	6a 04                	push   $0x4
  1080df:	e8 4c fc ff ff       	call   107d30 <tcb_get_next>
  1080e4:	5b                   	pop    %ebx
  1080e5:	83 f8 40             	cmp    $0x40,%eax
  1080e8:	74 26                	je     108110 <PTQueueInit_test2+0xf0>
        dprintf("test 2.3 failed: (%d != 3 || %d != %d)\n",
  1080ea:	6a 04                	push   $0x4
  1080ec:	e8 3f fc ff ff       	call   107d30 <tcb_get_next>
  1080f1:	6a 04                	push   $0x4
  1080f3:	89 c3                	mov    %eax,%ebx
  1080f5:	e8 16 fc ff ff       	call   107d10 <tcb_get_prev>
  1080fa:	6a 40                	push   $0x40
  1080fc:	53                   	push   %ebx
  1080fd:	50                   	push   %eax
  1080fe:	68 e4 d6 10 00       	push   $0x10d6e4
  108103:	e8 a8 c9 ff ff       	call   104ab0 <dprintf>
        return 1;
  108108:	83 c4 18             	add    $0x18,%esp
  10810b:	e9 6f ff ff ff       	jmp    10807f <PTQueueInit_test2+0x5f>
    tqueue_remove(0, 3);
  108110:	6a 03                	push   $0x3
  108112:	6a 00                	push   $0x0
  108114:	e8 67 fe ff ff       	call   107f80 <tqueue_remove>
    if (tcb_get_prev(2) != NUM_IDS || tcb_get_next(2) != 4) {
  108119:	6a 02                	push   $0x2
  10811b:	e8 f0 fb ff ff       	call   107d10 <tcb_get_prev>
  108120:	83 c4 0c             	add    $0xc,%esp
  108123:	83 f8 40             	cmp    $0x40,%eax
  108126:	75 0d                	jne    108135 <PTQueueInit_test2+0x115>
  108128:	6a 02                	push   $0x2
  10812a:	e8 01 fc ff ff       	call   107d30 <tcb_get_next>
  10812f:	59                   	pop    %ecx
  108130:	83 f8 04             	cmp    $0x4,%eax
  108133:	74 26                	je     10815b <PTQueueInit_test2+0x13b>
        dprintf("test 2.4 failed: (%d != %d || %d != 4)\n",
  108135:	6a 02                	push   $0x2
  108137:	e8 f4 fb ff ff       	call   107d30 <tcb_get_next>
  10813c:	6a 02                	push   $0x2
  10813e:	89 c3                	mov    %eax,%ebx
  108140:	e8 cb fb ff ff       	call   107d10 <tcb_get_prev>
  108145:	53                   	push   %ebx
  108146:	6a 40                	push   $0x40
  108148:	50                   	push   %eax
  108149:	68 0c d7 10 00       	push   $0x10d70c
  10814e:	e8 5d c9 ff ff       	call   104ab0 <dprintf>
        return 1;
  108153:	83 c4 18             	add    $0x18,%esp
  108156:	e9 24 ff ff ff       	jmp    10807f <PTQueueInit_test2+0x5f>
    if (tcb_get_prev(3) != NUM_IDS || tcb_get_next(3) != NUM_IDS) {
  10815b:	6a 03                	push   $0x3
  10815d:	e8 ae fb ff ff       	call   107d10 <tcb_get_prev>
  108162:	5a                   	pop    %edx
  108163:	83 f8 40             	cmp    $0x40,%eax
  108166:	75 0d                	jne    108175 <PTQueueInit_test2+0x155>
  108168:	6a 03                	push   $0x3
  10816a:	e8 c1 fb ff ff       	call   107d30 <tcb_get_next>
  10816f:	5b                   	pop    %ebx
  108170:	83 f8 40             	cmp    $0x40,%eax
  108173:	74 28                	je     10819d <PTQueueInit_test2+0x17d>
        dprintf("test 2.5 failed: (%d != %d || %d != %d)\n",
  108175:	6a 03                	push   $0x3
  108177:	e8 b4 fb ff ff       	call   107d30 <tcb_get_next>
  10817c:	6a 03                	push   $0x3
  10817e:	89 c3                	mov    %eax,%ebx
  108180:	e8 8b fb ff ff       	call   107d10 <tcb_get_prev>
  108185:	6a 40                	push   $0x40
  108187:	53                   	push   %ebx
  108188:	6a 40                	push   $0x40
  10818a:	50                   	push   %eax
  10818b:	68 34 d7 10 00       	push   $0x10d734
  108190:	e8 1b c9 ff ff       	call   104ab0 <dprintf>
        return 1;
  108195:	83 c4 1c             	add    $0x1c,%esp
  108198:	e9 e2 fe ff ff       	jmp    10807f <PTQueueInit_test2+0x5f>
    if (tcb_get_prev(4) != 2 || tcb_get_next(4) != NUM_IDS) {
  10819d:	6a 04                	push   $0x4
  10819f:	e8 6c fb ff ff       	call   107d10 <tcb_get_prev>
  1081a4:	59                   	pop    %ecx
  1081a5:	83 f8 02             	cmp    $0x2,%eax
  1081a8:	75 0d                	jne    1081b7 <PTQueueInit_test2+0x197>
  1081aa:	6a 04                	push   $0x4
  1081ac:	e8 7f fb ff ff       	call   107d30 <tcb_get_next>
  1081b1:	5a                   	pop    %edx
  1081b2:	83 f8 40             	cmp    $0x40,%eax
  1081b5:	74 26                	je     1081dd <PTQueueInit_test2+0x1bd>
        dprintf("test 2.6 failed: (%d != 2 || %d != %d)\n",
  1081b7:	6a 04                	push   $0x4
  1081b9:	e8 72 fb ff ff       	call   107d30 <tcb_get_next>
  1081be:	6a 04                	push   $0x4
  1081c0:	89 c3                	mov    %eax,%ebx
  1081c2:	e8 49 fb ff ff       	call   107d10 <tcb_get_prev>
  1081c7:	6a 40                	push   $0x40
  1081c9:	53                   	push   %ebx
  1081ca:	50                   	push   %eax
  1081cb:	68 60 d7 10 00       	push   $0x10d760
  1081d0:	e8 db c8 ff ff       	call   104ab0 <dprintf>
        return 1;
  1081d5:	83 c4 18             	add    $0x18,%esp
  1081d8:	e9 a2 fe ff ff       	jmp    10807f <PTQueueInit_test2+0x5f>
    pid = tqueue_dequeue(0);
  1081dd:	6a 00                	push   $0x0
  1081df:	e8 8c fd ff ff       	call   107f70 <tqueue_dequeue>
  1081e4:	89 c3                	mov    %eax,%ebx
    if (pid != 2 || tcb_get_prev(pid) != NUM_IDS
  1081e6:	58                   	pop    %eax
  1081e7:	83 fb 02             	cmp    $0x2,%ebx
  1081ea:	75 0d                	jne    1081f9 <PTQueueInit_test2+0x1d9>
  1081ec:	6a 02                	push   $0x2
  1081ee:	e8 1d fb ff ff       	call   107d10 <tcb_get_prev>
  1081f3:	59                   	pop    %ecx
  1081f4:	83 f8 40             	cmp    $0x40,%eax
  1081f7:	74 4f                	je     108248 <PTQueueInit_test2+0x228>
  1081f9:	89 74 24 0c          	mov    %esi,0xc(%esp)
        dprintf("test 2.7 failed:\n"
  1081fd:	6a 00                	push   $0x0
  1081ff:	e8 0c fd ff ff       	call   107f10 <tqueue_get_tail>
  108204:	6a 00                	push   $0x0
  108206:	89 c6                	mov    %eax,%esi
  108208:	e8 e3 fc ff ff       	call   107ef0 <tqueue_get_head>
  10820d:	89 44 24 0c          	mov    %eax,0xc(%esp)
  108211:	53                   	push   %ebx
  108212:	e8 19 fb ff ff       	call   107d30 <tcb_get_next>
  108217:	89 44 24 0c          	mov    %eax,0xc(%esp)
  10821b:	53                   	push   %ebx
  10821c:	e8 ef fa ff ff       	call   107d10 <tcb_get_prev>
  108221:	56                   	push   %esi
  108222:	8b 4c 24 18          	mov    0x18(%esp),%ecx
  108226:	51                   	push   %ecx
  108227:	6a 40                	push   $0x40
  108229:	8b 54 24 1c          	mov    0x1c(%esp),%edx
  10822d:	52                   	push   %edx
  10822e:	6a 40                	push   $0x40
  108230:	50                   	push   %eax
  108231:	53                   	push   %ebx
  108232:	68 88 d7 10 00       	push   $0x10d788
  108237:	e8 74 c8 ff ff       	call   104ab0 <dprintf>
        return 1;
  10823c:	83 c4 30             	add    $0x30,%esp
  10823f:	8b 74 24 0c          	mov    0xc(%esp),%esi
  108243:	e9 37 fe ff ff       	jmp    10807f <PTQueueInit_test2+0x5f>
        || tcb_get_next(pid) != NUM_IDS || tqueue_get_head(0) != 4
  108248:	6a 02                	push   $0x2
  10824a:	e8 e1 fa ff ff       	call   107d30 <tcb_get_next>
  10824f:	5a                   	pop    %edx
  108250:	83 f8 40             	cmp    $0x40,%eax
  108253:	75 a4                	jne    1081f9 <PTQueueInit_test2+0x1d9>
  108255:	6a 00                	push   $0x0
  108257:	e8 94 fc ff ff       	call   107ef0 <tqueue_get_head>
  10825c:	59                   	pop    %ecx
  10825d:	83 f8 04             	cmp    $0x4,%eax
  108260:	75 97                	jne    1081f9 <PTQueueInit_test2+0x1d9>
        || tqueue_get_tail(0) != 4) {
  108262:	6a 00                	push   $0x0
  108264:	e8 a7 fc ff ff       	call   107f10 <tqueue_get_tail>
  108269:	5a                   	pop    %edx
  10826a:	83 f8 04             	cmp    $0x4,%eax
  10826d:	75 8a                	jne    1081f9 <PTQueueInit_test2+0x1d9>
    dprintf("test 2 passed.\n");
  10826f:	68 dd c3 10 00       	push   $0x10c3dd
  108274:	e8 37 c8 ff ff       	call   104ab0 <dprintf>
    return 0;
  108279:	58                   	pop    %eax
  10827a:	31 c0                	xor    %eax,%eax
  10827c:	e9 03 fe ff ff       	jmp    108084 <PTQueueInit_test2+0x64>
  108281:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  108288:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10828f:	00 

00108290 <PTQueueInit_test_own>:
int PTQueueInit_test_own()
{
    // TODO [Lab 4] (optional)
    // dprintf("own test passed.\n");
    return 0;
}
  108290:	31 c0                	xor    %eax,%eax
  108292:	c3                   	ret
  108293:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  108298:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10829f:	00 

001082a0 <test_PTQueueInit>:

int test_PTQueueInit()
{
  1082a0:	53                   	push   %ebx
    return PTQueueInit_test1() + PTQueueInit_test2() + PTQueueInit_test_own();
  1082a1:	e8 ea fc ff ff       	call   107f90 <PTQueueInit_test1>
  1082a6:	89 c3                	mov    %eax,%ebx
  1082a8:	e8 73 fd ff ff       	call   108020 <PTQueueInit_test2>
  1082ad:	01 d8                	add    %ebx,%eax
}
  1082af:	5b                   	pop    %ebx
  1082b0:	c3                   	ret
  1082b1:	66 90                	xchg   %ax,%ax
  1082b3:	66 90                	xchg   %ax,%ax
  1082b5:	66 90                	xchg   %ax,%ax
  1082b7:	66 90                	xchg   %ax,%ax
  1082b9:	66 90                	xchg   %ax,%ax
  1082bb:	66 90                	xchg   %ax,%ax
  1082bd:	66 90                	xchg   %ax,%ax
  1082bf:	90                   	nop

001082c0 <get_curid>:

unsigned int CURID[NUM_CPUS];

unsigned int get_curid(void)
{
    return CURID[get_pcpu_idx()];
  1082c0:	e8 9b e0 ff ff       	call   106360 <get_pcpu_idx>
  1082c5:	8b 04 85 a0 ce dd 00 	mov    0xddcea0(,%eax,4),%eax
}
  1082cc:	c3                   	ret
  1082cd:	8d 76 00             	lea    0x0(%esi),%esi

001082d0 <set_curid>:

void set_curid(unsigned int curid)
{
    CURID[get_pcpu_idx()] = curid;
  1082d0:	e8 8b e0 ff ff       	call   106360 <get_pcpu_idx>
  1082d5:	8b 54 24 04          	mov    0x4(%esp),%edx
  1082d9:	89 14 85 a0 ce dd 00 	mov    %edx,0xddcea0(,%eax,4)
}
  1082e0:	c3                   	ret
  1082e1:	66 90                	xchg   %ax,%ax
  1082e3:	66 90                	xchg   %ax,%ax
  1082e5:	66 90                	xchg   %ax,%ax
  1082e7:	66 90                	xchg   %ax,%ax
  1082e9:	66 90                	xchg   %ax,%ax
  1082eb:	66 90                	xchg   %ax,%ax
  1082ed:	66 90                	xchg   %ax,%ax
  1082ef:	90                   	nop

001082f0 <thread_init>:
    unsigned int i;
    for (i = 0; i < NUM_CPUS; i++) {
        sched_ticks[i] = 0;
    }

    spinlock_init(&sched_lk);
  1082f0:	68 e0 ce dd 00       	push   $0xddcee0
        sched_ticks[i] = 0;
  1082f5:	c7 05 c0 ce dd 00 00 	movl   $0x0,0xddcec0
  1082fc:	00 00 00 
  1082ff:	c7 05 c4 ce dd 00 00 	movl   $0x0,0xddcec4
  108306:	00 00 00 
  108309:	c7 05 c8 ce dd 00 00 	movl   $0x0,0xddcec8
  108310:	00 00 00 
  108313:	c7 05 cc ce dd 00 00 	movl   $0x0,0xddcecc
  10831a:	00 00 00 
  10831d:	c7 05 d0 ce dd 00 00 	movl   $0x0,0xddced0
  108324:	00 00 00 
  108327:	c7 05 d4 ce dd 00 00 	movl   $0x0,0xddced4
  10832e:	00 00 00 
  108331:	c7 05 d8 ce dd 00 00 	movl   $0x0,0xddced8
  108338:	00 00 00 
  10833b:	c7 05 dc ce dd 00 00 	movl   $0x0,0xddcedc
  108342:	00 00 00 
    spinlock_init(&sched_lk);
  108345:	e8 c6 dc ff ff       	call   106010 <spinlock_init>
    tqueue_init(mbi_addr);
  10834a:	ff 74 24 08          	push   0x8(%esp)
  10834e:	e8 fd fb ff ff       	call   107f50 <tqueue_init>
    set_curid(0);
  108353:	6a 00                	push   $0x0
  108355:	e8 76 ff ff ff       	call   1082d0 <set_curid>
    tcb_set_state(0, TSTATE_RUN);
  10835a:	6a 01                	push   $0x1
  10835c:	6a 00                	push   $0x0
  10835e:	e8 7d f9 ff ff       	call   107ce0 <tcb_set_state>
}
  108363:	83 c4 14             	add    $0x14,%esp
  108366:	c3                   	ret
  108367:	90                   	nop
  108368:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10836f:	00 

00108370 <thread_spawn>:
 */
unsigned int thread_spawn(void *entry, unsigned int id, unsigned int quota)
{
    unsigned int pid = NUM_IDS;

    spinlock_acquire(&sched_lk);
  108370:	68 e0 ce dd 00       	push   $0xddcee0
  108375:	e8 26 dd ff ff       	call   1060a0 <spinlock_acquire>

    // TODO [Lab 4]

    spinlock_release(&sched_lk);
  10837a:	68 e0 ce dd 00       	push   $0xddcee0
  10837f:	e8 9c dd ff ff       	call   106120 <spinlock_release>

    return pid;
  108384:	58                   	pop    %eax
}
  108385:	b8 40 00 00 00       	mov    $0x40,%eax
    return pid;
  10838a:	5a                   	pop    %edx
}
  10838b:	c3                   	ret
  10838c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

00108390 <thread_yield>:
 * with spinlock_release(&sched_lk) before calling kctx_switch, and also on
 * the path where no switch is needed.
 */
void thread_yield(void)
{
    spinlock_acquire(&sched_lk);
  108390:	68 e0 ce dd 00       	push   $0xddcee0
  108395:	e8 06 dd ff ff       	call   1060a0 <spinlock_acquire>

    // TODO [Lab 4]
}
  10839a:	58                   	pop    %eax
  10839b:	c3                   	ret
  10839c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

001083a0 <sched_update>:

void sched_update(void)
{
    spinlock_acquire(&sched_lk);
  1083a0:	68 e0 ce dd 00       	push   $0xddcee0
  1083a5:	e8 f6 dc ff ff       	call   1060a0 <spinlock_acquire>
    sched_ticks[get_pcpu_idx()] += 1000 / LAPIC_TIMER_INTR_FREQ;
  1083aa:	e8 b1 df ff ff       	call   106360 <get_pcpu_idx>
  1083af:	83 04 85 c0 ce dd 00 	addl   $0x1,0xddcec0(,%eax,4)
  1083b6:	01 
    if (sched_ticks[get_pcpu_idx()] >= SCHED_SLICE) {
  1083b7:	e8 a4 df ff ff       	call   106360 <get_pcpu_idx>
  1083bc:	5a                   	pop    %edx
  1083bd:	83 3c 85 c0 ce dd 00 	cmpl   $0x4,0xddcec0(,%eax,4)
  1083c4:	04 
  1083c5:	76 29                	jbe    1083f0 <sched_update+0x50>
        sched_ticks[get_pcpu_idx()] = 0;
  1083c7:	e8 94 df ff ff       	call   106360 <get_pcpu_idx>
  1083cc:	c7 04 85 c0 ce dd 00 	movl   $0x0,0xddcec0(,%eax,4)
  1083d3:	00 00 00 00 
        spinlock_release(&sched_lk);
  1083d7:	68 e0 ce dd 00       	push   $0xddcee0
  1083dc:	e8 3f dd ff ff       	call   106120 <spinlock_release>
    spinlock_acquire(&sched_lk);
  1083e1:	68 e0 ce dd 00       	push   $0xddcee0
  1083e6:	e8 b5 dc ff ff       	call   1060a0 <spinlock_acquire>
  1083eb:	5a                   	pop    %edx
  1083ec:	59                   	pop    %ecx
  1083ed:	c3                   	ret
  1083ee:	66 90                	xchg   %ax,%ax
        thread_yield();
    }
    else {
        spinlock_release(&sched_lk);
  1083f0:	68 e0 ce dd 00       	push   $0xddcee0
  1083f5:	e8 26 dd ff ff       	call   106120 <spinlock_release>
  1083fa:	58                   	pop    %eax
    }
}
  1083fb:	c3                   	ret
  1083fc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

00108400 <thread_sleep>:
 */
void thread_sleep(void *chan, spinlock_t *lk)
{
    // TODO [Lab 6]: your local variables here.

    if (lk == 0)
  108400:	8b 44 24 08          	mov    0x8(%esp),%eax
  108404:	85 c0                	test   %eax,%eax
  108406:	74 08                	je     108410 <thread_sleep+0x10>
    // TODO [Lab 6]: Context switch. (Release sched_lk before kctx_switch.)

    // TODO [Lab 6]: Tidy up.

    // TODO [Lab 6]: Reacquire original lock.
}
  108408:	c3                   	ret
  108409:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        KERN_PANIC("sleep without lock");
  108410:	68 27 c6 10 00       	push   $0x10c627
  108415:	6a 61                	push   $0x61
  108417:	68 3a c6 10 00       	push   $0x10c63a
  10841c:	e8 0f c4 ff ff       	call   104830 <debug_panic>
  108421:	83 c4 0c             	add    $0xc,%esp
}
  108424:	c3                   	ret
  108425:	8d 76 00             	lea    0x0(%esi),%esi
  108428:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10842f:	00 

00108430 <thread_wakeup>:
 * ran on (NUM_IDS + tcb_get_cpu(pid)). Hold sched_lk while doing this.
 */
void thread_wakeup(void *chan)
{
    // TODO [Lab 6]
}
  108430:	c3                   	ret
  108431:	66 90                	xchg   %ax,%ax
  108433:	66 90                	xchg   %ax,%ax
  108435:	66 90                	xchg   %ax,%ax
  108437:	66 90                	xchg   %ax,%ax
  108439:	66 90                	xchg   %ax,%ax
  10843b:	66 90                	xchg   %ax,%ax
  10843d:	66 90                	xchg   %ax,%ax
  10843f:	90                   	nop

00108440 <sleeper_thread>:
static int sleep_chan, other_chan;
static volatile int sleep_cond, sleep_woke;

static void sleeper_thread(void)
{
    spinlock_acquire(&sleep_lk);
  108440:	68 f8 ce dd 00       	push   $0xddcef8
  108445:	e8 56 dc ff ff       	call   1060a0 <spinlock_acquire>
    if (!sleep_cond)
  10844a:	58                   	pop    %eax
  10844b:	a1 ec ce dd 00       	mov    0xddceec,%eax
  108450:	85 c0                	test   %eax,%eax
  108452:	74 23                	je     108477 <sleeper_thread+0x37>
        thread_sleep(&sleep_chan, &sleep_lk);
    sleep_woke = 1;
    spinlock_release(&sleep_lk);
  108454:	68 f8 ce dd 00       	push   $0xddcef8
    sleep_woke = 1;
  108459:	c7 05 e8 ce dd 00 01 	movl   $0x1,0xddcee8
  108460:	00 00 00 
    spinlock_release(&sleep_lk);
  108463:	e8 b8 dc ff ff       	call   106120 <spinlock_release>
  108468:	58                   	pop    %eax
  108469:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    while (1)
        thread_yield();
  108470:	e8 1b ff ff ff       	call   108390 <thread_yield>
    while (1)
  108475:	eb f9                	jmp    108470 <sleeper_thread+0x30>
        thread_sleep(&sleep_chan, &sleep_lk);
  108477:	68 f8 ce dd 00       	push   $0xddcef8
  10847c:	68 f4 ce dd 00       	push   $0xddcef4
  108481:	e8 7a ff ff ff       	call   108400 <thread_sleep>
  108486:	5a                   	pop    %edx
  108487:	59                   	pop    %ecx
  108488:	eb ca                	jmp    108454 <sleeper_thread+0x14>
  10848a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

00108490 <PThread_test1>:
{
  108490:	53                   	push   %ebx
    unsigned int chid = thread_spawn(dummy_addr, 0, 1000);
  108491:	68 e8 03 00 00       	push   $0x3e8
  108496:	6a 00                	push   $0x0
  108498:	6a 00                	push   $0x0
  10849a:	e8 d1 fe ff ff       	call   108370 <thread_spawn>
    if (tcb_get_state(chid) != TSTATE_READY) {
  10849f:	50                   	push   %eax
    unsigned int chid = thread_spawn(dummy_addr, 0, 1000);
  1084a0:	89 c3                	mov    %eax,%ebx
    if (tcb_get_state(chid) != TSTATE_READY) {
  1084a2:	e8 29 f8 ff ff       	call   107cd0 <tcb_get_state>
  1084a7:	83 c4 10             	add    $0x10,%esp
  1084aa:	85 c0                	test   %eax,%eax
  1084ac:	75 42                	jne    1084f0 <PThread_test1+0x60>
    if (tqueue_get_tail(NUM_IDS) != chid) {
  1084ae:	6a 40                	push   $0x40
  1084b0:	e8 5b fa ff ff       	call   107f10 <tqueue_get_tail>
  1084b5:	5a                   	pop    %edx
  1084b6:	39 d8                	cmp    %ebx,%eax
  1084b8:	74 26                	je     1084e0 <PThread_test1+0x50>
        dprintf("test 1.2 failed: (%d != %d)\n",
  1084ba:	6a 40                	push   $0x40
  1084bc:	e8 4f fa ff ff       	call   107f10 <tqueue_get_tail>
  1084c1:	53                   	push   %ebx
  1084c2:	50                   	push   %eax
  1084c3:	68 0c c5 10 00       	push   $0x10c50c
  1084c8:	e8 e3 c5 ff ff       	call   104ab0 <dprintf>
        return 1;
  1084cd:	83 c4 10             	add    $0x10,%esp
        return 1;
  1084d0:	b8 01 00 00 00       	mov    $0x1,%eax
}
  1084d5:	5b                   	pop    %ebx
  1084d6:	c3                   	ret
  1084d7:	90                   	nop
  1084d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1084df:	00 
    dprintf("test 1 passed.\n");
  1084e0:	68 cd c3 10 00       	push   $0x10c3cd
  1084e5:	e8 c6 c5 ff ff       	call   104ab0 <dprintf>
    return 0;
  1084ea:	58                   	pop    %eax
  1084eb:	31 c0                	xor    %eax,%eax
}
  1084ed:	5b                   	pop    %ebx
  1084ee:	c3                   	ret
  1084ef:	90                   	nop
        dprintf("test 1.1 failed: (%d != %d)\n",
  1084f0:	53                   	push   %ebx
  1084f1:	e8 da f7 ff ff       	call   107cd0 <tcb_get_state>
  1084f6:	6a 00                	push   $0x0
  1084f8:	50                   	push   %eax
  1084f9:	68 ef c4 10 00       	push   $0x10c4ef
  1084fe:	e8 ad c5 ff ff       	call   104ab0 <dprintf>
        return 1;
  108503:	83 c4 10             	add    $0x10,%esp
  108506:	eb c8                	jmp    1084d0 <PThread_test1+0x40>
  108508:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10850f:	00 

00108510 <PThread_test_own>:
}
  108510:	31 c0                	xor    %eax,%eax
  108512:	c3                   	ret
  108513:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  108518:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10851f:	00 

00108520 <test_PThread>:
    return PThread_test1() + PThread_test_own();
  108520:	e9 6b ff ff ff       	jmp    108490 <PThread_test1>
  108525:	8d 76 00             	lea    0x0(%esi),%esi
  108528:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10852f:	00 

00108530 <PThreadSleep_test1>:
}

int PThreadSleep_test1()
{
  108530:	53                   	push   %ebx
    unsigned int pid;

    spinlock_init(&sleep_lk);
  108531:	68 f8 ce dd 00       	push   $0xddcef8
  108536:	e8 d5 da ff ff       	call   106010 <spinlock_init>
    unsigned int pid = thread_spawn(entry, 0, 100);
  10853b:	6a 64                	push   $0x64
  10853d:	6a 00                	push   $0x0
  10853f:	68 40 84 10 00       	push   $0x108440
  108544:	e8 27 fe ff ff       	call   108370 <thread_spawn>
  108549:	89 c3                	mov    %eax,%ebx
    seg_init_proc(get_pcpu_idx(), pid);  // set up its kernel stack header
  10854b:	e8 10 de ff ff       	call   106360 <get_pcpu_idx>
  108550:	53                   	push   %ebx
  108551:	50                   	push   %eax
  108552:	e8 19 cd ff ff       	call   105270 <seg_init_proc>
    pid = spawn_kthread(sleeper_thread);
    thread_yield();  // the sleeper runs and goes to sleep
  108557:	e8 34 fe ff ff       	call   108390 <thread_yield>
    if (tcb_get_state(pid) != TSTATE_SLEEP || tcb_get_chan(pid) != &sleep_chan) {
  10855c:	53                   	push   %ebx
  10855d:	e8 6e f7 ff ff       	call   107cd0 <tcb_get_state>
  108562:	83 c4 1c             	add    $0x1c,%esp
  108565:	83 f8 02             	cmp    $0x2,%eax
  108568:	75 0e                	jne    108578 <PThreadSleep_test1+0x48>
  10856a:	53                   	push   %ebx
  10856b:	e8 40 f8 ff ff       	call   107db0 <tcb_get_chan>
  108570:	5a                   	pop    %edx
  108571:	3d f4 ce dd 00       	cmp    $0xddcef4,%eax
  108576:	74 20                	je     108598 <PThreadSleep_test1+0x68>
        dprintf("test 1.1 failed: thread is not sleeping on its channel (state %d)\n",
  108578:	53                   	push   %ebx
  108579:	e8 52 f7 ff ff       	call   107cd0 <tcb_get_state>
  10857e:	50                   	push   %eax
  10857f:	68 d4 d7 10 00       	push   $0x10d7d4
  108584:	e8 27 c5 ff ff       	call   104ab0 <dprintf>
                tcb_get_state(pid));
        return 1;
  108589:	83 c4 0c             	add    $0xc,%esp
  10858c:	b8 01 00 00 00       	mov    $0x1,%eax
        dprintf("test 1.5 failed: thread did not continue after wakeup\n");
        return 1;
    }
    dprintf("test 1 passed.\n");
    return 0;
}
  108591:	5b                   	pop    %ebx
  108592:	c3                   	ret
  108593:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    if (sleep_lk.lock != 0) {
  108598:	a1 fc ce dd 00       	mov    0xddcefc,%eax
  10859d:	85 c0                	test   %eax,%eax
  10859f:	75 27                	jne    1085c8 <PThreadSleep_test1+0x98>
    thread_wakeup(&other_chan);
  1085a1:	68 f0 ce dd 00       	push   $0xddcef0
  1085a6:	e8 85 fe ff ff       	call   108430 <thread_wakeup>
    if (tcb_get_state(pid) != TSTATE_SLEEP) {
  1085ab:	53                   	push   %ebx
  1085ac:	e8 1f f7 ff ff       	call   107cd0 <tcb_get_state>
  1085b1:	5a                   	pop    %edx
  1085b2:	59                   	pop    %ecx
  1085b3:	83 f8 02             	cmp    $0x2,%eax
  1085b6:	74 20                	je     1085d8 <PThreadSleep_test1+0xa8>
        dprintf("test 1.3 failed: woken up by a wakeup on another channel\n");
  1085b8:	68 50 d8 10 00       	push   $0x10d850
  1085bd:	e8 ee c4 ff ff       	call   104ab0 <dprintf>
        return 1;
  1085c2:	5b                   	pop    %ebx
  1085c3:	eb c7                	jmp    10858c <PThreadSleep_test1+0x5c>
  1085c5:	8d 76 00             	lea    0x0(%esi),%esi
        dprintf("test 1.2 failed: thread_sleep did not release the lock\n");
  1085c8:	68 18 d8 10 00       	push   $0x10d818
  1085cd:	e8 de c4 ff ff       	call   104ab0 <dprintf>
        return 1;
  1085d2:	5b                   	pop    %ebx
  1085d3:	eb b7                	jmp    10858c <PThreadSleep_test1+0x5c>
  1085d5:	8d 76 00             	lea    0x0(%esi),%esi
    spinlock_acquire(&sleep_lk);
  1085d8:	68 f8 ce dd 00       	push   $0xddcef8
  1085dd:	e8 be da ff ff       	call   1060a0 <spinlock_acquire>
    thread_wakeup(&sleep_chan);
  1085e2:	68 f4 ce dd 00       	push   $0xddcef4
    sleep_cond = 1;
  1085e7:	c7 05 ec ce dd 00 01 	movl   $0x1,0xddceec
  1085ee:	00 00 00 
    thread_wakeup(&sleep_chan);
  1085f1:	e8 3a fe ff ff       	call   108430 <thread_wakeup>
    spinlock_release(&sleep_lk);
  1085f6:	68 f8 ce dd 00       	push   $0xddcef8
  1085fb:	e8 20 db ff ff       	call   106120 <spinlock_release>
    if (tcb_get_state(pid) != TSTATE_READY) {
  108600:	53                   	push   %ebx
  108601:	e8 ca f6 ff ff       	call   107cd0 <tcb_get_state>
  108606:	83 c4 10             	add    $0x10,%esp
  108609:	85 c0                	test   %eax,%eax
  10860b:	75 2b                	jne    108638 <PThreadSleep_test1+0x108>
    thread_yield();  // the sleeper wakes up, holding the lock again
  10860d:	e8 7e fd ff ff       	call   108390 <thread_yield>
    if (sleep_woke != 1 || sleep_lk.lock != 0) {
  108612:	83 3d e8 ce dd 00 01 	cmpl   $0x1,0xddcee8
  108619:	75 3d                	jne    108658 <PThreadSleep_test1+0x128>
  10861b:	8b 0d fc ce dd 00    	mov    0xddcefc,%ecx
  108621:	85 c9                	test   %ecx,%ecx
  108623:	75 33                	jne    108658 <PThreadSleep_test1+0x128>
    dprintf("test 1 passed.\n");
  108625:	68 cd c3 10 00       	push   $0x10c3cd
  10862a:	e8 81 c4 ff ff       	call   104ab0 <dprintf>
    return 0;
  10862f:	58                   	pop    %eax
  108630:	31 c0                	xor    %eax,%eax
}
  108632:	5b                   	pop    %ebx
  108633:	c3                   	ret
  108634:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        dprintf("test 1.4 failed: thread_wakeup did not make the thread ready (state %d)\n",
  108638:	53                   	push   %ebx
  108639:	e8 92 f6 ff ff       	call   107cd0 <tcb_get_state>
  10863e:	50                   	push   %eax
  10863f:	68 8c d8 10 00       	push   $0x10d88c
  108644:	e8 67 c4 ff ff       	call   104ab0 <dprintf>
        return 1;
  108649:	83 c4 0c             	add    $0xc,%esp
  10864c:	e9 3b ff ff ff       	jmp    10858c <PThreadSleep_test1+0x5c>
  108651:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        dprintf("test 1.5 failed: thread did not continue after wakeup\n");
  108658:	68 d8 d8 10 00       	push   $0x10d8d8
  10865d:	e8 4e c4 ff ff       	call   104ab0 <dprintf>
        return 1;
  108662:	5a                   	pop    %edx
  108663:	e9 24 ff ff ff       	jmp    10858c <PThreadSleep_test1+0x5c>
  108668:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10866f:	00 

00108670 <test_PThreadSleep>:

int test_PThreadSleep()
{
    return PThreadSleep_test1();
  108670:	e9 bb fe ff ff       	jmp    108530 <PThreadSleep_test1>
  108675:	66 90                	xchg   %ax,%ax
  108677:	66 90                	xchg   %ax,%ax
  108679:	66 90                	xchg   %ax,%ax
  10867b:	66 90                	xchg   %ax,%ax
  10867d:	66 90                	xchg   %ax,%ax
  10867f:	90                   	nop

00108680 <proc_start_user>:
extern unsigned int last_active[NUM_CPUS];

void log_init();

void proc_start_user(void)
{
  108680:	56                   	push   %esi
  108681:	53                   	push   %ebx
    unsigned int cur_pid = get_curid();
  108682:	e8 39 fc ff ff       	call   1082c0 <get_curid>
  108687:	89 c3                	mov    %eax,%ebx
    unsigned int cpu_idx = get_pcpu_idx();
  108689:	e8 d2 dc ff ff       	call   106360 <get_pcpu_idx>
        started = TRUE;
        log_init();
    }
#endif

    kstack_switch(cur_pid);
  10868e:	53                   	push   %ebx
    unsigned int cpu_idx = get_pcpu_idx();
  10868f:	89 c6                	mov    %eax,%esi
    kstack_switch(cur_pid);
  108691:	e8 ca c9 ff ff       	call   105060 <kstack_switch>
    set_pdir_base(cur_pid);
  108696:	53                   	push   %ebx
  108697:	e8 74 ea ff ff       	call   107110 <set_pdir_base>
    last_active[cpu_idx] = cur_pid;
  10869c:	89 1c b5 60 e0 e1 00 	mov    %ebx,0xe1e060(,%esi,4)

    trap_return((void *) &uctx_pool[cur_pid]);
  1086a3:	6b db 44             	imul   $0x44,%ebx,%ebx
  1086a6:	81 c3 00 cf dd 00    	add    $0xddcf00,%ebx
  1086ac:	53                   	push   %ebx
  1086ad:	e8 0e 9b ff ff       	call   1021c0 <trap_return>
}
  1086b2:	83 c4 0c             	add    $0xc,%esp
  1086b5:	5b                   	pop    %ebx
  1086b6:	5e                   	pop    %esi
  1086b7:	c3                   	ret
  1086b8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1086bf:	00 

001086c0 <proc_create>:

unsigned int proc_create(void *elf_addr, unsigned int quota)
{
  1086c0:	53                   	push   %ebx
  1086c1:	83 ec 04             	sub    $0x4,%esp
    unsigned int pid, id;

    id = get_curid();
  1086c4:	e8 f7 fb ff ff       	call   1082c0 <get_curid>
    pid = thread_spawn((void *) proc_start_user, id, quota);
  1086c9:	ff 74 24 10          	push   0x10(%esp)
  1086cd:	50                   	push   %eax
  1086ce:	68 80 86 10 00       	push   $0x108680
  1086d3:	e8 98 fc ff ff       	call   108370 <thread_spawn>

    if (pid != NUM_IDS) {
  1086d8:	83 c4 0c             	add    $0xc,%esp
    pid = thread_spawn((void *) proc_start_user, id, quota);
  1086db:	89 c3                	mov    %eax,%ebx
    if (pid != NUM_IDS) {
  1086dd:	83 f8 40             	cmp    $0x40,%eax
  1086e0:	74 77                	je     108759 <proc_create+0x99>
        elf_load(elf_addr, pid);
  1086e2:	50                   	push   %eax
  1086e3:	ff 74 24 10          	push   0x10(%esp)
  1086e7:	e8 04 d6 ff ff       	call   105cf0 <elf_load>

        uctx_pool[pid].es = CPU_GDT_UDATA | 3;
  1086ec:	6b d3 44             	imul   $0x44,%ebx,%edx
  1086ef:	b8 23 00 00 00       	mov    $0x23,%eax
        uctx_pool[pid].ds = CPU_GDT_UDATA | 3;
  1086f4:	b9 23 00 00 00       	mov    $0x23,%ecx
        uctx_pool[pid].es = CPU_GDT_UDATA | 3;
  1086f9:	66 89 82 20 cf dd 00 	mov    %ax,0xddcf20(%edx)
        uctx_pool[pid].cs = CPU_GDT_UCODE | 3;
  108700:	b8 1b 00 00 00       	mov    $0x1b,%eax
  108705:	66 89 82 34 cf dd 00 	mov    %ax,0xddcf34(%edx)
        uctx_pool[pid].ss = CPU_GDT_UDATA | 3;
  10870c:	b8 23 00 00 00       	mov    $0x23,%eax
        uctx_pool[pid].esp = VM_USERHI;
        uctx_pool[pid].eflags = FL_IF;
  108711:	89 54 24 08          	mov    %edx,0x8(%esp)
        uctx_pool[pid].ds = CPU_GDT_UDATA | 3;
  108715:	66 89 8a 24 cf dd 00 	mov    %cx,0xddcf24(%edx)
        uctx_pool[pid].ss = CPU_GDT_UDATA | 3;
  10871c:	66 89 82 40 cf dd 00 	mov    %ax,0xddcf40(%edx)
        uctx_pool[pid].esp = VM_USERHI;
  108723:	c7 82 3c cf dd 00 00 	movl   $0xf0000000,0xddcf3c(%edx)
  10872a:	00 00 f0 
        uctx_pool[pid].eflags = FL_IF;
  10872d:	c7 82 38 cf dd 00 00 	movl   $0x200,0xddcf38(%edx)
  108734:	02 00 00 
        uctx_pool[pid].eip = elf_entry(elf_addr);
  108737:	ff 74 24 14          	push   0x14(%esp)
  10873b:	e8 50 d8 ff ff       	call   105f90 <elf_entry>
  108740:	8b 54 24 0c          	mov    0xc(%esp),%edx
  108744:	89 82 30 cf dd 00    	mov    %eax,0xddcf30(%edx)

        seg_init_proc(get_pcpu_idx(), pid);
  10874a:	e8 11 dc ff ff       	call   106360 <get_pcpu_idx>
  10874f:	53                   	push   %ebx
  108750:	50                   	push   %eax
  108751:	e8 1a cb ff ff       	call   105270 <seg_init_proc>
  108756:	83 c4 14             	add    $0x14,%esp
    }

    return pid;
}
  108759:	83 c4 04             	add    $0x4,%esp
  10875c:	89 d8                	mov    %ebx,%eax
  10875e:	5b                   	pop    %ebx
  10875f:	c3                   	ret

00108760 <syscall_get_arg1>:
 */
unsigned int syscall_get_arg1(tf_t *tf)
{
    // TODO [Lab 5]
    return 0;
}
  108760:	31 c0                	xor    %eax,%eax
  108762:	c3                   	ret
  108763:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  108768:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10876f:	00 

00108770 <syscall_get_arg2>:

unsigned int syscall_get_arg2(tf_t *tf)
  108770:	31 c0                	xor    %eax,%eax
  108772:	c3                   	ret
  108773:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  108778:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10877f:	00 

00108780 <syscall_get_arg3>:
{
    // TODO [Lab 5]
    return 0;
}

unsigned int syscall_get_arg3(tf_t *tf)
  108780:	31 c0                	xor    %eax,%eax
  108782:	c3                   	ret
  108783:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  108788:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10878f:	00 

00108790 <syscall_get_arg4>:
{
    // TODO [Lab 5]
    return 0;
}

unsigned int syscall_get_arg4(tf_t *tf)
  108790:	31 c0                	xor    %eax,%eax
  108792:	c3                   	ret
  108793:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  108798:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10879f:	00 

001087a0 <syscall_get_arg5>:
{
    // TODO [Lab 5]
    return 0;
}

unsigned int syscall_get_arg5(tf_t *tf)
  1087a0:	31 c0                	xor    %eax,%eax
  1087a2:	c3                   	ret
  1087a3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  1087a8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1087af:	00 

001087b0 <syscall_get_arg6>:
{
    // TODO [Lab 5]
    return 0;
}

unsigned int syscall_get_arg6(tf_t *tf)
  1087b0:	31 c0                	xor    %eax,%eax
  1087b2:	c3                   	ret
  1087b3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  1087b8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1087bf:	00 

001087c0 <syscall_set_errno>:
 * to the current running process when we return to it.
 */
void syscall_set_errno(tf_t *tf, unsigned int errno)
{
    // TODO [Lab 5]
}
  1087c0:	c3                   	ret
  1087c1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  1087c8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1087cf:	00 

001087d0 <syscall_set_retval1>:

/**
 * Sets the return values in the trap frame [tf] that get passed
 * to the current running process when we return to it.
 */
void syscall_set_retval1(tf_t *tf, unsigned int retval)
  1087d0:	c3                   	ret
  1087d1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  1087d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1087df:	00 

001087e0 <syscall_set_retval2>:
{
    // TODO [Lab 5]
}

void syscall_set_retval2(tf_t *tf, unsigned int retval)
  1087e0:	c3                   	ret
  1087e1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  1087e8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1087ef:	00 

001087f0 <syscall_set_retval3>:
{
    // TODO [Lab 5]
}

void syscall_set_retval3(tf_t *tf, unsigned int retval)
  1087f0:	c3                   	ret
  1087f1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  1087f8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1087ff:	00 

00108800 <syscall_set_retval4>:
{
    // TODO [Lab 5]
}

void syscall_set_retval4(tf_t *tf, unsigned int retval)
  108800:	c3                   	ret
  108801:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  108808:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10880f:	00 

00108810 <syscall_set_retval5>:
{
    // TODO [Lab 5]
}

void syscall_set_retval5(tf_t *tf, unsigned int retval)
  108810:	c3                   	ret
  108811:	66 90                	xchg   %ax,%ax
  108813:	66 90                	xchg   %ax,%ax
  108815:	66 90                	xchg   %ax,%ax
  108817:	66 90                	xchg   %ax,%ax
  108819:	66 90                	xchg   %ax,%ax
  10881b:	66 90                	xchg   %ax,%ax
  10881d:	66 90                	xchg   %ax,%ax
  10881f:	90                   	nop

00108820 <TSyscallArg_test1>:
#include <lib/string.h>
#include <lib/trap.h>
#include "export.h"

int TSyscallArg_test1()
{
  108820:	53                   	push   %ebx
  108821:	83 ec 44             	sub    $0x44,%esp
    tf_t tf;

    memzero(&tf, sizeof(tf));
  108824:	6a 44                	push   $0x44
  108826:	8d 5c 24 04          	lea    0x4(%esp),%ebx
  10882a:	53                   	push   %ebx
  10882b:	e8 00 be ff ff       	call   104630 <memzero>
    tf.regs.eax = 11;
  108830:	c7 44 24 24 0b 00 00 	movl   $0xb,0x24(%esp)
  108837:	00 
    tf.regs.ebx = 22;
  108838:	c7 44 24 18 16 00 00 	movl   $0x16,0x18(%esp)
  10883f:	00 
    tf.regs.ecx = 33;
  108840:	c7 44 24 20 21 00 00 	movl   $0x21,0x20(%esp)
  108847:	00 
    tf.regs.edx = 44;
  108848:	c7 44 24 1c 2c 00 00 	movl   $0x2c,0x1c(%esp)
  10884f:	00 
    tf.regs.esi = 55;
  108850:	c7 44 24 0c 37 00 00 	movl   $0x37,0xc(%esp)
  108857:	00 
    tf.regs.edi = 66;
  108858:	c7 44 24 08 42 00 00 	movl   $0x42,0x8(%esp)
  10885f:	00 
    if (syscall_get_arg1(&tf) != 11 || syscall_get_arg2(&tf) != 22
  108860:	53                   	push   %ebx
  108861:	e8 fa fe ff ff       	call   108760 <syscall_get_arg1>
  108866:	89 dc                	mov    %ebx,%esp
  108868:	83 f8 0b             	cmp    $0xb,%eax
  10886b:	75 0c                	jne    108879 <TSyscallArg_test1+0x59>
  10886d:	53                   	push   %ebx
  10886e:	e8 fd fe ff ff       	call   108770 <syscall_get_arg2>
  108873:	5a                   	pop    %edx
  108874:	83 f8 16             	cmp    $0x16,%eax
  108877:	74 17                	je     108890 <TSyscallArg_test1+0x70>
        || syscall_get_arg3(&tf) != 33 || syscall_get_arg4(&tf) != 44
        || syscall_get_arg5(&tf) != 55 || syscall_get_arg6(&tf) != 66) {
        dprintf("test 1.1 failed: arguments are not read from eax, ebx, ecx, edx, esi, edi.\n");
  108879:	68 10 d9 10 00       	push   $0x10d910
  10887e:	e8 2d c2 ff ff       	call   104ab0 <dprintf>
        return 1;
  108883:	59                   	pop    %ecx
  108884:	b8 01 00 00 00       	mov    $0x1,%eax
    }
    dprintf("test 1 passed.\n");
    return 0;
}
  108889:	83 c4 44             	add    $0x44,%esp
  10888c:	5b                   	pop    %ebx
  10888d:	c3                   	ret
  10888e:	66 90                	xchg   %ax,%ax
        || syscall_get_arg3(&tf) != 33 || syscall_get_arg4(&tf) != 44
  108890:	53                   	push   %ebx
  108891:	e8 ea fe ff ff       	call   108780 <syscall_get_arg3>
  108896:	59                   	pop    %ecx
  108897:	83 f8 21             	cmp    $0x21,%eax
  10889a:	75 dd                	jne    108879 <TSyscallArg_test1+0x59>
  10889c:	53                   	push   %ebx
  10889d:	e8 ee fe ff ff       	call   108790 <syscall_get_arg4>
  1088a2:	5a                   	pop    %edx
  1088a3:	83 f8 2c             	cmp    $0x2c,%eax
  1088a6:	75 d1                	jne    108879 <TSyscallArg_test1+0x59>
        || syscall_get_arg5(&tf) != 55 || syscall_get_arg6(&tf) != 66) {
  1088a8:	53                   	push   %ebx
  1088a9:	e8 f2 fe ff ff       	call   1087a0 <syscall_get_arg5>
  1088ae:	59                   	pop    %ecx
  1088af:	83 f8 37             	cmp    $0x37,%eax
  1088b2:	75 c5                	jne    108879 <TSyscallArg_test1+0x59>
  1088b4:	53                   	push   %ebx
  1088b5:	e8 f6 fe ff ff       	call   1087b0 <syscall_get_arg6>
  1088ba:	5a                   	pop    %edx
  1088bb:	83 f8 42             	cmp    $0x42,%eax
  1088be:	75 b9                	jne    108879 <TSyscallArg_test1+0x59>
    dprintf("test 1 passed.\n");
  1088c0:	68 cd c3 10 00       	push   $0x10c3cd
  1088c5:	e8 e6 c1 ff ff       	call   104ab0 <dprintf>
    return 0;
  1088ca:	58                   	pop    %eax
  1088cb:	31 c0                	xor    %eax,%eax
  1088cd:	eb ba                	jmp    108889 <TSyscallArg_test1+0x69>
  1088cf:	90                   	nop

001088d0 <TSyscallArg_test2>:

int TSyscallArg_test2()
{
  1088d0:	53                   	push   %ebx
  1088d1:	83 ec 44             	sub    $0x44,%esp
    tf_t tf;

    memzero(&tf, sizeof(tf));
  1088d4:	6a 44                	push   $0x44
  1088d6:	8d 5c 24 04          	lea    0x4(%esp),%ebx
  1088da:	53                   	push   %ebx
  1088db:	e8 50 bd ff ff       	call   104630 <memzero>
    syscall_set_errno(&tf, 7);
  1088e0:	6a 07                	push   $0x7
  1088e2:	53                   	push   %ebx
  1088e3:	e8 d8 fe ff ff       	call   1087c0 <syscall_set_errno>
    if (tf.regs.eax != 7) {
  1088e8:	8b 44 24 2c          	mov    0x2c(%esp),%eax
  1088ec:	89 dc                	mov    %ebx,%esp
  1088ee:	83 f8 07             	cmp    $0x7,%eax
  1088f1:	74 1d                	je     108910 <TSyscallArg_test2+0x40>
        dprintf("test 2.1 failed: errno is not stored in eax (%d != 7).\n", tf.regs.eax);
  1088f3:	50                   	push   %eax
  1088f4:	68 5c d9 10 00       	push   $0x10d95c
  1088f9:	e8 b2 c1 ff ff       	call   104ab0 <dprintf>
        return 1;
  1088fe:	89 dc                	mov    %ebx,%esp
  108900:	b8 01 00 00 00       	mov    $0x1,%eax
        dprintf("test 2.3 failed: setting a return value changed errno.\n");
        return 1;
    }
    dprintf("test 2 passed.\n");
    return 0;
}
  108905:	83 c4 44             	add    $0x44,%esp
  108908:	5b                   	pop    %ebx
  108909:	c3                   	ret
  10890a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    syscall_set_retval1(&tf, 1);
  108910:	6a 01                	push   $0x1
  108912:	53                   	push   %ebx
  108913:	e8 b8 fe ff ff       	call   1087d0 <syscall_set_retval1>
    syscall_set_retval2(&tf, 2);
  108918:	6a 02                	push   $0x2
  10891a:	53                   	push   %ebx
  10891b:	e8 c0 fe ff ff       	call   1087e0 <syscall_set_retval2>
    syscall_set_retval3(&tf, 3);
  108920:	6a 03                	push   $0x3
  108922:	53                   	push   %ebx
  108923:	e8 c8 fe ff ff       	call   1087f0 <syscall_set_retval3>
    syscall_set_retval4(&tf, 4);
  108928:	6a 04                	push   $0x4
  10892a:	53                   	push   %ebx
  10892b:	e8 d0 fe ff ff       	call   108800 <syscall_set_retval4>
    syscall_set_retval5(&tf, 5);
  108930:	83 c4 20             	add    $0x20,%esp
  108933:	6a 05                	push   $0x5
  108935:	53                   	push   %ebx
  108936:	e8 d5 fe ff ff       	call   108810 <syscall_set_retval5>
    if (tf.regs.ebx != 1 || tf.regs.ecx != 2 || tf.regs.edx != 3
  10893b:	5b                   	pop    %ebx
  10893c:	58                   	pop    %eax
  10893d:	83 7c 24 10 01       	cmpl   $0x1,0x10(%esp)
  108942:	75 34                	jne    108978 <TSyscallArg_test2+0xa8>
  108944:	83 7c 24 18 02       	cmpl   $0x2,0x18(%esp)
  108949:	75 2d                	jne    108978 <TSyscallArg_test2+0xa8>
  10894b:	83 7c 24 14 03       	cmpl   $0x3,0x14(%esp)
  108950:	75 26                	jne    108978 <TSyscallArg_test2+0xa8>
        || tf.regs.esi != 4 || tf.regs.edi != 5) {
  108952:	83 7c 24 04 04       	cmpl   $0x4,0x4(%esp)
  108957:	75 1f                	jne    108978 <TSyscallArg_test2+0xa8>
  108959:	83 3c 24 05          	cmpl   $0x5,(%esp)
  10895d:	75 19                	jne    108978 <TSyscallArg_test2+0xa8>
    if (tf.regs.eax != 7) {
  10895f:	83 7c 24 1c 07       	cmpl   $0x7,0x1c(%esp)
  108964:	74 2a                	je     108990 <TSyscallArg_test2+0xc0>
        dprintf("test 2.3 failed: setting a return value changed errno.\n");
  108966:	68 e0 d9 10 00       	push   $0x10d9e0
  10896b:	e8 40 c1 ff ff       	call   104ab0 <dprintf>
        return 1;
  108970:	5a                   	pop    %edx
  108971:	eb 8d                	jmp    108900 <TSyscallArg_test2+0x30>
  108973:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
        dprintf("test 2.2 failed: return values are not stored in ebx, ecx, edx, esi, edi.\n");
  108978:	68 94 d9 10 00       	push   $0x10d994
  10897d:	e8 2e c1 ff ff       	call   104ab0 <dprintf>
        return 1;
  108982:	59                   	pop    %ecx
  108983:	e9 78 ff ff ff       	jmp    108900 <TSyscallArg_test2+0x30>
  108988:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10898f:	00 
    dprintf("test 2 passed.\n");
  108990:	68 dd c3 10 00       	push   $0x10c3dd
  108995:	e8 16 c1 ff ff       	call   104ab0 <dprintf>
    return 0;
  10899a:	58                   	pop    %eax
  10899b:	31 c0                	xor    %eax,%eax
  10899d:	e9 63 ff ff ff       	jmp    108905 <TSyscallArg_test2+0x35>
  1089a2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  1089a8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1089af:	00 

001089b0 <test_TSyscallArg>:

int test_TSyscallArg()
{
  1089b0:	53                   	push   %ebx
    return TSyscallArg_test1() + TSyscallArg_test2();
  1089b1:	e8 6a fe ff ff       	call   108820 <TSyscallArg_test1>
  1089b6:	89 c3                	mov    %eax,%ebx
  1089b8:	e8 13 ff ff ff       	call   1088d0 <TSyscallArg_test2>
  1089bd:	01 d8                	add    %ebx,%eax
}
  1089bf:	5b                   	pop    %ebx
  1089c0:	c3                   	ret
  1089c1:	66 90                	xchg   %ax,%ax
  1089c3:	66 90                	xchg   %ax,%ax
  1089c5:	66 90                	xchg   %ax,%ax
  1089c7:	66 90                	xchg   %ax,%ax
  1089c9:	66 90                	xchg   %ax,%ax
  1089cb:	66 90                	xchg   %ax,%ax
  1089cd:	66 90                	xchg   %ax,%ax
  1089cf:	90                   	nop

001089d0 <sys_puts>:
/**
 * Copies a string from user into buffer and prints it to the screen.
 * This is called by the user level "printf" library as a system call.
 */
void sys_puts(tf_t *tf)
{
  1089d0:	83 ec 18             	sub    $0x18,%esp
  1089d3:	89 74 24 0c          	mov    %esi,0xc(%esp)
  1089d7:	89 7c 24 10          	mov    %edi,0x10(%esp)
    unsigned int cur_pid;
    unsigned int str_uva, str_len;
    unsigned int remain, cur_pos, nbytes;

    cur_pid = get_curid();
  1089db:	e8 e0 f8 ff ff       	call   1082c0 <get_curid>
  1089e0:	89 44 24 04          	mov    %eax,0x4(%esp)
  1089e4:	89 c7                	mov    %eax,%edi
    str_uva = syscall_get_arg2(tf);
  1089e6:	ff 74 24 1c          	push   0x1c(%esp)
  1089ea:	e8 81 fd ff ff       	call   108770 <syscall_get_arg2>
    str_len = syscall_get_arg3(tf);
  1089ef:	ff 74 24 20          	push   0x20(%esp)
    str_uva = syscall_get_arg2(tf);
  1089f3:	89 c6                	mov    %eax,%esi
    str_len = syscall_get_arg3(tf);
  1089f5:	e8 86 fd ff ff       	call   108780 <syscall_get_arg3>

    if (!(VM_USERLO <= str_uva && str_uva + str_len <= VM_USERHI)) {
  1089fa:	5a                   	pop    %edx
  1089fb:	59                   	pop    %ecx
  1089fc:	81 fe ff ff ff 3f    	cmp    $0x3fffffff,%esi
  108a02:	0f 86 b4 00 00 00    	jbe    108abc <sys_puts+0xec>
  108a08:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  108a0c:	89 c3                	mov    %eax,%ebx
  108a0e:	8d 04 06             	lea    (%esi,%eax,1),%eax
  108a11:	3d 00 00 00 f0       	cmp    $0xf0000000,%eax
  108a16:	0f 87 9c 00 00 00    	ja     108ab8 <sys_puts+0xe8>
        if (remain < PAGESIZE - 1)
            nbytes = remain;
        else
            nbytes = PAGESIZE - 1;

        if (pt_copyin(cur_pid, cur_pos, sys_buf[cur_pid], nbytes) != nbytes) {
  108a1c:	c1 e7 0c             	shl    $0xc,%edi
  108a1f:	81 c7 00 e0 dd 00    	add    $0xdde000,%edi
    while (remain) {
  108a25:	85 db                	test   %ebx,%ebx
  108a27:	74 6b                	je     108a94 <sys_puts+0xc4>
  108a29:	89 6c 24 14          	mov    %ebp,0x14(%esp)
  108a2d:	eb 18                	jmp    108a47 <sys_puts+0x77>
  108a2f:	90                   	nop
            syscall_set_errno(tf, E_MEM);
            return;
        }

        sys_buf[cur_pid][nbytes] = '\0';
  108a30:	c6 04 07 00          	movb   $0x0,(%edi,%eax,1)
#else
        KERN_INFO("%s", sys_buf[cur_pid]);
#endif

        remain -= nbytes;
        cur_pos += nbytes;
  108a34:	01 ee                	add    %ebp,%esi
        KERN_INFO("%s", sys_buf[cur_pid]);
  108a36:	57                   	push   %edi
  108a37:	68 8e bd 10 00       	push   $0x10bd8e
  108a3c:	e8 5f bd ff ff       	call   1047a0 <debug_info>
    while (remain) {
  108a41:	59                   	pop    %ecx
  108a42:	58                   	pop    %eax
  108a43:	29 eb                	sub    %ebp,%ebx
  108a45:	74 49                	je     108a90 <sys_puts+0xc0>
        if (remain < PAGESIZE - 1)
  108a47:	ba ff 0f 00 00       	mov    $0xfff,%edx
  108a4c:	39 d3                	cmp    %edx,%ebx
  108a4e:	0f 46 d3             	cmovbe %ebx,%edx
        if (pt_copyin(cur_pid, cur_pos, sys_buf[cur_pid], nbytes) != nbytes) {
  108a51:	52                   	push   %edx
  108a52:	89 54 24 04          	mov    %edx,0x4(%esp)
  108a56:	57                   	push   %edi
  108a57:	56                   	push   %esi
  108a58:	ff 74 24 10          	push   0x10(%esp)
  108a5c:	e8 af cf ff ff       	call   105a10 <pt_copyin>
  108a61:	83 c4 10             	add    $0x10,%esp
  108a64:	89 c5                	mov    %eax,%ebp
  108a66:	3b 04 24             	cmp    (%esp),%eax
  108a69:	74 c5                	je     108a30 <sys_puts+0x60>
            syscall_set_errno(tf, E_MEM);
  108a6b:	6a 01                	push   $0x1
  108a6d:	ff 74 24 20          	push   0x20(%esp)
  108a71:	e8 4a fd ff ff       	call   1087c0 <syscall_set_errno>
            return;
  108a76:	58                   	pop    %eax
  108a77:	5a                   	pop    %edx
  108a78:	8b 5c 24 08          	mov    0x8(%esp),%ebx
  108a7c:	8b 6c 24 14          	mov    0x14(%esp),%ebp
    }

    syscall_set_errno(tf, E_SUCC);
}
  108a80:	8b 74 24 0c          	mov    0xc(%esp),%esi
  108a84:	8b 7c 24 10          	mov    0x10(%esp),%edi
  108a88:	83 c4 18             	add    $0x18,%esp
  108a8b:	c3                   	ret
  108a8c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  108a90:	8b 6c 24 14          	mov    0x14(%esp),%ebp
    syscall_set_errno(tf, E_SUCC);
  108a94:	6a 00                	push   $0x0
  108a96:	ff 74 24 20          	push   0x20(%esp)
  108a9a:	e8 21 fd ff ff       	call   1087c0 <syscall_set_errno>
  108a9f:	58                   	pop    %eax
  108aa0:	5a                   	pop    %edx
  108aa1:	8b 5c 24 08          	mov    0x8(%esp),%ebx
}
  108aa5:	8b 74 24 0c          	mov    0xc(%esp),%esi
  108aa9:	8b 7c 24 10          	mov    0x10(%esp),%edi
  108aad:	83 c4 18             	add    $0x18,%esp
  108ab0:	c3                   	ret
  108ab1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  108ab8:	8b 5c 24 08          	mov    0x8(%esp),%ebx
        syscall_set_errno(tf, E_INVAL_ADDR);
  108abc:	6a 04                	push   $0x4
  108abe:	ff 74 24 20          	push   0x20(%esp)
  108ac2:	e8 f9 fc ff ff       	call   1087c0 <syscall_set_errno>
        return;
  108ac7:	59                   	pop    %ecx
  108ac8:	5e                   	pop    %esi
}
  108ac9:	8b 74 24 0c          	mov    0xc(%esp),%esi
  108acd:	8b 7c 24 10          	mov    0x10(%esp),%edi
  108ad1:	83 c4 18             	add    $0x18,%esp
  108ad4:	c3                   	ret
  108ad5:	8d 76 00             	lea    0x0(%esi),%esi
  108ad8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  108adf:	00 

00108ae0 <sys_spawn>:
 * returning NUM_IDS in each of these error cases.
 */
void sys_spawn(tf_t *tf)
{
    // TODO [Lab 5]
}
  108ae0:	c3                   	ret
  108ae1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  108ae8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  108aef:	00 

00108af0 <sys_yield>:
 * Yields to another thread/process.
 * The user level library function sys_yield (defined in user/include/syscall.h)
 * does not take any argument and does not have any return values.
 * Do not forget to set the error number as E_SUCC.
 */
void sys_yield(tf_t *tf)
  108af0:	c3                   	ret
  108af1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  108af8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  108aff:	00 

00108b00 <sys_fork>:
 * The test program is user/fork_test (elf_id 5).
 */
void sys_fork(tf_t *tf)
{
    // TODO [Lab 5] (optional)
    syscall_set_errno(tf, E_INVAL_CALLNR);
  108b00:	6a 03                	push   $0x3
  108b02:	ff 74 24 08          	push   0x8(%esp)
  108b06:	e8 b5 fc ff ff       	call   1087c0 <syscall_set_errno>
}
  108b0b:	58                   	pop    %eax
  108b0c:	5a                   	pop    %edx
  108b0d:	c3                   	ret
  108b0e:	66 90                	xchg   %ax,%ax

00108b10 <sys_produce>:
 *     CPU <cpu>: Process <pid>: Consumed <item>
 * and set the error number to E_SUCC.
 */
static unsigned int nproduced[NUM_IDS];

void sys_produce(tf_t *tf)
  108b10:	c3                   	ret
  108b11:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  108b18:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  108b1f:	00 

00108b20 <sys_consume>:
{
    // TODO [Lab 6]
}

void sys_consume(tf_t *tf)
  108b20:	c3                   	ret
  108b21:	66 90                	xchg   %ax,%ax
  108b23:	66 90                	xchg   %ax,%ax
  108b25:	66 90                	xchg   %ax,%ax
  108b27:	66 90                	xchg   %ax,%ax
  108b29:	66 90                	xchg   %ax,%ax
  108b2b:	66 90                	xchg   %ax,%ax
  108b2d:	66 90                	xchg   %ax,%ax
  108b2f:	90                   	nop

00108b30 <bbuf_init>:
    unsigned int count;  // number of items in the buffer
} bbuf;

void bbuf_init(void)
{
    spinlock_init(&bbuf.lock);
  108b30:	68 00 e0 e1 00       	push   $0xe1e000
  108b35:	e8 d6 d4 ff ff       	call   106010 <spinlock_init>
    bbuf.head = 0;
    bbuf.count = 0;
}
  108b3a:	58                   	pop    %eax
    bbuf.head = 0;
  108b3b:	c7 05 30 e0 e1 00 00 	movl   $0x0,0xe1e030
  108b42:	00 00 00 
    bbuf.count = 0;
  108b45:	c7 05 34 e0 e1 00 00 	movl   $0x0,0xe1e034
  108b4c:	00 00 00 
}
  108b4f:	c3                   	ret

00108b50 <bbuf_put>:
 * a different one for "not full" and for "not empty".
 */
void bbuf_put(unsigned int item)
{
    // TODO [Lab 6]
}
  108b50:	c3                   	ret
  108b51:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  108b58:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  108b5f:	00 

00108b60 <bbuf_get>:
    unsigned int item = 0;

    // TODO [Lab 6]

    return item;
}
  108b60:	31 c0                	xor    %eax,%eax
  108b62:	c3                   	ret
  108b63:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  108b68:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  108b6f:	00 

00108b70 <bbuf_count>:

unsigned int bbuf_count(void)
{
    return bbuf.count;
}
  108b70:	a1 34 e0 e1 00       	mov    0xe1e034,%eax
  108b75:	c3                   	ret
  108b76:	66 90                	xchg   %ax,%ax
  108b78:	66 90                	xchg   %ax,%ax
  108b7a:	66 90                	xchg   %ax,%ax
  108b7c:	66 90                	xchg   %ax,%ax
  108b7e:	66 90                	xchg   %ax,%ax

00108b80 <consumer_thread>:

static volatile unsigned int got_item, got_flag, put_flag;

static void consumer_thread(void)
{
    got_item = bbuf_get();
  108b80:	e8 db ff ff ff       	call   108b60 <bbuf_get>
  108b85:	a3 40 e0 e1 00       	mov    %eax,0xe1e040
    got_flag = 1;
  108b8a:	c7 05 3c e0 e1 00 01 	movl   $0x1,0xe1e03c
  108b91:	00 00 00 
  108b94:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  108b98:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  108b9f:	00 
    while (1)
        thread_yield();
  108ba0:	e8 eb f7 ff ff       	call   108390 <thread_yield>
    while (1)
  108ba5:	eb f9                	jmp    108ba0 <consumer_thread+0x20>
  108ba7:	90                   	nop
  108ba8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  108baf:	00 

00108bb0 <producer_thread>:
}

static void producer_thread(void)
{
    bbuf_put(999);
  108bb0:	68 e7 03 00 00       	push   $0x3e7
  108bb5:	e8 96 ff ff ff       	call   108b50 <bbuf_put>
    put_flag = 1;
  108bba:	58                   	pop    %eax
  108bbb:	c7 05 38 e0 e1 00 01 	movl   $0x1,0xe1e038
  108bc2:	00 00 00 
  108bc5:	8d 76 00             	lea    0x0(%esi),%esi
  108bc8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  108bcf:	00 
    while (1)
        thread_yield();
  108bd0:	e8 bb f7 ff ff       	call   108390 <thread_yield>
    while (1)
  108bd5:	eb f9                	jmp    108bd0 <producer_thread+0x20>
  108bd7:	90                   	nop
  108bd8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  108bdf:	00 

00108be0 <TSyscall_test1>:
{
  108be0:	53                   	push   %ebx
  108be1:	83 ec 44             	sub    $0x44,%esp
    memzero(tf, sizeof(*tf));
  108be4:	6a 44                	push   $0x44
  108be6:	8d 5c 24 04          	lea    0x4(%esp),%ebx
  108bea:	53                   	push   %ebx
  108beb:	e8 40 ba ff ff       	call   104630 <memzero>
    tf->regs.eax = SYS_spawn;
  108bf0:	c7 44 24 24 01 00 00 	movl   $0x1,0x24(%esp)
  108bf7:	00 
    tf->regs.ebx = elf_id;
  108bf8:	c7 44 24 18 63 00 00 	movl   $0x63,0x18(%esp)
  108bff:	00 
    tf->regs.ecx = quota;
  108c00:	c7 44 24 20 64 00 00 	movl   $0x64,0x20(%esp)
  108c07:	00 
    sys_spawn(tf);
  108c08:	53                   	push   %ebx
  108c09:	e8 d2 fe ff ff       	call   108ae0 <sys_spawn>
    if (tf.regs.eax != E_INVAL_PID || tf.regs.ebx != NUM_IDS) {
  108c0e:	8b 44 24 28          	mov    0x28(%esp),%eax
  108c12:	8b 54 24 1c          	mov    0x1c(%esp),%edx
  108c16:	89 dc                	mov    %ebx,%esp
  108c18:	83 f8 05             	cmp    $0x5,%eax
  108c1b:	75 05                	jne    108c22 <TSyscall_test1+0x42>
  108c1d:	83 fa 40             	cmp    $0x40,%edx
  108c20:	74 1e                	je     108c40 <TSyscall_test1+0x60>
        dprintf("test 1.1 failed: invalid elf_id: (errno %d != %d || pid %d != %d)\n",
  108c22:	6a 40                	push   $0x40
  108c24:	52                   	push   %edx
  108c25:	6a 05                	push   $0x5
  108c27:	50                   	push   %eax
  108c28:	68 18 da 10 00       	push   $0x10da18
  108c2d:	e8 7e be ff ff       	call   104ab0 <dprintf>
        return 1;
  108c32:	83 c4 14             	add    $0x14,%esp
  108c35:	b8 01 00 00 00       	mov    $0x1,%eax
}
  108c3a:	83 c4 44             	add    $0x44,%esp
  108c3d:	5b                   	pop    %ebx
  108c3e:	c3                   	ret
  108c3f:	90                   	nop
    memzero(tf, sizeof(*tf));
  108c40:	6a 44                	push   $0x44
  108c42:	53                   	push   %ebx
  108c43:	e8 e8 b9 ff ff       	call   104630 <memzero>
    tf->regs.eax = SYS_spawn;
  108c48:	c7 44 24 24 01 00 00 	movl   $0x1,0x24(%esp)
  108c4f:	00 
    tf->regs.ebx = elf_id;
  108c50:	c7 44 24 18 01 00 00 	movl   $0x1,0x18(%esp)
  108c57:	00 
    tf->regs.ecx = quota;
  108c58:	c7 44 24 20 00 e1 f5 	movl   $0x5f5e100,0x20(%esp)
  108c5f:	05 
    sys_spawn(tf);
  108c60:	53                   	push   %ebx
  108c61:	e8 7a fe ff ff       	call   108ae0 <sys_spawn>
    if (tf.regs.eax != E_EXCEEDS_QUOTA || tf.regs.ebx != NUM_IDS) {
  108c66:	8b 44 24 28          	mov    0x28(%esp),%eax
  108c6a:	8b 54 24 1c          	mov    0x1c(%esp),%edx
  108c6e:	83 c4 0c             	add    $0xc,%esp
  108c71:	83 f8 17             	cmp    $0x17,%eax
  108c74:	75 05                	jne    108c7b <TSyscall_test1+0x9b>
  108c76:	83 fa 40             	cmp    $0x40,%edx
  108c79:	74 15                	je     108c90 <TSyscall_test1+0xb0>
        dprintf("test 1.2 failed: quota too large: (errno %d != %d || pid %d != %d)\n",
  108c7b:	6a 40                	push   $0x40
  108c7d:	52                   	push   %edx
  108c7e:	6a 17                	push   $0x17
  108c80:	50                   	push   %eax
  108c81:	68 5c da 10 00       	push   $0x10da5c
  108c86:	e8 25 be ff ff       	call   104ab0 <dprintf>
        return 1;
  108c8b:	83 c4 14             	add    $0x14,%esp
  108c8e:	eb a5                	jmp    108c35 <TSyscall_test1+0x55>
    dprintf("test 1 passed.\n");
  108c90:	68 cd c3 10 00       	push   $0x10c3cd
  108c95:	e8 16 be ff ff       	call   104ab0 <dprintf>
    return 0;
  108c9a:	58                   	pop    %eax
  108c9b:	31 c0                	xor    %eax,%eax
  108c9d:	eb 9b                	jmp    108c3a <TSyscall_test1+0x5a>
  108c9f:	90                   	nop

00108ca0 <TSyscall_test2>:
{
  108ca0:	53                   	push   %ebx
  108ca1:	83 ec 44             	sub    $0x44,%esp
    memzero(tf, sizeof(*tf));
  108ca4:	6a 44                	push   $0x44
  108ca6:	8d 5c 24 04          	lea    0x4(%esp),%ebx
  108caa:	53                   	push   %ebx
  108cab:	e8 80 b9 ff ff       	call   104630 <memzero>
    tf->regs.eax = SYS_spawn;
  108cb0:	c7 44 24 24 01 00 00 	movl   $0x1,0x24(%esp)
  108cb7:	00 
    tf->regs.ebx = elf_id;
  108cb8:	c7 44 24 18 01 00 00 	movl   $0x1,0x18(%esp)
  108cbf:	00 
    tf->regs.ecx = quota;
  108cc0:	c7 44 24 20 64 00 00 	movl   $0x64,0x20(%esp)
  108cc7:	00 
    sys_spawn(tf);
  108cc8:	53                   	push   %ebx
  108cc9:	e8 12 fe ff ff       	call   108ae0 <sys_spawn>
    if (tf.regs.eax != E_SUCC || pid == 0 || pid >= NUM_IDS) {
  108cce:	8b 44 24 28          	mov    0x28(%esp),%eax
    pid = tf.regs.ebx;
  108cd2:	8b 5c 24 1c          	mov    0x1c(%esp),%ebx
    if (tf.regs.eax != E_SUCC || pid == 0 || pid >= NUM_IDS) {
  108cd6:	83 c4 0c             	add    $0xc,%esp
  108cd9:	85 c0                	test   %eax,%eax
  108cdb:	75 08                	jne    108ce5 <TSyscall_test2+0x45>
  108cdd:	8d 53 ff             	lea    -0x1(%ebx),%edx
  108ce0:	83 fa 3e             	cmp    $0x3e,%edx
  108ce3:	76 1b                	jbe    108d00 <TSyscall_test2+0x60>
        dprintf("test 2.1 failed: spawn ping: (errno %d != %d || pid = %d)\n",
  108ce5:	53                   	push   %ebx
  108ce6:	6a 00                	push   $0x0
  108ce8:	50                   	push   %eax
  108ce9:	68 a0 da 10 00       	push   $0x10daa0
  108cee:	e8 bd bd ff ff       	call   104ab0 <dprintf>
        return 1;
  108cf3:	83 c4 10             	add    $0x10,%esp
}
  108cf6:	83 c4 44             	add    $0x44,%esp
        return 1;
  108cf9:	b8 01 00 00 00       	mov    $0x1,%eax
}
  108cfe:	5b                   	pop    %ebx
  108cff:	c3                   	ret
    if (tcb_get_state(pid) != TSTATE_READY) {
  108d00:	53                   	push   %ebx
  108d01:	e8 ca ef ff ff       	call   107cd0 <tcb_get_state>
  108d06:	5a                   	pop    %edx
  108d07:	85 c0                	test   %eax,%eax
  108d09:	75 15                	jne    108d20 <TSyscall_test2+0x80>
    dprintf("test 2 passed.\n");
  108d0b:	68 dd c3 10 00       	push   $0x10c3dd
  108d10:	e8 9b bd ff ff       	call   104ab0 <dprintf>
    return 0;
  108d15:	58                   	pop    %eax
  108d16:	31 c0                	xor    %eax,%eax
}
  108d18:	83 c4 44             	add    $0x44,%esp
  108d1b:	5b                   	pop    %ebx
  108d1c:	c3                   	ret
  108d1d:	8d 76 00             	lea    0x0(%esi),%esi
        dprintf("test 2.2 failed: new process is not ready: (%d != %d)\n",
  108d20:	53                   	push   %ebx
  108d21:	e8 aa ef ff ff       	call   107cd0 <tcb_get_state>
  108d26:	6a 00                	push   $0x0
  108d28:	50                   	push   %eax
  108d29:	68 dc da 10 00       	push   $0x10dadc
  108d2e:	e8 7d bd ff ff       	call   104ab0 <dprintf>
        return 1;
  108d33:	83 c4 10             	add    $0x10,%esp
  108d36:	eb be                	jmp    108cf6 <TSyscall_test2+0x56>
  108d38:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  108d3f:	00 

00108d40 <test_TSyscall>:
{
  108d40:	53                   	push   %ebx
    return TSyscall_test1() + TSyscall_test2();
  108d41:	e8 9a fe ff ff       	call   108be0 <TSyscall_test1>
  108d46:	89 c3                	mov    %eax,%ebx
  108d48:	e8 53 ff ff ff       	call   108ca0 <TSyscall_test2>
  108d4d:	01 d8                	add    %ebx,%eax
}
  108d4f:	5b                   	pop    %ebx
  108d50:	c3                   	ret
  108d51:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  108d58:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  108d5f:	00 

00108d60 <BBuffer_test1>:
}

int BBuffer_test1()
{
  108d60:	53                   	push   %ebx
    unsigned int i, item;

    if (bbuf_count() != 0) {
  108d61:	e8 0a fe ff ff       	call   108b70 <bbuf_count>
  108d66:	85 c0                	test   %eax,%eax
  108d68:	75 76                	jne    108de0 <BBuffer_test1+0x80>
        dprintf("test 1.1 failed: buffer not empty at start (%d)\n", bbuf_count());
        return 1;
    }
    for (i = 1; i <= 3; i++)
        bbuf_put(i);
  108d6a:	6a 01                	push   $0x1
    if (bbuf_count() != 3) {
        dprintf("test 1.2 failed: (count %d != 3)\n", bbuf_count());
        return 1;
    }
    for (i = 1; i <= 3; i++) {
  108d6c:	bb 01 00 00 00       	mov    $0x1,%ebx
        bbuf_put(i);
  108d71:	e8 da fd ff ff       	call   108b50 <bbuf_put>
  108d76:	6a 02                	push   $0x2
  108d78:	e8 d3 fd ff ff       	call   108b50 <bbuf_put>
  108d7d:	6a 03                	push   $0x3
  108d7f:	e8 cc fd ff ff       	call   108b50 <bbuf_put>
    if (bbuf_count() != 3) {
  108d84:	e8 e7 fd ff ff       	call   108b70 <bbuf_count>
  108d89:	83 c4 0c             	add    $0xc,%esp
  108d8c:	83 f8 03             	cmp    $0x3,%eax
  108d8f:	75 2f                	jne    108dc0 <BBuffer_test1+0x60>
        if ((item = bbuf_get()) != i) {
  108d91:	e8 ca fd ff ff       	call   108b60 <bbuf_get>
  108d96:	39 c3                	cmp    %eax,%ebx
  108d98:	75 76                	jne    108e10 <BBuffer_test1+0xb0>
    for (i = 1; i <= 3; i++) {
  108d9a:	83 c3 01             	add    $0x1,%ebx
  108d9d:	83 fb 04             	cmp    $0x4,%ebx
  108da0:	75 ef                	jne    108d91 <BBuffer_test1+0x31>
            dprintf("test 1.3 failed: not FIFO (got %d, expected %d)\n", item, i);
            return 1;
        }
    }
    if (bbuf_count() != 0) {
  108da2:	e8 c9 fd ff ff       	call   108b70 <bbuf_count>
  108da7:	85 c0                	test   %eax,%eax
  108da9:	75 4d                	jne    108df8 <BBuffer_test1+0x98>
        dprintf("test 1.4 failed: (count %d != 0)\n", bbuf_count());
        return 1;
    }
    dprintf("test 1 passed.\n");
  108dab:	68 cd c3 10 00       	push   $0x10c3cd
  108db0:	e8 fb bc ff ff       	call   104ab0 <dprintf>
    return 0;
  108db5:	58                   	pop    %eax
  108db6:	31 c0                	xor    %eax,%eax
}
  108db8:	5b                   	pop    %ebx
  108db9:	c3                   	ret
  108dba:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
        dprintf("test 1.2 failed: (count %d != 3)\n", bbuf_count());
  108dc0:	e8 ab fd ff ff       	call   108b70 <bbuf_count>
  108dc5:	50                   	push   %eax
  108dc6:	68 48 db 10 00       	push   $0x10db48
  108dcb:	e8 e0 bc ff ff       	call   104ab0 <dprintf>
        return 1;
  108dd0:	5b                   	pop    %ebx
  108dd1:	58                   	pop    %eax
        return 1;
  108dd2:	b8 01 00 00 00       	mov    $0x1,%eax
}
  108dd7:	5b                   	pop    %ebx
  108dd8:	c3                   	ret
  108dd9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        dprintf("test 1.1 failed: buffer not empty at start (%d)\n", bbuf_count());
  108de0:	e8 8b fd ff ff       	call   108b70 <bbuf_count>
  108de5:	50                   	push   %eax
  108de6:	68 14 db 10 00       	push   $0x10db14
  108deb:	e8 c0 bc ff ff       	call   104ab0 <dprintf>
        return 1;
  108df0:	58                   	pop    %eax
  108df1:	5a                   	pop    %edx
  108df2:	eb de                	jmp    108dd2 <BBuffer_test1+0x72>
  108df4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        dprintf("test 1.4 failed: (count %d != 0)\n", bbuf_count());
  108df8:	e8 73 fd ff ff       	call   108b70 <bbuf_count>
  108dfd:	50                   	push   %eax
  108dfe:	68 a0 db 10 00       	push   $0x10dba0
  108e03:	e8 a8 bc ff ff       	call   104ab0 <dprintf>
        return 1;
  108e08:	5a                   	pop    %edx
  108e09:	59                   	pop    %ecx
  108e0a:	eb c6                	jmp    108dd2 <BBuffer_test1+0x72>
  108e0c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
            dprintf("test 1.3 failed: not FIFO (got %d, expected %d)\n", item, i);
  108e10:	53                   	push   %ebx
  108e11:	50                   	push   %eax
  108e12:	68 6c db 10 00       	push   $0x10db6c
  108e17:	e8 94 bc ff ff       	call   104ab0 <dprintf>
            return 1;
  108e1c:	83 c4 0c             	add    $0xc,%esp
  108e1f:	eb b1                	jmp    108dd2 <BBuffer_test1+0x72>
  108e21:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  108e28:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  108e2f:	00 

00108e30 <BBuffer_test2>:

int BBuffer_test2()
{
  108e30:	53                   	push   %ebx
    unsigned int pid = thread_spawn(entry, 0, 100);
  108e31:	6a 64                	push   $0x64
  108e33:	6a 00                	push   $0x0
  108e35:	68 80 8b 10 00       	push   $0x108b80
  108e3a:	e8 31 f5 ff ff       	call   108370 <thread_spawn>
  108e3f:	89 c3                	mov    %eax,%ebx
    seg_init_proc(get_pcpu_idx(), pid);  // set up its kernel stack header
  108e41:	e8 1a d5 ff ff       	call   106360 <get_pcpu_idx>
  108e46:	53                   	push   %ebx
  108e47:	50                   	push   %eax
  108e48:	e8 23 c4 ff ff       	call   105270 <seg_init_proc>
    unsigned int pid = spawn_kthread(consumer_thread);

    thread_yield();  // the consumer runs and must block on the empty buffer
  108e4d:	e8 3e f5 ff ff       	call   108390 <thread_yield>
    if (got_flag != 0 || tcb_get_state(pid) != TSTATE_SLEEP) {
  108e52:	8b 0d 3c e0 e1 00    	mov    0xe1e03c,%ecx
  108e58:	83 c4 14             	add    $0x14,%esp
  108e5b:	85 c9                	test   %ecx,%ecx
  108e5d:	75 0c                	jne    108e6b <BBuffer_test2+0x3b>
  108e5f:	53                   	push   %ebx
  108e60:	e8 6b ee ff ff       	call   107cd0 <tcb_get_state>
  108e65:	5a                   	pop    %edx
  108e66:	83 f8 02             	cmp    $0x2,%eax
  108e69:	74 25                	je     108e90 <BBuffer_test2+0x60>
        dprintf("test 2.1 failed: consumer did not sleep on an empty buffer (state %d)\n",
  108e6b:	53                   	push   %ebx
  108e6c:	e8 5f ee ff ff       	call   107cd0 <tcb_get_state>
  108e71:	50                   	push   %eax
  108e72:	68 c4 db 10 00       	push   $0x10dbc4
  108e77:	e8 34 bc ff ff       	call   104ab0 <dprintf>
                tcb_get_state(pid));
        return 1;
  108e7c:	83 c4 0c             	add    $0xc,%esp
  108e7f:	b8 01 00 00 00       	mov    $0x1,%eax
                got_flag, got_item, bbuf_count());
        return 1;
    }
    dprintf("test 2 passed.\n");
    return 0;
}
  108e84:	5b                   	pop    %ebx
  108e85:	c3                   	ret
  108e86:	66 90                	xchg   %ax,%ax
  108e88:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  108e8f:	00 
    bbuf_put(42);
  108e90:	6a 2a                	push   $0x2a
  108e92:	e8 b9 fc ff ff       	call   108b50 <bbuf_put>
    if (tcb_get_state(pid) != TSTATE_READY) {
  108e97:	53                   	push   %ebx
  108e98:	e8 33 ee ff ff       	call   107cd0 <tcb_get_state>
  108e9d:	5a                   	pop    %edx
  108e9e:	59                   	pop    %ecx
  108e9f:	85 c0                	test   %eax,%eax
  108ea1:	75 3d                	jne    108ee0 <BBuffer_test2+0xb0>
    thread_yield();  // the consumer takes the item
  108ea3:	e8 e8 f4 ff ff       	call   108390 <thread_yield>
    if (got_flag != 1 || got_item != 42 || bbuf_count() != 0) {
  108ea8:	83 3d 3c e0 e1 00 01 	cmpl   $0x1,0xe1e03c
  108eaf:	75 09                	jne    108eba <BBuffer_test2+0x8a>
  108eb1:	83 3d 40 e0 e1 00 2a 	cmpl   $0x2a,0xe1e040
  108eb8:	74 46                	je     108f00 <BBuffer_test2+0xd0>
        dprintf("test 2.3 failed: (flag %d, item %d != 42, count %d)\n",
  108eba:	e8 b1 fc ff ff       	call   108b70 <bbuf_count>
  108ebf:	89 c2                	mov    %eax,%edx
  108ec1:	a1 40 e0 e1 00       	mov    0xe1e040,%eax
  108ec6:	52                   	push   %edx
  108ec7:	50                   	push   %eax
  108ec8:	ff 35 3c e0 e1 00    	push   0xe1e03c
  108ece:	68 50 dc 10 00       	push   $0x10dc50
  108ed3:	e8 d8 bb ff ff       	call   104ab0 <dprintf>
        return 1;
  108ed8:	83 c4 10             	add    $0x10,%esp
  108edb:	eb a2                	jmp    108e7f <BBuffer_test2+0x4f>
  108edd:	8d 76 00             	lea    0x0(%esi),%esi
        dprintf("test 2.2 failed: bbuf_put did not wake up the consumer (state %d)\n",
  108ee0:	53                   	push   %ebx
  108ee1:	e8 ea ed ff ff       	call   107cd0 <tcb_get_state>
  108ee6:	50                   	push   %eax
  108ee7:	68 0c dc 10 00       	push   $0x10dc0c
  108eec:	e8 bf bb ff ff       	call   104ab0 <dprintf>
        return 1;
  108ef1:	83 c4 0c             	add    $0xc,%esp
  108ef4:	eb 89                	jmp    108e7f <BBuffer_test2+0x4f>
  108ef6:	66 90                	xchg   %ax,%ax
  108ef8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  108eff:	00 
    if (got_flag != 1 || got_item != 42 || bbuf_count() != 0) {
  108f00:	e8 6b fc ff ff       	call   108b70 <bbuf_count>
  108f05:	85 c0                	test   %eax,%eax
  108f07:	75 b1                	jne    108eba <BBuffer_test2+0x8a>
    dprintf("test 2 passed.\n");
  108f09:	68 dd c3 10 00       	push   $0x10c3dd
  108f0e:	e8 9d bb ff ff       	call   104ab0 <dprintf>
    return 0;
  108f13:	58                   	pop    %eax
  108f14:	31 c0                	xor    %eax,%eax
}
  108f16:	5b                   	pop    %ebx
  108f17:	c3                   	ret
  108f18:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  108f1f:	00 

00108f20 <BBuffer_test3>:

int BBuffer_test3()
{
  108f20:	83 ec 08             	sub    $0x8,%esp
  108f23:	89 1c 24             	mov    %ebx,(%esp)
  108f26:	bb 64 00 00 00       	mov    $0x64,%ebx
  108f2b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    unsigned int i, item, pid;

    for (i = 0; i < BBUF_SIZE; i++)
        bbuf_put(100 + i);
  108f30:	53                   	push   %ebx
    for (i = 0; i < BBUF_SIZE; i++)
  108f31:	83 c3 01             	add    $0x1,%ebx
        bbuf_put(100 + i);
  108f34:	e8 17 fc ff ff       	call   108b50 <bbuf_put>
    for (i = 0; i < BBUF_SIZE; i++)
  108f39:	58                   	pop    %eax
  108f3a:	83 fb 6e             	cmp    $0x6e,%ebx
  108f3d:	75 f1                	jne    108f30 <BBuffer_test3+0x10>
    unsigned int pid = thread_spawn(entry, 0, 100);
  108f3f:	6a 64                	push   $0x64
  108f41:	6a 00                	push   $0x0
  108f43:	68 b0 8b 10 00       	push   $0x108bb0
  108f48:	e8 23 f4 ff ff       	call   108370 <thread_spawn>
  108f4d:	89 c3                	mov    %eax,%ebx
    seg_init_proc(get_pcpu_idx(), pid);  // set up its kernel stack header
  108f4f:	e8 0c d4 ff ff       	call   106360 <get_pcpu_idx>
  108f54:	53                   	push   %ebx
  108f55:	50                   	push   %eax
  108f56:	e8 15 c3 ff ff       	call   105270 <seg_init_proc>
    pid = spawn_kthread(producer_thread);
    thread_yield();  // the producer runs and must block on the full buffer
  108f5b:	e8 30 f4 ff ff       	call   108390 <thread_yield>
    if (put_flag != 0 || tcb_get_state(pid) != TSTATE_SLEEP
  108f60:	8b 0d 38 e0 e1 00    	mov    0xe1e038,%ecx
  108f66:	83 c4 14             	add    $0x14,%esp
  108f69:	85 c9                	test   %ecx,%ecx
  108f6b:	75 0c                	jne    108f79 <BBuffer_test3+0x59>
  108f6d:	53                   	push   %ebx
  108f6e:	e8 5d ed ff ff       	call   107cd0 <tcb_get_state>
  108f73:	5a                   	pop    %edx
  108f74:	83 f8 02             	cmp    $0x2,%eax
  108f77:	74 37                	je     108fb0 <BBuffer_test3+0x90>
  108f79:	89 74 24 04          	mov    %esi,0x4(%esp)
        || bbuf_count() != BBUF_SIZE) {
        dprintf("test 3.1 failed: producer did not sleep on a full buffer (state %d, count %d)\n",
  108f7d:	e8 ee fb ff ff       	call   108b70 <bbuf_count>
  108f82:	53                   	push   %ebx
  108f83:	89 c6                	mov    %eax,%esi
  108f85:	e8 46 ed ff ff       	call   107cd0 <tcb_get_state>
  108f8a:	56                   	push   %esi
  108f8b:	50                   	push   %eax
  108f8c:	68 88 dc 10 00       	push   $0x10dc88
  108f91:	e8 1a bb ff ff       	call   104ab0 <dprintf>
                tcb_get_state(pid), bbuf_count());
        return 1;
  108f96:	83 c4 10             	add    $0x10,%esp
  108f99:	8b 74 24 04          	mov    0x4(%esp),%esi
  108f9d:	b8 01 00 00 00       	mov    $0x1,%eax
        dprintf("test 3.5 failed: (got %d != 999)\n", item);
        return 1;
    }
    dprintf("test 3 passed.\n");
    return 0;
}
  108fa2:	8b 1c 24             	mov    (%esp),%ebx
  108fa5:	83 c4 08             	add    $0x8,%esp
  108fa8:	c3                   	ret
  108fa9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        || bbuf_count() != BBUF_SIZE) {
  108fb0:	e8 bb fb ff ff       	call   108b70 <bbuf_count>
  108fb5:	83 f8 0a             	cmp    $0xa,%eax
  108fb8:	75 bf                	jne    108f79 <BBuffer_test3+0x59>
    if ((item = bbuf_get()) != 100) {
  108fba:	e8 a1 fb ff ff       	call   108b60 <bbuf_get>
  108fbf:	83 f8 64             	cmp    $0x64,%eax
  108fc2:	75 4c                	jne    109010 <BBuffer_test3+0xf0>
    thread_yield();  // the producer adds its item
  108fc4:	e8 c7 f3 ff ff       	call   108390 <thread_yield>
    if (put_flag != 1 || bbuf_count() != BBUF_SIZE) {
  108fc9:	83 3d 38 e0 e1 00 01 	cmpl   $0x1,0xe1e038
  108fd0:	75 50                	jne    109022 <BBuffer_test3+0x102>
  108fd2:	e8 99 fb ff ff       	call   108b70 <bbuf_count>
  108fd7:	83 f8 0a             	cmp    $0xa,%eax
  108fda:	75 46                	jne    109022 <BBuffer_test3+0x102>
  108fdc:	bb 65 00 00 00       	mov    $0x65,%ebx
        if ((item = bbuf_get()) != 100 + i) {
  108fe1:	e8 7a fb ff ff       	call   108b60 <bbuf_get>
  108fe6:	39 d8                	cmp    %ebx,%eax
  108fe8:	75 56                	jne    109040 <BBuffer_test3+0x120>
    for (i = 1; i < BBUF_SIZE; i++) {
  108fea:	83 c3 01             	add    $0x1,%ebx
  108fed:	83 fb 6e             	cmp    $0x6e,%ebx
  108ff0:	75 ef                	jne    108fe1 <BBuffer_test3+0xc1>
    if ((item = bbuf_get()) != 999) {
  108ff2:	e8 69 fb ff ff       	call   108b60 <bbuf_get>
  108ff7:	3d e7 03 00 00       	cmp    $0x3e7,%eax
  108ffc:	74 56                	je     109054 <BBuffer_test3+0x134>
        dprintf("test 3.5 failed: (got %d != 999)\n", item);
  108ffe:	50                   	push   %eax
  108fff:	68 60 dd 10 00       	push   $0x10dd60
  109004:	e8 a7 ba ff ff       	call   104ab0 <dprintf>
        return 1;
  109009:	5a                   	pop    %edx
  10900a:	59                   	pop    %ecx
  10900b:	eb 90                	jmp    108f9d <BBuffer_test3+0x7d>
  10900d:	8d 76 00             	lea    0x0(%esi),%esi
        dprintf("test 3.2 failed: (got %d != 100)\n", item);
  109010:	50                   	push   %eax
  109011:	68 d8 dc 10 00       	push   $0x10dcd8
  109016:	e8 95 ba ff ff       	call   104ab0 <dprintf>
        return 1;
  10901b:	5b                   	pop    %ebx
  10901c:	58                   	pop    %eax
  10901d:	e9 7b ff ff ff       	jmp    108f9d <BBuffer_test3+0x7d>
        dprintf("test 3.3 failed: producer was not woken up (flag %d, count %d)\n",
  109022:	e8 49 fb ff ff       	call   108b70 <bbuf_count>
  109027:	50                   	push   %eax
  109028:	ff 35 38 e0 e1 00    	push   0xe1e038
  10902e:	68 fc dc 10 00       	push   $0x10dcfc
  109033:	e8 78 ba ff ff       	call   104ab0 <dprintf>
        return 1;
  109038:	83 c4 0c             	add    $0xc,%esp
  10903b:	e9 5d ff ff ff       	jmp    108f9d <BBuffer_test3+0x7d>
            dprintf("test 3.4 failed: (got %d != %d)\n", item, 100 + i);
  109040:	53                   	push   %ebx
  109041:	50                   	push   %eax
  109042:	68 3c dd 10 00       	push   $0x10dd3c
  109047:	e8 64 ba ff ff       	call   104ab0 <dprintf>
            return 1;
  10904c:	83 c4 0c             	add    $0xc,%esp
  10904f:	e9 49 ff ff ff       	jmp    108f9d <BBuffer_test3+0x7d>
    dprintf("test 3 passed.\n");
  109054:	68 41 c4 10 00       	push   $0x10c441
  109059:	e8 52 ba ff ff       	call   104ab0 <dprintf>
    return 0;
  10905e:	58                   	pop    %eax
  10905f:	31 c0                	xor    %eax,%eax
  109061:	e9 3c ff ff ff       	jmp    108fa2 <BBuffer_test3+0x82>
  109066:	66 90                	xchg   %ax,%ax
  109068:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10906f:	00 

00109070 <test_BBuffer>:

int test_BBuffer()
{
    return BBuffer_test1() || BBuffer_test2() || BBuffer_test3();
  109070:	e8 eb fc ff ff       	call   108d60 <BBuffer_test1>
  109075:	85 c0                	test   %eax,%eax
  109077:	74 07                	je     109080 <test_BBuffer+0x10>
}
  109079:	c3                   	ret
  10907a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    return BBuffer_test1() || BBuffer_test2() || BBuffer_test3();
  109080:	e8 ab fd ff ff       	call   108e30 <BBuffer_test2>
  109085:	85 c0                	test   %eax,%eax
  109087:	75 f0                	jne    109079 <test_BBuffer+0x9>
  109089:	e9 92 fe ff ff       	jmp    108f20 <BBuffer_test3>
  10908e:	66 90                	xchg   %ax,%ax

00109090 <syscall_dispatch>:

#include "import.h"
#include <kern/fs/sysfile.h>

void syscall_dispatch(tf_t *tf)
{
  109090:	53                   	push   %ebx
  109091:	8b 5c 24 08          	mov    0x8(%esp),%ebx
    unsigned int nr;

    nr = syscall_get_arg1(tf);
  109095:	53                   	push   %ebx
  109096:	e8 c5 f6 ff ff       	call   108760 <syscall_get_arg1>

    switch (nr) {
  10909b:	59                   	pop    %ecx
  10909c:	83 f8 0e             	cmp    $0xe,%eax
  10909f:	0f 87 f1 00 00 00    	ja     109196 <syscall_dispatch+0x106>
        break;
    case SYS_produce:
        sys_produce(tf);
        break;
    case SYS_consume:
        sys_consume(tf);
  1090a5:	89 5c 24 08          	mov    %ebx,0x8(%esp)
    switch (nr) {
  1090a9:	ff 24 85 30 e9 10 00 	jmp    *0x10e930(,%eax,4)
        sys_fstat(tf);
        break;
    default:
        syscall_set_errno(tf, E_INVAL_CALLNR);
    }
}
  1090b0:	5b                   	pop    %ebx
        sys_produce(tf);
  1090b1:	e9 5a fa ff ff       	jmp    108b10 <sys_produce>
  1090b6:	66 90                	xchg   %ax,%ax
  1090b8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1090bf:	00 
}
  1090c0:	5b                   	pop    %ebx
        sys_consume(tf);
  1090c1:	e9 5a fa ff ff       	jmp    108b20 <sys_consume>
  1090c6:	66 90                	xchg   %ax,%ax
  1090c8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1090cf:	00 
}
  1090d0:	5b                   	pop    %ebx
        sys_puts(tf);
  1090d1:	e9 fa f8 ff ff       	jmp    1089d0 <sys_puts>
  1090d6:	66 90                	xchg   %ax,%ax
  1090d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1090df:	00 
}
  1090e0:	5b                   	pop    %ebx
        sys_spawn(tf);
  1090e1:	e9 fa f9 ff ff       	jmp    108ae0 <sys_spawn>
  1090e6:	66 90                	xchg   %ax,%ax
  1090e8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1090ef:	00 
}
  1090f0:	5b                   	pop    %ebx
        sys_yield(tf);
  1090f1:	e9 fa f9 ff ff       	jmp    108af0 <sys_yield>
  1090f6:	66 90                	xchg   %ax,%ax
  1090f8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1090ff:	00 
}
  109100:	5b                   	pop    %ebx
        sys_open(tf);
  109101:	e9 fa 26 00 00       	jmp    10b800 <sys_open>
  109106:	66 90                	xchg   %ax,%ax
  109108:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10910f:	00 
}
  109110:	5b                   	pop    %ebx
        sys_close(tf);
  109111:	e9 9a 22 00 00       	jmp    10b3b0 <sys_close>
  109116:	66 90                	xchg   %ax,%ax
  109118:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10911f:	00 
}
  109120:	5b                   	pop    %ebx
        sys_read(tf);
  109121:	e9 6a 22 00 00       	jmp    10b390 <sys_read>
  109126:	66 90                	xchg   %ax,%ax
  109128:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10912f:	00 
}
  109130:	5b                   	pop    %ebx
        sys_write(tf);
  109131:	e9 6a 22 00 00       	jmp    10b3a0 <sys_write>
  109136:	66 90                	xchg   %ax,%ax
  109138:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10913f:	00 
}
  109140:	5b                   	pop    %ebx
        sys_mkdir(tf);
  109141:	e9 1a 28 00 00       	jmp    10b960 <sys_mkdir>
  109146:	66 90                	xchg   %ax,%ax
  109148:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10914f:	00 
}
  109150:	5b                   	pop    %ebx
        sys_chdir(tf);
  109151:	e9 ca 28 00 00       	jmp    10ba20 <sys_chdir>
  109156:	66 90                	xchg   %ax,%ax
  109158:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10915f:	00 
}
  109160:	5b                   	pop    %ebx
        sys_link(tf);
  109161:	e9 6a 22 00 00       	jmp    10b3d0 <sys_link>
  109166:	66 90                	xchg   %ax,%ax
  109168:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10916f:	00 
}
  109170:	5b                   	pop    %ebx
        sys_unlink(tf);
  109171:	e9 fa 23 00 00       	jmp    10b570 <sys_unlink>
  109176:	66 90                	xchg   %ax,%ax
  109178:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10917f:	00 
}
  109180:	5b                   	pop    %ebx
        sys_fstat(tf);
  109181:	e9 3a 22 00 00       	jmp    10b3c0 <sys_fstat>
  109186:	66 90                	xchg   %ax,%ax
  109188:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10918f:	00 
}
  109190:	5b                   	pop    %ebx
        sys_fork(tf);
  109191:	e9 6a f9 ff ff       	jmp    108b00 <sys_fork>
        syscall_set_errno(tf, E_INVAL_CALLNR);
  109196:	6a 03                	push   $0x3
  109198:	53                   	push   %ebx
  109199:	e8 22 f6 ff ff       	call   1087c0 <syscall_set_errno>
  10919e:	58                   	pop    %eax
  10919f:	5a                   	pop    %edx
}
  1091a0:	5b                   	pop    %ebx
  1091a1:	c3                   	ret
  1091a2:	66 90                	xchg   %ax,%ax
  1091a4:	66 90                	xchg   %ax,%ax
  1091a6:	66 90                	xchg   %ax,%ax
  1091a8:	66 90                	xchg   %ax,%ax
  1091aa:	66 90                	xchg   %ax,%ax
  1091ac:	66 90                	xchg   %ax,%ax
  1091ae:	66 90                	xchg   %ax,%ax

001091b0 <exception_handler>:
 * All other exceptions should be routed to the default exception handler.
 */
void exception_handler(tf_t *tf)
{
    // TODO [Lab 5]
}
  1091b0:	c3                   	ret
  1091b1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  1091b8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1091bf:	00 

001091c0 <trap_dump.part.0>:
static void trap_dump(tf_t *tf)
  1091c0:	53                   	push   %ebx
  1091c1:	89 c3                	mov    %eax,%ebx
    KERN_DEBUG("trapframe at %x\n", base);
  1091c3:	50                   	push   %eax
  1091c4:	68 58 c6 10 00       	push   $0x10c658
  1091c9:	6a 18                	push   $0x18
  1091cb:	68 84 dd 10 00       	push   $0x10dd84
  1091d0:	e8 0b b6 ff ff       	call   1047e0 <debug_normal>
    KERN_DEBUG("\t%08x:\tedi:   \t\t%08x\n", &tf->regs.edi, tf->regs.edi);
  1091d5:	ff 33                	push   (%ebx)
  1091d7:	53                   	push   %ebx
  1091d8:	68 69 c6 10 00       	push   $0x10c669
  1091dd:	6a 19                	push   $0x19
  1091df:	68 84 dd 10 00       	push   $0x10dd84
  1091e4:	e8 f7 b5 ff ff       	call   1047e0 <debug_normal>
    KERN_DEBUG("\t%08x:\tesi:   \t\t%08x\n", &tf->regs.esi, tf->regs.esi);
  1091e9:	83 c4 24             	add    $0x24,%esp
  1091ec:	8d 43 04             	lea    0x4(%ebx),%eax
  1091ef:	ff 73 04             	push   0x4(%ebx)
  1091f2:	50                   	push   %eax
  1091f3:	68 7f c6 10 00       	push   $0x10c67f
  1091f8:	6a 1a                	push   $0x1a
  1091fa:	68 84 dd 10 00       	push   $0x10dd84
  1091ff:	e8 dc b5 ff ff       	call   1047e0 <debug_normal>
    KERN_DEBUG("\t%08x:\tebp:   \t\t%08x\n", &tf->regs.ebp, tf->regs.ebp);
  109204:	8d 43 08             	lea    0x8(%ebx),%eax
  109207:	ff 73 08             	push   0x8(%ebx)
  10920a:	50                   	push   %eax
  10920b:	68 95 c6 10 00       	push   $0x10c695
  109210:	6a 1b                	push   $0x1b
  109212:	68 84 dd 10 00       	push   $0x10dd84
  109217:	e8 c4 b5 ff ff       	call   1047e0 <debug_normal>
    KERN_DEBUG("\t%08x:\tesp:   \t\t%08x\n", &tf->regs.oesp, tf->regs.oesp);
  10921c:	83 c4 28             	add    $0x28,%esp
  10921f:	8d 43 0c             	lea    0xc(%ebx),%eax
  109222:	ff 73 0c             	push   0xc(%ebx)
  109225:	50                   	push   %eax
  109226:	68 ab c6 10 00       	push   $0x10c6ab
  10922b:	6a 1c                	push   $0x1c
  10922d:	68 84 dd 10 00       	push   $0x10dd84
  109232:	e8 a9 b5 ff ff       	call   1047e0 <debug_normal>
    KERN_DEBUG("\t%08x:\tebx:   \t\t%08x\n", &tf->regs.ebx, tf->regs.ebx);
  109237:	8d 43 10             	lea    0x10(%ebx),%eax
  10923a:	ff 73 10             	push   0x10(%ebx)
  10923d:	50                   	push   %eax
  10923e:	68 c1 c6 10 00       	push   $0x10c6c1
  109243:	6a 1d                	push   $0x1d
  109245:	68 84 dd 10 00       	push   $0x10dd84
  10924a:	e8 91 b5 ff ff       	call   1047e0 <debug_normal>
    KERN_DEBUG("\t%08x:\tedx:   \t\t%08x\n", &tf->regs.edx, tf->regs.edx);
  10924f:	83 c4 28             	add    $0x28,%esp
  109252:	8d 43 14             	lea    0x14(%ebx),%eax
  109255:	ff 73 14             	push   0x14(%ebx)
  109258:	50                   	push   %eax
  109259:	68 d7 c6 10 00       	push   $0x10c6d7
  10925e:	6a 1e                	push   $0x1e
  109260:	68 84 dd 10 00       	push   $0x10dd84
  109265:	e8 76 b5 ff ff       	call   1047e0 <debug_normal>
    KERN_DEBUG("\t%08x:\tecx:   \t\t%08x\n", &tf->regs.ecx, tf->regs.ecx);
  10926a:	8d 43 18             	lea    0x18(%ebx),%eax
  10926d:	ff 73 18             	push   0x18(%ebx)
  109270:	50                   	push   %eax
  109271:	68 ed c6 10 00       	push   $0x10c6ed
  109276:	6a 1f                	push   $0x1f
  109278:	68 84 dd 10 00       	push   $0x10dd84
  10927d:	e8 5e b5 ff ff       	call   1047e0 <debug_normal>
    KERN_DEBUG("\t%08x:\teax:   \t\t%08x\n", &tf->regs.eax, tf->regs.eax);
  109282:	83 c4 28             	add    $0x28,%esp
  109285:	8d 43 1c             	lea    0x1c(%ebx),%eax
  109288:	ff 73 1c             	push   0x1c(%ebx)
  10928b:	50                   	push   %eax
  10928c:	68 03 c7 10 00       	push   $0x10c703
  109291:	6a 20                	push   $0x20
  109293:	68 84 dd 10 00       	push   $0x10dd84
  109298:	e8 43 b5 ff ff       	call   1047e0 <debug_normal>
    KERN_DEBUG("\t%08x:\tes:    \t\t%08x\n", &tf->es, tf->es);
  10929d:	0f b7 43 20          	movzwl 0x20(%ebx),%eax
  1092a1:	50                   	push   %eax
  1092a2:	8d 43 20             	lea    0x20(%ebx),%eax
  1092a5:	50                   	push   %eax
  1092a6:	68 19 c7 10 00       	push   $0x10c719
  1092ab:	6a 21                	push   $0x21
  1092ad:	68 84 dd 10 00       	push   $0x10dd84
  1092b2:	e8 29 b5 ff ff       	call   1047e0 <debug_normal>
    KERN_DEBUG("\t%08x:\tds:    \t\t%08x\n", &tf->ds, tf->ds);
  1092b7:	0f b7 43 24          	movzwl 0x24(%ebx),%eax
  1092bb:	83 c4 28             	add    $0x28,%esp
  1092be:	50                   	push   %eax
  1092bf:	8d 43 24             	lea    0x24(%ebx),%eax
  1092c2:	50                   	push   %eax
  1092c3:	68 2f c7 10 00       	push   $0x10c72f
  1092c8:	6a 22                	push   $0x22
  1092ca:	68 84 dd 10 00       	push   $0x10dd84
  1092cf:	e8 0c b5 ff ff       	call   1047e0 <debug_normal>
    KERN_DEBUG("\t%08x:\ttrapno:\t\t%08x\n", &tf->trapno, tf->trapno);
  1092d4:	8d 43 28             	lea    0x28(%ebx),%eax
  1092d7:	ff 73 28             	push   0x28(%ebx)
  1092da:	50                   	push   %eax
  1092db:	68 45 c7 10 00       	push   $0x10c745
  1092e0:	6a 23                	push   $0x23
  1092e2:	68 84 dd 10 00       	push   $0x10dd84
  1092e7:	e8 f4 b4 ff ff       	call   1047e0 <debug_normal>
    KERN_DEBUG("\t%08x:\terr:   \t\t%08x\n", &tf->err, tf->err);
  1092ec:	83 c4 28             	add    $0x28,%esp
  1092ef:	8d 43 2c             	lea    0x2c(%ebx),%eax
  1092f2:	ff 73 2c             	push   0x2c(%ebx)
  1092f5:	50                   	push   %eax
  1092f6:	68 5b c7 10 00       	push   $0x10c75b
  1092fb:	6a 24                	push   $0x24
  1092fd:	68 84 dd 10 00       	push   $0x10dd84
  109302:	e8 d9 b4 ff ff       	call   1047e0 <debug_normal>
    KERN_DEBUG("\t%08x:\teip:   \t\t%08x\n", &tf->eip, tf->eip);
  109307:	8d 43 30             	lea    0x30(%ebx),%eax
  10930a:	ff 73 30             	push   0x30(%ebx)
  10930d:	50                   	push   %eax
  10930e:	68 71 c7 10 00       	push   $0x10c771
  109313:	6a 25                	push   $0x25
  109315:	68 84 dd 10 00       	push   $0x10dd84
  10931a:	e8 c1 b4 ff ff       	call   1047e0 <debug_normal>
    KERN_DEBUG("\t%08x:\tcs:    \t\t%08x\n", &tf->cs, tf->cs);
  10931f:	0f b7 43 34          	movzwl 0x34(%ebx),%eax
  109323:	83 c4 28             	add    $0x28,%esp
  109326:	50                   	push   %eax
  109327:	8d 43 34             	lea    0x34(%ebx),%eax
  10932a:	50                   	push   %eax
  10932b:	68 87 c7 10 00       	push   $0x10c787
  109330:	6a 26                	push   $0x26
  109332:	68 84 dd 10 00       	push   $0x10dd84
  109337:	e8 a4 b4 ff ff       	call   1047e0 <debug_normal>
    KERN_DEBUG("\t%08x:\teflags:\t\t%08x\n", &tf->eflags, tf->eflags);
  10933c:	8d 43 38             	lea    0x38(%ebx),%eax
  10933f:	ff 73 38             	push   0x38(%ebx)
  109342:	50                   	push   %eax
  109343:	68 9d c7 10 00       	push   $0x10c79d
  109348:	6a 27                	push   $0x27
  10934a:	68 84 dd 10 00       	push   $0x10dd84
  10934f:	e8 8c b4 ff ff       	call   1047e0 <debug_normal>
    KERN_DEBUG("\t%08x:\tesp:   \t\t%08x\n", &tf->esp, tf->esp);
  109354:	83 c4 28             	add    $0x28,%esp
  109357:	8d 43 3c             	lea    0x3c(%ebx),%eax
  10935a:	ff 73 3c             	push   0x3c(%ebx)
  10935d:	50                   	push   %eax
    KERN_DEBUG("\t%08x:\tss:    \t\t%08x\n", &tf->ss, tf->ss);
  10935e:	83 c3 40             	add    $0x40,%ebx
    KERN_DEBUG("\t%08x:\tesp:   \t\t%08x\n", &tf->esp, tf->esp);
  109361:	68 ab c6 10 00       	push   $0x10c6ab
  109366:	6a 28                	push   $0x28
  109368:	68 84 dd 10 00       	push   $0x10dd84
  10936d:	e8 6e b4 ff ff       	call   1047e0 <debug_normal>
    KERN_DEBUG("\t%08x:\tss:    \t\t%08x\n", &tf->ss, tf->ss);
  109372:	0f b7 03             	movzwl (%ebx),%eax
  109375:	50                   	push   %eax
  109376:	53                   	push   %ebx
  109377:	68 b3 c7 10 00       	push   $0x10c7b3
  10937c:	6a 29                	push   $0x29
  10937e:	68 84 dd 10 00       	push   $0x10dd84
  109383:	e8 58 b4 ff ff       	call   1047e0 <debug_normal>
  109388:	83 c4 28             	add    $0x28,%esp
}
  10938b:	5b                   	pop    %ebx
  10938c:	c3                   	ret
  10938d:	8d 76 00             	lea    0x0(%esi),%esi

00109390 <interrupt_handler>:

/**
 * Any interrupt request other than the spurious or timer should be
 * routed to the default interrupt handler.
 */
void interrupt_handler(tf_t *tf)
  109390:	c3                   	ret
  109391:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  109398:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10939f:	00 

001093a0 <default_exception_handler>:
{
  1093a0:	53                   	push   %ebx
  1093a1:	8b 5c 24 08          	mov    0x8(%esp),%ebx
    cur_pid = get_curid();
  1093a5:	e8 16 ef ff ff       	call   1082c0 <get_curid>
    if (tf == NULL)
  1093aa:	85 db                	test   %ebx,%ebx
  1093ac:	74 07                	je     1093b5 <default_exception_handler+0x15>
    uintptr_t base = (uintptr_t) tf;
  1093ae:	89 d8                	mov    %ebx,%eax
  1093b0:	e8 0b fe ff ff       	call   1091c0 <trap_dump.part.0>
    KERN_PANIC("Trap %d @ 0x%08x.\n", tf->trapno, tf->eip);
  1093b5:	ff 73 30             	push   0x30(%ebx)
  1093b8:	ff 73 28             	push   0x28(%ebx)
  1093bb:	68 c9 c7 10 00       	push   $0x10c7c9
  1093c0:	6a 33                	push   $0x33
  1093c2:	68 84 dd 10 00       	push   $0x10dd84
  1093c7:	e8 64 b4 ff ff       	call   104830 <debug_panic>
}
  1093cc:	83 c4 14             	add    $0x14,%esp
  1093cf:	5b                   	pop    %ebx
  1093d0:	c3                   	ret
  1093d1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  1093d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1093df:	00 

001093e0 <pgflt_handler>:
{
  1093e0:	57                   	push   %edi
  1093e1:	56                   	push   %esi
  1093e2:	53                   	push   %ebx
    cur_pid = get_curid();
  1093e3:	e8 d8 ee ff ff       	call   1082c0 <get_curid>
  1093e8:	89 c6                	mov    %eax,%esi
    errno = tf->err;
  1093ea:	8b 44 24 10          	mov    0x10(%esp),%eax
  1093ee:	8b 78 2c             	mov    0x2c(%eax),%edi
    fault_va = rcr2();
  1093f1:	e8 3a c2 ff ff       	call   105630 <rcr2>
  1093f6:	89 c3                	mov    %eax,%ebx
    if ((errno & 0x3) == 0x3) {
  1093f8:	89 f8                	mov    %edi,%eax
  1093fa:	f7 d0                	not    %eax
  1093fc:	a8 03                	test   $0x3,%al
  1093fe:	74 20                	je     109420 <pgflt_handler+0x40>
    if (errno & PFE_PR) {
  109400:	f7 c7 01 00 00 00    	test   $0x1,%edi
  109406:	75 26                	jne    10942e <pgflt_handler+0x4e>
    if (alloc_page(cur_pid, fault_va, PTE_W | PTE_U | PTE_P) == MagicNumber) {
  109408:	6a 07                	push   $0x7
  10940a:	53                   	push   %ebx
  10940b:	56                   	push   %esi
  10940c:	e8 2f e6 ff ff       	call   107a40 <alloc_page>
  109411:	83 c4 0c             	add    $0xc,%esp
  109414:	3d 01 00 10 00       	cmp    $0x100001,%eax
  109419:	74 55                	je     109470 <pgflt_handler+0x90>
}
  10941b:	5b                   	pop    %ebx
  10941c:	5e                   	pop    %esi
  10941d:	5f                   	pop    %edi
  10941e:	c3                   	ret
  10941f:	90                   	nop
        pte_entry = get_ptbl_entry_by_va(cur_pid, fault_va);
  109420:	53                   	push   %ebx
  109421:	56                   	push   %esi
  109422:	e8 a9 df ff ff       	call   1073d0 <get_ptbl_entry_by_va>
        if (pte_entry & PTE_COW) {
  109427:	5a                   	pop    %edx
  109428:	59                   	pop    %ecx
  109429:	f6 c4 08             	test   $0x8,%ah
  10942c:	74 2a                	je     109458 <pgflt_handler+0x78>
    uintptr_t base = (uintptr_t) tf;
  10942e:	8b 44 24 10          	mov    0x10(%esp),%eax
  109432:	e8 89 fd ff ff       	call   1091c0 <trap_dump.part.0>
        KERN_PANIC("Permission denied: va = 0x%08x, errno = 0x%08x.\n",
  109437:	57                   	push   %edi
  109438:	53                   	push   %ebx
  109439:	68 d0 dd 10 00       	push   $0x10ddd0
  10943e:	6a 54                	push   $0x54
  109440:	68 84 dd 10 00       	push   $0x10dd84
  109445:	e8 e6 b3 ff ff       	call   104830 <debug_panic>
        return;
  10944a:	83 c4 14             	add    $0x14,%esp
}
  10944d:	5b                   	pop    %ebx
  10944e:	5e                   	pop    %esi
  10944f:	5f                   	pop    %edi
  109450:	c3                   	ret
  109451:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
            KERN_PANIC("Writing to read-only page: va = %p\n", fault_va);
  109458:	53                   	push   %ebx
  109459:	68 ac dd 10 00       	push   $0x10ddac
  10945e:	6a 4a                	push   $0x4a
  109460:	68 84 dd 10 00       	push   $0x10dd84
  109465:	e8 c6 b3 ff ff       	call   104830 <debug_panic>
  10946a:	83 c4 10             	add    $0x10,%esp
  10946d:	eb bf                	jmp    10942e <pgflt_handler+0x4e>
  10946f:	90                   	nop
        KERN_PANIC("Page allocation failed: va = 0x%08x, errno = 0x%08x.\n",
  109470:	57                   	push   %edi
  109471:	53                   	push   %ebx
  109472:	68 04 de 10 00       	push   $0x10de04
  109477:	6a 5a                	push   $0x5a
  109479:	68 84 dd 10 00       	push   $0x10dd84
  10947e:	e8 ad b3 ff ff       	call   104830 <debug_panic>
  109483:	83 c4 14             	add    $0x14,%esp
}
  109486:	5b                   	pop    %ebx
  109487:	5e                   	pop    %esi
  109488:	5f                   	pop    %edi
  109489:	c3                   	ret
  10948a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

00109490 <trap>:
}

unsigned int last_active[NUM_CPUS];

void trap(tf_t *tf)
{
  109490:	55                   	push   %ebp
  109491:	57                   	push   %edi
  109492:	56                   	push   %esi
  109493:	53                   	push   %ebx
  109494:	8b 5c 24 14          	mov    0x14(%esp),%ebx
    unsigned int cur_pid = get_curid();
  109498:	e8 23 ee ff ff       	call   1082c0 <get_curid>
  10949d:	89 c6                	mov    %eax,%esi
    unsigned int cpu_idx = get_pcpu_idx();
  10949f:	e8 bc ce ff ff       	call   106360 <get_pcpu_idx>
    trap_cb_t handler;

    unsigned int last_pid = last_active[cpu_idx];
  1094a4:	8b 3c 85 60 e0 e1 00 	mov    0xe1e060(,%eax,4),%edi
    unsigned int cpu_idx = get_pcpu_idx();
  1094ab:	89 c5                	mov    %eax,%ebp

    if (last_pid != 0)
  1094ad:	85 ff                	test   %edi,%edi
  1094af:	75 2f                	jne    1094e0 <trap+0x50>
    {
        set_pdir_base(0);  // switch to the kernel's page table
        last_active[cpu_idx] = 0;
    }

    handler = TRAP_HANDLER[get_pcpu_idx()][tf->trapno];
  1094b1:	e8 aa ce ff ff       	call   106360 <get_pcpu_idx>
  1094b6:	8b 53 28             	mov    0x28(%ebx),%edx
  1094b9:	c1 e0 08             	shl    $0x8,%eax
  1094bc:	01 d0                	add    %edx,%eax
  1094be:	8b 04 85 80 e0 e1 00 	mov    0xe1e080(,%eax,4),%eax
#if LAB < 6
    /*
     * Before lab 6 (where you fill in the trap handler table in
     * kern/trap/TTrapInit/TTrapInit.c), traps are routed by their numbers.
     */
    if (handler == NULL) {
  1094c5:	85 c0                	test   %eax,%eax
  1094c7:	74 57                	je     109520 <trap+0x90>
            handler = syscall_dispatch;
    }
#endif

    if (handler) {
        handler(tf);
  1094c9:	53                   	push   %ebx
  1094ca:	ff d0                	call   *%eax
  1094cc:	59                   	pop    %ecx
    } else {
        KERN_WARN("No handler for user trap 0x%x, process %d, eip 0x%08x.\n",
                  tf->trapno, cur_pid, tf->eip);
    }

    if (last_pid != 0)
  1094cd:	85 ff                	test   %edi,%edi
  1094cf:	75 27                	jne    1094f8 <trap+0x68>
        kstack_switch(cur_pid);
        set_pdir_base(cur_pid);
        last_active[cpu_idx] = last_pid;
    }

    trap_return((void *) tf);
  1094d1:	89 5c 24 14          	mov    %ebx,0x14(%esp)
}
  1094d5:	5b                   	pop    %ebx
  1094d6:	5e                   	pop    %esi
  1094d7:	5f                   	pop    %edi
  1094d8:	5d                   	pop    %ebp
    trap_return((void *) tf);
  1094d9:	e9 e2 8c ff ff       	jmp    1021c0 <trap_return>
  1094de:	66 90                	xchg   %ax,%ax
        set_pdir_base(0);  // switch to the kernel's page table
  1094e0:	6a 00                	push   $0x0
  1094e2:	e8 29 dc ff ff       	call   107110 <set_pdir_base>
        last_active[cpu_idx] = 0;
  1094e7:	c7 04 ad 60 e0 e1 00 	movl   $0x0,0xe1e060(,%ebp,4)
  1094ee:	00 00 00 00 
  1094f2:	58                   	pop    %eax
  1094f3:	eb bc                	jmp    1094b1 <trap+0x21>
  1094f5:	8d 76 00             	lea    0x0(%esi),%esi
        kstack_switch(cur_pid);
  1094f8:	56                   	push   %esi
  1094f9:	e8 62 bb ff ff       	call   105060 <kstack_switch>
        set_pdir_base(cur_pid);
  1094fe:	56                   	push   %esi
  1094ff:	e8 0c dc ff ff       	call   107110 <set_pdir_base>
        last_active[cpu_idx] = last_pid;
  109504:	89 3c ad 60 e0 e1 00 	mov    %edi,0xe1e060(,%ebp,4)
  10950b:	58                   	pop    %eax
  10950c:	5a                   	pop    %edx
    trap_return((void *) tf);
  10950d:	89 5c 24 14          	mov    %ebx,0x14(%esp)
}
  109511:	5b                   	pop    %ebx
  109512:	5e                   	pop    %esi
  109513:	5f                   	pop    %edi
  109514:	5d                   	pop    %ebp
    trap_return((void *) tf);
  109515:	e9 a6 8c ff ff       	jmp    1021c0 <trap_return>
  10951a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
        if (T_DIVIDE <= tf->trapno && tf->trapno <= T_SECEV)
  109520:	83 fa 1e             	cmp    $0x1e,%edx
  109523:	76 3b                	jbe    109560 <trap+0xd0>
                 && tf->trapno <= T_IRQ0 + IRQ_IDE2)
  109525:	8d 42 e0             	lea    -0x20(%edx),%eax
        else if (T_IRQ0 + IRQ_TIMER <= tf->trapno
  109528:	83 f8 0f             	cmp    $0xf,%eax
  10952b:	76 43                	jbe    109570 <trap+0xe0>
            handler = syscall_dispatch;
  10952d:	b8 90 90 10 00       	mov    $0x109090,%eax
        else if (tf->trapno == T_SYSCALL)
  109532:	83 fa 30             	cmp    $0x30,%edx
  109535:	74 92                	je     1094c9 <trap+0x39>
        KERN_WARN("No handler for user trap 0x%x, process %d, eip 0x%08x.\n",
  109537:	ff 73 30             	push   0x30(%ebx)
  10953a:	56                   	push   %esi
  10953b:	52                   	push   %edx
  10953c:	68 3c de 10 00       	push   $0x10de3c
  109541:	68 ab 00 00 00       	push   $0xab
  109546:	68 84 dd 10 00       	push   $0x10dd84
  10954b:	e8 00 b4 ff ff       	call   104950 <debug_warn>
  109550:	83 c4 18             	add    $0x18,%esp
  109553:	e9 75 ff ff ff       	jmp    1094cd <trap+0x3d>
  109558:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10955f:	00 
            handler = exception_handler;
  109560:	b8 b0 91 10 00       	mov    $0x1091b0,%eax
  109565:	e9 5f ff ff ff       	jmp    1094c9 <trap+0x39>
  10956a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
            handler = interrupt_handler;
  109570:	b8 90 93 10 00       	mov    $0x109390,%eax
  109575:	e9 4f ff ff ff       	jmp    1094c9 <trap+0x39>
  10957a:	66 90                	xchg   %ax,%ax
  10957c:	66 90                	xchg   %ax,%ax
  10957e:	66 90                	xchg   %ax,%ax

00109580 <trap_init_array>:

trap_cb_t TRAP_HANDLER[NUM_CPUS][256];

void trap_init_array(void)
{
    KERN_ASSERT(inited == FALSE);
  109580:	8b 0d 80 00 e2 00    	mov    0xe20080,%ecx
  109586:	85 c9                	test   %ecx,%ecx
  109588:	75 26                	jne    1095b0 <trap_init_array+0x30>
    memzero(&TRAP_HANDLER, sizeof(trap_cb_t) * 8 * 256);
  10958a:	68 00 20 00 00       	push   $0x2000
  10958f:	68 80 e0 e1 00       	push   $0xe1e080
  109594:	e8 97 b0 ff ff       	call   104630 <memzero>
    inited = TRUE;
}
  109599:	58                   	pop    %eax
  10959a:	5a                   	pop    %edx
    inited = TRUE;
  10959b:	c7 05 80 00 e2 00 01 	movl   $0x1,0xe20080
  1095a2:	00 00 00 
}
  1095a5:	c3                   	ret
  1095a6:	66 90                	xchg   %ax,%ax
  1095a8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1095af:	00 
    KERN_ASSERT(inited == FALSE);
  1095b0:	68 dc c7 10 00       	push   $0x10c7dc
  1095b5:	68 2c be 10 00       	push   $0x10be2c
  1095ba:	6a 11                	push   $0x11
  1095bc:	68 74 de 10 00       	push   $0x10de74
  1095c1:	e8 6a b2 ff ff       	call   104830 <debug_panic>
  1095c6:	83 c4 10             	add    $0x10,%esp
  1095c9:	eb bf                	jmp    10958a <trap_init_array+0xa>
  1095cb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

001095d0 <trap_handler_register>:

void trap_handler_register(int cpu_idx, int trapno, trap_cb_t cb)
{
    KERN_ASSERT(0 <= cpu_idx && cpu_idx < 8);
  1095d0:	83 7c 24 04 07       	cmpl   $0x7,0x4(%esp)
  1095d5:	77 29                	ja     109600 <trap_handler_register+0x30>
    KERN_ASSERT(0 <= trapno && trapno < 256);
  1095d7:	81 7c 24 08 ff 00 00 	cmpl   $0xff,0x8(%esp)
  1095de:	00 
  1095df:	77 42                	ja     109623 <trap_handler_register+0x53>
    KERN_ASSERT(cb != NULL);
  1095e1:	8b 44 24 0c          	mov    0xc(%esp),%eax
  1095e5:	85 c0                	test   %eax,%eax
  1095e7:	74 5b                	je     109644 <trap_handler_register+0x74>

    TRAP_HANDLER[cpu_idx][trapno] = cb;
  1095e9:	8b 44 24 04          	mov    0x4(%esp),%eax
  1095ed:	8b 54 24 0c          	mov    0xc(%esp),%edx
  1095f1:	c1 e0 08             	shl    $0x8,%eax
  1095f4:	03 44 24 08          	add    0x8(%esp),%eax
  1095f8:	89 14 85 80 e0 e1 00 	mov    %edx,0xe1e080(,%eax,4)
}
  1095ff:	c3                   	ret
    KERN_ASSERT(0 <= cpu_idx && cpu_idx < 8);
  109600:	68 ec c7 10 00       	push   $0x10c7ec
  109605:	68 2c be 10 00       	push   $0x10be2c
  10960a:	6a 18                	push   $0x18
  10960c:	68 74 de 10 00       	push   $0x10de74
  109611:	e8 1a b2 ff ff       	call   104830 <debug_panic>
  109616:	83 c4 10             	add    $0x10,%esp
    KERN_ASSERT(0 <= trapno && trapno < 256);
  109619:	81 7c 24 08 ff 00 00 	cmpl   $0xff,0x8(%esp)
  109620:	00 
  109621:	76 be                	jbe    1095e1 <trap_handler_register+0x11>
  109623:	68 08 c8 10 00       	push   $0x10c808
  109628:	68 2c be 10 00       	push   $0x10be2c
  10962d:	6a 19                	push   $0x19
  10962f:	68 74 de 10 00       	push   $0x10de74
  109634:	e8 f7 b1 ff ff       	call   104830 <debug_panic>
    KERN_ASSERT(cb != NULL);
  109639:	8b 44 24 1c          	mov    0x1c(%esp),%eax
    KERN_ASSERT(0 <= trapno && trapno < 256);
  10963d:	83 c4 10             	add    $0x10,%esp
    KERN_ASSERT(cb != NULL);
  109640:	85 c0                	test   %eax,%eax
  109642:	75 a5                	jne    1095e9 <trap_handler_register+0x19>
  109644:	68 24 c8 10 00       	push   $0x10c824
  109649:	68 2c be 10 00       	push   $0x10be2c
  10964e:	6a 1a                	push   $0x1a
  109650:	68 74 de 10 00       	push   $0x10de74
  109655:	e8 d6 b1 ff ff       	call   104830 <debug_panic>
  10965a:	83 c4 10             	add    $0x10,%esp
  10965d:	eb 8a                	jmp    1095e9 <trap_handler_register+0x19>
  10965f:	90                   	nop

00109660 <trap_init>:

void trap_init(unsigned int cpu_idx)
{
  109660:	53                   	push   %ebx
  109661:	8b 5c 24 08          	mov    0x8(%esp),%ebx
    if (cpu_idx == 0) {
  109665:	85 db                	test   %ebx,%ebx
  109667:	74 57                	je     1096c0 <trap_init+0x60>
        trap_init_array();
    }

    KERN_INFO_CPU("Register trap handlers...\n", cpu_idx);
  109669:	53                   	push   %ebx
  10966a:	68 94 de 10 00       	push   $0x10de94
  10966f:	e8 2c b1 ff ff       	call   1047a0 <debug_info>
    // TODO [Lab 6]: for CPU # [cpu_idx], register appropriate trap handler for each trap number,
    // with trap_handler_register function defined above.
    // (Until you do this, labs 1-5 route traps by number in trap(), see
    // kern/trap/TTrapHandler/TTrapHandler.c; from lab 6 on that fallback is gone.)

    KERN_INFO_CPU("Done.\n", cpu_idx);
  109674:	53                   	push   %ebx
  109675:	68 2f c8 10 00       	push   $0x10c82f
  10967a:	e8 21 b1 ff ff       	call   1047a0 <debug_info>
    KERN_INFO_CPU("Enabling interrupts...\n", cpu_idx);
  10967f:	53                   	push   %ebx
  109680:	68 bc de 10 00       	push   $0x10debc
  109685:	e8 16 b1 ff ff       	call   1047a0 <debug_info>

    /* enable interrupts */
    intr_enable(IRQ_TIMER, cpu_idx);
  10968a:	53                   	push   %ebx
  10968b:	6a 00                	push   $0x0
  10968d:	e8 2e 7f ff ff       	call   1015c0 <intr_enable>
    intr_enable(IRQ_KBD, cpu_idx);
  109692:	83 c4 20             	add    $0x20,%esp
  109695:	53                   	push   %ebx
  109696:	6a 01                	push   $0x1
  109698:	e8 23 7f ff ff       	call   1015c0 <intr_enable>
    intr_enable(IRQ_SERIAL13, cpu_idx);
  10969d:	53                   	push   %ebx
  10969e:	6a 04                	push   $0x4
  1096a0:	e8 1b 7f ff ff       	call   1015c0 <intr_enable>
    intr_enable(IRQ_IDE1, cpu_idx);
  1096a5:	53                   	push   %ebx
  1096a6:	6a 0e                	push   $0xe
  1096a8:	e8 13 7f ff ff       	call   1015c0 <intr_enable>

    KERN_INFO_CPU("Done.\n", cpu_idx);
  1096ad:	53                   	push   %ebx
  1096ae:	68 2f c8 10 00       	push   $0x10c82f
  1096b3:	e8 e8 b0 ff ff       	call   1047a0 <debug_info>
  1096b8:	83 c4 20             	add    $0x20,%esp
}
  1096bb:	5b                   	pop    %ebx
  1096bc:	c3                   	ret
  1096bd:	8d 76 00             	lea    0x0(%esi),%esi
    KERN_ASSERT(inited == FALSE);
  1096c0:	a1 80 00 e2 00       	mov    0xe20080,%eax
  1096c5:	85 c0                	test   %eax,%eax
  1096c7:	75 77                	jne    109740 <trap_init+0xe0>
    memzero(&TRAP_HANDLER, sizeof(trap_cb_t) * 8 * 256);
  1096c9:	68 00 20 00 00       	push   $0x2000
  1096ce:	68 80 e0 e1 00       	push   $0xe1e080
  1096d3:	e8 58 af ff ff       	call   104630 <memzero>
    KERN_INFO_CPU("Register trap handlers...\n", cpu_idx);
  1096d8:	68 e0 de 10 00       	push   $0x10dee0
    inited = TRUE;
  1096dd:	c7 05 80 00 e2 00 01 	movl   $0x1,0xe20080
  1096e4:	00 00 00 
    KERN_INFO_CPU("Register trap handlers...\n", cpu_idx);
  1096e7:	e8 b4 b0 ff ff       	call   1047a0 <debug_info>
    KERN_INFO_CPU("Done.\n", cpu_idx);
  1096ec:	68 42 c8 10 00       	push   $0x10c842
  1096f1:	e8 aa b0 ff ff       	call   1047a0 <debug_info>
    KERN_INFO_CPU("Enabling interrupts...\n", cpu_idx);
  1096f6:	68 08 df 10 00       	push   $0x10df08
  1096fb:	e8 a0 b0 ff ff       	call   1047a0 <debug_info>
    intr_enable(IRQ_TIMER, cpu_idx);
  109700:	6a 00                	push   $0x0
  109702:	6a 00                	push   $0x0
  109704:	e8 b7 7e ff ff       	call   1015c0 <intr_enable>
    intr_enable(IRQ_KBD, cpu_idx);
  109709:	6a 00                	push   $0x0
  10970b:	6a 01                	push   $0x1
  10970d:	e8 ae 7e ff ff       	call   1015c0 <intr_enable>
    intr_enable(IRQ_SERIAL13, cpu_idx);
  109712:	83 c4 24             	add    $0x24,%esp
  109715:	6a 00                	push   $0x0
  109717:	6a 04                	push   $0x4
  109719:	e8 a2 7e ff ff       	call   1015c0 <intr_enable>
    intr_enable(IRQ_IDE1, cpu_idx);
  10971e:	6a 00                	push   $0x0
  109720:	6a 0e                	push   $0xe
  109722:	e8 99 7e ff ff       	call   1015c0 <intr_enable>
    KERN_INFO_CPU("Done.\n", cpu_idx);
  109727:	83 c4 10             	add    $0x10,%esp
  10972a:	c7 44 24 08 42 c8 10 	movl   $0x10c842,0x8(%esp)
  109731:	00 
}
  109732:	5b                   	pop    %ebx
    KERN_INFO_CPU("Done.\n", cpu_idx);
  109733:	e9 68 b0 ff ff       	jmp    1047a0 <debug_info>
  109738:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10973f:	00 
    KERN_ASSERT(inited == FALSE);
  109740:	68 dc c7 10 00       	push   $0x10c7dc
  109745:	68 2c be 10 00       	push   $0x10be2c
  10974a:	6a 11                	push   $0x11
  10974c:	68 74 de 10 00       	push   $0x10de74
  109751:	e8 da b0 ff ff       	call   104830 <debug_panic>
  109756:	83 c4 10             	add    $0x10,%esp
  109759:	e9 6b ff ff ff       	jmp    1096c9 <trap_init+0x69>
  10975e:	66 90                	xchg   %ax,%ax

00109760 <TTrapInit_test1>:
void interrupt_handler(tf_t *tf);
void syscall_dispatch(tf_t *tf);

static int check(int trapno, trap_cb_t expected, const char *name)
{
    if (TRAP_HANDLER[0][trapno] != expected) {
  109760:	81 3d 80 e0 e1 00 b0 	cmpl   $0x1091b0,0xe1e080
  109767:	91 10 00 
  10976a:	0f 85 90 00 00 00    	jne    109800 <TTrapInit_test1+0xa0>
  109770:	81 3d b4 e0 e1 00 b0 	cmpl   $0x1091b0,0xe1e0b4
  109777:	91 10 00 
  10977a:	75 64                	jne    1097e0 <TTrapInit_test1+0x80>
  10977c:	81 3d b8 e0 e1 00 b0 	cmpl   $0x1091b0,0xe1e0b8
  109783:	91 10 00 
  109786:	0f 85 b4 00 00 00    	jne    109840 <TTrapInit_test1+0xe0>
  10978c:	81 3d 00 e1 e1 00 90 	cmpl   $0x109390,0xe1e100
  109793:	93 10 00 
  109796:	0f 85 84 00 00 00    	jne    109820 <TTrapInit_test1+0xc0>
  10979c:	81 3d 04 e1 e1 00 90 	cmpl   $0x109390,0xe1e104
  1097a3:	93 10 00 
  1097a6:	0f 85 b4 00 00 00    	jne    109860 <TTrapInit_test1+0x100>
  1097ac:	81 3d 38 e1 e1 00 90 	cmpl   $0x109390,0xe1e138
  1097b3:	93 10 00 
  1097b6:	0f 85 e4 00 00 00    	jne    1098a0 <TTrapInit_test1+0x140>
  1097bc:	81 3d 40 e1 e1 00 90 	cmpl   $0x109090,0xe1e140
  1097c3:	90 10 00 
  1097c6:	0f 85 b4 00 00 00    	jne    109880 <TTrapInit_test1+0x120>
        || check(T_IRQ0 + IRQ_TIMER, interrupt_handler, "interrupt_handler")
        || check(T_IRQ0 + IRQ_KBD, interrupt_handler, "interrupt_handler")
        || check(T_IRQ0 + IRQ_IDE1, interrupt_handler, "interrupt_handler")
        || check(T_SYSCALL, syscall_dispatch, "syscall_dispatch"))
        return 1;
    dprintf("test 1 passed.\n");
  1097cc:	68 cd c3 10 00       	push   $0x10c3cd
  1097d1:	e8 da b2 ff ff       	call   104ab0 <dprintf>
    return 0;
  1097d6:	58                   	pop    %eax
  1097d7:	31 c0                	xor    %eax,%eax
}
  1097d9:	c3                   	ret
  1097da:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
        dprintf("test failed: trap %d is not handled by %s\n", trapno, name);
  1097e0:	68 54 c8 10 00       	push   $0x10c854
  1097e5:	6a 0d                	push   $0xd
  1097e7:	68 2c df 10 00       	push   $0x10df2c
  1097ec:	e8 bf b2 ff ff       	call   104ab0 <dprintf>
  1097f1:	83 c4 0c             	add    $0xc,%esp
        return 1;
  1097f4:	b8 01 00 00 00       	mov    $0x1,%eax
  1097f9:	c3                   	ret
  1097fa:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
        dprintf("test failed: trap %d is not handled by %s\n", trapno, name);
  109800:	68 54 c8 10 00       	push   $0x10c854
  109805:	6a 00                	push   $0x0
  109807:	68 2c df 10 00       	push   $0x10df2c
  10980c:	e8 9f b2 ff ff       	call   104ab0 <dprintf>
  109811:	83 c4 0c             	add    $0xc,%esp
        return 1;
  109814:	b8 01 00 00 00       	mov    $0x1,%eax
  109819:	c3                   	ret
  10981a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
        dprintf("test failed: trap %d is not handled by %s\n", trapno, name);
  109820:	68 66 c8 10 00       	push   $0x10c866
  109825:	6a 20                	push   $0x20
  109827:	68 2c df 10 00       	push   $0x10df2c
  10982c:	e8 7f b2 ff ff       	call   104ab0 <dprintf>
  109831:	83 c4 0c             	add    $0xc,%esp
  109834:	eb be                	jmp    1097f4 <TTrapInit_test1+0x94>
  109836:	66 90                	xchg   %ax,%ax
  109838:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10983f:	00 
  109840:	68 54 c8 10 00       	push   $0x10c854
  109845:	6a 0e                	push   $0xe
  109847:	68 2c df 10 00       	push   $0x10df2c
  10984c:	e8 5f b2 ff ff       	call   104ab0 <dprintf>
  109851:	83 c4 0c             	add    $0xc,%esp
        return 1;
  109854:	b8 01 00 00 00       	mov    $0x1,%eax
  109859:	c3                   	ret
  10985a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
        dprintf("test failed: trap %d is not handled by %s\n", trapno, name);
  109860:	68 66 c8 10 00       	push   $0x10c866
  109865:	6a 21                	push   $0x21
  109867:	68 2c df 10 00       	push   $0x10df2c
  10986c:	e8 3f b2 ff ff       	call   104ab0 <dprintf>
  109871:	83 c4 0c             	add    $0xc,%esp
  109874:	e9 7b ff ff ff       	jmp    1097f4 <TTrapInit_test1+0x94>
  109879:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  109880:	68 78 c8 10 00       	push   $0x10c878
  109885:	6a 30                	push   $0x30
  109887:	68 2c df 10 00       	push   $0x10df2c
  10988c:	e8 1f b2 ff ff       	call   104ab0 <dprintf>
  109891:	83 c4 0c             	add    $0xc,%esp
  109894:	e9 5b ff ff ff       	jmp    1097f4 <TTrapInit_test1+0x94>
  109899:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  1098a0:	68 66 c8 10 00       	push   $0x10c866
  1098a5:	6a 2e                	push   $0x2e
  1098a7:	68 2c df 10 00       	push   $0x10df2c
  1098ac:	e8 ff b1 ff ff       	call   104ab0 <dprintf>
  1098b1:	83 c4 0c             	add    $0xc,%esp
  1098b4:	e9 3b ff ff ff       	jmp    1097f4 <TTrapInit_test1+0x94>
  1098b9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

001098c0 <test_TTrapInit>:

int test_TTrapInit()
{
    return TTrapInit_test1();
  1098c0:	e9 9b fe ff ff       	jmp    109760 <TTrapInit_test1>
  1098c5:	66 90                	xchg   %ax,%ax
  1098c7:	66 90                	xchg   %ax,%ax
  1098c9:	66 90                	xchg   %ax,%ax
  1098cb:	66 90                	xchg   %ax,%ax
  1098cd:	66 90                	xchg   %ax,%ax
  1098cf:	90                   	nop

001098d0 <bufcache_init>:
    // head.next is most recently used.
    struct buf head;
} bcache;

void bufcache_init(void)
{
  1098d0:	83 ec 04             	sub    $0x4,%esp
    struct buf *b;

    spinlock_init(&bcache.lock);
  1098d3:	c7 04 24 a0 00 e2 00 	movl   $0xe200a0,(%esp)
  1098da:	e8 31 c7 ff ff       	call   106010 <spinlock_init>

    // Create linked list of buffers
    bcache.head.prev = &bcache.head;
  1098df:	ba 98 15 e2 00       	mov    $0xe21598,%edx
    bcache.head.next = &bcache.head;
    for (b = bcache.buf; b < bcache.buf + NBUF; b++) {
  1098e4:	b8 a8 00 e2 00       	mov    $0xe200a8,%eax
    bcache.head.prev = &bcache.head;
  1098e9:	89 15 a4 15 e2 00    	mov    %edx,0xe215a4
  1098ef:	ba 98 15 e2 00       	mov    $0xe21598,%edx
  1098f4:	eb 0f                	jmp    109905 <bufcache_init+0x35>
  1098f6:	66 90                	xchg   %ax,%ax
  1098f8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1098ff:	00 
    for (b = bcache.buf; b < bcache.buf + NBUF; b++) {
  109900:	05 18 02 00 00       	add    $0x218,%eax
        b->next = bcache.head.next;
  109905:	89 50 10             	mov    %edx,0x10(%eax)
    for (b = bcache.buf; b < bcache.buf + NBUF; b++) {
  109908:	3d 80 13 e2 00       	cmp    $0xe21380,%eax
        b->prev = &bcache.head;
  10990d:	c7 40 0c 98 15 e2 00 	movl   $0xe21598,0xc(%eax)
        b->dev = -1;
  109914:	c7 40 04 ff ff ff ff 	movl   $0xffffffff,0x4(%eax)
        bcache.head.next->prev = b;
  10991b:	89 42 0c             	mov    %eax,0xc(%edx)
    for (b = bcache.buf; b < bcache.buf + NBUF; b++) {
  10991e:	89 c2                	mov    %eax,%edx
  109920:	75 de                	jne    109900 <bufcache_init+0x30>
  109922:	a3 a8 15 e2 00       	mov    %eax,0xe215a8
        bcache.head.next = b;
    }
}
  109927:	58                   	pop    %eax
  109928:	c3                   	ret
  109929:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

00109930 <bufcache_read>:

/**
 * Return a B_BUSY buf with the contents of the indicated disk sector.
 */
struct buf *bufcache_read(uint32_t dev, uint32_t sector)
{
  109930:	56                   	push   %esi
  109931:	53                   	push   %ebx
  109932:	83 ec 10             	sub    $0x10,%esp
    spinlock_acquire(&bcache.lock);
  109935:	c7 04 24 a0 00 e2 00 	movl   $0xe200a0,(%esp)
{
  10993c:	8b 5c 24 1c          	mov    0x1c(%esp),%ebx
  109940:	8b 74 24 20          	mov    0x20(%esp),%esi
    spinlock_acquire(&bcache.lock);
  109944:	e8 57 c7 ff ff       	call   1060a0 <spinlock_acquire>
    for (b = bcache.head.next; b != &bcache.head; b = b->next) {
  109949:	a1 a8 15 e2 00       	mov    0xe215a8,%eax
  10994e:	3d 98 15 e2 00       	cmp    $0xe21598,%eax
  109953:	75 15                	jne    10996a <bufcache_read+0x3a>
  109955:	eb 41                	jmp    109998 <bufcache_read+0x68>
  109957:	90                   	nop
  109958:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10995f:	00 
  109960:	8b 40 10             	mov    0x10(%eax),%eax
  109963:	3d 98 15 e2 00       	cmp    $0xe21598,%eax
  109968:	74 2e                	je     109998 <bufcache_read+0x68>
        if (b->dev == dev && b->sector == sector) {
  10996a:	3b 58 04             	cmp    0x4(%eax),%ebx
  10996d:	75 f1                	jne    109960 <bufcache_read+0x30>
  10996f:	3b 70 08             	cmp    0x8(%eax),%esi
  109972:	75 ec                	jne    109960 <bufcache_read+0x30>
            if (!(b->flags & B_BUSY)) {
  109974:	8b 10                	mov    (%eax),%edx
  109976:	f6 c2 01             	test   $0x1,%dl
  109979:	0f 84 af 00 00 00    	je     109a2e <bufcache_read+0xfe>
            thread_sleep(b, &bcache.lock);
  10997f:	89 04 24             	mov    %eax,(%esp)
  109982:	ba a0 00 e2 00       	mov    $0xe200a0,%edx
  109987:	89 54 24 04          	mov    %edx,0x4(%esp)
  10998b:	e8 70 ea ff ff       	call   108400 <thread_sleep>
            goto loop;
  109990:	eb b7                	jmp    109949 <bufcache_read+0x19>
  109992:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    for (b = bcache.head.prev; b != &bcache.head; b = b->prev) {
  109998:	a1 a4 15 e2 00       	mov    0xe215a4,%eax
  10999d:	3d 98 15 e2 00       	cmp    $0xe21598,%eax
  1099a2:	74 1b                	je     1099bf <bufcache_read+0x8f>
  1099a4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  1099a8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  1099af:	00 
        if ((b->flags & B_BUSY) == 0 && (b->flags & B_DIRTY) == 0) {
  1099b0:	f6 00 05             	testb  $0x5,(%eax)
  1099b3:	74 33                	je     1099e8 <bufcache_read+0xb8>
    for (b = bcache.head.prev; b != &bcache.head; b = b->prev) {
  1099b5:	8b 40 0c             	mov    0xc(%eax),%eax
  1099b8:	3d 98 15 e2 00       	cmp    $0xe21598,%eax
  1099bd:	75 f1                	jne    1099b0 <bufcache_read+0x80>
    KERN_PANIC("bufcache_get: no buffers");
  1099bf:	c7 44 24 08 89 c8 10 	movl   $0x10c889,0x8(%esp)
  1099c6:	00 
  1099c7:	c7 44 24 04 5d 00 00 	movl   $0x5d,0x4(%esp)
  1099ce:	00 
  1099cf:	c7 04 24 a2 c8 10 00 	movl   $0x10c8a2,(%esp)
  1099d6:	e8 55 ae ff ff       	call   104830 <debug_panic>
    struct buf *b;

    b = bufcache_get(dev, sector);
    if (!(b->flags & B_VALID)) {
  1099db:	a1 00 00 00 00       	mov    0x0,%eax
  1099e0:	0f 0b                	ud2
  1099e2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
            b->dev = dev;
  1099e8:	89 58 04             	mov    %ebx,0x4(%eax)
            b->sector = sector;
  1099eb:	89 70 08             	mov    %esi,0x8(%eax)
            b->flags = B_BUSY;
  1099ee:	c7 00 01 00 00 00    	movl   $0x1,(%eax)
            spinlock_release(&bcache.lock);
  1099f4:	c7 04 24 a0 00 e2 00 	movl   $0xe200a0,(%esp)
            b->flags = B_BUSY;
  1099fb:	89 44 24 0c          	mov    %eax,0xc(%esp)
            spinlock_release(&bcache.lock);
  1099ff:	e8 1c c7 ff ff       	call   106120 <spinlock_release>
            return b;
  109a04:	8b 44 24 0c          	mov    0xc(%esp),%eax
    if (!(b->flags & B_VALID)) {
  109a08:	f6 00 02             	testb  $0x2,(%eax)
  109a0b:	74 0b                	je     109a18 <bufcache_read+0xe8>
        ide_rw(b);
    }
    return b;
}
  109a0d:	83 c4 10             	add    $0x10,%esp
  109a10:	5b                   	pop    %ebx
  109a11:	5e                   	pop    %esi
  109a12:	c3                   	ret
  109a13:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
        ide_rw(b);
  109a18:	89 04 24             	mov    %eax,(%esp)
  109a1b:	89 44 24 0c          	mov    %eax,0xc(%esp)
  109a1f:	e8 4c a6 ff ff       	call   104070 <ide_rw>
  109a24:	8b 44 24 0c          	mov    0xc(%esp),%eax
}
  109a28:	83 c4 10             	add    $0x10,%esp
  109a2b:	5b                   	pop    %ebx
  109a2c:	5e                   	pop    %esi
  109a2d:	c3                   	ret
                b->flags |= B_BUSY;
  109a2e:	89 44 24 0c          	mov    %eax,0xc(%esp)
  109a32:	83 ca 01             	or     $0x1,%edx
  109a35:	89 10                	mov    %edx,(%eax)
                spinlock_release(&bcache.lock);
  109a37:	c7 04 24 a0 00 e2 00 	movl   $0xe200a0,(%esp)
  109a3e:	e8 dd c6 ff ff       	call   106120 <spinlock_release>
                return b;
  109a43:	8b 44 24 0c          	mov    0xc(%esp),%eax
  109a47:	eb bf                	jmp    109a08 <bufcache_read+0xd8>
  109a49:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

00109a50 <bufcache_write>:

/**
 * Write b's contents to disk. Must be B_BUSY.
 */
void bufcache_write(struct buf *b)
{
  109a50:	83 ec 10             	sub    $0x10,%esp
  109a53:	8b 54 24 14          	mov    0x14(%esp),%edx
    if ((b->flags & B_BUSY) == 0)
  109a57:	8b 02                	mov    (%edx),%eax
  109a59:	a8 01                	test   $0x1,%al
  109a5b:	74 13                	je     109a70 <bufcache_write+0x20>
        KERN_PANIC("bwrite");

    b->flags |= B_DIRTY;
  109a5d:	83 c8 04             	or     $0x4,%eax
  109a60:	89 02                	mov    %eax,(%edx)
    ide_rw(b);
  109a62:	89 54 24 14          	mov    %edx,0x14(%esp)
}
  109a66:	83 c4 10             	add    $0x10,%esp
    ide_rw(b);
  109a69:	e9 02 a6 ff ff       	jmp    104070 <ide_rw>
  109a6e:	66 90                	xchg   %ax,%ax
  109a70:	89 54 24 0c          	mov    %edx,0xc(%esp)
        KERN_PANIC("bwrite");
  109a74:	b8 b5 c8 10 00       	mov    $0x10c8b5,%eax
  109a79:	ba 75 00 00 00       	mov    $0x75,%edx
  109a7e:	89 44 24 08          	mov    %eax,0x8(%esp)
  109a82:	89 54 24 04          	mov    %edx,0x4(%esp)
  109a86:	c7 04 24 a2 c8 10 00 	movl   $0x10c8a2,(%esp)
  109a8d:	e8 9e ad ff ff       	call   104830 <debug_panic>
    b->flags |= B_DIRTY;
  109a92:	8b 54 24 0c          	mov    0xc(%esp),%edx
  109a96:	8b 02                	mov    (%edx),%eax
  109a98:	eb c3                	jmp    109a5d <bufcache_write+0xd>
  109a9a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

00109aa0 <bufcache_release>:
/**
 * Release a B_BUSY buffer.
 * Move to the head of the MRU list.
 */
void bufcache_release(struct buf *b)
{
  109aa0:	83 ec 10             	sub    $0x10,%esp
  109aa3:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
  109aa7:	8b 5c 24 14          	mov    0x14(%esp),%ebx
    if ((b->flags & B_BUSY) == 0)
  109aab:	f6 03 01             	testb  $0x1,(%ebx)
  109aae:	74 50                	je     109b00 <bufcache_release+0x60>
        KERN_PANIC("brelse");

    spinlock_acquire(&bcache.lock);
  109ab0:	c7 04 24 a0 00 e2 00 	movl   $0xe200a0,(%esp)
  109ab7:	e8 e4 c5 ff ff       	call   1060a0 <spinlock_acquire>

    b->next->prev = b->prev;
  109abc:	8b 43 0c             	mov    0xc(%ebx),%eax
  109abf:	8b 53 10             	mov    0x10(%ebx),%edx
  109ac2:	89 42 0c             	mov    %eax,0xc(%edx)
    b->prev->next = b->next;
  109ac5:	89 50 10             	mov    %edx,0x10(%eax)
    b->next = bcache.head.next;
  109ac8:	a1 a8 15 e2 00       	mov    0xe215a8,%eax
    b->prev = &bcache.head;
  109acd:	c7 43 0c 98 15 e2 00 	movl   $0xe21598,0xc(%ebx)
    b->next = bcache.head.next;
  109ad4:	89 43 10             	mov    %eax,0x10(%ebx)
    bcache.head.next->prev = b;
  109ad7:	89 58 0c             	mov    %ebx,0xc(%eax)
    bcache.head.next = b;
  109ada:	89 1d a8 15 e2 00    	mov    %ebx,0xe215a8

    b->flags &= ~B_BUSY;
  109ae0:	83 23 fe             	andl   $0xfffffffe,(%ebx)
    thread_wakeup(b);
  109ae3:	89 1c 24             	mov    %ebx,(%esp)
  109ae6:	e8 45 e9 ff ff       	call   108430 <thread_wakeup>

    spinlock_release(&bcache.lock);
}
  109aeb:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
    spinlock_release(&bcache.lock);
  109aef:	b8 a0 00 e2 00       	mov    $0xe200a0,%eax
  109af4:	89 44 24 14          	mov    %eax,0x14(%esp)
}
  109af8:	83 c4 10             	add    $0x10,%esp
    spinlock_release(&bcache.lock);
  109afb:	e9 20 c6 ff ff       	jmp    106120 <spinlock_release>
        KERN_PANIC("brelse");
  109b00:	c7 04 24 a2 c8 10 00 	movl   $0x10c8a2,(%esp)
  109b07:	ba bc c8 10 00       	mov    $0x10c8bc,%edx
  109b0c:	b9 82 00 00 00       	mov    $0x82,%ecx
  109b11:	89 54 24 08          	mov    %edx,0x8(%esp)
  109b15:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  109b19:	e8 12 ad ff ff       	call   104830 <debug_panic>
  109b1e:	eb 90                	jmp    109ab0 <bufcache_release+0x10>

00109b20 <install_trans>:
// Copy committed blocks from log to their home location.
static void install_trans(void)
{
    int tail;

    for (tail = 0; tail < log.lh.n; tail++) {
  109b20:	8b 15 d8 17 e2 00    	mov    0xe217d8,%edx
  109b26:	85 d2                	test   %edx,%edx
  109b28:	0f 8e 92 00 00 00    	jle    109bc0 <install_trans+0xa0>
{
  109b2e:	57                   	push   %edi
  109b2f:	56                   	push   %esi
  109b30:	53                   	push   %ebx
    for (tail = 0; tail < log.lh.n; tail++) {
  109b31:	31 db                	xor    %ebx,%ebx
{
  109b33:	83 ec 0c             	sub    $0xc,%esp
  109b36:	66 90                	xchg   %ax,%ax
  109b38:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  109b3f:	00 
        struct buf *lbuf = bufcache_read(log.dev, log.start + tail + 1);  // read log block
  109b40:	a1 c8 17 e2 00       	mov    0xe217c8,%eax
  109b45:	8d 44 18 01          	lea    0x1(%eax,%ebx,1),%eax
  109b49:	89 44 24 04          	mov    %eax,0x4(%esp)
  109b4d:	a1 d4 17 e2 00       	mov    0xe217d4,%eax
  109b52:	89 04 24             	mov    %eax,(%esp)
  109b55:	e8 d6 fd ff ff       	call   109930 <bufcache_read>
  109b5a:	89 c7                	mov    %eax,%edi
        struct buf *dbuf = bufcache_read(log.dev, log.lh.sector[tail]);   // read dst
  109b5c:	8b 04 9d dc 17 e2 00 	mov    0xe217dc(,%ebx,4),%eax
    for (tail = 0; tail < log.lh.n; tail++) {
  109b63:	43                   	inc    %ebx
        struct buf *dbuf = bufcache_read(log.dev, log.lh.sector[tail]);   // read dst
  109b64:	89 44 24 04          	mov    %eax,0x4(%esp)
  109b68:	a1 d4 17 e2 00       	mov    0xe217d4,%eax
  109b6d:	89 04 24             	mov    %eax,(%esp)
  109b70:	e8 bb fd ff ff       	call   109930 <bufcache_read>
  109b75:	89 c6                	mov    %eax,%esi
        memmove(dbuf->data, lbuf->data, BSIZE);                           // copy block to dst
  109b77:	b8 00 02 00 00       	mov    $0x200,%eax
  109b7c:	89 44 24 08          	mov    %eax,0x8(%esp)
  109b80:	8d 47 18             	lea    0x18(%edi),%eax
  109b83:	89 44 24 04          	mov    %eax,0x4(%esp)
  109b87:	8d 46 18             	lea    0x18(%esi),%eax
  109b8a:	89 04 24             	mov    %eax,(%esp)
  109b8d:	e8 ee a8 ff ff       	call   104480 <memmove>
        bufcache_write(dbuf);                                             // write dst to disk
  109b92:	89 34 24             	mov    %esi,(%esp)
  109b95:	e8 b6 fe ff ff       	call   109a50 <bufcache_write>
        bufcache_release(lbuf);
  109b9a:	89 3c 24             	mov    %edi,(%esp)
  109b9d:	e8 fe fe ff ff       	call   109aa0 <bufcache_release>
        bufcache_release(dbuf);
  109ba2:	89 34 24             	mov    %esi,(%esp)
  109ba5:	e8 f6 fe ff ff       	call   109aa0 <bufcache_release>
    for (tail = 0; tail < log.lh.n; tail++) {
  109baa:	39 1d d8 17 e2 00    	cmp    %ebx,0xe217d8
  109bb0:	7f 8e                	jg     109b40 <install_trans+0x20>
    }
}
  109bb2:	83 c4 0c             	add    $0xc,%esp
  109bb5:	5b                   	pop    %ebx
  109bb6:	5e                   	pop    %esi
  109bb7:	5f                   	pop    %edi
  109bb8:	c3                   	ret
  109bb9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  109bc0:	c3                   	ret
  109bc1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  109bc8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  109bcf:	00 

00109bd0 <write_head>:
}

// Write in-memory log header to disk.
// This is the true point at which the current transaction commits.
static void write_head(void)
{
  109bd0:	83 ec 0c             	sub    $0xc,%esp
  109bd3:	89 5c 24 08          	mov    %ebx,0x8(%esp)
    struct buf *buf = bufcache_read(log.dev, log.start);
  109bd7:	a1 c8 17 e2 00       	mov    0xe217c8,%eax
  109bdc:	89 44 24 04          	mov    %eax,0x4(%esp)
  109be0:	a1 d4 17 e2 00       	mov    0xe217d4,%eax
  109be5:	89 04 24             	mov    %eax,(%esp)
  109be8:	e8 43 fd ff ff       	call   109930 <bufcache_read>
    struct logheader *hb = (struct logheader *) (buf->data);
    int i;
    hb->n = log.lh.n;
  109bed:	8b 0d d8 17 e2 00    	mov    0xe217d8,%ecx
    for (i = 0; i < log.lh.n; i++) {
  109bf3:	85 c9                	test   %ecx,%ecx
    hb->n = log.lh.n;
  109bf5:	89 48 18             	mov    %ecx,0x18(%eax)
    struct buf *buf = bufcache_read(log.dev, log.start);
  109bf8:	89 c3                	mov    %eax,%ebx
    for (i = 0; i < log.lh.n; i++) {
  109bfa:	7e 14                	jle    109c10 <write_head+0x40>
  109bfc:	31 c0                	xor    %eax,%eax
  109bfe:	66 90                	xchg   %ax,%ax
        hb->sector[i] = log.lh.sector[i];
  109c00:	8b 14 85 dc 17 e2 00 	mov    0xe217dc(,%eax,4),%edx
  109c07:	89 54 83 1c          	mov    %edx,0x1c(%ebx,%eax,4)
    for (i = 0; i < log.lh.n; i++) {
  109c0b:	40                   	inc    %eax
  109c0c:	39 c1                	cmp    %eax,%ecx
  109c0e:	75 f0                	jne    109c00 <write_head+0x30>
    }
    bufcache_write(buf);
  109c10:	89 1c 24             	mov    %ebx,(%esp)
  109c13:	e8 38 fe ff ff       	call   109a50 <bufcache_write>
    bufcache_release(buf);
  109c18:	89 1c 24             	mov    %ebx,(%esp)
  109c1b:	e8 80 fe ff ff       	call   109aa0 <bufcache_release>
}
  109c20:	8b 5c 24 08          	mov    0x8(%esp),%ebx
  109c24:	83 c4 0c             	add    $0xc,%esp
  109c27:	c3                   	ret
  109c28:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  109c2f:	00 

00109c30 <log_init>:
{
  109c30:	83 ec 1c             	sub    $0x1c,%esp
    spinlock_init(&log.lock);
  109c33:	c7 04 24 c0 17 e2 00 	movl   $0xe217c0,(%esp)
{
  109c3a:	89 5c 24 18          	mov    %ebx,0x18(%esp)
    spinlock_init(&log.lock);
  109c3e:	e8 cd c3 ff ff       	call   106010 <spinlock_init>
    read_superblock(ROOTDEV, &sb);
  109c43:	8d 44 24 08          	lea    0x8(%esp),%eax
  109c47:	89 44 24 04          	mov    %eax,0x4(%esp)
  109c4b:	c7 04 24 01 00 00 00 	movl   $0x1,(%esp)
  109c52:	e8 69 02 00 00       	call   109ec0 <read_superblock>
    log.start = sb.size - sb.nlog;
  109c57:	8b 54 24 14          	mov    0x14(%esp),%edx
    struct buf *buf = bufcache_read(log.dev, log.start);
  109c5b:	c7 04 24 01 00 00 00 	movl   $0x1,(%esp)
    log.start = sb.size - sb.nlog;
  109c62:	8b 44 24 08          	mov    0x8(%esp),%eax
    log.size = sb.nlog;
  109c66:	89 15 cc 17 e2 00    	mov    %edx,0xe217cc
    log.start = sb.size - sb.nlog;
  109c6c:	29 d0                	sub    %edx,%eax
    log.dev = ROOTDEV;
  109c6e:	ba 01 00 00 00       	mov    $0x1,%edx
    struct buf *buf = bufcache_read(log.dev, log.start);
  109c73:	89 44 24 04          	mov    %eax,0x4(%esp)
    log.start = sb.size - sb.nlog;
  109c77:	a3 c8 17 e2 00       	mov    %eax,0xe217c8
    log.dev = ROOTDEV;
  109c7c:	89 15 d4 17 e2 00    	mov    %edx,0xe217d4
    struct buf *buf = bufcache_read(log.dev, log.start);
  109c82:	e8 a9 fc ff ff       	call   109930 <bufcache_read>
    log.lh.n = lh->n;
  109c87:	8b 58 18             	mov    0x18(%eax),%ebx
    struct buf *buf = bufcache_read(log.dev, log.start);
  109c8a:	89 c1                	mov    %eax,%ecx
    log.lh.n = lh->n;
  109c8c:	89 1d d8 17 e2 00    	mov    %ebx,0xe217d8
    for (i = 0; i < log.lh.n; i++) {
  109c92:	85 db                	test   %ebx,%ebx
  109c94:	7e 1a                	jle    109cb0 <log_init+0x80>
  109c96:	31 c0                	xor    %eax,%eax
  109c98:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  109c9f:	00 
        log.lh.sector[i] = lh->sector[i];
  109ca0:	8b 54 81 1c          	mov    0x1c(%ecx,%eax,4),%edx
  109ca4:	89 14 85 dc 17 e2 00 	mov    %edx,0xe217dc(,%eax,4)
    for (i = 0; i < log.lh.n; i++) {
  109cab:	40                   	inc    %eax
  109cac:	39 c3                	cmp    %eax,%ebx
  109cae:	75 f0                	jne    109ca0 <log_init+0x70>
    bufcache_release(buf);
  109cb0:	89 0c 24             	mov    %ecx,(%esp)
  109cb3:	e8 e8 fd ff ff       	call   109aa0 <bufcache_release>

static void recover_from_log(void)
{
    read_head();
    install_trans();  // if committed, copy from log to disk
  109cb8:	e8 63 fe ff ff       	call   109b20 <install_trans>
    log.lh.n = 0;
  109cbd:	31 c0                	xor    %eax,%eax
  109cbf:	a3 d8 17 e2 00       	mov    %eax,0xe217d8
    write_head();     // clear the log
  109cc4:	e8 07 ff ff ff       	call   109bd0 <write_head>
}
  109cc9:	8b 5c 24 18          	mov    0x18(%esp),%ebx
  109ccd:	83 c4 1c             	add    $0x1c,%esp
  109cd0:	c3                   	ret
  109cd1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  109cd8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  109cdf:	00 

00109ce0 <begin_trans>:
}

void begin_trans(void)
{
  109ce0:	83 ec 08             	sub    $0x8,%esp
    spinlock_acquire(&log.lock);
  109ce3:	c7 04 24 c0 17 e2 00 	movl   $0xe217c0,(%esp)
  109cea:	e8 b1 c3 ff ff       	call   1060a0 <spinlock_acquire>
    while (log.busy) {
  109cef:	a1 d0 17 e2 00       	mov    0xe217d0,%eax
  109cf4:	85 c0                	test   %eax,%eax
  109cf6:	74 27                	je     109d1f <begin_trans+0x3f>
  109cf8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  109cff:	00 
        thread_sleep(&log, &log.lock);
  109d00:	c7 04 24 c0 17 e2 00 	movl   $0xe217c0,(%esp)
  109d07:	ba c0 17 e2 00       	mov    $0xe217c0,%edx
  109d0c:	89 54 24 04          	mov    %edx,0x4(%esp)
  109d10:	e8 eb e6 ff ff       	call   108400 <thread_sleep>
    while (log.busy) {
  109d15:	8b 0d d0 17 e2 00    	mov    0xe217d0,%ecx
  109d1b:	85 c9                	test   %ecx,%ecx
  109d1d:	75 e1                	jne    109d00 <begin_trans+0x20>
    }
    log.busy = 1;
    spinlock_release(&log.lock);
  109d1f:	c7 04 24 c0 17 e2 00 	movl   $0xe217c0,(%esp)
    log.busy = 1;
  109d26:	b8 01 00 00 00       	mov    $0x1,%eax
  109d2b:	a3 d0 17 e2 00       	mov    %eax,0xe217d0
    spinlock_release(&log.lock);
  109d30:	e8 eb c3 ff ff       	call   106120 <spinlock_release>
}
  109d35:	83 c4 08             	add    $0x8,%esp
  109d38:	c3                   	ret
  109d39:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

00109d40 <commit_trans>:

void commit_trans(void)
{
  109d40:	83 ec 04             	sub    $0x4,%esp
    if (log.lh.n > 0) {
  109d43:	a1 d8 17 e2 00       	mov    0xe217d8,%eax
  109d48:	85 c0                	test   %eax,%eax
  109d4a:	7e 17                	jle    109d63 <commit_trans+0x23>
        write_head();     // Write header to disk -- the real commit
  109d4c:	e8 7f fe ff ff       	call   109bd0 <write_head>
        install_trans();  // Now install writes to home locations
  109d51:	e8 ca fd ff ff       	call   109b20 <install_trans>
        log.lh.n = 0;
  109d56:	31 c9                	xor    %ecx,%ecx
  109d58:	89 0d d8 17 e2 00    	mov    %ecx,0xe217d8
        write_head();     // Erase the transaction from the log
  109d5e:	e8 6d fe ff ff       	call   109bd0 <write_head>
    }

    spinlock_acquire(&log.lock);
  109d63:	c7 04 24 c0 17 e2 00 	movl   $0xe217c0,(%esp)
  109d6a:	e8 31 c3 ff ff       	call   1060a0 <spinlock_acquire>
    log.busy = 0;
  109d6f:	31 c0                	xor    %eax,%eax
    thread_wakeup(&log);
  109d71:	c7 04 24 c0 17 e2 00 	movl   $0xe217c0,(%esp)
    log.busy = 0;
  109d78:	a3 d0 17 e2 00       	mov    %eax,0xe217d0
    thread_wakeup(&log);
  109d7d:	e8 ae e6 ff ff       	call   108430 <thread_wakeup>
    spinlock_release(&log.lock);
  109d82:	c7 04 24 c0 17 e2 00 	movl   $0xe217c0,(%esp)
  109d89:	e8 92 c3 ff ff       	call   106120 <spinlock_release>
}
  109d8e:	5a                   	pop    %edx
  109d8f:	c3                   	ret

00109d90 <log_write>:
//   bp = bufcache_read(...)
//   modify bp->data[]
//   log_write(bp)
//   bufcache_release(bp)
void log_write(struct buf *b)
{
  109d90:	57                   	push   %edi
  109d91:	56                   	push   %esi
  109d92:	53                   	push   %ebx
  109d93:	83 ec 18             	sub    $0x18,%esp
    int i;

    if (log.lh.n >= LOGSIZE || log.lh.n >= log.size - 1)
  109d96:	a1 d8 17 e2 00       	mov    0xe217d8,%eax
{
  109d9b:	8b 74 24 28          	mov    0x28(%esp),%esi
    if (log.lh.n >= LOGSIZE || log.lh.n >= log.size - 1)
  109d9f:	8b 15 cc 17 e2 00    	mov    0xe217cc,%edx
  109da5:	83 f8 09             	cmp    $0x9,%eax
  109da8:	0f 8f aa 00 00 00    	jg     109e58 <log_write+0xc8>
  109dae:	8d 4a ff             	lea    -0x1(%edx),%ecx
  109db1:	39 c8                	cmp    %ecx,%eax
  109db3:	0f 8d 9f 00 00 00    	jge    109e58 <log_write+0xc8>
        KERN_PANIC("too big a transaction. %d < %d <= %d",
                   log.size, log.lh.n, LOGSIZE);
    if (!log.busy)
  109db9:	8b 1d d0 17 e2 00    	mov    0xe217d0,%ebx
  109dbf:	85 db                	test   %ebx,%ebx
  109dc1:	0f 84 ce 00 00 00    	je     109e95 <log_write+0x105>
        KERN_PANIC("write outside of trans");

    for (i = 0; i < log.lh.n; i++) {
  109dc7:	8b 15 d8 17 e2 00    	mov    0xe217d8,%edx
  109dcd:	31 db                	xor    %ebx,%ebx
        if (log.lh.sector[i] == b->sector)  // log absorbtion?
            break;
    }
    log.lh.sector[i] = b->sector;
  109dcf:	8b 46 08             	mov    0x8(%esi),%eax
    for (i = 0; i < log.lh.n; i++) {
  109dd2:	85 d2                	test   %edx,%edx
  109dd4:	7f 0f                	jg     109de5 <log_write+0x55>
  109dd6:	eb 16                	jmp    109dee <log_write+0x5e>
  109dd8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  109ddf:	00 
  109de0:	43                   	inc    %ebx
  109de1:	39 d3                	cmp    %edx,%ebx
  109de3:	74 09                	je     109dee <log_write+0x5e>
        if (log.lh.sector[i] == b->sector)  // log absorbtion?
  109de5:	39 04 9d dc 17 e2 00 	cmp    %eax,0xe217dc(,%ebx,4)
  109dec:	75 f2                	jne    109de0 <log_write+0x50>
    log.lh.sector[i] = b->sector;
  109dee:	89 04 9d dc 17 e2 00 	mov    %eax,0xe217dc(,%ebx,4)
    struct buf *lbuf = bufcache_read(b->dev, log.start + i + 1);
  109df5:	a1 c8 17 e2 00       	mov    0xe217c8,%eax
  109dfa:	8d 44 18 01          	lea    0x1(%eax,%ebx,1),%eax
  109dfe:	89 44 24 04          	mov    %eax,0x4(%esp)
  109e02:	8b 46 04             	mov    0x4(%esi),%eax
  109e05:	89 04 24             	mov    %eax,(%esp)
  109e08:	e8 23 fb ff ff       	call   109930 <bufcache_read>
  109e0d:	89 c7                	mov    %eax,%edi
    memmove(lbuf->data, b->data, BSIZE);
  109e0f:	b8 00 02 00 00       	mov    $0x200,%eax
  109e14:	89 44 24 08          	mov    %eax,0x8(%esp)
  109e18:	8d 46 18             	lea    0x18(%esi),%eax
  109e1b:	89 44 24 04          	mov    %eax,0x4(%esp)
  109e1f:	8d 47 18             	lea    0x18(%edi),%eax
  109e22:	89 04 24             	mov    %eax,(%esp)
  109e25:	e8 56 a6 ff ff       	call   104480 <memmove>
    bufcache_write(lbuf);
  109e2a:	89 3c 24             	mov    %edi,(%esp)
  109e2d:	e8 1e fc ff ff       	call   109a50 <bufcache_write>
    bufcache_release(lbuf);
  109e32:	89 3c 24             	mov    %edi,(%esp)
  109e35:	e8 66 fc ff ff       	call   109aa0 <bufcache_release>
    if (i == log.lh.n)
  109e3a:	39 1d d8 17 e2 00    	cmp    %ebx,0xe217d8
  109e40:	75 07                	jne    109e49 <log_write+0xb9>
        log.lh.n++;
  109e42:	43                   	inc    %ebx
  109e43:	89 1d d8 17 e2 00    	mov    %ebx,0xe217d8
    b->flags |= B_DIRTY;  // XXX: prevent eviction
  109e49:	83 0e 04             	orl    $0x4,(%esi)
}
  109e4c:	83 c4 18             	add    $0x18,%esp
  109e4f:	5b                   	pop    %ebx
  109e50:	5e                   	pop    %esi
  109e51:	5f                   	pop    %edi
  109e52:	c3                   	ret
  109e53:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
        KERN_PANIC("too big a transaction. %d < %d <= %d",
  109e58:	89 44 24 10          	mov    %eax,0x10(%esp)
  109e5c:	b8 58 df 10 00       	mov    $0x10df58,%eax
  109e61:	bf 0a 00 00 00       	mov    $0xa,%edi
  109e66:	89 44 24 08          	mov    %eax,0x8(%esp)
  109e6a:	b8 9d 00 00 00       	mov    $0x9d,%eax
  109e6f:	89 7c 24 14          	mov    %edi,0x14(%esp)
  109e73:	89 54 24 0c          	mov    %edx,0xc(%esp)
  109e77:	89 44 24 04          	mov    %eax,0x4(%esp)
  109e7b:	c7 04 24 c3 c8 10 00 	movl   $0x10c8c3,(%esp)
  109e82:	e8 a9 a9 ff ff       	call   104830 <debug_panic>
    if (!log.busy)
  109e87:	8b 1d d0 17 e2 00    	mov    0xe217d0,%ebx
  109e8d:	85 db                	test   %ebx,%ebx
  109e8f:	0f 85 32 ff ff ff    	jne    109dc7 <log_write+0x37>
        KERN_PANIC("write outside of trans");
  109e95:	c7 04 24 c3 c8 10 00 	movl   $0x10c8c3,(%esp)
  109e9c:	ba d1 c8 10 00       	mov    $0x10c8d1,%edx
  109ea1:	b9 a0 00 00 00       	mov    $0xa0,%ecx
  109ea6:	89 54 24 08          	mov    %edx,0x8(%esp)
  109eaa:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  109eae:	e8 7d a9 ff ff       	call   104830 <debug_panic>
  109eb3:	e9 0f ff ff ff       	jmp    109dc7 <log_write+0x37>
  109eb8:	66 90                	xchg   %ax,%ax
  109eba:	66 90                	xchg   %ax,%ax
  109ebc:	66 90                	xchg   %ax,%ax
  109ebe:	66 90                	xchg   %ax,%ax

00109ec0 <read_superblock>:
#include "dinode.h"
#include "log.h"

// Read the super block.
void read_superblock(int dev, struct superblock *sb)
{
  109ec0:	83 ec 14             	sub    $0x14,%esp
    struct buf *bp;

    bp = bufcache_read(dev, 1);  // Block 1 is super block.
  109ec3:	b8 01 00 00 00       	mov    $0x1,%eax
  109ec8:	89 44 24 04          	mov    %eax,0x4(%esp)
  109ecc:	8b 44 24 18          	mov    0x18(%esp),%eax
{
  109ed0:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
  109ed4:	89 74 24 10          	mov    %esi,0x10(%esp)
  109ed8:	8b 74 24 1c          	mov    0x1c(%esp),%esi
    bp = bufcache_read(dev, 1);  // Block 1 is super block.
  109edc:	89 04 24             	mov    %eax,(%esp)
  109edf:	e8 4c fa ff ff       	call   109930 <bufcache_read>
    memmove(sb, bp->data, sizeof(*sb));
  109ee4:	ba 10 00 00 00       	mov    $0x10,%edx
  109ee9:	89 34 24             	mov    %esi,(%esp)
  109eec:	89 54 24 08          	mov    %edx,0x8(%esp)
    bp = bufcache_read(dev, 1);  // Block 1 is super block.
  109ef0:	89 c3                	mov    %eax,%ebx
    memmove(sb, bp->data, sizeof(*sb));
  109ef2:	8d 40 18             	lea    0x18(%eax),%eax
  109ef5:	89 44 24 04          	mov    %eax,0x4(%esp)
  109ef9:	e8 82 a5 ff ff       	call   104480 <memmove>
    bufcache_release(bp);
}
  109efe:	8b 74 24 10          	mov    0x10(%esp),%esi
    bufcache_release(bp);
  109f02:	89 5c 24 18          	mov    %ebx,0x18(%esp)
}
  109f06:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
  109f0a:	83 c4 14             	add    $0x14,%esp
    bufcache_release(bp);
  109f0d:	e9 8e fb ff ff       	jmp    109aa0 <bufcache_release>
  109f12:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  109f18:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  109f1f:	00 

00109f20 <block_zero>:

// Zero a block.
void block_zero(uint32_t dev, uint32_t bno)
{
  109f20:	83 ec 10             	sub    $0x10,%esp
  109f23:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
    struct buf *bp;

    bp = bufcache_read(dev, bno);
  109f27:	8b 44 24 18          	mov    0x18(%esp),%eax
  109f2b:	89 44 24 04          	mov    %eax,0x4(%esp)
  109f2f:	8b 44 24 14          	mov    0x14(%esp),%eax
  109f33:	89 04 24             	mov    %eax,(%esp)
  109f36:	e8 f5 f9 ff ff       	call   109930 <bufcache_read>
    memset(bp->data, 0, BSIZE);
  109f3b:	31 d2                	xor    %edx,%edx
  109f3d:	89 54 24 04          	mov    %edx,0x4(%esp)
    bp = bufcache_read(dev, bno);
  109f41:	89 c3                	mov    %eax,%ebx
    memset(bp->data, 0, BSIZE);
  109f43:	b8 00 02 00 00       	mov    $0x200,%eax
  109f48:	89 44 24 08          	mov    %eax,0x8(%esp)
  109f4c:	8d 43 18             	lea    0x18(%ebx),%eax
  109f4f:	89 04 24             	mov    %eax,(%esp)
  109f52:	e8 e9 a4 ff ff       	call   104440 <memset>
    log_write(bp);
  109f57:	89 1c 24             	mov    %ebx,(%esp)
  109f5a:	e8 31 fe ff ff       	call   109d90 <log_write>
    bufcache_release(bp);
  109f5f:	89 5c 24 14          	mov    %ebx,0x14(%esp)
}
  109f63:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
  109f67:	83 c4 10             	add    $0x10,%esp
    bufcache_release(bp);
  109f6a:	e9 31 fb ff ff       	jmp    109aa0 <bufcache_release>
  109f6f:	90                   	nop

00109f70 <block_alloc>:

// Allocate a zeroed disk block.
uint32_t block_alloc(uint32_t dev)
{
  109f70:	83 ec 34             	sub    $0x34,%esp
    bp = bufcache_read(dev, 1);  // Block 1 is super block.
  109f73:	b8 01 00 00 00       	mov    $0x1,%eax
  109f78:	89 44 24 04          	mov    %eax,0x4(%esp)
  109f7c:	8b 44 24 38          	mov    0x38(%esp),%eax
{
  109f80:	89 5c 24 24          	mov    %ebx,0x24(%esp)
    bp = bufcache_read(dev, 1);  // Block 1 is super block.
  109f84:	89 04 24             	mov    %eax,(%esp)
  109f87:	e8 a4 f9 ff ff       	call   109930 <bufcache_read>
    memmove(sb, bp->data, sizeof(*sb));
  109f8c:	ba 10 00 00 00       	mov    $0x10,%edx
  109f91:	89 54 24 08          	mov    %edx,0x8(%esp)
    bp = bufcache_read(dev, 1);  // Block 1 is super block.
  109f95:	89 c3                	mov    %eax,%ebx
    memmove(sb, bp->data, sizeof(*sb));
  109f97:	83 c0 18             	add    $0x18,%eax
  109f9a:	89 44 24 04          	mov    %eax,0x4(%esp)
  109f9e:	8d 44 24 14          	lea    0x14(%esp),%eax
  109fa2:	89 04 24             	mov    %eax,(%esp)
  109fa5:	e8 d6 a4 ff ff       	call   104480 <memmove>
    bufcache_release(bp);
  109faa:	89 1c 24             	mov    %ebx,(%esp)
  109fad:	e8 ee fa ff ff       	call   109aa0 <bufcache_release>
    struct buf *bp;
    struct superblock sb;

    bp = 0;
    read_superblock(dev, &sb);
    for (b = 0; b < sb.size; b += BPB) {
  109fb2:	8b 4c 24 14          	mov    0x14(%esp),%ecx
  109fb6:	85 c9                	test   %ecx,%ecx
  109fb8:	0f 84 93 00 00 00    	je     10a051 <block_alloc+0xe1>
  109fbe:	89 6c 24 30          	mov    %ebp,0x30(%esp)
  109fc2:	31 ed                	xor    %ebp,%ebp
  109fc4:	89 74 24 28          	mov    %esi,0x28(%esp)
  109fc8:	89 7c 24 2c          	mov    %edi,0x2c(%esp)
        bp = bufcache_read(dev, BBLOCK(b, sb.ninodes));
  109fcc:	8b 44 24 1c          	mov    0x1c(%esp),%eax
  109fd0:	89 ea                	mov    %ebp,%edx
  109fd2:	89 eb                	mov    %ebp,%ebx
  109fd4:	c1 fa 0c             	sar    $0xc,%edx
  109fd7:	c1 e8 03             	shr    $0x3,%eax
  109fda:	8d 44 10 03          	lea    0x3(%eax,%edx,1),%eax
  109fde:	89 44 24 04          	mov    %eax,0x4(%esp)
  109fe2:	8b 44 24 38          	mov    0x38(%esp),%eax
  109fe6:	89 04 24             	mov    %eax,(%esp)
  109fe9:	e8 42 f9 ff ff       	call   109930 <bufcache_read>
  109fee:	89 6c 24 10          	mov    %ebp,0x10(%esp)
  109ff2:	89 c7                	mov    %eax,%edi
        for (bi = 0; bi < BPB && b + bi < sb.size; bi++) {
  109ff4:	8b 44 24 14          	mov    0x14(%esp),%eax
  109ff8:	89 44 24 0c          	mov    %eax,0xc(%esp)
  109ffc:	31 c0                	xor    %eax,%eax
  109ffe:	eb 27                	jmp    10a027 <block_alloc+0xb7>
            m = 1 << (bi % 8);
  10a000:	89 c1                	mov    %eax,%ecx
  10a002:	be 01 00 00 00       	mov    $0x1,%esi
  10a007:	83 e1 07             	and    $0x7,%ecx
  10a00a:	d3 e6                	shl    %cl,%esi
  10a00c:	89 f1                	mov    %esi,%ecx
            if ((bp->data[bi / 8] & m) == 0) {  // Is block free?
  10a00e:	89 c6                	mov    %eax,%esi
  10a010:	c1 fe 03             	sar    $0x3,%esi
  10a013:	0f b6 6c 37 18       	movzbl 0x18(%edi,%esi,1),%ebp
  10a018:	85 cd                	test   %ecx,%ebp
  10a01a:	89 ea                	mov    %ebp,%edx
  10a01c:	74 62                	je     10a080 <block_alloc+0x110>
        for (bi = 0; bi < BPB && b + bi < sb.size; bi++) {
  10a01e:	40                   	inc    %eax
  10a01f:	43                   	inc    %ebx
  10a020:	3d 00 10 00 00       	cmp    $0x1000,%eax
  10a025:	74 06                	je     10a02d <block_alloc+0xbd>
  10a027:	3b 5c 24 0c          	cmp    0xc(%esp),%ebx
  10a02b:	72 d3                	jb     10a000 <block_alloc+0x90>
                bufcache_release(bp);
                block_zero(dev, b + bi);
                return b + bi;
            }
        }
        bufcache_release(bp);
  10a02d:	89 3c 24             	mov    %edi,(%esp)
  10a030:	8b 6c 24 10          	mov    0x10(%esp),%ebp
  10a034:	e8 67 fa ff ff       	call   109aa0 <bufcache_release>
    for (b = 0; b < sb.size; b += BPB) {
  10a039:	81 c5 00 10 00 00    	add    $0x1000,%ebp
  10a03f:	3b 6c 24 14          	cmp    0x14(%esp),%ebp
  10a043:	72 87                	jb     109fcc <block_alloc+0x5c>
  10a045:	8b 74 24 28          	mov    0x28(%esp),%esi
  10a049:	8b 7c 24 2c          	mov    0x2c(%esp),%edi
  10a04d:	8b 6c 24 30          	mov    0x30(%esp),%ebp
    }
    KERN_PANIC("balloc: out of blocks");
  10a051:	c7 04 24 fe c8 10 00 	movl   $0x10c8fe,(%esp)
  10a058:	b8 e8 c8 10 00       	mov    $0x10c8e8,%eax
  10a05d:	ba 35 00 00 00       	mov    $0x35,%edx
  10a062:	89 44 24 08          	mov    %eax,0x8(%esp)
    return 0;
  10a066:	31 db                	xor    %ebx,%ebx
    KERN_PANIC("balloc: out of blocks");
  10a068:	89 54 24 04          	mov    %edx,0x4(%esp)
  10a06c:	e8 bf a7 ff ff       	call   104830 <debug_panic>
}
  10a071:	89 d8                	mov    %ebx,%eax
  10a073:	8b 5c 24 24          	mov    0x24(%esp),%ebx
  10a077:	83 c4 34             	add    $0x34,%esp
  10a07a:	c3                   	ret
  10a07b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
                bp->data[bi / 8] |= m;          // Mark block in use.
  10a080:	08 ca                	or     %cl,%dl
  10a082:	88 54 37 18          	mov    %dl,0x18(%edi,%esi,1)
                log_write(bp);
  10a086:	89 3c 24             	mov    %edi,(%esp)
  10a089:	e8 02 fd ff ff       	call   109d90 <log_write>
                bufcache_release(bp);
  10a08e:	89 3c 24             	mov    %edi,(%esp)
    memset(bp->data, 0, BSIZE);
  10a091:	31 ff                	xor    %edi,%edi
                bufcache_release(bp);
  10a093:	e8 08 fa ff ff       	call   109aa0 <bufcache_release>
    bp = bufcache_read(dev, bno);
  10a098:	8b 44 24 38          	mov    0x38(%esp),%eax
  10a09c:	89 5c 24 04          	mov    %ebx,0x4(%esp)
  10a0a0:	89 04 24             	mov    %eax,(%esp)
  10a0a3:	e8 88 f8 ff ff       	call   109930 <bufcache_read>
    memset(bp->data, 0, BSIZE);
  10a0a8:	b9 00 02 00 00       	mov    $0x200,%ecx
  10a0ad:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  10a0b1:	89 7c 24 04          	mov    %edi,0x4(%esp)
    bp = bufcache_read(dev, bno);
  10a0b5:	89 c6                	mov    %eax,%esi
    memset(bp->data, 0, BSIZE);
  10a0b7:	8d 40 18             	lea    0x18(%eax),%eax
  10a0ba:	89 04 24             	mov    %eax,(%esp)
  10a0bd:	e8 7e a3 ff ff       	call   104440 <memset>
    log_write(bp);
  10a0c2:	89 34 24             	mov    %esi,(%esp)
  10a0c5:	e8 c6 fc ff ff       	call   109d90 <log_write>
    bufcache_release(bp);
  10a0ca:	89 34 24             	mov    %esi,(%esp)
  10a0cd:	e8 ce f9 ff ff       	call   109aa0 <bufcache_release>
}
  10a0d2:	89 d8                	mov    %ebx,%eax
                return b + bi;
  10a0d4:	8b 74 24 28          	mov    0x28(%esp),%esi
  10a0d8:	8b 7c 24 2c          	mov    0x2c(%esp),%edi
  10a0dc:	8b 6c 24 30          	mov    0x30(%esp),%ebp
}
  10a0e0:	8b 5c 24 24          	mov    0x24(%esp),%ebx
  10a0e4:	83 c4 34             	add    $0x34,%esp
  10a0e7:	c3                   	ret
  10a0e8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10a0ef:	00 

0010a0f0 <block_free>:

// Free a disk block.
void block_free(uint32_t dev, uint32_t b)
{
  10a0f0:	83 ec 2c             	sub    $0x2c,%esp
    bp = bufcache_read(dev, 1);  // Block 1 is super block.
  10a0f3:	b9 01 00 00 00       	mov    $0x1,%ecx
{
  10a0f8:	89 74 24 24          	mov    %esi,0x24(%esp)
  10a0fc:	8b 74 24 30          	mov    0x30(%esp),%esi
    bp = bufcache_read(dev, 1);  // Block 1 is super block.
  10a100:	89 4c 24 04          	mov    %ecx,0x4(%esp)
{
  10a104:	89 5c 24 20          	mov    %ebx,0x20(%esp)
  10a108:	8b 5c 24 34          	mov    0x34(%esp),%ebx
  10a10c:	89 7c 24 28          	mov    %edi,0x28(%esp)
    bp = bufcache_read(dev, 1);  // Block 1 is super block.
  10a110:	89 34 24             	mov    %esi,(%esp)
  10a113:	e8 18 f8 ff ff       	call   109930 <bufcache_read>
    memmove(sb, bp->data, sizeof(*sb));
  10a118:	ba 10 00 00 00       	mov    $0x10,%edx
  10a11d:	89 54 24 08          	mov    %edx,0x8(%esp)
    bp = bufcache_read(dev, 1);  // Block 1 is super block.
  10a121:	89 c7                	mov    %eax,%edi
    memmove(sb, bp->data, sizeof(*sb));
  10a123:	83 c0 18             	add    $0x18,%eax
  10a126:	89 44 24 04          	mov    %eax,0x4(%esp)
  10a12a:	8d 44 24 10          	lea    0x10(%esp),%eax
  10a12e:	89 04 24             	mov    %eax,(%esp)
  10a131:	e8 4a a3 ff ff       	call   104480 <memmove>
    bufcache_release(bp);
  10a136:	89 3c 24             	mov    %edi,(%esp)
  10a139:	e8 62 f9 ff ff       	call   109aa0 <bufcache_release>
    struct buf *bp;
    struct superblock sb;
    int bi, m;

    read_superblock(dev, &sb);
    bp = bufcache_read(dev, BBLOCK(b, sb.ninodes));
  10a13e:	8b 44 24 18          	mov    0x18(%esp),%eax
  10a142:	89 da                	mov    %ebx,%edx
  10a144:	89 34 24             	mov    %esi,(%esp)
  10a147:	c1 ea 0c             	shr    $0xc,%edx
  10a14a:	c1 e8 03             	shr    $0x3,%eax
  10a14d:	8d 44 10 03          	lea    0x3(%eax,%edx,1),%eax
  10a151:	89 44 24 04          	mov    %eax,0x4(%esp)
  10a155:	e8 d6 f7 ff ff       	call   109930 <bufcache_read>
    bi = b % BPB;
    m = 1 << (bi % 8);
  10a15a:	89 d9                	mov    %ebx,%ecx
    if ((bp->data[bi / 8] & m) == 0)
  10a15c:	c1 fb 03             	sar    $0x3,%ebx
    m = 1 << (bi % 8);
  10a15f:	83 e1 07             	and    $0x7,%ecx
    if ((bp->data[bi / 8] & m) == 0)
  10a162:	81 e3 ff 01 00 00    	and    $0x1ff,%ebx
    bp = bufcache_read(dev, BBLOCK(b, sb.ninodes));
  10a168:	89 c6                	mov    %eax,%esi
    m = 1 << (bi % 8);
  10a16a:	b8 01 00 00 00       	mov    $0x1,%eax
  10a16f:	d3 e0                	shl    %cl,%eax
    if ((bp->data[bi / 8] & m) == 0)
  10a171:	0f b6 4c 1e 18       	movzbl 0x18(%esi,%ebx,1),%ecx
  10a176:	85 c1                	test   %eax,%ecx
  10a178:	89 ca                	mov    %ecx,%edx
  10a17a:	74 2c                	je     10a1a8 <block_free+0xb8>
        KERN_PANIC("freeing free block");
    bp->data[bi / 8] &= ~m;
  10a17c:	f6 d0                	not    %al
  10a17e:	20 d0                	and    %dl,%al
  10a180:	88 44 1e 18          	mov    %al,0x18(%esi,%ebx,1)
    log_write(bp);
  10a184:	89 34 24             	mov    %esi,(%esp)
  10a187:	e8 04 fc ff ff       	call   109d90 <log_write>
    bufcache_release(bp);
  10a18c:	89 34 24             	mov    %esi,(%esp)
  10a18f:	e8 0c f9 ff ff       	call   109aa0 <bufcache_release>
}
  10a194:	8b 5c 24 20          	mov    0x20(%esp),%ebx
  10a198:	8b 74 24 24          	mov    0x24(%esp),%esi
  10a19c:	8b 7c 24 28          	mov    0x28(%esp),%edi
  10a1a0:	83 c4 2c             	add    $0x2c,%esp
  10a1a3:	c3                   	ret
  10a1a4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  10a1a8:	89 44 24 0c          	mov    %eax,0xc(%esp)
        KERN_PANIC("freeing free block");
  10a1ac:	ba 45 00 00 00       	mov    $0x45,%edx
  10a1b1:	b8 0e c9 10 00       	mov    $0x10c90e,%eax
  10a1b6:	89 44 24 08          	mov    %eax,0x8(%esp)
  10a1ba:	89 54 24 04          	mov    %edx,0x4(%esp)
  10a1be:	c7 04 24 fe c8 10 00 	movl   $0x10c8fe,(%esp)
  10a1c5:	e8 66 a6 ff ff       	call   104830 <debug_panic>
    bp->data[bi / 8] &= ~m;
  10a1ca:	0f b6 54 1e 18       	movzbl 0x18(%esi,%ebx,1),%edx
  10a1cf:	8b 44 24 0c          	mov    0xc(%esp),%eax
  10a1d3:	eb a7                	jmp    10a17c <block_free+0x8c>
  10a1d5:	66 90                	xchg   %ax,%ax
  10a1d7:	66 90                	xchg   %ax,%ax
  10a1d9:	66 90                	xchg   %ax,%ax
  10a1db:	66 90                	xchg   %ax,%ax
  10a1dd:	66 90                	xchg   %ax,%ax
  10a1df:	90                   	nop

0010a1e0 <bmap>:
/**
 * Return the disk block address of the nth block in inode ip.
 * If there is no such block, bmap allocates one.
 */
static uint32_t bmap(struct inode *ip, uint32_t bn)
{
  10a1e0:	83 ec 1c             	sub    $0x1c,%esp
    uint32_t addr, *a;
    struct buf *bp;

    if (bn < NDIRECT) {
  10a1e3:	83 fa 0b             	cmp    $0xb,%edx
{
  10a1e6:	89 5c 24 18          	mov    %ebx,0x18(%esp)
  10a1ea:	89 c3                	mov    %eax,%ebx
    if (bn < NDIRECT) {
  10a1ec:	0f 86 7e 00 00 00    	jbe    10a270 <bmap+0x90>
        if ((addr = ip->addrs[bn]) == 0)
            ip->addrs[bn] = addr = block_alloc(ip->dev);
        return addr;
    }
    bn -= NDIRECT;
  10a1f2:	83 ea 0c             	sub    $0xc,%edx

    if (bn < NINDIRECT) {
  10a1f5:	83 fa 7f             	cmp    $0x7f,%edx
  10a1f8:	77 46                	ja     10a240 <bmap+0x60>
        // Load indirect block, allocating if necessary.
        if ((addr = ip->addrs[NDIRECT]) == 0)
  10a1fa:	8b 40 4c             	mov    0x4c(%eax),%eax
  10a1fd:	85 c0                	test   %eax,%eax
  10a1ff:	0f 84 db 00 00 00    	je     10a2e0 <bmap+0x100>
            ip->addrs[NDIRECT] = addr = block_alloc(ip->dev);
        bp = bufcache_read(ip->dev, addr);
  10a205:	89 44 24 04          	mov    %eax,0x4(%esp)
  10a209:	89 54 24 0c          	mov    %edx,0xc(%esp)
  10a20d:	8b 03                	mov    (%ebx),%eax
  10a20f:	89 04 24             	mov    %eax,(%esp)
  10a212:	e8 19 f7 ff ff       	call   109930 <bufcache_read>
        a = (uint32_t *) bp->data;
        if ((addr = a[bn]) == 0) {
  10a217:	8b 54 24 0c          	mov    0xc(%esp),%edx
  10a21b:	8d 54 90 18          	lea    0x18(%eax,%edx,4),%edx
        bp = bufcache_read(ip->dev, addr);
  10a21f:	89 c1                	mov    %eax,%ecx
        if ((addr = a[bn]) == 0) {
  10a221:	8b 02                	mov    (%edx),%eax
  10a223:	85 c0                	test   %eax,%eax
  10a225:	74 79                	je     10a2a0 <bmap+0xc0>
            a[bn] = addr = block_alloc(ip->dev);
            log_write(bp);
        }
        bufcache_release(bp);
  10a227:	89 0c 24             	mov    %ecx,(%esp)
  10a22a:	89 44 24 0c          	mov    %eax,0xc(%esp)
  10a22e:	e8 6d f8 ff ff       	call   109aa0 <bufcache_release>
        return addr;
  10a233:	8b 44 24 0c          	mov    0xc(%esp),%eax
    }

    KERN_PANIC("bmap: out of range");
    return 0;
}
  10a237:	8b 5c 24 18          	mov    0x18(%esp),%ebx
  10a23b:	83 c4 1c             	add    $0x1c,%esp
  10a23e:	c3                   	ret
  10a23f:	90                   	nop
    KERN_PANIC("bmap: out of range");
  10a240:	c7 04 24 34 c9 10 00 	movl   $0x10c934,(%esp)
  10a247:	b8 21 c9 10 00       	mov    $0x10c921,%eax
  10a24c:	ba fd 00 00 00       	mov    $0xfd,%edx
  10a251:	89 44 24 08          	mov    %eax,0x8(%esp)
  10a255:	89 54 24 04          	mov    %edx,0x4(%esp)
  10a259:	e8 d2 a5 ff ff       	call   104830 <debug_panic>
}
  10a25e:	8b 5c 24 18          	mov    0x18(%esp),%ebx
    return 0;
  10a262:	31 c0                	xor    %eax,%eax
}
  10a264:	83 c4 1c             	add    $0x1c,%esp
  10a267:	c3                   	ret
  10a268:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10a26f:	00 
        if ((addr = ip->addrs[bn]) == 0)
  10a270:	83 c2 04             	add    $0x4,%edx
  10a273:	8b 44 90 0c          	mov    0xc(%eax,%edx,4),%eax
  10a277:	85 c0                	test   %eax,%eax
  10a279:	75 bc                	jne    10a237 <bmap+0x57>
  10a27b:	89 54 24 0c          	mov    %edx,0xc(%esp)
            ip->addrs[bn] = addr = block_alloc(ip->dev);
  10a27f:	8b 03                	mov    (%ebx),%eax
  10a281:	89 04 24             	mov    %eax,(%esp)
  10a284:	e8 e7 fc ff ff       	call   109f70 <block_alloc>
  10a289:	8b 54 24 0c          	mov    0xc(%esp),%edx
  10a28d:	89 44 93 0c          	mov    %eax,0xc(%ebx,%edx,4)
}
  10a291:	8b 5c 24 18          	mov    0x18(%esp),%ebx
  10a295:	83 c4 1c             	add    $0x1c,%esp
  10a298:	c3                   	ret
  10a299:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  10a2a0:	89 4c 24 14          	mov    %ecx,0x14(%esp)
            a[bn] = addr = block_alloc(ip->dev);
  10a2a4:	8b 03                	mov    (%ebx),%eax
  10a2a6:	89 54 24 0c          	mov    %edx,0xc(%esp)
  10a2aa:	89 04 24             	mov    %eax,(%esp)
  10a2ad:	e8 be fc ff ff       	call   109f70 <block_alloc>
            log_write(bp);
  10a2b2:	8b 4c 24 14          	mov    0x14(%esp),%ecx
            a[bn] = addr = block_alloc(ip->dev);
  10a2b6:	8b 54 24 0c          	mov    0xc(%esp),%edx
            log_write(bp);
  10a2ba:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
            a[bn] = addr = block_alloc(ip->dev);
  10a2be:	89 02                	mov    %eax,(%edx)
            log_write(bp);
  10a2c0:	89 0c 24             	mov    %ecx,(%esp)
            a[bn] = addr = block_alloc(ip->dev);
  10a2c3:	89 44 24 10          	mov    %eax,0x10(%esp)
            log_write(bp);
  10a2c7:	e8 c4 fa ff ff       	call   109d90 <log_write>
  10a2cc:	8b 44 24 10          	mov    0x10(%esp),%eax
  10a2d0:	8b 4c 24 0c          	mov    0xc(%esp),%ecx
  10a2d4:	e9 4e ff ff ff       	jmp    10a227 <bmap+0x47>
  10a2d9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  10a2e0:	89 54 24 0c          	mov    %edx,0xc(%esp)
            ip->addrs[NDIRECT] = addr = block_alloc(ip->dev);
  10a2e4:	8b 03                	mov    (%ebx),%eax
  10a2e6:	89 04 24             	mov    %eax,(%esp)
  10a2e9:	e8 82 fc ff ff       	call   109f70 <block_alloc>
  10a2ee:	8b 54 24 0c          	mov    0xc(%esp),%edx
  10a2f2:	89 43 4c             	mov    %eax,0x4c(%ebx)
  10a2f5:	e9 0b ff ff ff       	jmp    10a205 <bmap+0x25>
  10a2fa:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

0010a300 <inode_init>:
{
  10a300:	83 ec 04             	sub    $0x4,%esp
    spinlock_init(&inode_cache.lock);
  10a303:	c7 04 24 20 18 e2 00 	movl   $0xe21820,(%esp)
  10a30a:	e8 01 bd ff ff       	call   106010 <spinlock_init>
}
  10a30f:	58                   	pop    %eax
  10a310:	c3                   	ret
  10a311:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  10a318:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10a31f:	00 

0010a320 <inode_update>:
{
  10a320:	56                   	push   %esi
  10a321:	53                   	push   %ebx
  10a322:	83 ec 0c             	sub    $0xc,%esp
  10a325:	8b 5c 24 18          	mov    0x18(%esp),%ebx
    bp = bufcache_read(ip->dev, IBLOCK(ip->inum));
  10a329:	8b 43 04             	mov    0x4(%ebx),%eax
    memmove(dip->addrs, ip->addrs, sizeof(ip->addrs));
  10a32c:	83 c3 1c             	add    $0x1c,%ebx
    bp = bufcache_read(ip->dev, IBLOCK(ip->inum));
  10a32f:	c1 e8 03             	shr    $0x3,%eax
  10a332:	83 c0 02             	add    $0x2,%eax
  10a335:	89 44 24 04          	mov    %eax,0x4(%esp)
  10a339:	8b 43 e4             	mov    -0x1c(%ebx),%eax
  10a33c:	89 04 24             	mov    %eax,(%esp)
  10a33f:	e8 ec f5 ff ff       	call   109930 <bufcache_read>
    dip->type = ip->type;
  10a344:	8b 53 f8             	mov    -0x8(%ebx),%edx
  10a347:	8b 4b f4             	mov    -0xc(%ebx),%ecx
    bp = bufcache_read(ip->dev, IBLOCK(ip->inum));
  10a34a:	89 c6                	mov    %eax,%esi
    dip = (struct dinode *) bp->data + ip->inum % IPB;
  10a34c:	8b 43 e8             	mov    -0x18(%ebx),%eax
  10a34f:	83 e0 07             	and    $0x7,%eax
  10a352:	c1 e0 06             	shl    $0x6,%eax
    dip->type = ip->type;
  10a355:	89 54 06 1c          	mov    %edx,0x1c(%esi,%eax,1)
    dip->size = ip->size;
  10a359:	8b 53 fc             	mov    -0x4(%ebx),%edx
    dip->type = ip->type;
  10a35c:	89 4c 06 18          	mov    %ecx,0x18(%esi,%eax,1)
    dip->size = ip->size;
  10a360:	89 54 06 20          	mov    %edx,0x20(%esi,%eax,1)
    memmove(dip->addrs, ip->addrs, sizeof(ip->addrs));
  10a364:	8d 44 06 24          	lea    0x24(%esi,%eax,1),%eax
  10a368:	ba 34 00 00 00       	mov    $0x34,%edx
  10a36d:	89 54 24 08          	mov    %edx,0x8(%esp)
  10a371:	89 5c 24 04          	mov    %ebx,0x4(%esp)
  10a375:	89 04 24             	mov    %eax,(%esp)
  10a378:	e8 03 a1 ff ff       	call   104480 <memmove>
    log_write(bp);
  10a37d:	89 34 24             	mov    %esi,(%esp)
  10a380:	e8 0b fa ff ff       	call   109d90 <log_write>
    bufcache_release(bp);
  10a385:	89 74 24 18          	mov    %esi,0x18(%esp)
}
  10a389:	83 c4 0c             	add    $0xc,%esp
  10a38c:	5b                   	pop    %ebx
  10a38d:	5e                   	pop    %esi
    bufcache_release(bp);
  10a38e:	e9 0d f7 ff ff       	jmp    109aa0 <bufcache_release>
  10a393:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  10a398:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10a39f:	00 

0010a3a0 <inode_get>:
{
  10a3a0:	57                   	push   %edi
  10a3a1:	56                   	push   %esi
  10a3a2:	53                   	push   %ebx
    empty = 0;
  10a3a3:	31 db                	xor    %ebx,%ebx
{
  10a3a5:	83 ec 10             	sub    $0x10,%esp
    spinlock_acquire(&inode_cache.lock);
  10a3a8:	c7 04 24 20 18 e2 00 	movl   $0xe21820,(%esp)
{
  10a3af:	8b 74 24 20          	mov    0x20(%esp),%esi
  10a3b3:	8b 7c 24 24          	mov    0x24(%esp),%edi
    spinlock_acquire(&inode_cache.lock);
  10a3b7:	e8 e4 bc ff ff       	call   1060a0 <spinlock_acquire>
    for (ip = &inode_cache.inode[0]; ip < &inode_cache.inode[NINODE]; ip++) {
  10a3bc:	b8 28 18 e2 00       	mov    $0xe21828,%eax
  10a3c1:	eb 13                	jmp    10a3d6 <inode_get+0x36>
  10a3c3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
        if (ip->ref > 0 && ip->dev == dev && ip->inum == inum) {
  10a3c8:	39 30                	cmp    %esi,(%eax)
  10a3ca:	74 64                	je     10a430 <inode_get+0x90>
    for (ip = &inode_cache.inode[0]; ip < &inode_cache.inode[NINODE]; ip++) {
  10a3cc:	83 c0 50             	add    $0x50,%eax
  10a3cf:	3d c8 27 e2 00       	cmp    $0xe227c8,%eax
  10a3d4:	74 2a                	je     10a400 <inode_get+0x60>
        if (ip->ref > 0 && ip->dev == dev && ip->inum == inum) {
  10a3d6:	8b 50 08             	mov    0x8(%eax),%edx
  10a3d9:	85 d2                	test   %edx,%edx
  10a3db:	7f eb                	jg     10a3c8 <inode_get+0x28>
        if (empty == 0 && ip->ref == 0)  // Remember empty slot.
  10a3dd:	85 db                	test   %ebx,%ebx
  10a3df:	75 eb                	jne    10a3cc <inode_get+0x2c>
  10a3e1:	85 d2                	test   %edx,%edx
  10a3e3:	75 71                	jne    10a456 <inode_get+0xb6>
            empty = ip;
  10a3e5:	89 c3                	mov    %eax,%ebx
    for (ip = &inode_cache.inode[0]; ip < &inode_cache.inode[NINODE]; ip++) {
  10a3e7:	83 c0 50             	add    $0x50,%eax
  10a3ea:	3d c8 27 e2 00       	cmp    $0xe227c8,%eax
  10a3ef:	75 e5                	jne    10a3d6 <inode_get+0x36>
  10a3f1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  10a3f8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10a3ff:	00 
    if (empty == 0)
  10a400:	85 db                	test   %ebx,%ebx
  10a402:	74 6c                	je     10a470 <inode_get+0xd0>
    ip->dev = dev;
  10a404:	89 33                	mov    %esi,(%ebx)
    ip->inum = inum;
  10a406:	89 7b 04             	mov    %edi,0x4(%ebx)
    ip->ref = 1;
  10a409:	c7 43 08 01 00 00 00 	movl   $0x1,0x8(%ebx)
    ip->flags = 0;
  10a410:	c7 43 0c 00 00 00 00 	movl   $0x0,0xc(%ebx)
    spinlock_release(&inode_cache.lock);
  10a417:	c7 04 24 20 18 e2 00 	movl   $0xe21820,(%esp)
  10a41e:	e8 fd bc ff ff       	call   106120 <spinlock_release>
}
  10a423:	83 c4 10             	add    $0x10,%esp
  10a426:	89 d8                	mov    %ebx,%eax
  10a428:	5b                   	pop    %ebx
  10a429:	5e                   	pop    %esi
  10a42a:	5f                   	pop    %edi
  10a42b:	c3                   	ret
  10a42c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        if (ip->ref > 0 && ip->dev == dev && ip->inum == inum) {
  10a430:	39 78 04             	cmp    %edi,0x4(%eax)
  10a433:	75 97                	jne    10a3cc <inode_get+0x2c>
            ip->ref++;
  10a435:	89 44 24 0c          	mov    %eax,0xc(%esp)
  10a439:	42                   	inc    %edx
  10a43a:	89 50 08             	mov    %edx,0x8(%eax)
            spinlock_release(&inode_cache.lock);
  10a43d:	c7 04 24 20 18 e2 00 	movl   $0xe21820,(%esp)
  10a444:	e8 d7 bc ff ff       	call   106120 <spinlock_release>
            return ip;
  10a449:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
}
  10a44d:	83 c4 10             	add    $0x10,%esp
  10a450:	89 d8                	mov    %ebx,%eax
  10a452:	5b                   	pop    %ebx
  10a453:	5e                   	pop    %esi
  10a454:	5f                   	pop    %edi
  10a455:	c3                   	ret
    for (ip = &inode_cache.inode[0]; ip < &inode_cache.inode[NINODE]; ip++) {
  10a456:	83 c0 50             	add    $0x50,%eax
  10a459:	3d c8 27 e2 00       	cmp    $0xe227c8,%eax
  10a45e:	74 10                	je     10a470 <inode_get+0xd0>
        if (ip->ref > 0 && ip->dev == dev && ip->inum == inum) {
  10a460:	8b 50 08             	mov    0x8(%eax),%edx
  10a463:	85 d2                	test   %edx,%edx
  10a465:	0f 8f 5d ff ff ff    	jg     10a3c8 <inode_get+0x28>
  10a46b:	e9 71 ff ff ff       	jmp    10a3e1 <inode_get+0x41>
        KERN_PANIC("inode_get: no inodes");
  10a470:	c7 04 24 34 c9 10 00 	movl   $0x10c934,(%esp)
  10a477:	b8 44 c9 10 00       	mov    $0x10c944,%eax
  10a47c:	ba 69 00 00 00       	mov    $0x69,%edx
  10a481:	89 44 24 08          	mov    %eax,0x8(%esp)
  10a485:	31 db                	xor    %ebx,%ebx
  10a487:	89 54 24 04          	mov    %edx,0x4(%esp)
  10a48b:	e8 a0 a3 ff ff       	call   104830 <debug_panic>
  10a490:	e9 6f ff ff ff       	jmp    10a404 <inode_get+0x64>
  10a495:	8d 76 00             	lea    0x0(%esi),%esi
  10a498:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10a49f:	00 

0010a4a0 <inode_alloc>:
{
  10a4a0:	83 ec 2c             	sub    $0x2c,%esp
  10a4a3:	89 74 24 24          	mov    %esi,0x24(%esp)
  10a4a7:	8b 74 24 30          	mov    0x30(%esp),%esi
    read_superblock(dev, &sb);
  10a4ab:	8d 44 24 10          	lea    0x10(%esp),%eax
  10a4af:	89 44 24 04          	mov    %eax,0x4(%esp)
  10a4b3:	89 34 24             	mov    %esi,(%esp)
  10a4b6:	e8 05 fa ff ff       	call   109ec0 <read_superblock>
    for (inum = 1; inum < sb.ninodes; inum++) {
  10a4bb:	83 7c 24 18 01       	cmpl   $0x1,0x18(%esp)
  10a4c0:	0f 86 b2 00 00 00    	jbe    10a578 <inode_alloc+0xd8>
  10a4c6:	89 5c 24 20          	mov    %ebx,0x20(%esp)
  10a4ca:	bb 01 00 00 00       	mov    $0x1,%ebx
  10a4cf:	89 7c 24 28          	mov    %edi,0x28(%esp)
  10a4d3:	eb 16                	jmp    10a4eb <inode_alloc+0x4b>
  10a4d5:	8d 76 00             	lea    0x0(%esi),%esi
        bufcache_release(bp);
  10a4d8:	89 3c 24             	mov    %edi,(%esp)
    for (inum = 1; inum < sb.ninodes; inum++) {
  10a4db:	43                   	inc    %ebx
        bufcache_release(bp);
  10a4dc:	e8 bf f5 ff ff       	call   109aa0 <bufcache_release>
    for (inum = 1; inum < sb.ninodes; inum++) {
  10a4e1:	3b 5c 24 18          	cmp    0x18(%esp),%ebx
  10a4e5:	0f 83 85 00 00 00    	jae    10a570 <inode_alloc+0xd0>
        bp = bufcache_read(dev, IBLOCK(inum));
  10a4eb:	89 34 24             	mov    %esi,(%esp)
  10a4ee:	89 d8                	mov    %ebx,%eax
  10a4f0:	c1 e8 03             	shr    $0x3,%eax
  10a4f3:	83 c0 02             	add    $0x2,%eax
  10a4f6:	89 44 24 04          	mov    %eax,0x4(%esp)
  10a4fa:	e8 31 f4 ff ff       	call   109930 <bufcache_read>
  10a4ff:	89 c7                	mov    %eax,%edi
        dip = (struct dinode *) bp->data + inum % IPB;
  10a501:	89 d8                	mov    %ebx,%eax
  10a503:	83 e0 07             	and    $0x7,%eax
  10a506:	c1 e0 06             	shl    $0x6,%eax
  10a509:	8d 54 07 18          	lea    0x18(%edi,%eax,1),%edx
        if (dip->type == 0) {  // a free inode
  10a50d:	66 83 3a 00          	cmpw   $0x0,(%edx)
  10a511:	75 c5                	jne    10a4d8 <inode_alloc+0x38>
            memset(dip, 0, sizeof(*dip));
  10a513:	89 14 24             	mov    %edx,(%esp)
  10a516:	b9 40 00 00 00       	mov    $0x40,%ecx
  10a51b:	31 c0                	xor    %eax,%eax
  10a51d:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  10a521:	89 44 24 04          	mov    %eax,0x4(%esp)
  10a525:	89 54 24 0c          	mov    %edx,0xc(%esp)
  10a529:	e8 12 9f ff ff       	call   104440 <memset>
            dip->type = type;
  10a52e:	0f bf 44 24 34       	movswl 0x34(%esp),%eax
  10a533:	8b 54 24 0c          	mov    0xc(%esp),%edx
  10a537:	66 89 02             	mov    %ax,(%edx)
            log_write(bp);  // mark it allocated on the disk
  10a53a:	89 3c 24             	mov    %edi,(%esp)
  10a53d:	e8 4e f8 ff ff       	call   109d90 <log_write>
            bufcache_release(bp);
  10a542:	89 3c 24             	mov    %edi,(%esp)
  10a545:	e8 56 f5 ff ff       	call   109aa0 <bufcache_release>
            return inode_get(dev, inum);
  10a54a:	89 5c 24 04          	mov    %ebx,0x4(%esp)
  10a54e:	89 34 24             	mov    %esi,(%esp)
  10a551:	e8 4a fe ff ff       	call   10a3a0 <inode_get>
  10a556:	8b 5c 24 20          	mov    0x20(%esp),%ebx
  10a55a:	8b 7c 24 28          	mov    0x28(%esp),%edi
}
  10a55e:	8b 74 24 24          	mov    0x24(%esp),%esi
  10a562:	83 c4 2c             	add    $0x2c,%esp
  10a565:	c3                   	ret
  10a566:	66 90                	xchg   %ax,%ax
  10a568:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10a56f:	00 
  10a570:	8b 5c 24 20          	mov    0x20(%esp),%ebx
  10a574:	8b 7c 24 28          	mov    0x28(%esp),%edi
    KERN_PANIC("inode_alloc: no inodes");
  10a578:	c7 04 24 34 c9 10 00 	movl   $0x10c934,(%esp)
  10a57f:	b8 59 c9 10 00       	mov    $0x10c959,%eax
  10a584:	ba 38 00 00 00       	mov    $0x38,%edx
  10a589:	89 44 24 08          	mov    %eax,0x8(%esp)
  10a58d:	89 54 24 04          	mov    %edx,0x4(%esp)
  10a591:	e8 9a a2 ff ff       	call   104830 <debug_panic>
}
  10a596:	8b 74 24 24          	mov    0x24(%esp),%esi
    return NULL;
  10a59a:	31 c0                	xor    %eax,%eax
}
  10a59c:	83 c4 2c             	add    $0x2c,%esp
  10a59f:	c3                   	ret

0010a5a0 <inode_dup>:
{
  10a5a0:	83 ec 08             	sub    $0x8,%esp
  10a5a3:	89 5c 24 04          	mov    %ebx,0x4(%esp)
  10a5a7:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
    spinlock_acquire(&inode_cache.lock);
  10a5ab:	c7 04 24 20 18 e2 00 	movl   $0xe21820,(%esp)
  10a5b2:	e8 e9 ba ff ff       	call   1060a0 <spinlock_acquire>
    ip->ref++;
  10a5b7:	ff 43 08             	incl   0x8(%ebx)
    spinlock_release(&inode_cache.lock);
  10a5ba:	c7 04 24 20 18 e2 00 	movl   $0xe21820,(%esp)
  10a5c1:	e8 5a bb ff ff       	call   106120 <spinlock_release>
}
  10a5c6:	89 d8                	mov    %ebx,%eax
  10a5c8:	8b 5c 24 04          	mov    0x4(%esp),%ebx
  10a5cc:	83 c4 08             	add    $0x8,%esp
  10a5cf:	c3                   	ret

0010a5d0 <inode_lock>:
{
  10a5d0:	83 ec 14             	sub    $0x14,%esp
  10a5d3:	89 5c 24 10          	mov    %ebx,0x10(%esp)
  10a5d7:	8b 5c 24 18          	mov    0x18(%esp),%ebx
    if (ip == 0 || ip->ref < 1)
  10a5db:	85 db                	test   %ebx,%ebx
  10a5dd:	74 61                	je     10a640 <inode_lock+0x70>
  10a5df:	8b 43 08             	mov    0x8(%ebx),%eax
  10a5e2:	85 c0                	test   %eax,%eax
  10a5e4:	7e 5a                	jle    10a640 <inode_lock+0x70>
    spinlock_acquire(&inode_cache.lock);
  10a5e6:	c7 04 24 20 18 e2 00 	movl   $0xe21820,(%esp)
  10a5ed:	e8 ae ba ff ff       	call   1060a0 <spinlock_acquire>
    while (ip->flags & I_BUSY)
  10a5f2:	8b 43 0c             	mov    0xc(%ebx),%eax
  10a5f5:	a8 01                	test   $0x1,%al
  10a5f7:	74 1f                	je     10a618 <inode_lock+0x48>
  10a5f9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        thread_sleep(ip, &inode_cache.lock);
  10a600:	89 1c 24             	mov    %ebx,(%esp)
  10a603:	b8 20 18 e2 00       	mov    $0xe21820,%eax
  10a608:	89 44 24 04          	mov    %eax,0x4(%esp)
  10a60c:	e8 ef dd ff ff       	call   108400 <thread_sleep>
    while (ip->flags & I_BUSY)
  10a611:	8b 43 0c             	mov    0xc(%ebx),%eax
  10a614:	a8 01                	test   $0x1,%al
  10a616:	75 e8                	jne    10a600 <inode_lock+0x30>
    ip->flags |= I_BUSY;
  10a618:	83 c8 01             	or     $0x1,%eax
  10a61b:	89 43 0c             	mov    %eax,0xc(%ebx)
    spinlock_release(&inode_cache.lock);
  10a61e:	c7 04 24 20 18 e2 00 	movl   $0xe21820,(%esp)
  10a625:	e8 f6 ba ff ff       	call   106120 <spinlock_release>
    if (!(ip->flags & I_VALID)) {
  10a62a:	f6 43 0c 02          	testb  $0x2,0xc(%ebx)
  10a62e:	74 30                	je     10a660 <inode_lock+0x90>
}
  10a630:	8b 5c 24 10          	mov    0x10(%esp),%ebx
  10a634:	83 c4 14             	add    $0x14,%esp
  10a637:	c3                   	ret
  10a638:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10a63f:	00 
        KERN_PANIC("inode_lock");
  10a640:	c7 04 24 34 c9 10 00 	movl   $0x10c934,(%esp)
  10a647:	b8 70 c9 10 00       	mov    $0x10c970,%eax
  10a64c:	89 44 24 08          	mov    %eax,0x8(%esp)
  10a650:	b8 8b 00 00 00       	mov    $0x8b,%eax
  10a655:	89 44 24 04          	mov    %eax,0x4(%esp)
  10a659:	e8 d2 a1 ff ff       	call   104830 <debug_panic>
  10a65e:	eb 86                	jmp    10a5e6 <inode_lock+0x16>
        bp = bufcache_read(ip->dev, IBLOCK(ip->inum));
  10a660:	8b 43 04             	mov    0x4(%ebx),%eax
  10a663:	c1 e8 03             	shr    $0x3,%eax
  10a666:	83 c0 02             	add    $0x2,%eax
  10a669:	89 44 24 04          	mov    %eax,0x4(%esp)
  10a66d:	8b 03                	mov    (%ebx),%eax
  10a66f:	89 04 24             	mov    %eax,(%esp)
  10a672:	e8 b9 f2 ff ff       	call   109930 <bufcache_read>
  10a677:	89 c2                	mov    %eax,%edx
        dip = (struct dinode *) bp->data + ip->inum % IPB;
  10a679:	8b 43 04             	mov    0x4(%ebx),%eax
  10a67c:	89 54 24 0c          	mov    %edx,0xc(%esp)
  10a680:	83 e0 07             	and    $0x7,%eax
  10a683:	c1 e0 06             	shl    $0x6,%eax
  10a686:	8d 44 02 18          	lea    0x18(%edx,%eax,1),%eax
        ip->type = dip->type;
  10a68a:	8b 48 04             	mov    0x4(%eax),%ecx
        memmove(ip->addrs, dip->addrs, sizeof(ip->addrs));
  10a68d:	83 c0 0c             	add    $0xc,%eax
        ip->type = dip->type;
  10a690:	8b 50 f4             	mov    -0xc(%eax),%edx
  10a693:	89 4b 14             	mov    %ecx,0x14(%ebx)
        ip->size = dip->size;
  10a696:	8b 48 fc             	mov    -0x4(%eax),%ecx
        ip->type = dip->type;
  10a699:	89 53 10             	mov    %edx,0x10(%ebx)
        ip->size = dip->size;
  10a69c:	89 4b 18             	mov    %ecx,0x18(%ebx)
        memmove(ip->addrs, dip->addrs, sizeof(ip->addrs));
  10a69f:	b9 34 00 00 00       	mov    $0x34,%ecx
  10a6a4:	89 44 24 04          	mov    %eax,0x4(%esp)
  10a6a8:	8d 43 1c             	lea    0x1c(%ebx),%eax
  10a6ab:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  10a6af:	89 04 24             	mov    %eax,(%esp)
  10a6b2:	e8 c9 9d ff ff       	call   104480 <memmove>
        bufcache_release(bp);
  10a6b7:	8b 54 24 0c          	mov    0xc(%esp),%edx
  10a6bb:	89 14 24             	mov    %edx,(%esp)
  10a6be:	e8 dd f3 ff ff       	call   109aa0 <bufcache_release>
        ip->flags |= I_VALID;
  10a6c3:	83 4b 0c 02          	orl    $0x2,0xc(%ebx)
        if (ip->type == 0)
  10a6c7:	66 83 7b 10 00       	cmpw   $0x0,0x10(%ebx)
  10a6cc:	0f 85 5e ff ff ff    	jne    10a630 <inode_lock+0x60>
            KERN_PANIC("inode_lock: no type");
  10a6d2:	c7 04 24 34 c9 10 00 	movl   $0x10c934,(%esp)
  10a6d9:	b8 7b c9 10 00       	mov    $0x10c97b,%eax
  10a6de:	ba 9f 00 00 00       	mov    $0x9f,%edx
  10a6e3:	89 44 24 08          	mov    %eax,0x8(%esp)
  10a6e7:	89 54 24 04          	mov    %edx,0x4(%esp)
  10a6eb:	e8 40 a1 ff ff       	call   104830 <debug_panic>
}
  10a6f0:	8b 5c 24 10          	mov    0x10(%esp),%ebx
  10a6f4:	83 c4 14             	add    $0x14,%esp
  10a6f7:	c3                   	ret
  10a6f8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10a6ff:	00 

0010a700 <inode_unlock>:
{
  10a700:	83 ec 10             	sub    $0x10,%esp
  10a703:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
  10a707:	8b 5c 24 14          	mov    0x14(%esp),%ebx
    if (ip == 0 || !(ip->flags & I_BUSY) || ip->ref < 1)
  10a70b:	85 db                	test   %ebx,%ebx
  10a70d:	74 06                	je     10a715 <inode_unlock+0x15>
  10a70f:	f6 43 0c 01          	testb  $0x1,0xc(%ebx)
  10a713:	75 4b                	jne    10a760 <inode_unlock+0x60>
        KERN_PANIC("inode_unlock");
  10a715:	c7 04 24 34 c9 10 00 	movl   $0x10c934,(%esp)
  10a71c:	ba 8f c9 10 00       	mov    $0x10c98f,%edx
  10a721:	b9 aa 00 00 00       	mov    $0xaa,%ecx
  10a726:	89 54 24 08          	mov    %edx,0x8(%esp)
  10a72a:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  10a72e:	e8 fd a0 ff ff       	call   104830 <debug_panic>
    spinlock_acquire(&inode_cache.lock);
  10a733:	c7 04 24 20 18 e2 00 	movl   $0xe21820,(%esp)
  10a73a:	e8 61 b9 ff ff       	call   1060a0 <spinlock_acquire>
    ip->flags &= ~I_BUSY;
  10a73f:	83 63 0c fe          	andl   $0xfffffffe,0xc(%ebx)
    thread_wakeup(ip);
  10a743:	89 1c 24             	mov    %ebx,(%esp)
  10a746:	e8 e5 dc ff ff       	call   108430 <thread_wakeup>
}
  10a74b:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
    spinlock_release(&inode_cache.lock);
  10a74f:	b8 20 18 e2 00       	mov    $0xe21820,%eax
  10a754:	89 44 24 14          	mov    %eax,0x14(%esp)
}
  10a758:	83 c4 10             	add    $0x10,%esp
    spinlock_release(&inode_cache.lock);
  10a75b:	e9 c0 b9 ff ff       	jmp    106120 <spinlock_release>
    if (ip == 0 || !(ip->flags & I_BUSY) || ip->ref < 1)
  10a760:	8b 43 08             	mov    0x8(%ebx),%eax
  10a763:	85 c0                	test   %eax,%eax
  10a765:	7f cc                	jg     10a733 <inode_unlock+0x33>
  10a767:	eb ac                	jmp    10a715 <inode_unlock+0x15>
  10a769:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

0010a770 <inode_put>:
{
  10a770:	83 ec 1c             	sub    $0x1c,%esp
  10a773:	89 74 24 10          	mov    %esi,0x10(%esp)
  10a777:	8b 74 24 20          	mov    0x20(%esp),%esi
    spinlock_acquire(&inode_cache.lock);
  10a77b:	c7 04 24 20 18 e2 00 	movl   $0xe21820,(%esp)
  10a782:	e8 19 b9 ff ff       	call   1060a0 <spinlock_acquire>
    if (ip->ref == 1 && (ip->flags & I_VALID) && ip->nlink == 0) {
  10a787:	8b 46 08             	mov    0x8(%esi),%eax
  10a78a:	83 f8 01             	cmp    $0x1,%eax
  10a78d:	74 21                	je     10a7b0 <inode_put+0x40>
    ip->ref--;
  10a78f:	48                   	dec    %eax
  10a790:	89 46 08             	mov    %eax,0x8(%esi)
}
  10a793:	8b 74 24 10          	mov    0x10(%esp),%esi
    spinlock_release(&inode_cache.lock);
  10a797:	b8 20 18 e2 00       	mov    $0xe21820,%eax
  10a79c:	89 44 24 20          	mov    %eax,0x20(%esp)
}
  10a7a0:	83 c4 1c             	add    $0x1c,%esp
    spinlock_release(&inode_cache.lock);
  10a7a3:	e9 78 b9 ff ff       	jmp    106120 <spinlock_release>
  10a7a8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10a7af:	00 
    if (ip->ref == 1 && (ip->flags & I_VALID) && ip->nlink == 0) {
  10a7b0:	8b 56 0c             	mov    0xc(%esi),%edx
  10a7b3:	f6 c2 02             	test   $0x2,%dl
  10a7b6:	74 d7                	je     10a78f <inode_put+0x1f>
  10a7b8:	66 83 7e 16 00       	cmpw   $0x0,0x16(%esi)
  10a7bd:	75 d0                	jne    10a78f <inode_put+0x1f>
  10a7bf:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
        if (ip->flags & I_BUSY)
  10a7c3:	f6 c2 01             	test   $0x1,%dl
  10a7c6:	89 7c 24 14          	mov    %edi,0x14(%esp)
  10a7ca:	0f 85 97 00 00 00    	jne    10a867 <inode_put+0xf7>
        ip->flags |= I_BUSY;
  10a7d0:	8d 5e 1c             	lea    0x1c(%esi),%ebx
  10a7d3:	83 ca 01             	or     $0x1,%edx
  10a7d6:	89 56 0c             	mov    %edx,0xc(%esi)
        spinlock_release(&inode_cache.lock);
  10a7d9:	8d 7e 4c             	lea    0x4c(%esi),%edi
  10a7dc:	c7 04 24 20 18 e2 00 	movl   $0xe21820,(%esp)
  10a7e3:	e8 38 b9 ff ff       	call   106120 <spinlock_release>
{
    int i, j;
    struct buf *bp;
    uint32_t *a;

    for (i = 0; i < NDIRECT; i++) {
  10a7e8:	eb 0d                	jmp    10a7f7 <inode_put+0x87>
  10a7ea:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  10a7f0:	83 c3 04             	add    $0x4,%ebx
  10a7f3:	39 fb                	cmp    %edi,%ebx
  10a7f5:	74 21                	je     10a818 <inode_put+0xa8>
        if (ip->addrs[i]) {
  10a7f7:	8b 03                	mov    (%ebx),%eax
  10a7f9:	85 c0                	test   %eax,%eax
  10a7fb:	74 f3                	je     10a7f0 <inode_put+0x80>
            block_free(ip->dev, ip->addrs[i]);
  10a7fd:	89 44 24 04          	mov    %eax,0x4(%esp)
  10a801:	8b 06                	mov    (%esi),%eax
  10a803:	89 04 24             	mov    %eax,(%esp)
  10a806:	e8 e5 f8 ff ff       	call   10a0f0 <block_free>
            ip->addrs[i] = 0;
  10a80b:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
  10a811:	eb dd                	jmp    10a7f0 <inode_put+0x80>
  10a813:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
        }
    }

    if (ip->addrs[NDIRECT]) {
  10a818:	8b 46 4c             	mov    0x4c(%esi),%eax
  10a81b:	85 c0                	test   %eax,%eax
  10a81d:	75 6e                	jne    10a88d <inode_put+0x11d>
        bufcache_release(bp);
        block_free(ip->dev, ip->addrs[NDIRECT]);
        ip->addrs[NDIRECT] = 0;
    }

    ip->size = 0;
  10a81f:	c7 46 18 00 00 00 00 	movl   $0x0,0x18(%esi)
    inode_update(ip);
  10a826:	89 34 24             	mov    %esi,(%esp)
  10a829:	e8 f2 fa ff ff       	call   10a320 <inode_update>
        ip->type = 0;
  10a82e:	66 c7 46 10 00 00    	movw   $0x0,0x10(%esi)
        inode_update(ip);
  10a834:	89 34 24             	mov    %esi,(%esp)
  10a837:	e8 e4 fa ff ff       	call   10a320 <inode_update>
        spinlock_acquire(&inode_cache.lock);
  10a83c:	c7 04 24 20 18 e2 00 	movl   $0xe21820,(%esp)
  10a843:	e8 58 b8 ff ff       	call   1060a0 <spinlock_acquire>
        ip->flags = 0;
  10a848:	c7 46 0c 00 00 00 00 	movl   $0x0,0xc(%esi)
        thread_wakeup(ip);
  10a84f:	89 34 24             	mov    %esi,(%esp)
  10a852:	e8 d9 db ff ff       	call   108430 <thread_wakeup>
    ip->ref--;
  10a857:	8b 46 08             	mov    0x8(%esi),%eax
  10a85a:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
  10a85e:	8b 7c 24 14          	mov    0x14(%esp),%edi
  10a862:	e9 28 ff ff ff       	jmp    10a78f <inode_put+0x1f>
            KERN_PANIC("inode_put busy");
  10a867:	c7 04 24 34 c9 10 00 	movl   $0x10c934,(%esp)
  10a86e:	ba 9c c9 10 00       	mov    $0x10c99c,%edx
  10a873:	b9 bf 00 00 00       	mov    $0xbf,%ecx
  10a878:	89 54 24 08          	mov    %edx,0x8(%esp)
  10a87c:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  10a880:	e8 ab 9f ff ff       	call   104830 <debug_panic>
        ip->flags |= I_BUSY;
  10a885:	8b 56 0c             	mov    0xc(%esi),%edx
  10a888:	e9 43 ff ff ff       	jmp    10a7d0 <inode_put+0x60>
        bp = bufcache_read(ip->dev, ip->addrs[NDIRECT]);
  10a88d:	89 44 24 04          	mov    %eax,0x4(%esp)
  10a891:	89 6c 24 18          	mov    %ebp,0x18(%esp)
  10a895:	8b 06                	mov    (%esi),%eax
  10a897:	89 04 24             	mov    %eax,(%esp)
  10a89a:	e8 91 f0 ff ff       	call   109930 <bufcache_read>
  10a89f:	8d 58 18             	lea    0x18(%eax),%ebx
  10a8a2:	89 c5                	mov    %eax,%ebp
        for (j = 0; j < NINDIRECT; j++) {
  10a8a4:	8d b8 18 02 00 00    	lea    0x218(%eax),%edi
  10a8aa:	eb 0b                	jmp    10a8b7 <inode_put+0x147>
  10a8ac:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  10a8b0:	83 c3 04             	add    $0x4,%ebx
  10a8b3:	39 fb                	cmp    %edi,%ebx
  10a8b5:	74 16                	je     10a8cd <inode_put+0x15d>
            if (a[j])
  10a8b7:	8b 03                	mov    (%ebx),%eax
  10a8b9:	85 c0                	test   %eax,%eax
  10a8bb:	74 f3                	je     10a8b0 <inode_put+0x140>
                block_free(ip->dev, a[j]);
  10a8bd:	89 44 24 04          	mov    %eax,0x4(%esp)
  10a8c1:	8b 06                	mov    (%esi),%eax
  10a8c3:	89 04 24             	mov    %eax,(%esp)
  10a8c6:	e8 25 f8 ff ff       	call   10a0f0 <block_free>
  10a8cb:	eb e3                	jmp    10a8b0 <inode_put+0x140>
        bufcache_release(bp);
  10a8cd:	89 2c 24             	mov    %ebp,(%esp)
  10a8d0:	e8 cb f1 ff ff       	call   109aa0 <bufcache_release>
        block_free(ip->dev, ip->addrs[NDIRECT]);
  10a8d5:	8b 46 4c             	mov    0x4c(%esi),%eax
  10a8d8:	89 44 24 04          	mov    %eax,0x4(%esp)
  10a8dc:	8b 06                	mov    (%esi),%eax
  10a8de:	89 04 24             	mov    %eax,(%esp)
  10a8e1:	e8 0a f8 ff ff       	call   10a0f0 <block_free>
        ip->addrs[NDIRECT] = 0;
  10a8e6:	8b 6c 24 18          	mov    0x18(%esp),%ebp
  10a8ea:	c7 46 4c 00 00 00 00 	movl   $0x0,0x4c(%esi)
  10a8f1:	e9 29 ff ff ff       	jmp    10a81f <inode_put+0xaf>
  10a8f6:	66 90                	xchg   %ax,%ax
  10a8f8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10a8ff:	00 

0010a900 <inode_unlockput>:
{
  10a900:	83 ec 08             	sub    $0x8,%esp
  10a903:	89 5c 24 04          	mov    %ebx,0x4(%esp)
  10a907:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
    inode_unlock(ip);
  10a90b:	89 1c 24             	mov    %ebx,(%esp)
  10a90e:	e8 ed fd ff ff       	call   10a700 <inode_unlock>
    inode_put(ip);
  10a913:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
}
  10a917:	8b 5c 24 04          	mov    0x4(%esp),%ebx
  10a91b:	83 c4 08             	add    $0x8,%esp
    inode_put(ip);
  10a91e:	e9 4d fe ff ff       	jmp    10a770 <inode_put>
  10a923:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  10a928:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10a92f:	00 

0010a930 <inode_stat>:

/**
 * Copy stat information from inode.
 */
void inode_stat(struct inode *ip, struct file_stat *st)
{
  10a930:	8b 54 24 04          	mov    0x4(%esp),%edx
  10a934:	8b 44 24 08          	mov    0x8(%esp),%eax
    st->dev = ip->dev;
  10a938:	8b 0a                	mov    (%edx),%ecx
  10a93a:	89 48 04             	mov    %ecx,0x4(%eax)
    st->ino = ip->inum;
  10a93d:	8b 4a 04             	mov    0x4(%edx),%ecx
  10a940:	89 48 08             	mov    %ecx,0x8(%eax)
    st->type = ip->type;
  10a943:	8b 4a 10             	mov    0x10(%edx),%ecx
  10a946:	66 89 08             	mov    %cx,(%eax)
    st->nlink = ip->nlink;
  10a949:	0f b7 4a 16          	movzwl 0x16(%edx),%ecx
    st->size = ip->size;
  10a94d:	8b 52 18             	mov    0x18(%edx),%edx
    st->nlink = ip->nlink;
  10a950:	66 89 48 0c          	mov    %cx,0xc(%eax)
    st->size = ip->size;
  10a954:	89 50 10             	mov    %edx,0x10(%eax)
}
  10a957:	c3                   	ret
  10a958:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10a95f:	00 

0010a960 <inode_read>:

/**
 * Read data from inode.
 */
int inode_read(struct inode *ip, char *dst, uint32_t off, uint32_t n)
{
  10a960:	83 ec 2c             	sub    $0x2c,%esp
  10a963:	89 6c 24 28          	mov    %ebp,0x28(%esp)
  10a967:	8b 6c 24 30          	mov    0x30(%esp),%ebp
  10a96b:	89 74 24 20          	mov    %esi,0x20(%esp)
  10a96f:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  10a973:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  10a977:	8b 74 24 38          	mov    0x38(%esp),%esi
    uint32_t tot, m;
    struct buf *bp;

    if (ip->type == T_DEV) {
  10a97b:	66 83 7d 10 03       	cmpw   $0x3,0x10(%ebp)
{
  10a980:	89 44 24 10          	mov    %eax,0x10(%esp)
    if (ip->type == T_DEV) {
  10a984:	0f 84 e6 00 00 00    	je     10aa70 <inode_read+0x110>
        if (ip->major < 0 || ip->major >= NDEV || !devsw[ip->major].read)
            return -1;
        return devsw[ip->major].read(ip, dst, n);
    }

    if (off > ip->size || off + n < off)
  10a98a:	8b 55 18             	mov    0x18(%ebp),%edx
  10a98d:	39 f2                	cmp    %esi,%edx
  10a98f:	0f 82 1f 01 00 00    	jb     10aab4 <inode_read+0x154>
  10a995:	89 5c 24 1c          	mov    %ebx,0x1c(%esp)
  10a999:	8b 5c 24 10          	mov    0x10(%esp),%ebx
  10a99d:	89 7c 24 24          	mov    %edi,0x24(%esp)
  10a9a1:	31 ff                	xor    %edi,%edi
  10a9a3:	01 f3                	add    %esi,%ebx
  10a9a5:	0f 82 16 01 00 00    	jb     10aac1 <inode_read+0x161>
  10a9ab:	85 ff                	test   %edi,%edi
  10a9ad:	0f 85 f9 00 00 00    	jne    10aaac <inode_read+0x14c>
        return -1;
    if (off + n > ip->size)
        n = ip->size - off;
  10a9b3:	89 d0                	mov    %edx,%eax
  10a9b5:	29 f0                	sub    %esi,%eax
  10a9b7:	39 da                	cmp    %ebx,%edx
  10a9b9:	0f 43 44 24 10       	cmovae 0x10(%esp),%eax
  10a9be:	89 44 24 10          	mov    %eax,0x10(%esp)

    for (tot = 0; tot < n; tot += m, off += m, dst += m) {
  10a9c2:	85 c0                	test   %eax,%eax
  10a9c4:	0f 84 86 00 00 00    	je     10aa50 <inode_read+0xf0>
        bp = bufcache_read(ip->dev, bmap(ip, off / BSIZE));
        m = min(n - tot, BSIZE - off % BSIZE);
  10a9ca:	89 cb                	mov    %ecx,%ebx
  10a9cc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        bp = bufcache_read(ip->dev, bmap(ip, off / BSIZE));
  10a9d0:	89 f2                	mov    %esi,%edx
  10a9d2:	89 e8                	mov    %ebp,%eax
  10a9d4:	c1 ea 09             	shr    $0x9,%edx
  10a9d7:	e8 04 f8 ff ff       	call   10a1e0 <bmap>
  10a9dc:	89 44 24 04          	mov    %eax,0x4(%esp)
  10a9e0:	8b 45 00             	mov    0x0(%ebp),%eax
  10a9e3:	89 04 24             	mov    %eax,(%esp)
  10a9e6:	e8 45 ef ff ff       	call   109930 <bufcache_read>
        m = min(n - tot, BSIZE - off % BSIZE);
  10a9eb:	89 f1                	mov    %esi,%ecx
  10a9ed:	81 e1 ff 01 00 00    	and    $0x1ff,%ecx
  10a9f3:	89 4c 24 18          	mov    %ecx,0x18(%esp)
        bp = bufcache_read(ip->dev, bmap(ip, off / BSIZE));
  10a9f7:	89 44 24 0c          	mov    %eax,0xc(%esp)
        m = min(n - tot, BSIZE - off % BSIZE);
  10a9fb:	b8 00 02 00 00       	mov    $0x200,%eax
  10aa00:	29 c8                	sub    %ecx,%eax
  10aa02:	89 44 24 04          	mov    %eax,0x4(%esp)
  10aa06:	8b 44 24 10          	mov    0x10(%esp),%eax
  10aa0a:	29 f8                	sub    %edi,%eax
  10aa0c:	89 04 24             	mov    %eax,(%esp)
  10aa0f:	e8 7c a9 ff ff       	call   105390 <min>
        memmove(dst, bp->data + off % BSIZE, m);
  10aa14:	8b 54 24 0c          	mov    0xc(%esp),%edx
  10aa18:	89 1c 24             	mov    %ebx,(%esp)
  10aa1b:	8b 4c 24 18          	mov    0x18(%esp),%ecx
  10aa1f:	89 44 24 08          	mov    %eax,0x8(%esp)
  10aa23:	89 44 24 14          	mov    %eax,0x14(%esp)
  10aa27:	8d 44 0a 18          	lea    0x18(%edx,%ecx,1),%eax
  10aa2b:	89 44 24 04          	mov    %eax,0x4(%esp)
  10aa2f:	e8 4c 9a ff ff       	call   104480 <memmove>
        bufcache_release(bp);
  10aa34:	8b 54 24 0c          	mov    0xc(%esp),%edx
  10aa38:	89 14 24             	mov    %edx,(%esp)
  10aa3b:	e8 60 f0 ff ff       	call   109aa0 <bufcache_release>
    for (tot = 0; tot < n; tot += m, off += m, dst += m) {
  10aa40:	8b 54 24 14          	mov    0x14(%esp),%edx
  10aa44:	01 d7                	add    %edx,%edi
  10aa46:	01 d6                	add    %edx,%esi
  10aa48:	01 d3                	add    %edx,%ebx
  10aa4a:	3b 7c 24 10          	cmp    0x10(%esp),%edi
  10aa4e:	72 80                	jb     10a9d0 <inode_read+0x70>
    }
    return n;
  10aa50:	8b 44 24 10          	mov    0x10(%esp),%eax
  10aa54:	8b 5c 24 1c          	mov    0x1c(%esp),%ebx
  10aa58:	8b 7c 24 24          	mov    0x24(%esp),%edi
}
  10aa5c:	8b 74 24 20          	mov    0x20(%esp),%esi
  10aa60:	8b 6c 24 28          	mov    0x28(%esp),%ebp
  10aa64:	83 c4 2c             	add    $0x2c,%esp
  10aa67:	c3                   	ret
  10aa68:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10aa6f:	00 
        if (ip->major < 0 || ip->major >= NDEV || !devsw[ip->major].read)
  10aa70:	0f bf 55 12          	movswl 0x12(%ebp),%edx
  10aa74:	66 83 fa 09          	cmp    $0x9,%dx
  10aa78:	77 3a                	ja     10aab4 <inode_read+0x154>
  10aa7a:	89 5c 24 1c          	mov    %ebx,0x1c(%esp)
  10aa7e:	8b 1d c8 27 e2 00    	mov    0xe227c8,%ebx
  10aa84:	8b 14 d3             	mov    (%ebx,%edx,8),%edx
  10aa87:	85 d2                	test   %edx,%edx
  10aa89:	74 30                	je     10aabb <inode_read+0x15b>
        return devsw[ip->major].read(ip, dst, n);
  10aa8b:	89 6c 24 30          	mov    %ebp,0x30(%esp)
  10aa8f:	8b 44 24 10          	mov    0x10(%esp),%eax
  10aa93:	8b 5c 24 1c          	mov    0x1c(%esp),%ebx
  10aa97:	89 4c 24 34          	mov    %ecx,0x34(%esp)
}
  10aa9b:	8b 74 24 20          	mov    0x20(%esp),%esi
  10aa9f:	8b 6c 24 28          	mov    0x28(%esp),%ebp
        return devsw[ip->major].read(ip, dst, n);
  10aaa3:	89 44 24 38          	mov    %eax,0x38(%esp)
}
  10aaa7:	83 c4 2c             	add    $0x2c,%esp
        return devsw[ip->major].read(ip, dst, n);
  10aaaa:	ff e2                	jmp    *%edx
  10aaac:	8b 5c 24 1c          	mov    0x1c(%esp),%ebx
  10aab0:	8b 7c 24 24          	mov    0x24(%esp),%edi
            return -1;
  10aab4:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  10aab9:	eb a1                	jmp    10aa5c <inode_read+0xfc>
  10aabb:	8b 5c 24 1c          	mov    0x1c(%esp),%ebx
  10aabf:	eb f3                	jmp    10aab4 <inode_read+0x154>
  10aac1:	bf 01 00 00 00       	mov    $0x1,%edi
  10aac6:	e9 e0 fe ff ff       	jmp    10a9ab <inode_read+0x4b>
  10aacb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

0010aad0 <inode_write>:

/**
 * Write data to inode.
 */
int inode_write(struct inode *ip, char *src, uint32_t off, uint32_t n)
{
  10aad0:	83 ec 2c             	sub    $0x2c,%esp
  10aad3:	89 74 24 20          	mov    %esi,0x20(%esp)
  10aad7:	8b 44 24 34          	mov    0x34(%esp),%eax
  10aadb:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  10aadf:	8b 74 24 38          	mov    0x38(%esp),%esi
  10aae3:	89 44 24 10          	mov    %eax,0x10(%esp)
  10aae7:	8b 44 24 3c          	mov    0x3c(%esp),%eax
    uint32_t tot, m;
    struct buf *bp;

    if (ip->type == T_DEV) {
  10aaeb:	66 83 79 10 03       	cmpw   $0x3,0x10(%ecx)
{
  10aaf0:	89 44 24 0c          	mov    %eax,0xc(%esp)
    if (ip->type == T_DEV) {
  10aaf4:	0f 84 fe 00 00 00    	je     10abf8 <inode_write+0x128>
        if (ip->major < 0 || ip->major >= NDEV || !devsw[ip->major].write)
            return -1;
        return devsw[ip->major].write(ip, src, n);
    }

    if (off > ip->size || off + n < off)
  10aafa:	39 71 18             	cmp    %esi,0x18(%ecx)
  10aafd:	0f 82 4e 01 00 00    	jb     10ac51 <inode_write+0x181>
  10ab03:	89 5c 24 1c          	mov    %ebx,0x1c(%esp)
  10ab07:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
  10ab0b:	31 d2                	xor    %edx,%edx
  10ab0d:	01 f3                	add    %esi,%ebx
  10ab0f:	0f 82 43 01 00 00    	jb     10ac58 <inode_write+0x188>
        return -1;
    if (off + n > MAXFILE * BSIZE)
  10ab15:	81 fb 00 18 01 00    	cmp    $0x11800,%ebx
  10ab1b:	0f 87 2c 01 00 00    	ja     10ac4d <inode_write+0x17d>
  10ab21:	85 d2                	test   %edx,%edx
  10ab23:	0f 85 24 01 00 00    	jne    10ac4d <inode_write+0x17d>
        return -1;

    for (tot = 0; tot < n; tot += m, off += m, src += m) {
  10ab29:	8b 44 24 0c          	mov    0xc(%esp),%eax
  10ab2d:	85 c0                	test   %eax,%eax
  10ab2f:	0f 84 b0 00 00 00    	je     10abe5 <inode_write+0x115>
  10ab35:	89 7c 24 24          	mov    %edi,0x24(%esp)
  10ab39:	31 ff                	xor    %edi,%edi
  10ab3b:	89 6c 24 28          	mov    %ebp,0x28(%esp)
        bp = bufcache_read(ip->dev, bmap(ip, off / BSIZE));
        m = min(n - tot, BSIZE - off % BSIZE);
  10ab3f:	89 cd                	mov    %ecx,%ebp
  10ab41:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  10ab48:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10ab4f:	00 
        bp = bufcache_read(ip->dev, bmap(ip, off / BSIZE));
  10ab50:	89 f2                	mov    %esi,%edx
  10ab52:	89 e8                	mov    %ebp,%eax
  10ab54:	c1 ea 09             	shr    $0x9,%edx
  10ab57:	e8 84 f6 ff ff       	call   10a1e0 <bmap>
  10ab5c:	89 44 24 04          	mov    %eax,0x4(%esp)
  10ab60:	8b 45 00             	mov    0x0(%ebp),%eax
  10ab63:	89 04 24             	mov    %eax,(%esp)
  10ab66:	e8 c5 ed ff ff       	call   109930 <bufcache_read>
        m = min(n - tot, BSIZE - off % BSIZE);
  10ab6b:	89 f1                	mov    %esi,%ecx
  10ab6d:	81 e1 ff 01 00 00    	and    $0x1ff,%ecx
  10ab73:	89 4c 24 18          	mov    %ecx,0x18(%esp)
        bp = bufcache_read(ip->dev, bmap(ip, off / BSIZE));
  10ab77:	89 c3                	mov    %eax,%ebx
        m = min(n - tot, BSIZE - off % BSIZE);
  10ab79:	b8 00 02 00 00       	mov    $0x200,%eax
  10ab7e:	29 c8                	sub    %ecx,%eax
  10ab80:	89 44 24 04          	mov    %eax,0x4(%esp)
  10ab84:	8b 44 24 0c          	mov    0xc(%esp),%eax
  10ab88:	29 f8                	sub    %edi,%eax
  10ab8a:	89 04 24             	mov    %eax,(%esp)
  10ab8d:	e8 fe a7 ff ff       	call   105390 <min>
        memmove(bp->data + off % BSIZE, src, m);
  10ab92:	8b 4c 24 10          	mov    0x10(%esp),%ecx
  10ab96:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  10ab9a:	8b 4c 24 18          	mov    0x18(%esp),%ecx
  10ab9e:	89 44 24 08          	mov    %eax,0x8(%esp)
  10aba2:	89 44 24 14          	mov    %eax,0x14(%esp)
  10aba6:	8d 44 0b 18          	lea    0x18(%ebx,%ecx,1),%eax
  10abaa:	89 04 24             	mov    %eax,(%esp)
  10abad:	e8 ce 98 ff ff       	call   104480 <memmove>
        log_write(bp);
  10abb2:	89 1c 24             	mov    %ebx,(%esp)
  10abb5:	e8 d6 f1 ff ff       	call   109d90 <log_write>
        bufcache_release(bp);
  10abba:	89 1c 24             	mov    %ebx,(%esp)
  10abbd:	e8 de ee ff ff       	call   109aa0 <bufcache_release>
    for (tot = 0; tot < n; tot += m, off += m, src += m) {
  10abc2:	8b 54 24 14          	mov    0x14(%esp),%edx
  10abc6:	01 54 24 10          	add    %edx,0x10(%esp)
  10abca:	01 d7                	add    %edx,%edi
  10abcc:	01 d6                	add    %edx,%esi
  10abce:	3b 7c 24 0c          	cmp    0xc(%esp),%edi
  10abd2:	0f 82 78 ff ff ff    	jb     10ab50 <inode_write+0x80>
    }

    if (n > 0 && off > ip->size) {
  10abd8:	39 75 18             	cmp    %esi,0x18(%ebp)
  10abdb:	72 5b                	jb     10ac38 <inode_write+0x168>
  10abdd:	8b 7c 24 24          	mov    0x24(%esp),%edi
  10abe1:	8b 6c 24 28          	mov    0x28(%esp),%ebp
        ip->size = off;
        inode_update(ip);
    }
    return n;
  10abe5:	8b 44 24 0c          	mov    0xc(%esp),%eax
  10abe9:	8b 5c 24 1c          	mov    0x1c(%esp),%ebx
}
  10abed:	8b 74 24 20          	mov    0x20(%esp),%esi
  10abf1:	83 c4 2c             	add    $0x2c,%esp
  10abf4:	c3                   	ret
  10abf5:	8d 76 00             	lea    0x0(%esi),%esi
        if (ip->major < 0 || ip->major >= NDEV || !devsw[ip->major].write)
  10abf8:	0f bf 51 12          	movswl 0x12(%ecx),%edx
  10abfc:	66 83 fa 09          	cmp    $0x9,%dx
  10ac00:	77 4f                	ja     10ac51 <inode_write+0x181>
  10ac02:	89 5c 24 1c          	mov    %ebx,0x1c(%esp)
  10ac06:	8b 1d c8 27 e2 00    	mov    0xe227c8,%ebx
  10ac0c:	8b 54 d3 04          	mov    0x4(%ebx,%edx,8),%edx
  10ac10:	85 d2                	test   %edx,%edx
  10ac12:	74 39                	je     10ac4d <inode_write+0x17d>
        return devsw[ip->major].write(ip, src, n);
  10ac14:	8b 44 24 0c          	mov    0xc(%esp),%eax
  10ac18:	89 4c 24 30          	mov    %ecx,0x30(%esp)
  10ac1c:	8b 5c 24 1c          	mov    0x1c(%esp),%ebx
}
  10ac20:	8b 74 24 20          	mov    0x20(%esp),%esi
        return devsw[ip->major].write(ip, src, n);
  10ac24:	89 44 24 38          	mov    %eax,0x38(%esp)
  10ac28:	8b 44 24 10          	mov    0x10(%esp),%eax
  10ac2c:	89 44 24 34          	mov    %eax,0x34(%esp)
}
  10ac30:	83 c4 2c             	add    $0x2c,%esp
        return devsw[ip->major].write(ip, src, n);
  10ac33:	ff e2                	jmp    *%edx
  10ac35:	8d 76 00             	lea    0x0(%esi),%esi
        ip->size = off;
  10ac38:	89 75 18             	mov    %esi,0x18(%ebp)
        inode_update(ip);
  10ac3b:	89 2c 24             	mov    %ebp,(%esp)
  10ac3e:	e8 dd f6 ff ff       	call   10a320 <inode_update>
  10ac43:	8b 7c 24 24          	mov    0x24(%esp),%edi
  10ac47:	8b 6c 24 28          	mov    0x28(%esp),%ebp
  10ac4b:	eb 98                	jmp    10abe5 <inode_write+0x115>
  10ac4d:	8b 5c 24 1c          	mov    0x1c(%esp),%ebx
            return -1;
  10ac51:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  10ac56:	eb 95                	jmp    10abed <inode_write+0x11d>
  10ac58:	ba 01 00 00 00       	mov    $0x1,%edx
  10ac5d:	e9 b3 fe ff ff       	jmp    10ab15 <inode_write+0x45>
  10ac62:	66 90                	xchg   %ax,%ax
  10ac64:	66 90                	xchg   %ax,%ax
  10ac66:	66 90                	xchg   %ax,%ax
  10ac68:	66 90                	xchg   %ax,%ax
  10ac6a:	66 90                	xchg   %ax,%ax
  10ac6c:	66 90                	xchg   %ax,%ax
  10ac6e:	66 90                	xchg   %ax,%ax

0010ac70 <dir_namecmp>:
#include "dir.h"

// Directories

int dir_namecmp(const char *s, const char *t)
{
  10ac70:	83 ec 0c             	sub    $0xc,%esp
    return strncmp(s, t, DIRSIZ);
  10ac73:	b8 0e 00 00 00       	mov    $0xe,%eax
  10ac78:	89 44 24 08          	mov    %eax,0x8(%esp)
  10ac7c:	8b 44 24 14          	mov    0x14(%esp),%eax
  10ac80:	89 44 24 04          	mov    %eax,0x4(%esp)
  10ac84:	8b 44 24 10          	mov    0x10(%esp),%eax
  10ac88:	89 04 24             	mov    %eax,(%esp)
  10ac8b:	e8 a0 98 ff ff       	call   104530 <strncmp>
}
  10ac90:	83 c4 0c             	add    $0xc,%esp
  10ac93:	c3                   	ret
  10ac94:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  10ac98:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10ac9f:	00 

0010aca0 <dir_lookup>:
/**
 * Look for a directory entry in a directory.
 * If found, set *poff to byte offset of entry.
 */
struct inode *dir_lookup(struct inode *dp, char *name, uint32_t * poff)
{
  10aca0:	83 ec 0c             	sub    $0xc,%esp
    uint32_t off, inum;
    struct dirent de;

    if (dp->type != T_DIR)
  10aca3:	8b 44 24 10          	mov    0x10(%esp),%eax
  10aca7:	66 83 78 10 01       	cmpw   $0x1,0x10(%eax)
  10acac:	74 1e                	je     10accc <dir_lookup+0x2c>
        KERN_PANIC("dir_lookup not DIR");
  10acae:	c7 04 24 be c9 10 00 	movl   $0x10c9be,(%esp)
  10acb5:	b8 ab c9 10 00       	mov    $0x10c9ab,%eax
  10acba:	ba 18 00 00 00       	mov    $0x18,%edx
  10acbf:	89 44 24 08          	mov    %eax,0x8(%esp)
  10acc3:	89 54 24 04          	mov    %edx,0x4(%esp)
  10acc7:	e8 64 9b ff ff       	call   104830 <debug_panic>

    // TODO [Lab 7]

    return 0;
}
  10accc:	31 c0                	xor    %eax,%eax
  10acce:	83 c4 0c             	add    $0xc,%esp
  10acd1:	c3                   	ret
  10acd2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  10acd8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10acdf:	00 

0010ace0 <dir_link>:
    // TODO [Lab 7]: Check that name is not present.

    // TODO [Lab 7]: Look for an empty dirent.

    return 0;
}
  10ace0:	31 c0                	xor    %eax,%eax
  10ace2:	c3                   	ret
  10ace3:	66 90                	xchg   %ax,%ax
  10ace5:	66 90                	xchg   %ax,%ax
  10ace7:	66 90                	xchg   %ax,%ax
  10ace9:	66 90                	xchg   %ax,%ax
  10aceb:	66 90                	xchg   %ax,%ax
  10aced:	66 90                	xchg   %ax,%ax
  10acef:	90                   	nop

0010acf0 <namei>:

/**
 * Return the inode corresponding to path.
 */
struct inode *namei(char *path)
{
  10acf0:	83 ec 08             	sub    $0x8,%esp
    if (*path == '/') {
  10acf3:	8b 44 24 0c          	mov    0xc(%esp),%eax
  10acf7:	80 38 2f             	cmpb   $0x2f,(%eax)
  10acfa:	74 1c                	je     10ad18 <namei+0x28>
        ip = inode_dup((struct inode *) tcb_get_cwd(get_curid()));
  10acfc:	e8 bf d5 ff ff       	call   1082c0 <get_curid>
  10ad01:	89 04 24             	mov    %eax,(%esp)
  10ad04:	e8 f7 d0 ff ff       	call   107e00 <tcb_get_cwd>
  10ad09:	89 44 24 0c          	mov    %eax,0xc(%esp)
    char name[DIRSIZ];
    return namex(path, FALSE, name);
}
  10ad0d:	83 c4 08             	add    $0x8,%esp
        ip = inode_dup((struct inode *) tcb_get_cwd(get_curid()));
  10ad10:	e9 8b f8 ff ff       	jmp    10a5a0 <inode_dup>
  10ad15:	8d 76 00             	lea    0x0(%esi),%esi
        ip = inode_get(ROOTDEV, ROOTINO);
  10ad18:	c7 04 24 01 00 00 00 	movl   $0x1,(%esp)
  10ad1f:	b8 01 00 00 00       	mov    $0x1,%eax
  10ad24:	89 44 24 04          	mov    %eax,0x4(%esp)
  10ad28:	e8 73 f6 ff ff       	call   10a3a0 <inode_get>
}
  10ad2d:	83 c4 08             	add    $0x8,%esp
  10ad30:	c3                   	ret
  10ad31:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  10ad38:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10ad3f:	00 

0010ad40 <nameiparent>:
/**
 * Return the inode corresponding to path's parent directory and copy the final
 * element into name.
 */
struct inode *nameiparent(char *path, char *name)
{
  10ad40:	83 ec 08             	sub    $0x8,%esp
    if (*path == '/') {
  10ad43:	8b 44 24 0c          	mov    0xc(%esp),%eax
  10ad47:	80 38 2f             	cmpb   $0x2f,(%eax)
  10ad4a:	74 24                	je     10ad70 <nameiparent+0x30>
        ip = inode_dup((struct inode *) tcb_get_cwd(get_curid()));
  10ad4c:	e8 6f d5 ff ff       	call   1082c0 <get_curid>
  10ad51:	89 04 24             	mov    %eax,(%esp)
  10ad54:	e8 a7 d0 ff ff       	call   107e00 <tcb_get_cwd>
  10ad59:	89 04 24             	mov    %eax,(%esp)
  10ad5c:	e8 3f f8 ff ff       	call   10a5a0 <inode_dup>
        inode_put(ip);
  10ad61:	89 04 24             	mov    %eax,(%esp)
  10ad64:	e8 07 fa ff ff       	call   10a770 <inode_put>
    return namex(path, TRUE, name);
}
  10ad69:	31 c0                	xor    %eax,%eax
  10ad6b:	83 c4 08             	add    $0x8,%esp
  10ad6e:	c3                   	ret
  10ad6f:	90                   	nop
        ip = inode_get(ROOTDEV, ROOTINO);
  10ad70:	c7 04 24 01 00 00 00 	movl   $0x1,(%esp)
  10ad77:	b8 01 00 00 00       	mov    $0x1,%eax
  10ad7c:	89 44 24 04          	mov    %eax,0x4(%esp)
  10ad80:	e8 1b f6 ff ff       	call   10a3a0 <inode_get>
        inode_put(ip);
  10ad85:	89 04 24             	mov    %eax,(%esp)
  10ad88:	e8 e3 f9 ff ff       	call   10a770 <inode_put>
}
  10ad8d:	31 c0                	xor    %eax,%eax
  10ad8f:	83 c4 08             	add    $0x8,%esp
  10ad92:	c3                   	ret
  10ad93:	66 90                	xchg   %ax,%ax
  10ad95:	66 90                	xchg   %ax,%ax
  10ad97:	66 90                	xchg   %ax,%ax
  10ad99:	66 90                	xchg   %ax,%ax
  10ad9b:	66 90                	xchg   %ax,%ax
  10ad9d:	66 90                	xchg   %ax,%ax
  10ad9f:	90                   	nop

0010ada0 <file_init>:
    spinlock_t lock;
    struct file file[NFILE];
} ftable;

void file_init(void)
{
  10ada0:	83 ec 04             	sub    $0x4,%esp
    spinlock_init(&ftable.lock);
  10ada3:	c7 04 24 e0 27 e2 00 	movl   $0xe227e0,(%esp)
  10adaa:	e8 61 b2 ff ff       	call   106010 <spinlock_init>
}
  10adaf:	58                   	pop    %eax
  10adb0:	c3                   	ret
  10adb1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  10adb8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10adbf:	00 

0010adc0 <file_alloc>:

/**
 * Allocate a file structure.
 */
struct file *file_alloc(void)
{
  10adc0:	83 ec 08             	sub    $0x8,%esp
    struct file *f;

    spinlock_acquire(&ftable.lock);
  10adc3:	c7 04 24 e0 27 e2 00 	movl   $0xe227e0,(%esp)
  10adca:	e8 d1 b2 ff ff       	call   1060a0 <spinlock_acquire>
    for (f = ftable.file; f < ftable.file + NFILE; f++) {
  10adcf:	b8 e8 27 e2 00       	mov    $0xe227e8,%eax
  10add4:	eb 14                	jmp    10adea <file_alloc+0x2a>
  10add6:	66 90                	xchg   %ax,%ax
  10add8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10addf:	00 
  10ade0:	83 c0 14             	add    $0x14,%eax
  10ade3:	3d b8 2f e2 00       	cmp    $0xe22fb8,%eax
  10ade8:	74 26                	je     10ae10 <file_alloc+0x50>
        if (f->ref == 0) {
  10adea:	8b 50 04             	mov    0x4(%eax),%edx
  10aded:	85 d2                	test   %edx,%edx
  10adef:	75 ef                	jne    10ade0 <file_alloc+0x20>
            f->ref = 1;
  10adf1:	c7 40 04 01 00 00 00 	movl   $0x1,0x4(%eax)
            spinlock_release(&ftable.lock);
  10adf8:	c7 04 24 e0 27 e2 00 	movl   $0xe227e0,(%esp)
            f->ref = 1;
  10adff:	89 44 24 04          	mov    %eax,0x4(%esp)
            spinlock_release(&ftable.lock);
  10ae03:	e8 18 b3 ff ff       	call   106120 <spinlock_release>
            return f;
  10ae08:	8b 44 24 04          	mov    0x4(%esp),%eax
        }
    }
    spinlock_release(&ftable.lock);
    return 0;
}
  10ae0c:	83 c4 08             	add    $0x8,%esp
  10ae0f:	c3                   	ret
    spinlock_release(&ftable.lock);
  10ae10:	c7 04 24 e0 27 e2 00 	movl   $0xe227e0,(%esp)
  10ae17:	e8 04 b3 ff ff       	call   106120 <spinlock_release>
    return 0;
  10ae1c:	31 c0                	xor    %eax,%eax
}
  10ae1e:	83 c4 08             	add    $0x8,%esp
  10ae21:	c3                   	ret
  10ae22:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  10ae28:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10ae2f:	00 

0010ae30 <file_dup>:

/**
 * Increment ref count for file f.
 */
struct file *file_dup(struct file *f)
{
  10ae30:	83 ec 10             	sub    $0x10,%esp
  10ae33:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
  10ae37:	8b 5c 24 14          	mov    0x14(%esp),%ebx
    spinlock_acquire(&ftable.lock);
  10ae3b:	c7 04 24 e0 27 e2 00 	movl   $0xe227e0,(%esp)
  10ae42:	e8 59 b2 ff ff       	call   1060a0 <spinlock_acquire>
    if (f->ref < 1)
  10ae47:	8b 43 04             	mov    0x4(%ebx),%eax
  10ae4a:	85 c0                	test   %eax,%eax
  10ae4c:	7e 22                	jle    10ae70 <file_dup+0x40>
        KERN_PANIC("file_dup");
    f->ref++;
  10ae4e:	40                   	inc    %eax
  10ae4f:	89 43 04             	mov    %eax,0x4(%ebx)
    spinlock_release(&ftable.lock);
  10ae52:	c7 04 24 e0 27 e2 00 	movl   $0xe227e0,(%esp)
  10ae59:	e8 c2 b2 ff ff       	call   106120 <spinlock_release>
    return f;
}
  10ae5e:	89 d8                	mov    %ebx,%eax
  10ae60:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
  10ae64:	83 c4 10             	add    $0x10,%esp
  10ae67:	c3                   	ret
  10ae68:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10ae6f:	00 
        KERN_PANIC("file_dup");
  10ae70:	c7 04 24 d5 c9 10 00 	movl   $0x10c9d5,(%esp)
  10ae77:	b8 cc c9 10 00       	mov    $0x10c9cc,%eax
  10ae7c:	ba 31 00 00 00       	mov    $0x31,%edx
  10ae81:	89 44 24 08          	mov    %eax,0x8(%esp)
  10ae85:	89 54 24 04          	mov    %edx,0x4(%esp)
  10ae89:	e8 a2 99 ff ff       	call   104830 <debug_panic>
    f->ref++;
  10ae8e:	8b 43 04             	mov    0x4(%ebx),%eax
  10ae91:	eb bb                	jmp    10ae4e <file_dup+0x1e>
  10ae93:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  10ae98:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10ae9f:	00 

0010aea0 <file_close>:

/**
 * Close file f. Decrement ref count, close when reaches 0.
 */
void file_close(struct file *f)
{
  10aea0:	83 ec 18             	sub    $0x18,%esp
  10aea3:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
  10aea7:	8b 5c 24 1c          	mov    0x1c(%esp),%ebx
    struct file ff;

    spinlock_acquire(&ftable.lock);
  10aeab:	c7 04 24 e0 27 e2 00 	movl   $0xe227e0,(%esp)
  10aeb2:	e8 e9 b1 ff ff       	call   1060a0 <spinlock_acquire>
    if (f->ref < 1)
  10aeb7:	8b 43 04             	mov    0x4(%ebx),%eax
  10aeba:	85 c0                	test   %eax,%eax
  10aebc:	7e 62                	jle    10af20 <file_close+0x80>
        KERN_PANIC("file_close");
    if (--f->ref > 0) {
  10aebe:	48                   	dec    %eax
  10aebf:	89 43 04             	mov    %eax,0x4(%ebx)
  10aec2:	85 c0                	test   %eax,%eax
  10aec4:	7f 42                	jg     10af08 <file_close+0x68>
  10aec6:	89 74 24 10          	mov    %esi,0x10(%esp)
        spinlock_release(&ftable.lock);
        return;
    }
    ff = *f;
  10aeca:	8b 33                	mov    (%ebx),%esi
  10aecc:	89 7c 24 14          	mov    %edi,0x14(%esp)
  10aed0:	8b 7b 0c             	mov    0xc(%ebx),%edi
    f->ref = 0;
  10aed3:	c7 43 04 00 00 00 00 	movl   $0x0,0x4(%ebx)
    f->type = FD_NONE;
  10aeda:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
    spinlock_release(&ftable.lock);
  10aee0:	c7 04 24 e0 27 e2 00 	movl   $0xe227e0,(%esp)
  10aee7:	e8 34 b2 ff ff       	call   106120 <spinlock_release>

    if (ff.type == FD_INODE) {
  10aeec:	83 fe 02             	cmp    $0x2,%esi
  10aeef:	74 5f                	je     10af50 <file_close+0xb0>
  10aef1:	8b 74 24 10          	mov    0x10(%esp),%esi
  10aef5:	8b 7c 24 14          	mov    0x14(%esp),%edi
        begin_trans();
        inode_put(ff.ip);
        commit_trans();
    }
}
  10aef9:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
  10aefd:	83 c4 18             	add    $0x18,%esp
  10af00:	c3                   	ret
  10af01:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  10af08:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
        spinlock_release(&ftable.lock);
  10af0c:	b8 e0 27 e2 00       	mov    $0xe227e0,%eax
  10af11:	89 44 24 1c          	mov    %eax,0x1c(%esp)
}
  10af15:	83 c4 18             	add    $0x18,%esp
        spinlock_release(&ftable.lock);
  10af18:	e9 03 b2 ff ff       	jmp    106120 <spinlock_release>
  10af1d:	8d 76 00             	lea    0x0(%esi),%esi
        KERN_PANIC("file_close");
  10af20:	c7 04 24 d5 c9 10 00 	movl   $0x10c9d5,(%esp)
  10af27:	ba e4 c9 10 00       	mov    $0x10c9e4,%edx
  10af2c:	b9 40 00 00 00       	mov    $0x40,%ecx
  10af31:	89 54 24 08          	mov    %edx,0x8(%esp)
  10af35:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  10af39:	e8 f2 98 ff ff       	call   104830 <debug_panic>
    if (--f->ref > 0) {
  10af3e:	8b 43 04             	mov    0x4(%ebx),%eax
  10af41:	e9 78 ff ff ff       	jmp    10aebe <file_close+0x1e>
  10af46:	66 90                	xchg   %ax,%ax
  10af48:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10af4f:	00 
        begin_trans();
  10af50:	e8 8b ed ff ff       	call   109ce0 <begin_trans>
        inode_put(ff.ip);
  10af55:	89 3c 24             	mov    %edi,(%esp)
  10af58:	e8 13 f8 ff ff       	call   10a770 <inode_put>
        commit_trans();
  10af5d:	8b 74 24 10          	mov    0x10(%esp),%esi
  10af61:	8b 7c 24 14          	mov    0x14(%esp),%edi
}
  10af65:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
  10af69:	83 c4 18             	add    $0x18,%esp
        commit_trans();
  10af6c:	e9 cf ed ff ff       	jmp    109d40 <commit_trans>
  10af71:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  10af78:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10af7f:	00 

0010af80 <file_stat>:

/**
 * Get metadata about file f.
 */
int file_stat(struct file *f, struct file_stat *st)
{
  10af80:	83 ec 0c             	sub    $0xc,%esp
  10af83:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  10af87:	8b 5c 24 10          	mov    0x10(%esp),%ebx
    if (f->type == FD_INODE) {
  10af8b:	83 3b 02             	cmpl   $0x2,(%ebx)
  10af8e:	75 38                	jne    10afc8 <file_stat+0x48>
        inode_lock(f->ip);
  10af90:	8b 43 0c             	mov    0xc(%ebx),%eax
  10af93:	89 04 24             	mov    %eax,(%esp)
  10af96:	e8 35 f6 ff ff       	call   10a5d0 <inode_lock>
        inode_stat(f->ip, st);
  10af9b:	8b 44 24 14          	mov    0x14(%esp),%eax
  10af9f:	89 44 24 04          	mov    %eax,0x4(%esp)
  10afa3:	8b 43 0c             	mov    0xc(%ebx),%eax
  10afa6:	89 04 24             	mov    %eax,(%esp)
  10afa9:	e8 82 f9 ff ff       	call   10a930 <inode_stat>
        inode_unlock(f->ip);
  10afae:	8b 43 0c             	mov    0xc(%ebx),%eax
  10afb1:	89 04 24             	mov    %eax,(%esp)
  10afb4:	e8 47 f7 ff ff       	call   10a700 <inode_unlock>
        return 0;
    }
    return -1;
}
  10afb9:	8b 5c 24 08          	mov    0x8(%esp),%ebx
        return 0;
  10afbd:	31 c0                	xor    %eax,%eax
}
  10afbf:	83 c4 0c             	add    $0xc,%esp
  10afc2:	c3                   	ret
  10afc3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  10afc8:	8b 5c 24 08          	mov    0x8(%esp),%ebx
    return -1;
  10afcc:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
  10afd1:	83 c4 0c             	add    $0xc,%esp
  10afd4:	c3                   	ret
  10afd5:	8d 76 00             	lea    0x0(%esi),%esi
  10afd8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10afdf:	00 

0010afe0 <file_read>:

/**
 * Read from file f.
 */
int file_read(struct file *f, char *addr, int n)
{
  10afe0:	83 ec 18             	sub    $0x18,%esp
  10afe3:	89 5c 24 14          	mov    %ebx,0x14(%esp)
  10afe7:	8b 5c 24 1c          	mov    0x1c(%esp),%ebx
    int r;

    if (f->readable == 0)
  10afeb:	80 7b 08 00          	cmpb   $0x0,0x8(%ebx)
  10afef:	74 75                	je     10b066 <file_read+0x86>
        return -1;
    if (f->type == FD_INODE) {
  10aff1:	83 3b 02             	cmpl   $0x2,(%ebx)
  10aff4:	75 52                	jne    10b048 <file_read+0x68>
        inode_lock(f->ip);
  10aff6:	8b 43 0c             	mov    0xc(%ebx),%eax
  10aff9:	89 04 24             	mov    %eax,(%esp)
  10affc:	e8 cf f5 ff ff       	call   10a5d0 <inode_lock>
        if ((r = inode_read(f->ip, addr, f->off, n)) > 0)
  10b001:	8b 44 24 24          	mov    0x24(%esp),%eax
  10b005:	89 44 24 0c          	mov    %eax,0xc(%esp)
  10b009:	8b 43 10             	mov    0x10(%ebx),%eax
  10b00c:	89 44 24 08          	mov    %eax,0x8(%esp)
  10b010:	8b 44 24 20          	mov    0x20(%esp),%eax
  10b014:	89 44 24 04          	mov    %eax,0x4(%esp)
  10b018:	8b 43 0c             	mov    0xc(%ebx),%eax
  10b01b:	89 04 24             	mov    %eax,(%esp)
  10b01e:	e8 3d f9 ff ff       	call   10a960 <inode_read>
  10b023:	85 c0                	test   %eax,%eax
  10b025:	7e 03                	jle    10b02a <file_read+0x4a>
            f->off += r;
  10b027:	01 43 10             	add    %eax,0x10(%ebx)
        inode_unlock(f->ip);
  10b02a:	8b 53 0c             	mov    0xc(%ebx),%edx
  10b02d:	89 44 24 10          	mov    %eax,0x10(%esp)
  10b031:	89 14 24             	mov    %edx,(%esp)
  10b034:	e8 c7 f6 ff ff       	call   10a700 <inode_unlock>
        return r;
  10b039:	8b 44 24 10          	mov    0x10(%esp),%eax
    }
    KERN_PANIC("file_read");
    return -1;
}
  10b03d:	8b 5c 24 14          	mov    0x14(%esp),%ebx
  10b041:	83 c4 18             	add    $0x18,%esp
  10b044:	c3                   	ret
  10b045:	8d 76 00             	lea    0x0(%esi),%esi
    KERN_PANIC("file_read");
  10b048:	c7 04 24 d5 c9 10 00 	movl   $0x10c9d5,(%esp)
  10b04f:	b8 ef c9 10 00       	mov    $0x10c9ef,%eax
  10b054:	ba 6f 00 00 00       	mov    $0x6f,%edx
  10b059:	89 44 24 08          	mov    %eax,0x8(%esp)
  10b05d:	89 54 24 04          	mov    %edx,0x4(%esp)
  10b061:	e8 ca 97 ff ff       	call   104830 <debug_panic>
        return -1;
  10b066:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  10b06b:	eb d0                	jmp    10b03d <file_read+0x5d>
  10b06d:	8d 76 00             	lea    0x0(%esi),%esi

0010b070 <file_write>:

/**
 * Write to file f.
 */
int file_write(struct file *f, char *addr, int n)
{
  10b070:	83 ec 24             	sub    $0x24,%esp
  10b073:	89 6c 24 20          	mov    %ebp,0x20(%esp)
  10b077:	8b 6c 24 28          	mov    0x28(%esp),%ebp
  10b07b:	89 7c 24 1c          	mov    %edi,0x1c(%esp)
  10b07f:	8b 7c 24 30          	mov    0x30(%esp),%edi
  10b083:	89 74 24 18          	mov    %esi,0x18(%esp)
    int r;

    if (f->writable == 0)
  10b087:	80 7d 09 00          	cmpb   $0x0,0x9(%ebp)
  10b08b:	0f 84 15 01 00 00    	je     10b1a6 <file_write+0x136>
        return -1;
    if (f->type == FD_INODE) {
  10b091:	83 7d 00 02          	cmpl   $0x2,0x0(%ebp)
  10b095:	0f 85 ed 00 00 00    	jne    10b188 <file_write+0x118>
        // and 2 blocks of slop for non-aligned writes.
        // this really belongs lower down, since inode_write()
        // might be writing a device like the console.
        int max = ((LOGSIZE - 1 - 1 - 2) / 2) * 512;
        int i = 0;
        while (i < n) {
  10b09b:	85 ff                	test   %edi,%edi
  10b09d:	0f 8e e1 00 00 00    	jle    10b184 <file_write+0x114>
  10b0a3:	89 5c 24 14          	mov    %ebx,0x14(%esp)
        int i = 0;
  10b0a7:	31 f6                	xor    %esi,%esi
  10b0a9:	eb 2b                	jmp    10b0d6 <file_write+0x66>
  10b0ab:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
                n1 = max;

            begin_trans();
            inode_lock(f->ip);
            if ((r = inode_write(f->ip, addr + i, f->off, n1)) > 0)
                f->off += r;
  10b0b0:	01 45 10             	add    %eax,0x10(%ebp)
            inode_unlock(f->ip);
  10b0b3:	89 0c 24             	mov    %ecx,(%esp)
                f->off += r;
  10b0b6:	89 44 24 10          	mov    %eax,0x10(%esp)
            inode_unlock(f->ip);
  10b0ba:	e8 41 f6 ff ff       	call   10a700 <inode_unlock>
            commit_trans();
  10b0bf:	e8 7c ec ff ff       	call   109d40 <commit_trans>

            if (r < 0)
                break;
            if (r != n1)
  10b0c4:	8b 44 24 10          	mov    0x10(%esp),%eax
  10b0c8:	39 d8                	cmp    %ebx,%eax
  10b0ca:	75 68                	jne    10b134 <file_write+0xc4>
                KERN_PANIC("short file_write");
            i += r;
  10b0cc:	01 c6                	add    %eax,%esi
        while (i < n) {
  10b0ce:	39 f7                	cmp    %esi,%edi
  10b0d0:	0f 8e 8e 00 00 00    	jle    10b164 <file_write+0xf4>
            int n1 = n - i;
  10b0d6:	89 fb                	mov    %edi,%ebx
            if (n1 > max)
  10b0d8:	b8 00 06 00 00       	mov    $0x600,%eax
            int n1 = n - i;
  10b0dd:	29 f3                	sub    %esi,%ebx
            if (n1 > max)
  10b0df:	39 c3                	cmp    %eax,%ebx
  10b0e1:	0f 4f d8             	cmovg  %eax,%ebx
            begin_trans();
  10b0e4:	e8 f7 eb ff ff       	call   109ce0 <begin_trans>
            inode_lock(f->ip);
  10b0e9:	8b 45 0c             	mov    0xc(%ebp),%eax
  10b0ec:	89 04 24             	mov    %eax,(%esp)
  10b0ef:	e8 dc f4 ff ff       	call   10a5d0 <inode_lock>
            if ((r = inode_write(f->ip, addr + i, f->off, n1)) > 0)
  10b0f4:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
  10b0f8:	8b 45 10             	mov    0x10(%ebp),%eax
  10b0fb:	89 44 24 08          	mov    %eax,0x8(%esp)
  10b0ff:	8b 44 24 2c          	mov    0x2c(%esp),%eax
  10b103:	01 f0                	add    %esi,%eax
  10b105:	89 44 24 04          	mov    %eax,0x4(%esp)
  10b109:	8b 45 0c             	mov    0xc(%ebp),%eax
  10b10c:	89 04 24             	mov    %eax,(%esp)
  10b10f:	e8 bc f9 ff ff       	call   10aad0 <inode_write>
            inode_unlock(f->ip);
  10b114:	8b 4d 0c             	mov    0xc(%ebp),%ecx
            if ((r = inode_write(f->ip, addr + i, f->off, n1)) > 0)
  10b117:	85 c0                	test   %eax,%eax
  10b119:	7f 95                	jg     10b0b0 <file_write+0x40>
            inode_unlock(f->ip);
  10b11b:	89 0c 24             	mov    %ecx,(%esp)
  10b11e:	89 44 24 10          	mov    %eax,0x10(%esp)
  10b122:	e8 d9 f5 ff ff       	call   10a700 <inode_unlock>
            commit_trans();
  10b127:	e8 14 ec ff ff       	call   109d40 <commit_trans>
            if (r < 0)
  10b12c:	8b 44 24 10          	mov    0x10(%esp),%eax
  10b130:	85 c0                	test   %eax,%eax
  10b132:	75 30                	jne    10b164 <file_write+0xf4>
                KERN_PANIC("short file_write");
  10b134:	c7 04 24 d5 c9 10 00 	movl   $0x10c9d5,(%esp)
  10b13b:	b9 f9 c9 10 00       	mov    $0x10c9f9,%ecx
  10b140:	bb 94 00 00 00       	mov    $0x94,%ebx
  10b145:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  10b149:	89 5c 24 04          	mov    %ebx,0x4(%esp)
  10b14d:	89 44 24 10          	mov    %eax,0x10(%esp)
  10b151:	e8 da 96 ff ff       	call   104830 <debug_panic>
  10b156:	8b 44 24 10          	mov    0x10(%esp),%eax
            i += r;
  10b15a:	01 c6                	add    %eax,%esi
        while (i < n) {
  10b15c:	39 f7                	cmp    %esi,%edi
  10b15e:	0f 8f 72 ff ff ff    	jg     10b0d6 <file_write+0x66>
  10b164:	8b 5c 24 14          	mov    0x14(%esp),%ebx
        return -1;
  10b168:	39 f7                	cmp    %esi,%edi
  10b16a:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  10b16f:	0f 45 f0             	cmovne %eax,%esi
        }
        return i == n ? n : -1;
    }
    KERN_PANIC("file_write");
    return -1;
}
  10b172:	89 f0                	mov    %esi,%eax
  10b174:	8b 7c 24 1c          	mov    0x1c(%esp),%edi
  10b178:	8b 74 24 18          	mov    0x18(%esp),%esi
  10b17c:	8b 6c 24 20          	mov    0x20(%esp),%ebp
  10b180:	83 c4 24             	add    $0x24,%esp
  10b183:	c3                   	ret
        int i = 0;
  10b184:	31 f6                	xor    %esi,%esi
  10b186:	eb e0                	jmp    10b168 <file_write+0xf8>
    KERN_PANIC("file_write");
  10b188:	c7 04 24 d5 c9 10 00 	movl   $0x10c9d5,(%esp)
  10b18f:	b8 ff c9 10 00       	mov    $0x10c9ff,%eax
  10b194:	ba 99 00 00 00       	mov    $0x99,%edx
  10b199:	89 44 24 08          	mov    %eax,0x8(%esp)
  10b19d:	89 54 24 04          	mov    %edx,0x4(%esp)
  10b1a1:	e8 8a 96 ff ff       	call   104830 <debug_panic>
        return -1;
  10b1a6:	be ff ff ff ff       	mov    $0xffffffff,%esi
  10b1ab:	eb c5                	jmp    10b172 <file_write+0x102>
  10b1ad:	66 90                	xchg   %ax,%ax
  10b1af:	90                   	nop

0010b1b0 <create.constprop.0>:
    commit_trans();
    syscall_set_errno(tf, E_DISK_OP);
    return;
}

static struct inode *create(char *path, short type, short major, short minor)
  10b1b0:	83 ec 30             	sub    $0x30,%esp
  10b1b3:	89 7c 24 28          	mov    %edi,0x28(%esp)
{
    uint32_t off;
    struct inode *ip, *dp;
    char name[DIRSIZ];

    if ((dp = nameiparent(path, name)) == 0)
  10b1b7:	8d 7c 24 12          	lea    0x12(%esp),%edi
  10b1bb:	89 7c 24 04          	mov    %edi,0x4(%esp)
  10b1bf:	89 04 24             	mov    %eax,(%esp)
static struct inode *create(char *path, short type, short major, short minor)
  10b1c2:	89 74 24 24          	mov    %esi,0x24(%esp)
  10b1c6:	0f bf f2             	movswl %dx,%esi
  10b1c9:	89 5c 24 20          	mov    %ebx,0x20(%esp)
    if ((dp = nameiparent(path, name)) == 0)
  10b1cd:	e8 6e fb ff ff       	call   10ad40 <nameiparent>
  10b1d2:	85 c0                	test   %eax,%eax
  10b1d4:	0f 84 06 01 00 00    	je     10b2e0 <create.constprop.0+0x130>
        return 0;
    inode_lock(dp);
  10b1da:	89 04 24             	mov    %eax,(%esp)
  10b1dd:	89 6c 24 2c          	mov    %ebp,0x2c(%esp)
  10b1e1:	89 c5                	mov    %eax,%ebp
  10b1e3:	e8 e8 f3 ff ff       	call   10a5d0 <inode_lock>

    if ((ip = dir_lookup(dp, name, &off)) != 0) {
  10b1e8:	8d 44 24 0c          	lea    0xc(%esp),%eax
  10b1ec:	89 44 24 08          	mov    %eax,0x8(%esp)
  10b1f0:	89 7c 24 04          	mov    %edi,0x4(%esp)
  10b1f4:	89 2c 24             	mov    %ebp,(%esp)
  10b1f7:	e8 a4 fa ff ff       	call   10aca0 <dir_lookup>
  10b1fc:	85 c0                	test   %eax,%eax
  10b1fe:	89 c3                	mov    %eax,%ebx
  10b200:	74 4e                	je     10b250 <create.constprop.0+0xa0>
        inode_unlockput(dp);
  10b202:	89 2c 24             	mov    %ebp,(%esp)
  10b205:	e8 f6 f6 ff ff       	call   10a900 <inode_unlockput>
        inode_lock(ip);
  10b20a:	89 1c 24             	mov    %ebx,(%esp)
  10b20d:	e8 be f3 ff ff       	call   10a5d0 <inode_lock>
        if (type == T_FILE && ip->type == T_FILE)
  10b212:	83 fe 02             	cmp    $0x2,%esi
  10b215:	75 21                	jne    10b238 <create.constprop.0+0x88>
  10b217:	66 83 7b 10 02       	cmpw   $0x2,0x10(%ebx)
  10b21c:	75 1a                	jne    10b238 <create.constprop.0+0x88>
  10b21e:	8b 6c 24 2c          	mov    0x2c(%esp),%ebp
    if (dir_link(dp, name, ip->inum) < 0)
        KERN_PANIC("create: dir_link");

    inode_unlockput(dp);
    return ip;
}
  10b222:	89 d8                	mov    %ebx,%eax
  10b224:	8b 74 24 24          	mov    0x24(%esp),%esi
  10b228:	8b 5c 24 20          	mov    0x20(%esp),%ebx
  10b22c:	8b 7c 24 28          	mov    0x28(%esp),%edi
  10b230:	83 c4 30             	add    $0x30,%esp
  10b233:	c3                   	ret
  10b234:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        inode_unlockput(ip);
  10b238:	89 1c 24             	mov    %ebx,(%esp)
        return 0;
  10b23b:	31 db                	xor    %ebx,%ebx
        inode_unlockput(ip);
  10b23d:	e8 be f6 ff ff       	call   10a900 <inode_unlockput>
        return 0;
  10b242:	8b 6c 24 2c          	mov    0x2c(%esp),%ebp
  10b246:	eb da                	jmp    10b222 <create.constprop.0+0x72>
  10b248:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10b24f:	00 
    if ((ip = inode_alloc(dp->dev, type)) == 0)
  10b250:	89 74 24 04          	mov    %esi,0x4(%esp)
  10b254:	8b 45 00             	mov    0x0(%ebp),%eax
  10b257:	89 04 24             	mov    %eax,(%esp)
  10b25a:	e8 41 f2 ff ff       	call   10a4a0 <inode_alloc>
  10b25f:	85 c0                	test   %eax,%eax
  10b261:	89 c3                	mov    %eax,%ebx
  10b263:	0f 84 f7 00 00 00    	je     10b360 <create.constprop.0+0x1b0>
    inode_lock(ip);
  10b269:	89 1c 24             	mov    %ebx,(%esp)
  10b26c:	e8 5f f3 ff ff       	call   10a5d0 <inode_lock>
    ip->major = major;
  10b271:	66 c7 43 12 00 00    	movw   $0x0,0x12(%ebx)
    ip->minor = minor;
  10b277:	c7 43 14 00 00 01 00 	movl   $0x10000,0x14(%ebx)
    inode_update(ip);
  10b27e:	89 1c 24             	mov    %ebx,(%esp)
  10b281:	e8 9a f0 ff ff       	call   10a320 <inode_update>
    if (type == T_DIR) {  // Create . and .. entries.
  10b286:	4e                   	dec    %esi
  10b287:	74 67                	je     10b2f0 <create.constprop.0+0x140>
    if (dir_link(dp, name, ip->inum) < 0)
  10b289:	8b 43 04             	mov    0x4(%ebx),%eax
  10b28c:	89 7c 24 04          	mov    %edi,0x4(%esp)
  10b290:	89 2c 24             	mov    %ebp,(%esp)
  10b293:	89 44 24 08          	mov    %eax,0x8(%esp)
  10b297:	e8 44 fa ff ff       	call   10ace0 <dir_link>
  10b29c:	85 c0                	test   %eax,%eax
  10b29e:	78 18                	js     10b2b8 <create.constprop.0+0x108>
    inode_unlockput(dp);
  10b2a0:	89 2c 24             	mov    %ebp,(%esp)
  10b2a3:	e8 58 f6 ff ff       	call   10a900 <inode_unlockput>
    return ip;
  10b2a8:	8b 6c 24 2c          	mov    0x2c(%esp),%ebp
  10b2ac:	e9 71 ff ff ff       	jmp    10b222 <create.constprop.0+0x72>
  10b2b1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        KERN_PANIC("create: dir_link");
  10b2b8:	c7 04 24 19 ca 10 00 	movl   $0x10ca19,(%esp)
  10b2bf:	b8 3a ca 10 00       	mov    $0x10ca3a,%eax
  10b2c4:	ba f7 00 00 00       	mov    $0xf7,%edx
  10b2c9:	89 44 24 08          	mov    %eax,0x8(%esp)
  10b2cd:	89 54 24 04          	mov    %edx,0x4(%esp)
  10b2d1:	e8 5a 95 ff ff       	call   104830 <debug_panic>
  10b2d6:	eb c8                	jmp    10b2a0 <create.constprop.0+0xf0>
  10b2d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10b2df:	00 
        return 0;
  10b2e0:	31 db                	xor    %ebx,%ebx
  10b2e2:	e9 3b ff ff ff       	jmp    10b222 <create.constprop.0+0x72>
  10b2e7:	90                   	nop
  10b2e8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10b2ef:	00 
        dp->nlink++;      // for ".."
  10b2f0:	66 ff 45 16          	incw   0x16(%ebp)
        inode_update(dp);
  10b2f4:	89 2c 24             	mov    %ebp,(%esp)
  10b2f7:	e8 24 f0 ff ff       	call   10a320 <inode_update>
        if (dir_link(ip, ".", ip->inum) < 0
  10b2fc:	8b 43 04             	mov    0x4(%ebx),%eax
  10b2ff:	89 1c 24             	mov    %ebx,(%esp)
  10b302:	89 44 24 08          	mov    %eax,0x8(%esp)
  10b306:	b8 38 ca 10 00       	mov    $0x10ca38,%eax
  10b30b:	89 44 24 04          	mov    %eax,0x4(%esp)
  10b30f:	e8 cc f9 ff ff       	call   10ace0 <dir_link>
  10b314:	85 c0                	test   %eax,%eax
  10b316:	78 20                	js     10b338 <create.constprop.0+0x188>
            || dir_link(ip, "..", dp->inum) < 0)
  10b318:	8b 45 04             	mov    0x4(%ebp),%eax
  10b31b:	b9 37 ca 10 00       	mov    $0x10ca37,%ecx
  10b320:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  10b324:	89 1c 24             	mov    %ebx,(%esp)
  10b327:	89 44 24 08          	mov    %eax,0x8(%esp)
  10b32b:	e8 b0 f9 ff ff       	call   10ace0 <dir_link>
  10b330:	85 c0                	test   %eax,%eax
  10b332:	0f 89 51 ff ff ff    	jns    10b289 <create.constprop.0+0xd9>
            KERN_PANIC("create dots");
  10b338:	c7 04 24 19 ca 10 00 	movl   $0x10ca19,(%esp)
  10b33f:	be 2b ca 10 00       	mov    $0x10ca2b,%esi
  10b344:	b8 f3 00 00 00       	mov    $0xf3,%eax
  10b349:	89 74 24 08          	mov    %esi,0x8(%esp)
  10b34d:	89 44 24 04          	mov    %eax,0x4(%esp)
  10b351:	e8 da 94 ff ff       	call   104830 <debug_panic>
  10b356:	e9 2e ff ff ff       	jmp    10b289 <create.constprop.0+0xd9>
  10b35b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
        KERN_PANIC("create: ialloc");
  10b360:	c7 04 24 19 ca 10 00 	movl   $0x10ca19,(%esp)
  10b367:	b8 0a ca 10 00       	mov    $0x10ca0a,%eax
  10b36c:	89 44 24 08          	mov    %eax,0x8(%esp)
  10b370:	b8 e5 00 00 00       	mov    $0xe5,%eax
  10b375:	89 44 24 04          	mov    %eax,0x4(%esp)
  10b379:	e8 b2 94 ff ff       	call   104830 <debug_panic>
  10b37e:	e9 e6 fe ff ff       	jmp    10b269 <create.constprop.0+0xb9>
  10b383:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  10b388:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10b38f:	00 

0010b390 <sys_read>:
}
  10b390:	c3                   	ret
  10b391:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  10b398:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10b39f:	00 

0010b3a0 <sys_write>:
void sys_write(tf_t *tf)
  10b3a0:	c3                   	ret
  10b3a1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  10b3a8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10b3af:	00 

0010b3b0 <sys_close>:
void sys_close(tf_t *tf)
  10b3b0:	c3                   	ret
  10b3b1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  10b3b8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10b3bf:	00 

0010b3c0 <sys_fstat>:
void sys_fstat(tf_t *tf)
  10b3c0:	c3                   	ret
  10b3c1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  10b3c8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10b3cf:	00 

0010b3d0 <sys_link>:
{
  10b3d0:	81 ec 30 01 00 00    	sub    $0x130,%esp
  10b3d6:	89 b4 24 24 01 00 00 	mov    %esi,0x124(%esp)
  10b3dd:	8b b4 24 34 01 00 00 	mov    0x134(%esp),%esi
  10b3e4:	89 9c 24 20 01 00 00 	mov    %ebx,0x120(%esp)
    pt_copyin(get_curid(), syscall_get_arg2(tf), old, 128);
  10b3eb:	bb 80 00 00 00       	mov    $0x80,%ebx
{
  10b3f0:	89 bc 24 28 01 00 00 	mov    %edi,0x128(%esp)
  10b3f7:	89 ac 24 2c 01 00 00 	mov    %ebp,0x12c(%esp)
    pt_copyin(get_curid(), syscall_get_arg2(tf), old, 128);
  10b3fe:	89 34 24             	mov    %esi,(%esp)
  10b401:	e8 6a d3 ff ff       	call   108770 <syscall_get_arg2>
  10b406:	89 c7                	mov    %eax,%edi
  10b408:	e8 b3 ce ff ff       	call   1082c0 <get_curid>
  10b40d:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
  10b411:	8d 9c 24 a0 00 00 00 	lea    0xa0(%esp),%ebx
  10b418:	89 7c 24 04          	mov    %edi,0x4(%esp)
    pt_copyin(get_curid(), syscall_get_arg3(tf), new, 128);
  10b41c:	bf 80 00 00 00       	mov    $0x80,%edi
    pt_copyin(get_curid(), syscall_get_arg2(tf), old, 128);
  10b421:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  10b425:	89 04 24             	mov    %eax,(%esp)
  10b428:	e8 e3 a5 ff ff       	call   105a10 <pt_copyin>
    pt_copyin(get_curid(), syscall_get_arg3(tf), new, 128);
  10b42d:	89 34 24             	mov    %esi,(%esp)
  10b430:	e8 4b d3 ff ff       	call   108780 <syscall_get_arg3>
  10b435:	89 c5                	mov    %eax,%ebp
  10b437:	e8 84 ce ff ff       	call   1082c0 <get_curid>
  10b43c:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  10b440:	8d 7c 24 20          	lea    0x20(%esp),%edi
  10b444:	89 7c 24 08          	mov    %edi,0x8(%esp)
  10b448:	89 6c 24 04          	mov    %ebp,0x4(%esp)
  10b44c:	89 04 24             	mov    %eax,(%esp)
  10b44f:	e8 bc a5 ff ff       	call   105a10 <pt_copyin>
    if ((ip = namei(old)) == 0) {
  10b454:	89 1c 24             	mov    %ebx,(%esp)
  10b457:	e8 94 f8 ff ff       	call   10acf0 <namei>
  10b45c:	85 c0                	test   %eax,%eax
  10b45e:	0f 84 f4 00 00 00    	je     10b558 <sys_link+0x188>
  10b464:	89 c3                	mov    %eax,%ebx
    begin_trans();
  10b466:	e8 75 e8 ff ff       	call   109ce0 <begin_trans>
    inode_lock(ip);
  10b46b:	89 1c 24             	mov    %ebx,(%esp)
  10b46e:	e8 5d f1 ff ff       	call   10a5d0 <inode_lock>
    if (ip->type == T_DIR) {
  10b473:	66 83 7b 10 01       	cmpw   $0x1,0x10(%ebx)
  10b478:	0f 84 96 00 00 00    	je     10b514 <sys_link+0x144>
    ip->nlink++;
  10b47e:	66 ff 43 16          	incw   0x16(%ebx)
    if ((dp = nameiparent(new, name)) == 0)
  10b482:	8d 6c 24 12          	lea    0x12(%esp),%ebp
    inode_update(ip);
  10b486:	89 1c 24             	mov    %ebx,(%esp)
  10b489:	e8 92 ee ff ff       	call   10a320 <inode_update>
    inode_unlock(ip);
  10b48e:	89 1c 24             	mov    %ebx,(%esp)
  10b491:	e8 6a f2 ff ff       	call   10a700 <inode_unlock>
    if ((dp = nameiparent(new, name)) == 0)
  10b496:	89 3c 24             	mov    %edi,(%esp)
  10b499:	89 6c 24 04          	mov    %ebp,0x4(%esp)
  10b49d:	e8 9e f8 ff ff       	call   10ad40 <nameiparent>
  10b4a2:	85 c0                	test   %eax,%eax
  10b4a4:	89 c7                	mov    %eax,%edi
  10b4a6:	74 58                	je     10b500 <sys_link+0x130>
    inode_lock(dp);
  10b4a8:	89 04 24             	mov    %eax,(%esp)
  10b4ab:	e8 20 f1 ff ff       	call   10a5d0 <inode_lock>
    if (dp->dev != ip->dev || dir_link(dp, name, ip->inum) < 0) {
  10b4b0:	8b 03                	mov    (%ebx),%eax
  10b4b2:	39 07                	cmp    %eax,(%edi)
  10b4b4:	75 42                	jne    10b4f8 <sys_link+0x128>
  10b4b6:	8b 43 04             	mov    0x4(%ebx),%eax
  10b4b9:	89 6c 24 04          	mov    %ebp,0x4(%esp)
  10b4bd:	89 3c 24             	mov    %edi,(%esp)
  10b4c0:	89 44 24 08          	mov    %eax,0x8(%esp)
  10b4c4:	e8 17 f8 ff ff       	call   10ace0 <dir_link>
  10b4c9:	85 c0                	test   %eax,%eax
  10b4cb:	78 2b                	js     10b4f8 <sys_link+0x128>
    inode_unlockput(dp);
  10b4cd:	89 3c 24             	mov    %edi,(%esp)
  10b4d0:	e8 2b f4 ff ff       	call   10a900 <inode_unlockput>
    inode_put(ip);
  10b4d5:	89 1c 24             	mov    %ebx,(%esp)
  10b4d8:	e8 93 f2 ff ff       	call   10a770 <inode_put>
    commit_trans();
  10b4dd:	e8 5e e8 ff ff       	call   109d40 <commit_trans>
    syscall_set_errno(tf, E_SUCC);
  10b4e2:	31 d2                	xor    %edx,%edx
  10b4e4:	89 54 24 04          	mov    %edx,0x4(%esp)
  10b4e8:	89 34 24             	mov    %esi,(%esp)
  10b4eb:	e8 d0 d2 ff ff       	call   1087c0 <syscall_set_errno>
    return;
  10b4f0:	eb 40                	jmp    10b532 <sys_link+0x162>
  10b4f2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
        inode_unlockput(dp);
  10b4f8:	89 3c 24             	mov    %edi,(%esp)
  10b4fb:	e8 00 f4 ff ff       	call   10a900 <inode_unlockput>
    inode_lock(ip);
  10b500:	89 1c 24             	mov    %ebx,(%esp)
  10b503:	e8 c8 f0 ff ff       	call   10a5d0 <inode_lock>
    ip->nlink--;
  10b508:	66 ff 4b 16          	decw   0x16(%ebx)
    inode_update(ip);
  10b50c:	89 1c 24             	mov    %ebx,(%esp)
  10b50f:	e8 0c ee ff ff       	call   10a320 <inode_update>
    inode_unlockput(ip);
  10b514:	89 1c 24             	mov    %ebx,(%esp)
  10b517:	e8 e4 f3 ff ff       	call   10a900 <inode_unlockput>
    commit_trans();
  10b51c:	e8 1f e8 ff ff       	call   109d40 <commit_trans>
    syscall_set_errno(tf, E_DISK_OP);
  10b521:	b8 0d 00 00 00       	mov    $0xd,%eax
  10b526:	89 44 24 04          	mov    %eax,0x4(%esp)
  10b52a:	89 34 24             	mov    %esi,(%esp)
  10b52d:	e8 8e d2 ff ff       	call   1087c0 <syscall_set_errno>
}
  10b532:	8b 9c 24 20 01 00 00 	mov    0x120(%esp),%ebx
  10b539:	8b b4 24 24 01 00 00 	mov    0x124(%esp),%esi
  10b540:	8b bc 24 28 01 00 00 	mov    0x128(%esp),%edi
  10b547:	8b ac 24 2c 01 00 00 	mov    0x12c(%esp),%ebp
  10b54e:	81 c4 30 01 00 00    	add    $0x130,%esp
  10b554:	c3                   	ret
  10b555:	8d 76 00             	lea    0x0(%esi),%esi
        syscall_set_errno(tf, E_NEXIST);
  10b558:	89 34 24             	mov    %esi,(%esp)
  10b55b:	b9 1a 00 00 00       	mov    $0x1a,%ecx
  10b560:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  10b564:	e8 57 d2 ff ff       	call   1087c0 <syscall_set_errno>
        return;
  10b569:	eb c7                	jmp    10b532 <sys_link+0x162>
  10b56b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

0010b570 <sys_unlink>:
{
  10b570:	81 ec c4 00 00 00    	sub    $0xc4,%esp
  10b576:	89 bc 24 bc 00 00 00 	mov    %edi,0xbc(%esp)
  10b57d:	8b bc 24 c8 00 00 00 	mov    0xc8(%esp),%edi
  10b584:	89 9c 24 b4 00 00 00 	mov    %ebx,0xb4(%esp)
    pt_copyin(get_curid(), syscall_get_arg2(tf), path, 128);
  10b58b:	8d 5c 24 34          	lea    0x34(%esp),%ebx
{
  10b58f:	89 b4 24 b8 00 00 00 	mov    %esi,0xb8(%esp)
    pt_copyin(get_curid(), syscall_get_arg2(tf), path, 128);
  10b596:	89 3c 24             	mov    %edi,(%esp)
  10b599:	e8 d2 d1 ff ff       	call   108770 <syscall_get_arg2>
  10b59e:	89 c6                	mov    %eax,%esi
  10b5a0:	e8 1b cd ff ff       	call   1082c0 <get_curid>
  10b5a5:	ba 80 00 00 00       	mov    $0x80,%edx
  10b5aa:	89 54 24 0c          	mov    %edx,0xc(%esp)
  10b5ae:	89 74 24 04          	mov    %esi,0x4(%esp)
    if ((dp = nameiparent(path, name)) == 0) {
  10b5b2:	8d 74 24 16          	lea    0x16(%esp),%esi
    pt_copyin(get_curid(), syscall_get_arg2(tf), path, 128);
  10b5b6:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  10b5ba:	89 04 24             	mov    %eax,(%esp)
  10b5bd:	e8 4e a4 ff ff       	call   105a10 <pt_copyin>
    if ((dp = nameiparent(path, name)) == 0) {
  10b5c2:	89 74 24 04          	mov    %esi,0x4(%esp)
  10b5c6:	89 1c 24             	mov    %ebx,(%esp)
  10b5c9:	e8 72 f7 ff ff       	call   10ad40 <nameiparent>
  10b5ce:	85 c0                	test   %eax,%eax
  10b5d0:	74 31                	je     10b603 <sys_unlink+0x93>
  10b5d2:	89 c3                	mov    %eax,%ebx
    begin_trans();
  10b5d4:	e8 07 e7 ff ff       	call   109ce0 <begin_trans>
    inode_lock(dp);
  10b5d9:	89 1c 24             	mov    %ebx,(%esp)
  10b5dc:	e8 ef ef ff ff       	call   10a5d0 <inode_lock>
    if (dir_namecmp(name, ".") == 0 || dir_namecmp(name, "..") == 0)
  10b5e1:	b8 38 ca 10 00       	mov    $0x10ca38,%eax
  10b5e6:	89 44 24 04          	mov    %eax,0x4(%esp)
  10b5ea:	89 34 24             	mov    %esi,(%esp)
  10b5ed:	e8 7e f6 ff ff       	call   10ac70 <dir_namecmp>
  10b5f2:	85 c0                	test   %eax,%eax
  10b5f4:	75 3a                	jne    10b630 <sys_unlink+0xc0>
    inode_unlockput(dp);
  10b5f6:	89 1c 24             	mov    %ebx,(%esp)
  10b5f9:	e8 02 f3 ff ff       	call   10a900 <inode_unlockput>
    commit_trans();
  10b5fe:	e8 3d e7 ff ff       	call   109d40 <commit_trans>
    syscall_set_errno(tf, E_DISK_OP);
  10b603:	89 3c 24             	mov    %edi,(%esp)
  10b606:	b8 0d 00 00 00       	mov    $0xd,%eax
  10b60b:	89 44 24 04          	mov    %eax,0x4(%esp)
  10b60f:	e8 ac d1 ff ff       	call   1087c0 <syscall_set_errno>
}
  10b614:	8b 9c 24 b4 00 00 00 	mov    0xb4(%esp),%ebx
  10b61b:	8b b4 24 b8 00 00 00 	mov    0xb8(%esp),%esi
  10b622:	8b bc 24 bc 00 00 00 	mov    0xbc(%esp),%edi
  10b629:	81 c4 c4 00 00 00    	add    $0xc4,%esp
  10b62f:	c3                   	ret
    if (dir_namecmp(name, ".") == 0 || dir_namecmp(name, "..") == 0)
  10b630:	89 34 24             	mov    %esi,(%esp)
  10b633:	b8 37 ca 10 00       	mov    $0x10ca37,%eax
  10b638:	89 44 24 04          	mov    %eax,0x4(%esp)
  10b63c:	e8 2f f6 ff ff       	call   10ac70 <dir_namecmp>
  10b641:	85 c0                	test   %eax,%eax
  10b643:	74 b1                	je     10b5f6 <sys_unlink+0x86>
    if ((ip = dir_lookup(dp, name, &off)) == 0)
  10b645:	89 74 24 04          	mov    %esi,0x4(%esp)
  10b649:	8d 44 24 10          	lea    0x10(%esp),%eax
  10b64d:	89 44 24 08          	mov    %eax,0x8(%esp)
  10b651:	89 1c 24             	mov    %ebx,(%esp)
  10b654:	e8 47 f6 ff ff       	call   10aca0 <dir_lookup>
  10b659:	85 c0                	test   %eax,%eax
  10b65b:	89 c6                	mov    %eax,%esi
  10b65d:	74 97                	je     10b5f6 <sys_unlink+0x86>
    inode_lock(ip);
  10b65f:	89 04 24             	mov    %eax,(%esp)
  10b662:	e8 69 ef ff ff       	call   10a5d0 <inode_lock>
    if (ip->nlink < 1)
  10b667:	66 83 7e 16 00       	cmpw   $0x0,0x16(%esi)
  10b66c:	0f 8e 3e 01 00 00    	jle    10b7b0 <sys_unlink+0x240>
    if (ip->type == T_DIR && !isdirempty(ip)) {
  10b672:	66 83 7e 10 01       	cmpw   $0x1,0x10(%esi)
  10b677:	0f 84 a3 00 00 00    	je     10b720 <sys_unlink+0x1b0>
    memset(&de, 0, sizeof(de));
  10b67d:	b8 10 00 00 00       	mov    $0x10,%eax
  10b682:	89 44 24 08          	mov    %eax,0x8(%esp)
  10b686:	31 c0                	xor    %eax,%eax
  10b688:	89 44 24 04          	mov    %eax,0x4(%esp)
  10b68c:	8d 44 24 24          	lea    0x24(%esp),%eax
  10b690:	89 04 24             	mov    %eax,(%esp)
  10b693:	e8 a8 8d ff ff       	call   104440 <memset>
    if (inode_write(dp, (char *) &de, off, sizeof(de)) != sizeof(de))
  10b698:	b8 10 00 00 00       	mov    $0x10,%eax
  10b69d:	89 44 24 0c          	mov    %eax,0xc(%esp)
  10b6a1:	8b 44 24 10          	mov    0x10(%esp),%eax
  10b6a5:	89 1c 24             	mov    %ebx,(%esp)
  10b6a8:	89 44 24 08          	mov    %eax,0x8(%esp)
  10b6ac:	8d 44 24 24          	lea    0x24(%esp),%eax
  10b6b0:	89 44 24 04          	mov    %eax,0x4(%esp)
  10b6b4:	e8 17 f4 ff ff       	call   10aad0 <inode_write>
  10b6b9:	83 f8 10             	cmp    $0x10,%eax
  10b6bc:	74 1e                	je     10b6dc <sys_unlink+0x16c>
        KERN_PANIC("unlink: writei");
  10b6be:	c7 04 24 19 ca 10 00 	movl   $0x10ca19,(%esp)
  10b6c5:	b9 6f ca 10 00       	mov    $0x10ca6f,%ecx
  10b6ca:	b8 ba 00 00 00       	mov    $0xba,%eax
  10b6cf:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  10b6d3:	89 44 24 04          	mov    %eax,0x4(%esp)
  10b6d7:	e8 54 91 ff ff       	call   104830 <debug_panic>
    if (ip->type == T_DIR) {
  10b6dc:	66 83 7e 10 01       	cmpw   $0x1,0x10(%esi)
  10b6e1:	0f 84 f1 00 00 00    	je     10b7d8 <sys_unlink+0x268>
    inode_unlockput(dp);
  10b6e7:	89 1c 24             	mov    %ebx,(%esp)
  10b6ea:	e8 11 f2 ff ff       	call   10a900 <inode_unlockput>
    ip->nlink--;
  10b6ef:	66 ff 4e 16          	decw   0x16(%esi)
    inode_update(ip);
  10b6f3:	89 34 24             	mov    %esi,(%esp)
  10b6f6:	e8 25 ec ff ff       	call   10a320 <inode_update>
    inode_unlockput(ip);
  10b6fb:	89 34 24             	mov    %esi,(%esp)
  10b6fe:	e8 fd f1 ff ff       	call   10a900 <inode_unlockput>
    commit_trans();
  10b703:	e8 38 e6 ff ff       	call   109d40 <commit_trans>
    syscall_set_errno(tf, E_SUCC);
  10b708:	31 d2                	xor    %edx,%edx
  10b70a:	89 54 24 04          	mov    %edx,0x4(%esp)
  10b70e:	89 3c 24             	mov    %edi,(%esp)
  10b711:	e8 aa d0 ff ff       	call   1087c0 <syscall_set_errno>
    return;
  10b716:	e9 f9 fe ff ff       	jmp    10b614 <sys_unlink+0xa4>
  10b71b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    for (off = 2 * sizeof(de); off < dp->size; off += sizeof(de)) {
  10b720:	83 7e 18 20          	cmpl   $0x20,0x18(%esi)
  10b724:	0f 86 53 ff ff ff    	jbe    10b67d <sys_unlink+0x10d>
  10b72a:	89 ac 24 c0 00 00 00 	mov    %ebp,0xc0(%esp)
  10b731:	bd 20 00 00 00       	mov    $0x20,%ebp
  10b736:	eb 14                	jmp    10b74c <sys_unlink+0x1dc>
  10b738:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10b73f:	00 
  10b740:	83 c5 10             	add    $0x10,%ebp
  10b743:	3b 6e 18             	cmp    0x18(%esi),%ebp
  10b746:	0f 83 a4 00 00 00    	jae    10b7f0 <sys_unlink+0x280>
        if (inode_read(dp, (char *) &de, off, sizeof(de)) != sizeof(de))
  10b74c:	89 6c 24 08          	mov    %ebp,0x8(%esp)
  10b750:	8d 44 24 24          	lea    0x24(%esp),%eax
  10b754:	b9 10 00 00 00       	mov    $0x10,%ecx
  10b759:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  10b75d:	89 44 24 04          	mov    %eax,0x4(%esp)
  10b761:	89 34 24             	mov    %esi,(%esp)
  10b764:	e8 f7 f1 ff ff       	call   10a960 <inode_read>
  10b769:	83 f8 10             	cmp    $0x10,%eax
  10b76c:	74 1e                	je     10b78c <sys_unlink+0x21c>
            KERN_PANIC("isdirempty: readi");
  10b76e:	c7 04 24 19 ca 10 00 	movl   $0x10ca19,(%esp)
  10b775:	b8 5d ca 10 00       	mov    $0x10ca5d,%eax
  10b77a:	ba 90 00 00 00       	mov    $0x90,%edx
  10b77f:	89 44 24 08          	mov    %eax,0x8(%esp)
  10b783:	89 54 24 04          	mov    %edx,0x4(%esp)
  10b787:	e8 a4 90 ff ff       	call   104830 <debug_panic>
        if (de.inum != 0)
  10b78c:	66 83 7c 24 24 00    	cmpw   $0x0,0x24(%esp)
  10b792:	74 ac                	je     10b740 <sys_unlink+0x1d0>
        inode_unlockput(ip);
  10b794:	89 34 24             	mov    %esi,(%esp)
  10b797:	e8 64 f1 ff ff       	call   10a900 <inode_unlockput>
        goto bad;
  10b79c:	8b ac 24 c0 00 00 00 	mov    0xc0(%esp),%ebp
  10b7a3:	e9 4e fe ff ff       	jmp    10b5f6 <sys_unlink+0x86>
  10b7a8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10b7af:	00 
        KERN_PANIC("unlink: nlink < 1");
  10b7b0:	c7 04 24 19 ca 10 00 	movl   $0x10ca19,(%esp)
  10b7b7:	b8 4b ca 10 00       	mov    $0x10ca4b,%eax
  10b7bc:	89 44 24 08          	mov    %eax,0x8(%esp)
  10b7c0:	b8 b2 00 00 00       	mov    $0xb2,%eax
  10b7c5:	89 44 24 04          	mov    %eax,0x4(%esp)
  10b7c9:	e8 62 90 ff ff       	call   104830 <debug_panic>
  10b7ce:	e9 9f fe ff ff       	jmp    10b672 <sys_unlink+0x102>
  10b7d3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
        dp->nlink--;
  10b7d8:	66 ff 4b 16          	decw   0x16(%ebx)
        inode_update(dp);
  10b7dc:	89 1c 24             	mov    %ebx,(%esp)
  10b7df:	e8 3c eb ff ff       	call   10a320 <inode_update>
  10b7e4:	e9 fe fe ff ff       	jmp    10b6e7 <sys_unlink+0x177>
  10b7e9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  10b7f0:	8b ac 24 c0 00 00 00 	mov    0xc0(%esp),%ebp
  10b7f7:	e9 81 fe ff ff       	jmp    10b67d <sys_unlink+0x10d>
  10b7fc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

0010b800 <sys_open>:

void sys_open(tf_t *tf)
{
  10b800:	81 ec 9c 00 00 00    	sub    $0x9c,%esp
  10b806:	89 b4 24 94 00 00 00 	mov    %esi,0x94(%esp)
  10b80d:	8b b4 24 a0 00 00 00 	mov    0xa0(%esp),%esi
  10b814:	89 9c 24 90 00 00 00 	mov    %ebx,0x90(%esp)
    char path[128];
    int fd, omode;
    struct file *f;
    struct inode *ip;

    pt_copyin(get_curid(), syscall_get_arg2(tf), path, 128);
  10b81b:	8d 5c 24 10          	lea    0x10(%esp),%ebx
{
  10b81f:	89 bc 24 98 00 00 00 	mov    %edi,0x98(%esp)
    pt_copyin(get_curid(), syscall_get_arg2(tf), path, 128);
  10b826:	89 34 24             	mov    %esi,(%esp)
  10b829:	e8 42 cf ff ff       	call   108770 <syscall_get_arg2>
  10b82e:	89 c7                	mov    %eax,%edi
  10b830:	e8 8b ca ff ff       	call   1082c0 <get_curid>
  10b835:	ba 80 00 00 00       	mov    $0x80,%edx
  10b83a:	89 54 24 0c          	mov    %edx,0xc(%esp)
  10b83e:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  10b842:	89 7c 24 04          	mov    %edi,0x4(%esp)
  10b846:	89 04 24             	mov    %eax,(%esp)
  10b849:	e8 c2 a1 ff ff       	call   105a10 <pt_copyin>
    omode = syscall_get_arg3(tf);
  10b84e:	89 34 24             	mov    %esi,(%esp)
  10b851:	e8 2a cf ff ff       	call   108780 <syscall_get_arg3>

    if (omode & O_CREATE) {
  10b856:	f6 c4 02             	test   $0x2,%ah
  10b859:	74 7d                	je     10b8d8 <sys_open+0xd8>
        begin_trans();
  10b85b:	e8 80 e4 ff ff       	call   109ce0 <begin_trans>
        ip = create(path, T_FILE, 0, 0);
  10b860:	ba 02 00 00 00       	mov    $0x2,%edx
  10b865:	89 d8                	mov    %ebx,%eax
  10b867:	e8 44 f9 ff ff       	call   10b1b0 <create.constprop.0>
  10b86c:	89 c3                	mov    %eax,%ebx
        commit_trans();
  10b86e:	e8 cd e4 ff ff       	call   109d40 <commit_trans>
        if (ip == 0) {
  10b873:	85 db                	test   %ebx,%ebx
  10b875:	0f 84 bd 00 00 00    	je     10b938 <sys_open+0x138>
            syscall_set_errno(tf, E_DISK_OP);
            return;
        }
    }

    if ((f = file_alloc()) == 0 || (fd = fdalloc(f)) < 0) {
  10b87b:	e8 40 f5 ff ff       	call   10adc0 <file_alloc>
        if (f)
  10b880:	85 c0                	test   %eax,%eax
  10b882:	74 08                	je     10b88c <sys_open+0x8c>
            file_close(f);
  10b884:	89 04 24             	mov    %eax,(%esp)
  10b887:	e8 14 f6 ff ff       	call   10aea0 <file_close>
        inode_unlockput(ip);
  10b88c:	89 1c 24             	mov    %ebx,(%esp)
  10b88f:	e8 6c f0 ff ff       	call   10a900 <inode_unlockput>
        syscall_set_retval1(tf, -1);
  10b894:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  10b899:	89 44 24 04          	mov    %eax,0x4(%esp)
  10b89d:	89 34 24             	mov    %esi,(%esp)
  10b8a0:	e8 2b cf ff ff       	call   1087d0 <syscall_set_retval1>
        syscall_set_errno(tf, E_DISK_OP);
  10b8a5:	ba 0d 00 00 00       	mov    $0xd,%edx
  10b8aa:	89 54 24 04          	mov    %edx,0x4(%esp)
  10b8ae:	89 34 24             	mov    %esi,(%esp)
  10b8b1:	e8 0a cf ff ff       	call   1087c0 <syscall_set_errno>
    f->off = 0;
    f->readable = !(omode & O_WRONLY);
    f->writable = (omode & O_WRONLY) || (omode & O_RDWR);
    syscall_set_retval1(tf, fd);
    syscall_set_errno(tf, E_SUCC);
}
  10b8b6:	8b 9c 24 90 00 00 00 	mov    0x90(%esp),%ebx
  10b8bd:	8b b4 24 94 00 00 00 	mov    0x94(%esp),%esi
  10b8c4:	8b bc 24 98 00 00 00 	mov    0x98(%esp),%edi
  10b8cb:	81 c4 9c 00 00 00    	add    $0x9c,%esp
  10b8d1:	c3                   	ret
  10b8d2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
        if ((ip = namei(path)) == 0) {
  10b8d8:	89 1c 24             	mov    %ebx,(%esp)
  10b8db:	89 c7                	mov    %eax,%edi
  10b8dd:	e8 0e f4 ff ff       	call   10acf0 <namei>
  10b8e2:	85 c0                	test   %eax,%eax
  10b8e4:	89 c3                	mov    %eax,%ebx
  10b8e6:	74 28                	je     10b910 <sys_open+0x110>
        inode_lock(ip);
  10b8e8:	89 04 24             	mov    %eax,(%esp)
  10b8eb:	e8 e0 ec ff ff       	call   10a5d0 <inode_lock>
        if (ip->type == T_DIR && omode != O_RDONLY) {
  10b8f0:	66 83 7b 10 01       	cmpw   $0x1,0x10(%ebx)
  10b8f5:	75 84                	jne    10b87b <sys_open+0x7b>
  10b8f7:	85 ff                	test   %edi,%edi
  10b8f9:	75 91                	jne    10b88c <sys_open+0x8c>
    if ((f = file_alloc()) == 0 || (fd = fdalloc(f)) < 0) {
  10b8fb:	e8 c0 f4 ff ff       	call   10adc0 <file_alloc>
        if (f)
  10b900:	85 c0                	test   %eax,%eax
  10b902:	75 80                	jne    10b884 <sys_open+0x84>
  10b904:	eb 86                	jmp    10b88c <sys_open+0x8c>
  10b906:	66 90                	xchg   %ax,%ax
  10b908:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10b90f:	00 
            syscall_set_retval1(tf, -1);
  10b910:	89 34 24             	mov    %esi,(%esp)
  10b913:	b9 ff ff ff ff       	mov    $0xffffffff,%ecx
            syscall_set_errno(tf, E_NEXIST);
  10b918:	bb 1a 00 00 00       	mov    $0x1a,%ebx
            syscall_set_retval1(tf, -1);
  10b91d:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  10b921:	e8 aa ce ff ff       	call   1087d0 <syscall_set_retval1>
            syscall_set_errno(tf, E_NEXIST);
  10b926:	89 5c 24 04          	mov    %ebx,0x4(%esp)
  10b92a:	89 34 24             	mov    %esi,(%esp)
  10b92d:	e8 8e ce ff ff       	call   1087c0 <syscall_set_errno>
            return;
  10b932:	eb 82                	jmp    10b8b6 <sys_open+0xb6>
  10b934:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
            syscall_set_retval1(tf, -1);
  10b938:	89 34 24             	mov    %esi,(%esp)
  10b93b:	bf ff ff ff ff       	mov    $0xffffffff,%edi
  10b940:	89 7c 24 04          	mov    %edi,0x4(%esp)
  10b944:	e8 87 ce ff ff       	call   1087d0 <syscall_set_retval1>
            syscall_set_errno(tf, E_CREATE);
  10b949:	b8 1b 00 00 00       	mov    $0x1b,%eax
  10b94e:	89 44 24 04          	mov    %eax,0x4(%esp)
  10b952:	89 34 24             	mov    %esi,(%esp)
  10b955:	e8 66 ce ff ff       	call   1087c0 <syscall_set_errno>
            return;
  10b95a:	e9 57 ff ff ff       	jmp    10b8b6 <sys_open+0xb6>
  10b95f:	90                   	nop

0010b960 <sys_mkdir>:

void sys_mkdir(tf_t *tf)
{
  10b960:	81 ec 9c 00 00 00    	sub    $0x9c,%esp
  10b966:	89 b4 24 94 00 00 00 	mov    %esi,0x94(%esp)
  10b96d:	8b b4 24 a0 00 00 00 	mov    0xa0(%esp),%esi
  10b974:	89 9c 24 90 00 00 00 	mov    %ebx,0x90(%esp)
    char path[128];
    struct inode *ip;

    pt_copyin(get_curid(), syscall_get_arg2(tf), path, 128);
  10b97b:	8d 5c 24 10          	lea    0x10(%esp),%ebx
{
  10b97f:	89 bc 24 98 00 00 00 	mov    %edi,0x98(%esp)
    pt_copyin(get_curid(), syscall_get_arg2(tf), path, 128);
  10b986:	89 34 24             	mov    %esi,(%esp)
  10b989:	e8 e2 cd ff ff       	call   108770 <syscall_get_arg2>
  10b98e:	89 c7                	mov    %eax,%edi
  10b990:	e8 2b c9 ff ff       	call   1082c0 <get_curid>
  10b995:	b9 80 00 00 00       	mov    $0x80,%ecx
  10b99a:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  10b99e:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  10b9a2:	89 7c 24 04          	mov    %edi,0x4(%esp)
  10b9a6:	89 04 24             	mov    %eax,(%esp)
  10b9a9:	e8 62 a0 ff ff       	call   105a10 <pt_copyin>

    begin_trans();
  10b9ae:	e8 2d e3 ff ff       	call   109ce0 <begin_trans>
    if ((ip = (struct inode *) create(path, T_DIR, 0, 0)) == 0) {
  10b9b3:	ba 01 00 00 00       	mov    $0x1,%edx
  10b9b8:	89 d8                	mov    %ebx,%eax
  10b9ba:	e8 f1 f7 ff ff       	call   10b1b0 <create.constprop.0>
  10b9bf:	85 c0                	test   %eax,%eax
  10b9c1:	74 3d                	je     10ba00 <sys_mkdir+0xa0>
        commit_trans();
        syscall_set_errno(tf, E_DISK_OP);
        return;
    }
    inode_unlockput(ip);
  10b9c3:	89 04 24             	mov    %eax,(%esp)
  10b9c6:	e8 35 ef ff ff       	call   10a900 <inode_unlockput>
    commit_trans();
  10b9cb:	e8 70 e3 ff ff       	call   109d40 <commit_trans>
    syscall_set_errno(tf, E_SUCC);
  10b9d0:	31 c0                	xor    %eax,%eax
  10b9d2:	89 44 24 04          	mov    %eax,0x4(%esp)
  10b9d6:	89 34 24             	mov    %esi,(%esp)
  10b9d9:	e8 e2 cd ff ff       	call   1087c0 <syscall_set_errno>
}
  10b9de:	8b 9c 24 90 00 00 00 	mov    0x90(%esp),%ebx
  10b9e5:	8b b4 24 94 00 00 00 	mov    0x94(%esp),%esi
  10b9ec:	8b bc 24 98 00 00 00 	mov    0x98(%esp),%edi
  10b9f3:	81 c4 9c 00 00 00    	add    $0x9c,%esp
  10b9f9:	c3                   	ret
  10b9fa:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
        commit_trans();
  10ba00:	e8 3b e3 ff ff       	call   109d40 <commit_trans>
        syscall_set_errno(tf, E_DISK_OP);
  10ba05:	ba 0d 00 00 00       	mov    $0xd,%edx
  10ba0a:	89 54 24 04          	mov    %edx,0x4(%esp)
  10ba0e:	89 34 24             	mov    %esi,(%esp)
  10ba11:	e8 aa cd ff ff       	call   1087c0 <syscall_set_errno>
        return;
  10ba16:	eb c6                	jmp    10b9de <sys_mkdir+0x7e>
  10ba18:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10ba1f:	00 

0010ba20 <sys_chdir>:

void sys_chdir(tf_t *tf)
{
  10ba20:	81 ec a0 00 00 00    	sub    $0xa0,%esp
  10ba26:	89 9c 24 90 00 00 00 	mov    %ebx,0x90(%esp)
    char path[128];
    struct inode *ip;
    int pid = get_curid();

    pt_copyin(get_curid(), syscall_get_arg2(tf), path, 128);
  10ba2d:	8d 5c 24 10          	lea    0x10(%esp),%ebx
{
  10ba31:	89 b4 24 94 00 00 00 	mov    %esi,0x94(%esp)
  10ba38:	8b b4 24 a4 00 00 00 	mov    0xa4(%esp),%esi
  10ba3f:	89 bc 24 98 00 00 00 	mov    %edi,0x98(%esp)
  10ba46:	89 ac 24 9c 00 00 00 	mov    %ebp,0x9c(%esp)
    int pid = get_curid();
  10ba4d:	e8 6e c8 ff ff       	call   1082c0 <get_curid>
    pt_copyin(get_curid(), syscall_get_arg2(tf), path, 128);
  10ba52:	89 34 24             	mov    %esi,(%esp)
    int pid = get_curid();
  10ba55:	89 c7                	mov    %eax,%edi
    pt_copyin(get_curid(), syscall_get_arg2(tf), path, 128);
  10ba57:	e8 14 cd ff ff       	call   108770 <syscall_get_arg2>
  10ba5c:	89 c5                	mov    %eax,%ebp
  10ba5e:	e8 5d c8 ff ff       	call   1082c0 <get_curid>
  10ba63:	b9 80 00 00 00       	mov    $0x80,%ecx
  10ba68:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  10ba6c:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  10ba70:	89 6c 24 04          	mov    %ebp,0x4(%esp)
  10ba74:	89 04 24             	mov    %eax,(%esp)
  10ba77:	e8 94 9f ff ff       	call   105a10 <pt_copyin>

    if ((ip = namei(path)) == 0) {
  10ba7c:	89 1c 24             	mov    %ebx,(%esp)
  10ba7f:	e8 6c f2 ff ff       	call   10acf0 <namei>
  10ba84:	85 c0                	test   %eax,%eax
  10ba86:	74 19                	je     10baa1 <sys_chdir+0x81>
        syscall_set_errno(tf, E_DISK_OP);
        return;
    }
    inode_lock(ip);
  10ba88:	89 04 24             	mov    %eax,(%esp)
  10ba8b:	89 c3                	mov    %eax,%ebx
  10ba8d:	e8 3e eb ff ff       	call   10a5d0 <inode_lock>
    if (ip->type != T_DIR) {
  10ba92:	66 83 7b 10 01       	cmpw   $0x1,0x10(%ebx)
        inode_unlockput(ip);
  10ba97:	89 1c 24             	mov    %ebx,(%esp)
    if (ip->type != T_DIR) {
  10ba9a:	74 3c                	je     10bad8 <sys_chdir+0xb8>
        inode_unlockput(ip);
  10ba9c:	e8 5f ee ff ff       	call   10a900 <inode_unlockput>
        syscall_set_errno(tf, E_DISK_OP);
  10baa1:	89 34 24             	mov    %esi,(%esp)
  10baa4:	ba 0d 00 00 00       	mov    $0xd,%edx
  10baa9:	89 54 24 04          	mov    %edx,0x4(%esp)
  10baad:	e8 0e cd ff ff       	call   1087c0 <syscall_set_errno>
    }
    inode_unlock(ip);
    inode_put(tcb_get_cwd(pid));
    tcb_set_cwd(pid, ip);
    syscall_set_errno(tf, E_SUCC);
}
  10bab2:	8b 9c 24 90 00 00 00 	mov    0x90(%esp),%ebx
  10bab9:	8b b4 24 94 00 00 00 	mov    0x94(%esp),%esi
  10bac0:	8b bc 24 98 00 00 00 	mov    0x98(%esp),%edi
  10bac7:	8b ac 24 9c 00 00 00 	mov    0x9c(%esp),%ebp
  10bace:	81 c4 a0 00 00 00    	add    $0xa0,%esp
  10bad4:	c3                   	ret
  10bad5:	8d 76 00             	lea    0x0(%esi),%esi
    inode_unlock(ip);
  10bad8:	e8 23 ec ff ff       	call   10a700 <inode_unlock>
    inode_put(tcb_get_cwd(pid));
  10badd:	89 3c 24             	mov    %edi,(%esp)
  10bae0:	e8 1b c3 ff ff       	call   107e00 <tcb_get_cwd>
  10bae5:	89 04 24             	mov    %eax,(%esp)
  10bae8:	e8 83 ec ff ff       	call   10a770 <inode_put>
    tcb_set_cwd(pid, ip);
  10baed:	89 5c 24 04          	mov    %ebx,0x4(%esp)
  10baf1:	89 3c 24             	mov    %edi,(%esp)
  10baf4:	e8 17 c3 ff ff       	call   107e10 <tcb_set_cwd>
    syscall_set_errno(tf, E_SUCC);
  10baf9:	31 c0                	xor    %eax,%eax
  10bafb:	89 44 24 04          	mov    %eax,0x4(%esp)
  10baff:	89 34 24             	mov    %esi,(%esp)
  10bb02:	e8 b9 cc ff ff       	call   1087c0 <syscall_set_errno>
  10bb07:	eb a9                	jmp    10bab2 <sys_chdir+0x92>
  10bb09:	66 90                	xchg   %ax,%ax
  10bb0b:	66 90                	xchg   %ax,%ax
  10bb0d:	66 90                	xchg   %ax,%ax
  10bb0f:	90                   	nop

0010bb10 <__udivdi3>:
  10bb10:	f3 0f 1e fb          	endbr32
  10bb14:	55                   	push   %ebp
  10bb15:	89 e5                	mov    %esp,%ebp
  10bb17:	57                   	push   %edi
  10bb18:	56                   	push   %esi
  10bb19:	53                   	push   %ebx
  10bb1a:	83 ec 1c             	sub    $0x1c,%esp
  10bb1d:	8b 75 08             	mov    0x8(%ebp),%esi
  10bb20:	8b 45 14             	mov    0x14(%ebp),%eax
  10bb23:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  10bb26:	8b 7d 10             	mov    0x10(%ebp),%edi
  10bb29:	89 75 e4             	mov    %esi,-0x1c(%ebp)
  10bb2c:	85 c0                	test   %eax,%eax
  10bb2e:	75 20                	jne    10bb50 <__udivdi3+0x40>
  10bb30:	39 fb                	cmp    %edi,%ebx
  10bb32:	73 54                	jae    10bb88 <__udivdi3+0x78>
  10bb34:	89 f0                	mov    %esi,%eax
  10bb36:	31 f6                	xor    %esi,%esi
  10bb38:	89 da                	mov    %ebx,%edx
  10bb3a:	f7 f7                	div    %edi
  10bb3c:	89 f2                	mov    %esi,%edx
  10bb3e:	83 c4 1c             	add    $0x1c,%esp
  10bb41:	5b                   	pop    %ebx
  10bb42:	5e                   	pop    %esi
  10bb43:	5f                   	pop    %edi
  10bb44:	5d                   	pop    %ebp
  10bb45:	c3                   	ret
  10bb46:	66 90                	xchg   %ax,%ax
  10bb48:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10bb4f:	00 
  10bb50:	39 c3                	cmp    %eax,%ebx
  10bb52:	73 14                	jae    10bb68 <__udivdi3+0x58>
  10bb54:	31 f6                	xor    %esi,%esi
  10bb56:	31 c0                	xor    %eax,%eax
  10bb58:	89 f2                	mov    %esi,%edx
  10bb5a:	83 c4 1c             	add    $0x1c,%esp
  10bb5d:	5b                   	pop    %ebx
  10bb5e:	5e                   	pop    %esi
  10bb5f:	5f                   	pop    %edi
  10bb60:	5d                   	pop    %ebp
  10bb61:	c3                   	ret
  10bb62:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  10bb68:	0f bd f0             	bsr    %eax,%esi
  10bb6b:	83 f6 1f             	xor    $0x1f,%esi
  10bb6e:	75 40                	jne    10bbb0 <__udivdi3+0xa0>
  10bb70:	39 d8                	cmp    %ebx,%eax
  10bb72:	72 07                	jb     10bb7b <__udivdi3+0x6b>
  10bb74:	31 c0                	xor    %eax,%eax
  10bb76:	39 7d e4             	cmp    %edi,-0x1c(%ebp)
  10bb79:	72 dd                	jb     10bb58 <__udivdi3+0x48>
  10bb7b:	b8 01 00 00 00       	mov    $0x1,%eax
  10bb80:	eb d6                	jmp    10bb58 <__udivdi3+0x48>
  10bb82:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  10bb88:	89 f9                	mov    %edi,%ecx
  10bb8a:	85 ff                	test   %edi,%edi
  10bb8c:	75 0b                	jne    10bb99 <__udivdi3+0x89>
  10bb8e:	b8 01 00 00 00       	mov    $0x1,%eax
  10bb93:	31 d2                	xor    %edx,%edx
  10bb95:	f7 f7                	div    %edi
  10bb97:	89 c1                	mov    %eax,%ecx
  10bb99:	31 d2                	xor    %edx,%edx
  10bb9b:	89 d8                	mov    %ebx,%eax
  10bb9d:	f7 f1                	div    %ecx
  10bb9f:	89 c6                	mov    %eax,%esi
  10bba1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  10bba4:	f7 f1                	div    %ecx
  10bba6:	89 f2                	mov    %esi,%edx
  10bba8:	83 c4 1c             	add    $0x1c,%esp
  10bbab:	5b                   	pop    %ebx
  10bbac:	5e                   	pop    %esi
  10bbad:	5f                   	pop    %edi
  10bbae:	5d                   	pop    %ebp
  10bbaf:	c3                   	ret
  10bbb0:	89 f1                	mov    %esi,%ecx
  10bbb2:	ba 20 00 00 00       	mov    $0x20,%edx
  10bbb7:	29 f2                	sub    %esi,%edx
  10bbb9:	d3 e0                	shl    %cl,%eax
  10bbbb:	89 45 e0             	mov    %eax,-0x20(%ebp)
  10bbbe:	89 d1                	mov    %edx,%ecx
  10bbc0:	89 f8                	mov    %edi,%eax
  10bbc2:	d3 e8                	shr    %cl,%eax
  10bbc4:	8b 4d e0             	mov    -0x20(%ebp),%ecx
  10bbc7:	09 c1                	or     %eax,%ecx
  10bbc9:	89 d8                	mov    %ebx,%eax
  10bbcb:	89 4d e0             	mov    %ecx,-0x20(%ebp)
  10bbce:	89 f1                	mov    %esi,%ecx
  10bbd0:	d3 e7                	shl    %cl,%edi
  10bbd2:	89 d1                	mov    %edx,%ecx
  10bbd4:	d3 e8                	shr    %cl,%eax
  10bbd6:	89 f1                	mov    %esi,%ecx
  10bbd8:	89 7d dc             	mov    %edi,-0x24(%ebp)
  10bbdb:	89 45 d8             	mov    %eax,-0x28(%ebp)
  10bbde:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  10bbe1:	d3 e3                	shl    %cl,%ebx
  10bbe3:	89 d1                	mov    %edx,%ecx
  10bbe5:	8b 55 d8             	mov    -0x28(%ebp),%edx
  10bbe8:	d3 e8                	shr    %cl,%eax
  10bbea:	09 d8                	or     %ebx,%eax
  10bbec:	f7 75 e0             	divl   -0x20(%ebp)
  10bbef:	89 d3                	mov    %edx,%ebx
  10bbf1:	89 c7                	mov    %eax,%edi
  10bbf3:	f7 65 dc             	mull   -0x24(%ebp)
  10bbf6:	89 45 e0             	mov    %eax,-0x20(%ebp)
  10bbf9:	39 d3                	cmp    %edx,%ebx
  10bbfb:	72 23                	jb     10bc20 <__udivdi3+0x110>
  10bbfd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  10bc00:	89 f1                	mov    %esi,%ecx
  10bc02:	d3 e0                	shl    %cl,%eax
  10bc04:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  10bc07:	73 04                	jae    10bc0d <__udivdi3+0xfd>
  10bc09:	39 d3                	cmp    %edx,%ebx
  10bc0b:	74 13                	je     10bc20 <__udivdi3+0x110>
  10bc0d:	89 f8                	mov    %edi,%eax
  10bc0f:	31 f6                	xor    %esi,%esi
  10bc11:	e9 42 ff ff ff       	jmp    10bb58 <__udivdi3+0x48>
  10bc16:	66 90                	xchg   %ax,%ax
  10bc18:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10bc1f:	00 
  10bc20:	8d 47 ff             	lea    -0x1(%edi),%eax
  10bc23:	31 f6                	xor    %esi,%esi
  10bc25:	e9 2e ff ff ff       	jmp    10bb58 <__udivdi3+0x48>
  10bc2a:	66 90                	xchg   %ax,%ax
  10bc2c:	66 90                	xchg   %ax,%ax
  10bc2e:	66 90                	xchg   %ax,%ax

0010bc30 <__umoddi3>:
  10bc30:	f3 0f 1e fb          	endbr32
  10bc34:	55                   	push   %ebp
  10bc35:	89 e5                	mov    %esp,%ebp
  10bc37:	57                   	push   %edi
  10bc38:	56                   	push   %esi
  10bc39:	53                   	push   %ebx
  10bc3a:	83 ec 2c             	sub    $0x2c,%esp
  10bc3d:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  10bc40:	8b 45 14             	mov    0x14(%ebp),%eax
  10bc43:	8b 75 08             	mov    0x8(%ebp),%esi
  10bc46:	8b 7d 10             	mov    0x10(%ebp),%edi
  10bc49:	89 da                	mov    %ebx,%edx
  10bc4b:	85 c0                	test   %eax,%eax
  10bc4d:	75 19                	jne    10bc68 <__umoddi3+0x38>
  10bc4f:	39 fb                	cmp    %edi,%ebx
  10bc51:	73 5d                	jae    10bcb0 <__umoddi3+0x80>
  10bc53:	89 f0                	mov    %esi,%eax
  10bc55:	f7 f7                	div    %edi
  10bc57:	89 d0                	mov    %edx,%eax
  10bc59:	31 d2                	xor    %edx,%edx
  10bc5b:	83 c4 2c             	add    $0x2c,%esp
  10bc5e:	5b                   	pop    %ebx
  10bc5f:	5e                   	pop    %esi
  10bc60:	5f                   	pop    %edi
  10bc61:	5d                   	pop    %ebp
  10bc62:	c3                   	ret
  10bc63:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  10bc68:	89 75 e0             	mov    %esi,-0x20(%ebp)
  10bc6b:	39 c3                	cmp    %eax,%ebx
  10bc6d:	73 11                	jae    10bc80 <__umoddi3+0x50>
  10bc6f:	89 f0                	mov    %esi,%eax
  10bc71:	83 c4 2c             	add    $0x2c,%esp
  10bc74:	5b                   	pop    %ebx
  10bc75:	5e                   	pop    %esi
  10bc76:	5f                   	pop    %edi
  10bc77:	5d                   	pop    %ebp
  10bc78:	c3                   	ret
  10bc79:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  10bc80:	0f bd c8             	bsr    %eax,%ecx
  10bc83:	83 f1 1f             	xor    $0x1f,%ecx
  10bc86:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  10bc89:	75 45                	jne    10bcd0 <__umoddi3+0xa0>
  10bc8b:	39 d8                	cmp    %ebx,%eax
  10bc8d:	0f 82 d5 00 00 00    	jb     10bd68 <__umoddi3+0x138>
  10bc93:	39 fe                	cmp    %edi,%esi
  10bc95:	0f 83 cd 00 00 00    	jae    10bd68 <__umoddi3+0x138>
  10bc9b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  10bc9e:	83 c4 2c             	add    $0x2c,%esp
  10bca1:	5b                   	pop    %ebx
  10bca2:	5e                   	pop    %esi
  10bca3:	5f                   	pop    %edi
  10bca4:	5d                   	pop    %ebp
  10bca5:	c3                   	ret
  10bca6:	66 90                	xchg   %ax,%ax
  10bca8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
  10bcaf:	00 
  10bcb0:	89 f9                	mov    %edi,%ecx
  10bcb2:	85 ff                	test   %edi,%edi
  10bcb4:	75 0b                	jne    10bcc1 <__umoddi3+0x91>
  10bcb6:	b8 01 00 00 00       	mov    $0x1,%eax
  10bcbb:	31 d2                	xor    %edx,%edx
  10bcbd:	f7 f7                	div    %edi
  10bcbf:	89 c1                	mov    %eax,%ecx
  10bcc1:	89 d8                	mov    %ebx,%eax
  10bcc3:	31 d2                	xor    %edx,%edx
  10bcc5:	f7 f1                	div    %ecx
  10bcc7:	89 f0                	mov    %esi,%eax
  10bcc9:	f7 f1                	div    %ecx
  10bccb:	eb 8a                	jmp    10bc57 <__umoddi3+0x27>
  10bccd:	8d 76 00             	lea    0x0(%esi),%esi
  10bcd0:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  10bcd4:	ba 20 00 00 00       	mov    $0x20,%edx
  10bcd9:	2b 55 e4             	sub    -0x1c(%ebp),%edx
  10bcdc:	89 55 e0             	mov    %edx,-0x20(%ebp)
  10bcdf:	d3 e0                	shl    %cl,%eax
  10bce1:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
  10bce5:	89 45 dc             	mov    %eax,-0x24(%ebp)
  10bce8:	89 f8                	mov    %edi,%eax
  10bcea:	8b 55 dc             	mov    -0x24(%ebp),%edx
  10bced:	d3 e8                	shr    %cl,%eax
  10bcef:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  10bcf3:	09 c2                	or     %eax,%edx
  10bcf5:	d3 e7                	shl    %cl,%edi
  10bcf7:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
  10bcfb:	89 55 dc             	mov    %edx,-0x24(%ebp)
  10bcfe:	89 da                	mov    %ebx,%edx
  10bd00:	89 7d d8             	mov    %edi,-0x28(%ebp)
  10bd03:	89 f7                	mov    %esi,%edi
  10bd05:	d3 ea                	shr    %cl,%edx
  10bd07:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  10bd0b:	d3 e3                	shl    %cl,%ebx
  10bd0d:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
  10bd11:	d3 ef                	shr    %cl,%edi
  10bd13:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  10bd17:	89 f8                	mov    %edi,%eax
  10bd19:	d3 e6                	shl    %cl,%esi
  10bd1b:	09 d8                	or     %ebx,%eax
  10bd1d:	f7 75 dc             	divl   -0x24(%ebp)
  10bd20:	89 d3                	mov    %edx,%ebx
  10bd22:	89 75 d4             	mov    %esi,-0x2c(%ebp)
  10bd25:	89 f7                	mov    %esi,%edi
  10bd27:	f7 65 d8             	mull   -0x28(%ebp)
  10bd2a:	89 c6                	mov    %eax,%esi
  10bd2c:	89 d1                	mov    %edx,%ecx
  10bd2e:	39 d3                	cmp    %edx,%ebx
  10bd30:	72 06                	jb     10bd38 <__umoddi3+0x108>
  10bd32:	75 0e                	jne    10bd42 <__umoddi3+0x112>
  10bd34:	39 c7                	cmp    %eax,%edi
  10bd36:	73 0a                	jae    10bd42 <__umoddi3+0x112>
  10bd38:	2b 45 d8             	sub    -0x28(%ebp),%eax
  10bd3b:	1b 55 dc             	sbb    -0x24(%ebp),%edx
  10bd3e:	89 d1                	mov    %edx,%ecx
  10bd40:	89 c6                	mov    %eax,%esi
  10bd42:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  10bd45:	29 f0                	sub    %esi,%eax
  10bd47:	19 cb                	sbb    %ecx,%ebx
  10bd49:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
  10bd4d:	89 da                	mov    %ebx,%edx
  10bd4f:	d3 e2                	shl    %cl,%edx
  10bd51:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
  10bd55:	d3 e8                	shr    %cl,%eax
  10bd57:	d3 eb                	shr    %cl,%ebx
  10bd59:	09 d0                	or     %edx,%eax
  10bd5b:	89 da                	mov    %ebx,%edx
  10bd5d:	83 c4 2c             	add    $0x2c,%esp
  10bd60:	5b                   	pop    %ebx
  10bd61:	5e                   	pop    %esi
  10bd62:	5f                   	pop    %edi
  10bd63:	5d                   	pop    %ebp
  10bd64:	c3                   	ret
  10bd65:	8d 76 00             	lea    0x0(%esi),%esi
  10bd68:	89 da                	mov    %ebx,%edx
  10bd6a:	29 fe                	sub    %edi,%esi
  10bd6c:	19 c2                	sbb    %eax,%edx
  10bd6e:	89 75 e0             	mov    %esi,-0x20(%ebp)
  10bd71:	e9 25 ff ff ff       	jmp    10bc9b <__umoddi3+0x6b>
