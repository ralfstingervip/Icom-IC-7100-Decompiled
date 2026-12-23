; ============================================================================
; Function: sub_FFF7A551
; Address:  0xFFF7A551 - 0xFFF7A572 (size=33 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF76D3E (sub_FFF76D3E) [Code_Near_Call]
;   <- 0xFFF76DB8 (sub_FFF76D76) [Code_Near_Call]
;   <- 0xFFF76EDE (sub_FFF76EA5) [Code_Near_Call]
;   <- 0xFFF77DCF (sub_FFF77D9A) [Code_Near_Call]
; ============================================================================

sub_FFF7A551:
  ; XREF IN: 0xFFF76D3E(Code_Near_Call), 0xFFF76DB8(Code_Near_Call), 0xFFF76EDE(Code_Near_Call), 0xFFF77DCF(Code_Near_Call)
  FFF7A551  6604              mov.l   #0, r4
  FFF7A553  EF43              mov.l   r4, r3
  FFF7A555  FB22B1350100      mov.l   #byte_135B1, r2  ; XREF OUT: 0x000135B1:byte_135B1
loc_FFF7A55B:
  ; XREF IN: 0xFFF7A56D(Code_Near_Jump)
  FFF7A55B  5825              movu.b  [r2], r5
  FFF7A55D  6105              cmp     #0, r5
  FFF7A55F  1E                bne.s   loc_FFF7A565  ; XREF OUT: 0xFFF7A565:loc_FFF7A565
  FFF7A560  713401            add     #1, r3, r4
  FFF7A563  2E0C              bra.b   loc_FFF7A56F  ; XREF OUT: 0xFFF7A56F:loc_FFF7A56F
loc_FFF7A565:
  ; XREF IN: 0xFFF7A55F(Code_Near_Jump)
  FFF7A565  6213              add     #1, r3
  FFF7A567  5B33              movu.b  r3, r3
  FFF7A569  6212              add     #1, r2
  FFF7A56B  61F3              cmp     #0Fh, r3
  FFF7A56D  29EE              blt.b   loc_FFF7A55B  ; XREF OUT: 0xFFF7A55B:loc_FFF7A55B
loc_FFF7A56F:
  ; XREF IN: 0xFFF7A563(Code_Near_Jump)
  FFF7A56F  EF41              mov.l   r4, r1
  FFF7A571  02                rts
