; ============================================================================
; Function: sub_5F12
; Address:  0x00005F12 - 0x00005F48 (size=54 bytes, chunks=1)
; ============================================================================

sub_5F12:
  00005F12  01206DF4          stm.l   er4-er6, @-sp
  00005F16  0F85              mov.l   er0, er5
  00005F18  0F96              mov.l   er1, er6
  00005F1A  6E7C0011          mov.b   @(arg_1:16,sp), r4l
  00005F1E  1754              extu.w  r4
  00005F20  1774              extu.l  er4
  00005F22  0AC5              add.l   er4, er5
  00005F24  1B75              dec.l   #1, er5
  00005F26  0AC6              add.l   er4, er6
  00005F28  1B76              dec.l   #1, er6
  00005F2A  06FE              andc    #0xFE, ccr
loc_5F2C:
  ; XREF IN: 0x00005F3C(Code_Near_Jump)
  00005F2C  6868              mov.b   @er6, r0l
  00005F2E  6850              mov.b   @er5, r0h
  00005F30  1E08              subx    r0h, r0l
  00005F32  1F08              das     r0l
  00005F34  68E8              mov.b   r0l, @er6
  00005F36  1B75              dec.l   #1, er5
  00005F38  1B76              dec.l   #1, er6
  00005F3A  1A0C              dec.b   r4l
  00005F3C  46EE              bne     loc_5F2C:8  ; XREF OUT: 0x00005F2C:loc_5F2C
  00005F3E  F800              mov.b   #0, r0l
  00005F40  9800              addx    #0, r0l
  00005F42  01206D76          ldm.l   @sp+, er4-er6
  00005F46  5470              rts
