; ============================================================================
; Function: sub_FFF4F987
; Address:  0xFFF4F987 - 0xFFF4F996 (size=15 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF33EB2 (sub_FFF33E95) [Code_Near_Call]
; ============================================================================

sub_FFF4F987:
  ; XREF IN: 0xFFF33EB2(Code_Near_Call)
  FFF4F987  5B11              movu.b  r1, r1
  FFF4F989  FB52483E0000      mov.l   #byte_3E48, r5  ; XREF OUT: 0x00003E48:byte_3E48
  FFF4F98F  6C21              shll    #2, r1
  FFF4F991  4B15              add     r1, r5
  FFF4F993  EC51              mov.l   [r5], r1
  FFF4F995  02                rts
