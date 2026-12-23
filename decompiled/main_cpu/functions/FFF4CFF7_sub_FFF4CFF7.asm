; ============================================================================
; Function: sub_FFF4CFF7
; Address:  0xFFF4CFF7 - 0xFFF4D040 (size=73 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF34374 (sub_FFF34336) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF5AE35 (sub_FFF5AE35) [Code_Near_Call]
;   -> 0xFFF4CCA9 (sub_FFF4CCA9) [Code_Near_Call]
;   -> 0xFFF4D377 (sub_FFF4D377) [Code_Near_Call]
;   -> 0xFFF4D1E9 (sub_FFF4D1E9) [Code_Near_Call]
;   -> 0xFFF4D28F (sub_FFF4D28F) [Code_Near_Call]
;   -> 0xFFF4D82A (sub_FFF4D82A) [Code_Near_Call]
;   -> 0xFFF3EFEA (sub_FFF3EFEA) [Code_Near_Call]
; ============================================================================

sub_FFF4CFF7:
  ; XREF IN: 0xFFF34374(Code_Near_Call)
  FFF4CFF7  6E67              pushm   r6-r7
  FFF4CFF9  6080              sub     #8, sp
  FFF4CFFB  5B22              movu.b  r2, r2
  FFF4CFFD  EF17              mov.l   r1, r7
  FFF4CFFF  6112              cmp     #1, r2
  FFF4D001  17                beq.s   loc_FFF4D008  ; XREF OUT: 0xFFF4D008:loc_FFF4D008
  FFF4D002  6132              cmp     #3, r2
  FFF4D004  201C              beq.b   loc_FFF4D020  ; XREF OUT: 0xFFF4D020:loc_FFF4D020
  FFF4D006  2E37              bra.b   loc_FFF4D03D  ; XREF OUT: 0xFFF4D03D:loc_FFF4D03D
loc_FFF4D008:
  ; XREF IN: 0xFFF4D001(Code_Near_Jump)
  FFF4D008  5B36              movu.b  r3, r6
  FFF4D00A  EF01              mov.l   sp, r1
  FFF4D00C  EF62              mov.l   r6, r2
  FFF4D00E  0527DE00          bsr.a   sub_FFF5AE35  ; XREF OUT: 0xFFF5AE35:sub_FFF5AE35
  FFF4D012  B18C              movu.b  8+var_1[sp], r4
  FFF4D014  457407            cmp     7[r7], r4
  FFF4D017  19                bne.s   loc_FFF4D020  ; XREF OUT: 0xFFF4D020:loc_FFF4D020
  FFF4D018  EF61              mov.l   r6, r1
  FFF4D01A  398FFC            bsr.w   sub_FFF4CCA9  ; XREF OUT: 0xFFF4CCA9:sub_FFF4CCA9
  FFF4D01D  3F6704            rtsd    #10h, r6-r7
loc_FFF4D020:
  ; XREF IN: 0xFFF4D004(Code_Near_Jump), 0xFFF4D017(Code_Near_Jump)
  FFF4D020  EF71              mov.l   r7, r1
  FFF4D022  395503            bsr.w   sub_FFF4D377  ; XREF OUT: 0xFFF4D377:sub_FFF4D377
  FFF4D025  6631              mov.l   #3, r1
  FFF4D027  39C201            bsr.w   sub_FFF4D1E9  ; XREF OUT: 0xFFF4D1E9:sub_FFF4D1E9
  FFF4D02A  396502            bsr.w   sub_FFF4D28F  ; XREF OUT: 0xFFF4D28F:sub_FFF4D28F
  FFF4D02D  39FD07            bsr.w   sub_FFF4D82A  ; XREF OUT: 0xFFF4D82A:sub_FFF4D82A
  FFF4D030  05BA1FFF          bsr.a   sub_FFF3EFEA  ; XREF OUT: 0xFFF3EFEA:sub_FFF3EFEA
  FFF4D034  FB52D6E60000      mov.l   #byte_E6D6, r5  ; XREF OUT: 0x0000E6D6:byte_E6D6
  FFF4D03A  F1570B            bset    #7, 0Bh[r5].b
loc_FFF4D03D:
  ; XREF IN: 0xFFF4D006(Code_Near_Jump)
  FFF4D03D  3F6704            rtsd    #10h, r6-r7
