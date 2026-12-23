; ============================================================================
; Function: sub_FFF7C617
; Address:  0xFFF7C617 - 0xFFF7C62E (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF7B64A (sub_FFF7B621) [Code_Near_Call]
; ============================================================================

sub_FFF7C617:
  ; XREF IN: 0xFFF7B64A(Code_Near_Call)
  FFF7C617  EF14              mov.l   r1, r4
  FFF7C619  5B22              movu.b  r2, r2
  FFF7C61B  0F                bra.s   loc_FFF7C622  ; XREF OUT: 0xFFF7C622:loc_FFF7C622
loc_FFF7C61C:
  ; XREF IN: 0xFFF7C626(Code_Near_Jump)
  FFF7C61C  6105              cmp     #0, r5
  FFF7C61E  200D              beq.b   loc_FFF7C62B  ; XREF OUT: 0xFFF7C62B:loc_FFF7C62B
  FFF7C620  6214              add     #1, r4
loc_FFF7C622:
  ; XREF IN: 0xFFF7C61B(Code_Near_Jump)
  FFF7C622  5845              movu.b  [r4], r5
  FFF7C624  4725              cmp     r2, r5
  FFF7C626  21F6              bne.b   loc_FFF7C61C  ; XREF OUT: 0xFFF7C61C:loc_FFF7C61C
  FFF7C628  EF41              mov.l   r4, r1
  FFF7C62A  02                rts
loc_FFF7C62B:
  ; XREF IN: 0xFFF7C61E(Code_Near_Jump)
  FFF7C62B  6601              mov.l   #0, r1
  FFF7C62D  02                rts
