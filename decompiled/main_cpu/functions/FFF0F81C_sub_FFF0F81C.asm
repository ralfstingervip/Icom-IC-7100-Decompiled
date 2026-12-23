; ============================================================================
; Function: sub_FFF0F81C
; Address:  0xFFF0F81C - 0xFFF0F82B (size=15 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF059FF (sub_FFF05910) [Code_Near_Call]
;   <- 0xFFF05A47 (sub_FFF05910) [Code_Near_Call]
; ============================================================================

sub_FFF0F81C:
  ; XREF IN: 0xFFF059FF(Code_Near_Call), 0xFFF05A47(Code_Near_Call)
  FFF0F81C  5B11              movu.b  r1, r1
  FFF0F81E  FB5214DEF7FF      mov.l   #unk_FFF7DE14, r5  ; XREF OUT: 0xFFF7DE14:unk_FFF7DE14
  FFF0F824  6C31              shll    #3, r1
  FFF0F826  4B15              add     r1, r5
  FFF0F828  EC51              mov.l   [r5], r1
  FFF0F82A  02                rts
