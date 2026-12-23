; ============================================================================
; Function: sub_FFF38996
; Address:  0xFFF38996 - 0xFFF389A3 (size=13 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF511AB (sub_FFF511AB) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Jump]
; ============================================================================

sub_FFF38996:
  ; XREF IN: 0xFFF389B3(Data_Offset)
  FFF38996  6611              mov.l   #1, r1
  FFF38998  05138801          bsr.a   sub_FFF511AB  ; XREF OUT: 0xFFF511AB:sub_FFF511AB
  FFF3899C  6101              cmp     #0, r1
  FFF3899E  1C                bne.s   loc_FFF389A2  ; XREF OUT: 0xFFF389A2:loc_FFF389A2
  FFF3899F  383FEA            bra.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
loc_FFF389A2:
  ; XREF IN: 0xFFF3899E(Code_Near_Jump)
  FFF389A2  02                rts
