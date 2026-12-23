; ============================================================================
; Function: sub_FFF59DEB
; Address:  0xFFF59DEB - 0xFFF59E12 (size=39 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF59A84 (sub_FFF59A76) [Code_Near_Call]
;   <- 0xFFF5A2CD (sub_FFF5A21E) [Code_Near_Call]
;   <- 0xFFF5A2D2 (sub_FFF5A21E) [Code_Near_Call]
;   <- 0xFFF5A368 (sub_FFF5A21E) [Code_Near_Call]
; ============================================================================

sub_FFF59DEB:
  ; XREF IN: 0xFFF59A84(Code_Near_Call), 0xFFF5A2CD(Code_Near_Call), 0xFFF5A2D2(Code_Near_Call), 0xFFF5A368(Code_Near_Call)
  FFF59DEB  FB420CD00000      mov.l   #byte_D00C, r4  ; XREF OUT: 0x0000D00C:byte_D00C
  FFF59DF1  5B1F              movu.b  r1, r15
  FFF59DF3  4B4F              add     r4, r15
  FFF59DF5  58F5              movu.b  [r15], r5
  FFF59DF7  754232            mov.l   #32h, r2 ; '2'
loc_FFF59DFA:
  ; XREF IN: 0xFFF59E0C(Code_Near_Jump)
  FFF59DFA  5843              movu.b  [r4], r3
  FFF59DFC  7553FF            cmp     #-1, r3
  FFF59DFF  11                beq.s   loc_FFF59E08  ; XREF OUT: 0xFFF59E08:loc_FFF59E08
  FFF59E00  4753              cmp     r5, r3
  FFF59E02  2B06              ble.b   loc_FFF59E08  ; XREF OUT: 0xFFF59E08:loc_FFF59E08
  FFF59E04  6013              sub     #1, r3
  FFF59E06  C343              mov.b   r3, [r4]
loc_FFF59E08:
  ; XREF IN: 0xFFF59DFF(Code_Near_Jump), 0xFFF59E02(Code_Near_Jump)
  FFF59E08  6214              add     #1, r4
  FFF59E0A  6012              sub     #1, r2
  FFF59E0C  21EE              bne.b   loc_FFF59DFA  ; XREF OUT: 0xFFF59DFA:loc_FFF59DFA
  FFF59E0E  F8F4FF            mov.b   #-1, [r15]
  FFF59E11  02                rts
