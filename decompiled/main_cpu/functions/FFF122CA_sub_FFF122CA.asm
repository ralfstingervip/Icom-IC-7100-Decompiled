; ============================================================================
; Function: sub_FFF122CA
; Address:  0xFFF122CA - 0xFFF122E3 (size=25 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF11A38 (sub_FFF11A2B) [Code_Near_Jump]
; ============================================================================

sub_FFF122CA:
  ; XREF IN: 0xFFF11A38(Code_Near_Jump)
  FFF122CA  FB42748D0000      mov.l   #byte_8D74, r4  ; XREF OUT: 0x00008D74:byte_8D74
  FFF122D0  F04F              bclr    #7, [r4].b
  FFF122D2  6605              mov.l   #0, r5
  FFF122D4  F04E              bclr    #6, [r4].b
  FFF122D6  804D              mov.b   r5, 1[r4]
  FFF122D8  904D              mov.w   r5, 2[r4]
  FFF122DA  FB42788D0000      mov.l   #byte_8D78, r4  ; XREF OUT: 0x00008D78:byte_8D78
  FFF122E0  C345              mov.b   r5, [r4]
  FFF122E2  02                rts
