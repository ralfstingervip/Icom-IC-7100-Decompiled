; ============================================================================
; Function: sub_FFF14B34
; Address:  0xFFF14B34 - 0xFFF14B4E (size=26 bytes, chunks=1)
; Callers (21):
;   <- 0xFFF14A68 (sub_FFF14A1F) [Code_Near_Call]
;   <- 0xFFF15183 (sub_FFF14BFD) [Code_Near_Call]
;   <- 0xFFF151BB (sub_FFF14BFD) [Code_Near_Call]
;   <- 0xFFF1525F (sub_FFF14BFD) [Code_Near_Call]
;   <- 0xFFF152AB (sub_FFF14BFD) [Code_Near_Call]
;   <- 0xFFF152FF (sub_FFF14BFD) [Code_Near_Call]
;   <- 0xFFF15389 (sub_FFF14BFD) [Code_Near_Call]
;   <- 0xFFF15423 (sub_FFF14BFD) [Code_Near_Call]
;   <- 0xFFF1542C (sub_FFF14BFD) [Code_Near_Call]
;   <- 0xFFF1543B (sub_FFF14BFD) [Code_Near_Call]
;   <- 0xFFF15444 (sub_FFF14BFD) [Code_Near_Call]
;   <- 0xFFF15462 (sub_FFF14BFD) [Code_Near_Call]
;   <- 0xFFF1546B (sub_FFF14BFD) [Code_Near_Call]
;   <- 0xFFF154CF (sub_FFF14BFD) [Code_Near_Call]
;   <- 0xFFF154D8 (sub_FFF14BFD) [Code_Near_Call]
;   <- 0xFFF154E1 (sub_FFF14BFD) [Code_Near_Call]
;   <- 0xFFF154F0 (sub_FFF14BFD) [Code_Near_Call]
;   <- 0xFFF154F9 (sub_FFF14BFD) [Code_Near_Call]
;   <- 0xFFF15517 (sub_FFF14BFD) [Code_Near_Call]
;   <- 0xFFF15520 (sub_FFF14BFD) [Code_Near_Call]
;   <- 0xFFF155B2 (sub_FFF14BFD) [Code_Near_Call]
; ============================================================================

sub_FFF14B34:
  ; XREF IN: 0xFFF14A68(Code_Near_Call), 0xFFF15183(Code_Near_Call), 0xFFF151BB(Code_Near_Call), 0xFFF1525F(Code_Near_Call), 0xFFF152AB(Code_Near_Call), 0xFFF152FF(Code_Near_Call), 0xFFF15389(Code_Near_Call), 0xFFF15423(Code_Near_Call), ... (+13)
  FFF14B34  5B22              movu.b  r2, r2
  FFF14B36  6102              cmp     #0, r2
  FFF14B38  18                bne.s   loc_FFF14B40  ; XREF OUT: 0xFFF14B40:loc_FFF14B40
  FFF14B39  6102              cmp     #0, r2
  FFF14B3B  19                bne.s   loc_FFF14B44  ; XREF OUT: 0xFFF14B44:loc_FFF14B44
  FFF14B3C  F8140F            mov.b   #0Fh, [r1]
  FFF14B3F  02                rts
loc_FFF14B40:
  ; XREF IN: 0xFFF14B38(Code_Near_Jump)
  FFF14B40  6192              cmp     #9, r2
  FFF14B42  2B06              ble.b   loc_FFF14B48  ; XREF OUT: 0xFFF14B48:loc_FFF14B48
loc_FFF14B44:
  ; XREF IN: 0xFFF14B3B(Code_Near_Jump)
  FFF14B44  F81404            mov.b   #4, [r1]
  FFF14B47  02                rts
loc_FFF14B48:
  ; XREF IN: 0xFFF14B42(Code_Near_Jump)
  FFF14B48  712530            add     #30h, r2, r5 ; '0'
  FFF14B4B  C315              mov.b   r5, [r1]
  FFF14B4D  02                rts
