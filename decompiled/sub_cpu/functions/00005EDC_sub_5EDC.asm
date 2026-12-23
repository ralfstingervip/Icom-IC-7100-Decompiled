; ============================================================================
; Function: sub_5EDC
; Address:  0x00005EDC - 0x00005F12 (size=54 bytes, chunks=1)
; ============================================================================

sub_5EDC:
  00005EDC  01206DF4          stm.l   er4-er6, @-sp
  00005EE0  0F85              mov.l   er0, er5
  00005EE2  0F96              mov.l   er1, er6
  00005EE4  6E7C0011          mov.b   @(arg_1:16,sp), r4l
  00005EE8  1754              extu.w  r4
  00005EEA  1774              extu.l  er4
  00005EEC  0AC5              add.l   er4, er5
  00005EEE  1B75              dec.l   #1, er5
  00005EF0  0AC6              add.l   er4, er6
  00005EF2  1B76              dec.l   #1, er6
  00005EF4  06FE              andc    #0xFE, ccr
loc_5EF6:
  ; XREF IN: 0x00005F06(Code_Near_Jump)
  00005EF6  6868              mov.b   @er6, r0l
  00005EF8  6850              mov.b   @er5, r0h
  00005EFA  0E08              addx    r0h, r0l
  00005EFC  0F08              daa     r0l
  00005EFE  68E8              mov.b   r0l, @er6
  00005F00  1B75              dec.l   #1, er5
  00005F02  1B76              dec.l   #1, er6
  00005F04  1A0C              dec.b   r4l
  00005F06  46EE              bne     loc_5EF6:8  ; XREF OUT: 0x00005EF6:loc_5EF6
  00005F08  F800              mov.b   #0, r0l
  00005F0A  9800              addx    #0, r0l
  00005F0C  01206D76          ldm.l   @sp+, er4-er6
  00005F10  5470              rts
