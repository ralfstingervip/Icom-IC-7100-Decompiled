; ============================================================================
; Function: sub_FFF70939
; Address:  0xFFF70939 - 0xFFF7095B (size=34 bytes, chunks=1)
; ============================================================================

sub_FFF70939:
  FFF70939  6605              mov.l   #0, r5
  FFF7093B  2E15              bra.b   loc_FFF70950  ; XREF OUT: 0xFFF70950:loc_FFF70950
loc_FFF7093D:
  ; XREF IN: 0xFFF70954(Code_Near_Jump)
  FFF7093D  EF54              mov.l   r5, r4
  FFF7093F  FD3815            movu.b  [r1+], r5
  FFF70942  FB328ED1F9FF      mov.l   #unk_FFF9D18E, r3  ; XREF OUT: 0xFFF9D18E:unk_FFF9D18E
  FFF70948  FC3754            xor     r5, r4
  FFF7094B  FEC435            movu.b  [r4, r3], r5
  FFF7094E  6012              sub     #1, r2
loc_FFF70950:
  ; XREF IN: 0xFFF7093B(Code_Near_Jump)
  FFF70950  5F22              movu.w  r2, r2
  FFF70952  6102              cmp     #0, r2
  FFF70954  21E9              bne.b   loc_FFF7093D  ; XREF OUT: 0xFFF7093D:loc_FFF7093D
  FFF70956  7805              bset    #0, r5
  FFF70958  5B51              movu.b  r5, r1
  FFF7095A  02                rts
