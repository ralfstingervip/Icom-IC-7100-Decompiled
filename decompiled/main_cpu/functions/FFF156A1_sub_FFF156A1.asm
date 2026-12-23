; ============================================================================
; Function: sub_FFF156A1
; Address:  0xFFF156A1 - 0xFFF156B8 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF23F22 (sub_FFF23E4F) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Jump]
; ============================================================================

sub_FFF156A1:
  ; XREF IN: 0xFFF23F22(Code_Near_Call)
  FFF156A1  FB4254050000      mov.l   #byte_554, r4  ; XREF OUT: 0x00000554:byte_554
  FFF156A7  B1CD              movu.b  7[r4], r5
  FFF156A9  755547            cmp     #47h, r5 ; 'G'
  FFF156AC  1D                bne.s   loc_FFF156B1  ; XREF OUT: 0xFFF156B1:loc_FFF156B1
  FFF156AD  3C4720            mov.b   #20h, 7[r4] ; ' '
  FFF156B0  0C                bra.s   loc_FFF156B4  ; XREF OUT: 0xFFF156B4:loc_FFF156B4
loc_FFF156B1:
  ; XREF IN: 0xFFF156AC(Code_Near_Jump)
  FFF156B1  3C4747            mov.b   #47h, 7[r4] ; 'G'
loc_FFF156B4:
  ; XREF IN: 0xFFF156B0(Code_Near_Jump)
  FFF156B4  04548703          bra.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
