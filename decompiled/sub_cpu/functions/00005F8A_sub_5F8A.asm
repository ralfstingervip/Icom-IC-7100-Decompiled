; ============================================================================
; Function: sub_5F8A
; Address:  0x00005F8A - 0x00005FA0 (size=22 bytes, chunks=1)
; ============================================================================

sub_5F8A:
  00005F8A  0C80              mov.b   r0l, r0h
loc_5F8C:
  ; XREF IN: 0x00005F9C(Code_Near_Jump)
  00005F8C  F8F6              mov.b   #0xF6, r0l
loc_5F8E:
  ; XREF IN: 0x00005F98(Code_Near_Jump)
  00005F8E  01006DF0          push.l  er0
  00005F92  01006D70          pop.l   er0
  00005F96  1A08              dec.b   r0l
  00005F98  46F4              bne     loc_5F8E:8  ; XREF OUT: 0x00005F8E:loc_5F8E
  00005F9A  1A00              dec.b   r0h
  00005F9C  46EE              bne     loc_5F8C:8  ; XREF OUT: 0x00005F8C:loc_5F8C
  00005F9E  5470              rts
