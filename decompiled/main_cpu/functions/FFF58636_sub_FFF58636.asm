; ============================================================================
; Function: sub_FFF58636
; Address:  0xFFF58636 - 0xFFF5864C (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5890A (sub_FFF58904) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF58694 (sub_FFF58694) [Code_Near_Call]
; ============================================================================

sub_FFF58636:
  ; XREF IN: 0xFFF5890A(Code_Near_Call)
  FFF58636  FB4228F70000      mov.l   #byte_F728, r4  ; XREF OUT: 0x0000F728:byte_F728
  FFF5863C  3C4101            mov.b   #1, 1[r4]
  FFF5863F  395500            bsr.w   sub_FFF58694  ; XREF OUT: 0xFFF58694:sub_FFF58694
  FFF58642  FB4228F70000      mov.l   #byte_F728, r4  ; XREF OUT: 0x0000F728:byte_F728
  FFF58648  3C4100            mov.b   #0, 1[r4]
  FFF5864B  02                rts
