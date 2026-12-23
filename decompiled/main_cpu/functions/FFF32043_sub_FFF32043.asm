; ============================================================================
; Function: sub_FFF32043
; Address:  0xFFF32043 - 0xFFF3205F (size=28 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2F422 (sub_FFF2F3DC) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF31FF9 (sub_FFF31FF9) [Code_Near_Call]
; ============================================================================

sub_FFF32043:
  ; XREF IN: 0xFFF2F422(Code_Near_Call)
  FFF32043  6040              sub     #4, sp
  FFF32045  EC25              mov.l   [r2], r5
  FFF32047  C5201002          mov.b   10h[r2], 4+var_2[sp]
  FFF3204B  C5200C01          mov.b   0Ch[r2], 4+var_3[sp]
  FFF3204F  C050              mov.b   [r5], 4+var_4[sp]
  FFF32051  EF13              mov.l   r1, r3
  FFF32053  6211              add     #1, r1
  FFF32055  75443C            mov.l   #3Ch, r4 ; '<'
  FFF32058  6642              mov.l   #4, r2
  FFF3205A  399FFF            bsr.w   sub_FFF31FF9  ; XREF OUT: 0xFFF31FF9:sub_FFF31FF9
  FFF3205D  6701              rtsd    #1
