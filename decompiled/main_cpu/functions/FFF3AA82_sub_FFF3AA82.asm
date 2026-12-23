; ============================================================================
; Function: sub_FFF3AA82
; Address:  0xFFF3AA82 - 0xFFF3AAAF (size=45 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF21120 (sub_FFF210FB) [Code_Near_Call]
;   <- 0xFFF3A4B1 (sub_FFF3A24B) [Code_Near_Call]
;   <- 0xFFF424C8 (sub_FFF423C3) [Code_Near_Call]
; ============================================================================

sub_FFF3AA82:
  ; XREF IN: 0xFFF21120(Code_Near_Call), 0xFFF3A4B1(Code_Near_Call), 0xFFF424C8(Code_Near_Call)
  FFF3AA82  FB52B3C20000      mov.l   #byte_C2B3, r5  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF3AA88  5A544101          movu.b  141h[r5], r4
  FFF3AA8C  FB32A2CCF8FF      mov.l   #unk_FFF8CCA2, r3  ; XREF OUT: 0xFFF8CCA2:unk_FFF8CCA2
  FFF3AA92  FED435            movu.w  [r4, r3], r5
  FFF3AA95  6601              mov.l   #0, r1
  FFF3AA97  7705FFFF00        cmp     #0FFFFh, r5
  FFF3AA9C  2012              beq.b   loc_FFF3AAAE  ; XREF OUT: 0xFFF3AAAE:loc_FFF3AAAE
  FFF3AA9E  FB326FDA0000      mov.l   #byte_DA6F, r3  ; XREF OUT: 0x0000DA6F:byte_DA6F
  FFF3AAA4  B03C              movu.b  1[r3], r4
  FFF3AAA6  5B55              movu.b  r5, r5
  FFF3AAA8  4754              cmp     r5, r4
  FFF3AAAA  2904              blt.b   loc_FFF3AAAE  ; XREF OUT: 0xFFF3AAAE:loc_FFF3AAAE
  FFF3AAAC  6611              mov.l   #1, r1
loc_FFF3AAAE:
  ; XREF IN: 0xFFF3AA9C(Code_Near_Jump), 0xFFF3AAAA(Code_Near_Jump)
  FFF3AAAE  02                rts
