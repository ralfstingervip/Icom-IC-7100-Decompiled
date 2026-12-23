; ============================================================================
; Function: sub_5F48
; Address:  0x00005F48 - 0x00005F74 (size=44 bytes, chunks=1)
; ============================================================================

sub_5F48:
  00005F48  01206DF4          stm.l   er4-er6, @-sp
  00005F4C  0F86              mov.l   er0, er6
  00005F4E  0C9C              mov.b   r1l, r4l
  00005F50  1754              extu.w  r4
  00005F52  1774              extu.l  er4
  00005F54  0AC6              add.l   er4, er6
  00005F56  1B76              dec.l   #1, er6
  00005F58  06FE              andc    #0xFE, ccr
loc_5F5A:
  ; XREF IN: 0x00005F68(Code_Near_Jump)
  00005F5A  F800              mov.b   #0, r0l
  00005F5C  6860              mov.b   @er6, r0h
  00005F5E  1E08              subx    r0h, r0l
  00005F60  1F08              das     r0l
  00005F62  68E8              mov.b   r0l, @er6
  00005F64  1B76              dec.l   #1, er6
  00005F66  1A0C              dec.b   r4l
  00005F68  46F0              bne     loc_5F5A:8  ; XREF OUT: 0x00005F5A:loc_5F5A
  00005F6A  F800              mov.b   #0, r0l
  00005F6C  9800              addx    #0, r0l
  00005F6E  01206D76          ldm.l   @sp+, er4-er6
  00005F72  5470              rts
