; ============================================================================
; Function: sub_FFF659B1
; Address:  0xFFF659B1 - 0xFFF659C9 (size=24 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF663D4 (sub_FFF6637D) [Code_Near_Call]
;   <- 0xFFF663DE (sub_FFF6637D) [Code_Near_Call]
;   <- 0xFFF663E8 (sub_FFF6637D) [Code_Near_Call]
; ============================================================================

sub_FFF659B1:
  ; XREF IN: 0xFFF663D4(Code_Near_Call), 0xFFF663DE(Code_Near_Call), 0xFFF663E8(Code_Near_Call)
  FFF659B1  5B13              movu.b  r1, r3
  FFF659B3  6601              mov.l   #0, r1
  FFF659B5  755310            cmp     #10h, r3
  FFF659B8  2810              bge.b   loc_FFF659C8  ; XREF OUT: 0xFFF659C8:loc_FFF659C8
  FFF659BA  FB52E478F8FF      mov.l   #unk_FFF878E4, r5  ; XREF OUT: 0xFFF878E4:unk_FFF878E4
  FFF659C0  6C33              shll    #3, r3
  FFF659C2  4B35              add     r3, r5
  FFF659C4  EC54              mov.l   [r5], r4
  FFF659C6  5841              movu.b  [r4], r1
loc_FFF659C8:
  ; XREF IN: 0xFFF659B8(Code_Near_Jump)
  FFF659C8  02                rts
