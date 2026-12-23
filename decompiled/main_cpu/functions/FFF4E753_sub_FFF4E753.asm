; ============================================================================
; Function: sub_FFF4E753
; Address:  0xFFF4E753 - 0xFFF4E774 (size=33 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF4E7B2 (sub_FFF4E774) [Code_Near_Call]
;   <- 0xFFF4E7E1 (sub_FFF4E774) [Code_Near_Call]
;   <- 0xFFF4E847 (sub_FFF4E840) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Jump]
; ============================================================================

sub_FFF4E753:
  ; XREF IN: 0xFFF4E7B2(Code_Near_Call), 0xFFF4E7E1(Code_Near_Call), 0xFFF4E847(Code_Near_Call)
  FFF4E753  FB52E3E90000      mov.l   #byte_E9E3, r5  ; XREF OUT: 0x0000E9E3:byte_E9E3
  FFF4E759  5B11              movu.b  r1, r1
  FFF4E75B  F451              btst    #1, [r5].b
  FFF4E75D  FCDB42            scgeu.l r4
  FFF4E760  6101              cmp     #0, r1
  FFF4E762  18                bne.s   loc_FFF4E76A  ; XREF OUT: 0xFFF4E76A:loc_FFF4E76A
  FFF4E763  6104              cmp     #0, r4
  FFF4E765  200E              beq.b   loc_FFF4E773  ; XREF OUT: 0xFFF4E773:loc_FFF4E773
  FFF4E767  F059              bclr    #1, [r5].b
  FFF4E769  0E                bra.s   loc_FFF4E76F  ; XREF OUT: 0xFFF4E76F:loc_FFF4E76F
loc_FFF4E76A:
  ; XREF IN: 0xFFF4E762(Code_Near_Jump)
  FFF4E76A  6104              cmp     #0, r4
  FFF4E76C  1F                bne.s   loc_FFF4E773  ; XREF OUT: 0xFFF4E773:loc_FFF4E773
  FFF4E76D  F051              bset    #1, [r5].b
loc_FFF4E76F:
  ; XREF IN: 0xFFF4E769(Code_Near_Jump)
  FFF4E76F  0499F6FF          bra.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
loc_FFF4E773:
  ; XREF IN: 0xFFF4E765(Code_Near_Jump), 0xFFF4E76C(Code_Near_Jump)
  FFF4E773  02                rts
