; ============================================================================
; Function: sub_FFF05360
; Address:  0xFFF05360 - 0xFFF0539C (size=60 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF04EF1 (sub_FFF04EE7) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0539C (sub_FFF0539C) [Code_Near_Jump]
; ============================================================================

sub_FFF05360:
  ; XREF IN: 0xFFF04EF1(Code_Near_Call)
  FFF05360  FB4212890000      mov.l   #byte_8912, r4  ; XREF OUT: 0x00008912:byte_8912
  FFF05366  F446              btst    #6, [r4].b
  FFF05368  2033              beq.b   loc_FFF0539B  ; XREF OUT: 0xFFF0539B:loc_FFF0539B
  FFF0536A  F444              btst    #4, [r4].b
  FFF0536C  2011              beq.b   loc_FFF0537D  ; XREF OUT: 0xFFF0537D:loc_FFF0537D
  FFF0536E  FB322BDA0000      mov.l   #byte_DA2B, r3  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF05374  B2B5              movu.b  0Ah[r3], r5
  FFF05376  755596            cmp     #-6Ah, r5
  FFF05379  2304              bltu.b  loc_FFF0537D  ; XREF OUT: 0xFFF0537D:loc_FFF0537D
  FFF0537B  F04C              bclr    #4, [r4].b
loc_FFF0537D:
  ; XREF IN: 0xFFF0536C(Code_Near_Jump), 0xFFF05379(Code_Near_Jump)
  FFF0537D  F444              btst    #4, [r4].b
  FFF0537F  FCDB52            scgeu.l r5
  FFF05382  2119              bne.b   loc_FFF0539B  ; XREF OUT: 0xFFF0539B:loc_FFF0539B
  FFF05384  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF0538A  F457              btst    #7, [r5].b
  FFF0538C  200D              beq.b   loc_FFF05399  ; XREF OUT: 0xFFF05399:loc_FFF05399
  FFF0538E  FB423C890000      mov.l   #byte_893C, r4  ; XREF OUT: 0x0000893C:byte_893C
  FFF05394  5845              movu.b  [r4], r5
  FFF05396  6115              cmp     #1, r5
  FFF05398  13                beq.s   loc_FFF0539B  ; XREF OUT: 0xFFF0539B:loc_FFF0539B
loc_FFF05399:
  ; XREF IN: 0xFFF0538C(Code_Near_Jump)
  FFF05399  2E03              bra.b   sub_FFF0539C  ; XREF OUT: 0xFFF0539C:sub_FFF0539C
loc_FFF0539B:
  ; XREF IN: 0xFFF05368(Code_Near_Jump), 0xFFF05382(Code_Near_Jump), 0xFFF05398(Code_Near_Jump)
  FFF0539B  02                rts
