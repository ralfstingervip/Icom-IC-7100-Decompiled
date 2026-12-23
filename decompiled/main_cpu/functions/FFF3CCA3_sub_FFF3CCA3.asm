; ============================================================================
; Function: sub_FFF3CCA3
; Address:  0xFFF3CCA3 - 0xFFF3CCBF (size=28 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1A89B (sub_FFF1A89B) [Code_Near_Call]
; ============================================================================

sub_FFF3CCA3:
  ; XREF IN: 0xFFF838B0(Data_Offset)
  FFF3CCA3  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF3CCA9  5A455801          movu.b  158h[r4], r5
  FFF3CCAD  6115              cmp     #1, r5
  FFF3CCAF  1F                bne.s   loc_FFF3CCB6  ; XREF OUT: 0xFFF3CCB6:loc_FFF3CCB6
  FFF3CCB0  6611              mov.l   #1, r1
  FFF3CCB2  05E9DBFD          bsr.a   sub_FFF1A89B  ; XREF OUT: 0xFFF1A89B:sub_FFF1A89B
loc_FFF3CCB6:
  ; XREF IN: 0xFFF3CCAF(Code_Near_Jump)
  FFF3CCB6  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF3CCBC  F056              bset    #6, [r5].b
  FFF3CCBE  02                rts
