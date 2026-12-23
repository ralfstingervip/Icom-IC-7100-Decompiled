; ============================================================================
; Function: sub_5C9C
; Address:  0x00005C9C - 0x00005CC0 (size=36 bytes, chunks=1)
; ============================================================================

sub_5C9C:
  00005C9C  0C81              mov.b   r0l, r1h
  00005C9E  0C08              mov.b   r0h, r0l
  00005CA0  1750              extu.w  r0
  00005CA2  0C11              mov.b   r1h, r1h
  00005CA4  4706              beq     loc_5CAC:8  ; XREF OUT: 0x00005CAC:loc_5CAC
  00005CA6  79100008          add.w   #8, r0
  00005CAA  4004              bra     loc_5CB0:8  ; XREF OUT: 0x00005CB0:loc_5CB0
loc_5CAC:
  ; XREF IN: 0x00005CA4(Code_Near_Jump)
  00005CAC  79100006          add.w   #6, r0
loc_5CB0:
  ; XREF IN: 0x00005CAA(Code_Near_Jump)
  00005CB0  17F0              exts.l  er0
  00005CB2  1070              shll.l  #2, er0
  00005CB4  010078006B200000  mov.l   @(0x62F8:32,er0), er0
  00005CBE  5470              rts
