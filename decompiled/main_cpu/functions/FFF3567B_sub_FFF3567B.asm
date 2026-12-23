; ============================================================================
; Function: sub_FFF3567B
; Address:  0xFFF3567B - 0xFFF35692 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF352AB (sub_FFF351D8) [Code_Near_Call]
; ============================================================================

sub_FFF3567B:
  ; XREF IN: 0xFFF352AB(Code_Near_Call)
  FFF3567B  5B11              movu.b  r1, r1
  FFF3567D  6151              cmp     #5, r1
  FFF3567F  2905              blt.b   loc_FFF35684  ; XREF OUT: 0xFFF35684:loc_FFF35684
  FFF35681  6601              mov.l   #0, r1
  FFF35683  02                rts
loc_FFF35684:
  ; XREF IN: 0xFFF3567F(Code_Near_Jump)
  FFF35684  FB52505EF8FF      mov.l   #byte_FFF85E50, r5; BE32 fn -> 0xFFF3557A  ; XREF OUT: 0xFFF85E50:byte_FFF85E50
  FFF3568A  6C21              shll    #2, r1
  FFF3568C  4B15              add     r1, r5
  FFF3568E  EC54              mov.l   [r5], r4
  FFF35690  7F04              jmp     r4
