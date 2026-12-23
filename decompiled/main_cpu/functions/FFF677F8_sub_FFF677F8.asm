; ============================================================================
; Function: sub_FFF677F8
; Address:  0xFFF677F8 - 0xFFF67817 (size=31 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF687C3 (sub_FFF68757) [Code_Near_Call]
; ============================================================================

sub_FFF677F8:
  ; XREF IN: 0xFFF687C3(Code_Near_Call)
  FFF677F8  FB42B81A0000      mov.l   #byte_1AB8, r4  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF677FE  5845              movu.b  [r4], r5
  FFF67800  6601              mov.l   #0, r1
  FFF67802  6115              cmp     #1, r5
  FFF67804  2112              bne.b   loc_FFF67816  ; XREF OUT: 0xFFF67816:loc_FFF67816
  FFF67806  FB42E11B0100      mov.l   #byte_11BE1, r4  ; XREF OUT: 0x00011BE1:byte_11BE1
  FFF6780C  5845              movu.b  [r4], r5
  FFF6780E  6155              cmp     #5, r5
  FFF67810  14                beq.s   loc_FFF67814  ; XREF OUT: 0xFFF67814:loc_FFF67814
  FFF67811  6105              cmp     #0, r5
  FFF67813  1B                bne.s   loc_FFF67816  ; XREF OUT: 0xFFF67816:loc_FFF67816
loc_FFF67814:
  ; XREF IN: 0xFFF67810(Code_Near_Jump)
  FFF67814  6611              mov.l   #1, r1
loc_FFF67816:
  ; XREF IN: 0xFFF67804(Code_Near_Jump), 0xFFF67813(Code_Near_Jump)
  FFF67816  02                rts
