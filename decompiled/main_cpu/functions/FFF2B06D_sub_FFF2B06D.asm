; ============================================================================
; Function: sub_FFF2B06D
; Address:  0xFFF2B06D - 0xFFF2B080 (size=19 bytes, chunks=1)
; Callers (9):
;   <- 0xFFF089B6 (sub_FFF0894A) [Code_Near_Call]
;   <- 0xFFF0A60E (sub_FFF0A5E1) [Code_Near_Call]
;   <- 0xFFF0ADB8 (sub_FFF0AD93) [Code_Near_Call]
;   <- 0xFFF2A7D9 (sub_FFF2A711) [Code_Near_Call]
;   <- 0xFFF2A82B (sub_FFF2A711) [Code_Near_Call]
;   <- 0xFFF2A8A8 (sub_FFF2A711) [Code_Near_Call]
;   <- 0xFFF2A9FA (sub_FFF2A9CC) [Code_Near_Call]
;   <- 0xFFF2AE28 (sub_FFF2ADFE) [Code_Near_Call]
;   <- 0xFFF3EC38 (sub_FFF3EC1D) [Code_Near_Call]
; ============================================================================

sub_FFF2B06D:
  ; XREF IN: 0xFFF089B6(Code_Near_Call), 0xFFF0A60E(Code_Near_Call), 0xFFF0ADB8(Code_Near_Call), 0xFFF2A7D9(Code_Near_Call), 0xFFF2A82B(Code_Near_Call), 0xFFF2A8A8(Code_Near_Call), 0xFFF2A9FA(Code_Near_Call), 0xFFF2AE28(Code_Near_Call), ... (+1)
  FFF2B06D  5B11              movu.b  r1, r1
  FFF2B06F  6615              mov.l   #1, r5
  FFF2B071  755164            cmp     #64h, r1 ; 'd'
  FFF2B074  2909              blt.b   loc_FFF2B07D  ; XREF OUT: 0xFFF2B07D:loc_FFF2B07D
  FFF2B076  755169            cmp     #69h, r1 ; 'i'
  FFF2B079  2A04              bgt.b   loc_FFF2B07D  ; XREF OUT: 0xFFF2B07D:loc_FFF2B07D
  FFF2B07B  6605              mov.l   #0, r5
loc_FFF2B07D:
  ; XREF IN: 0xFFF2B074(Code_Near_Jump), 0xFFF2B079(Code_Near_Jump)
  FFF2B07D  EF51              mov.l   r5, r1
  FFF2B07F  02                rts
