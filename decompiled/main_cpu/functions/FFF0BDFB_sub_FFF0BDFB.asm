; ============================================================================
; Function: sub_FFF0BDFB
; Address:  0xFFF0BDFB - 0xFFF0BE0D (size=18 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF0BB7E (sub_FFF0BA9F) [Code_Near_Call]
;   <- 0xFFF0BD5D (sub_FFF0BBF7) [Code_Near_Call]
;   <- 0xFFF0BD96 (sub_FFF0BD6A) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF0ACBA (sub_FFF0ACBA) [Code_Near_Call]
;   -> 0xFFF0BE0D (sub_FFF0BE0D) [Code_Near_Jump]
; ============================================================================

sub_FFF0BDFB:
  ; XREF IN: 0xFFF0BB7E(Code_Near_Call), 0xFFF0BD5D(Code_Near_Call), 0xFFF0BD96(Code_Near_Call)
  FFF0BDFB  FB42C3890000      mov.l   #byte_89C3, r4  ; XREF OUT: 0x000089C3:byte_89C3
  FFF0BE01  B04D              movu.b  1[r4], r5
  FFF0BE03  6115              cmp     #1, r5
  FFF0BE05  2B07              ble.b   loc_FFF0BE0C  ; XREF OUT: 0xFFF0BE0C:loc_FFF0BE0C
  FFF0BE07  39B3EE            bsr.w   sub_FFF0ACBA  ; XREF OUT: 0xFFF0ACBA:sub_FFF0ACBA
  FFF0BE0A  2E03              bra.b   sub_FFF0BE0D  ; XREF OUT: 0xFFF0BE0D:sub_FFF0BE0D
loc_FFF0BE0C:
  ; XREF IN: 0xFFF0BE05(Code_Near_Jump)
  FFF0BE0C  02                rts
