; ============================================================================
; Function: sub_FFF43A88
; Address:  0xFFF43A88 - 0xFFF43AA4 (size=28 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF12911 (sub_FFF1268F) [Code_Near_Call]
;   <- 0xFFF34C7B (sub_FFF34C79) [Code_Near_Call]
; ============================================================================

sub_FFF43A88:
  ; XREF IN: 0xFFF12911(Code_Near_Call), 0xFFF34C7B(Code_Near_Call)
  FFF43A88  FB426BDB0000      mov.l   #byte_DB6B, r4  ; XREF OUT: 0x0000DB6B:byte_DB6B
  FFF43A8E  B0C5              movu.b  2[r4], r5
  FFF43A90  6105              cmp     #0, r5
  FFF43A92  15                beq.s   loc_FFF43A97  ; XREF OUT: 0xFFF43A97:loc_FFF43A97
  FFF43A93  6605              mov.l   #0, r5
  FFF43A95  2E0C              bra.b   loc_FFF43AA1  ; XREF OUT: 0xFFF43AA1:loc_FFF43AA1
loc_FFF43A97:
  ; XREF IN: 0xFFF43A92(Code_Near_Jump)
  FFF43A97  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF43A9D  B245              movu.b  8[r4], r5
  FFF43A9F  6845              shlr    #4, r5
loc_FFF43AA1:
  ; XREF IN: 0xFFF43A95(Code_Near_Jump)
  FFF43AA1  5B51              movu.b  r5, r1
  FFF43AA3  02                rts
