; ============================================================================
; Function: sub_FFE458
; Address:  0x00FFE458 - 0x00FFE4AA (size=82 bytes, chunks=1)
; Callers (1):
;   <- 0x00FFE4F2 (sub_FFE4AA) [Code_Near_Call]
; Callees (4):
;   -> 0x00FFE588 (sub_FFE588) [Code_Near_Call]
;   -> 0x00FFE570 (sub_FFE570) [Code_Near_Call]
;   -> 0x00FFE42A (sub_FFE42A) [Code_Near_Call]
;   -> 0x00FFE580 (sub_FFE580) [Code_Near_Call]
; ============================================================================

sub_FFE458:
  ; XREF IN: 0x00FFE4F2(Code_Near_Call)
  00FFE458  01006DF2          push.l  er2
  00FFE45C  01206DF4          stm.l   er4-er6, @-sp
  00FFE460  0F86              mov.l   er0, er6
  00FFE462  18DD              sub.b   r5l, r5l
  00FFE464  1944              sub.w   r4, r4
  00FFE466  0F92              mov.l   er1, er2
loc_FFE468:
  ; XREF IN: 0x00FFE49C(Code_Near_Jump)
  00FFE468  5EFFE588          jsr     sub_FFE588:24  ; XREF OUT: 0x00FFE588:sub_FFE588
  00FFE46C  01006961          mov.l   @er6, er1
  00FFE470  0FA0              mov.l   er2, er0
  00FFE472  5EFFE570          jsr     sub_FFE570:24  ; XREF OUT: 0x00FFE570:sub_FFE570
loc_FFE476:
  ; XREF IN: 0x00FFE47E(Code_Near_Jump)
  00FFE476  6A2900FF0663      mov.b   @byte_FF0663:32, r1l  ; XREF OUT: 0x00FF0663:byte_FF0663
  00FFE47C  7709              bld     #0, r1l
  00FFE47E  44F6              bcc     loc_FFE476:8  ; XREF OUT: 0x00FFE476:loc_FFE476
  00FFE480  55A8              bsr     sub_FFE42A:8  ; XREF OUT: 0x00FFE42A:sub_FFE42A
  00FFE482  0C88              mov.b   r0l, r0l
  00FFE484  470A              beq     loc_FFE490:8  ; XREF OUT: 0x00FFE490:loc_FFE490
  00FFE486  0FA0              mov.l   er2, er0
  00FFE488  5EFFE580          jsr     sub_FFE580:24  ; XREF OUT: 0x00FFE580:sub_FFE580
  00FFE48C  FD01              mov.b   #1, r5l
  00FFE48E  400E              bra     loc_FFE49E:8  ; XREF OUT: 0x00FFE49E:loc_FFE49E
loc_FFE490:
  ; XREF IN: 0x00FFE484(Code_Near_Jump)
  00FFE490  0B92              adds    #4, er2
  00FFE492  0B96              adds    #4, er6
  00FFE494  79140004          add.w   #4, r4
  00FFE498  79240100          cmp.w   #0x100, r4
  00FFE49C  45CA              bcs     loc_FFE468:8  ; XREF OUT: 0x00FFE468:loc_FFE468
loc_FFE49E:
  ; XREF IN: 0x00FFE48E(Code_Near_Jump)
  00FFE49E  0CD8              mov.b   r5l, r0l
  00FFE4A0  01206D76          ldm.l   @sp+, er4-er6
  00FFE4A4  01006D72          pop.l   er2
  00FFE4A8  5470              rts
