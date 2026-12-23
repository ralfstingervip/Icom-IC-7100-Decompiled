; ============================================================================
; Function: sub_FFF0CE27
; Address:  0xFFF0CE27 - 0xFFF0CE5A (size=51 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0CE5C (sub_FFF0CD6B) [Code_Near_Call]
;   <- 0xFFF0D8B8 (sub_FFF0D89D) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0C1B1 (sub_FFF0C1B1) [Code_Near_Call]
; ============================================================================

sub_FFF0CE27:
  ; XREF IN: 0xFFF0CE5C(Code_Near_Call), 0xFFF0D8B8(Code_Near_Call)
  FFF0CE27  398AF3            bsr.w   sub_FFF0C1B1  ; XREF OUT: 0xFFF0C1B1:sub_FFF0C1B1
  FFF0CE2A  6101              cmp     #0, r1
  FFF0CE2C  2016              beq.b   loc_FFF0CE42  ; XREF OUT: 0xFFF0CE42:loc_FFF0CE42
  FFF0CE2E  FB5274030000      mov.l   #byte_374, r5  ; XREF OUT: 0x00000374:byte_374
  FFF0CE34  F55111            btst    #1, 11h[r5].b
  FFF0CE37  FCDB52            scgeu.l r5
  FFF0CE3A  10                beq.s   loc_FFF0CE42  ; XREF OUT: 0xFFF0CE42:loc_FFF0CE42
  FFF0CE3B  FB4280DDF7FF      mov.l   #unk_FFF7DD80, r4  ; XREF OUT: 0xFFF7DD80:unk_FFF7DD80
  FFF0CE41  0F                bra.s   loc_FFF0CE48  ; XREF OUT: 0xFFF0CE48:loc_FFF0CE48
loc_FFF0CE42:
  ; XREF IN: 0xFFF0CE2C(Code_Near_Jump), 0xFFF0CE3A(Code_Near_Jump)
  FFF0CE42  FB4270DDF7FF      mov.l   #unk_FFF7DD70, r4  ; XREF OUT: 0xFFF7DD70:unk_FFF7DD70
loc_FFF0CE48:
  ; XREF IN: 0xFFF0CE41(Code_Near_Jump)
  FFF0CE48  FB3274030000      mov.l   #byte_374, r3  ; XREF OUT: 0x00000374:byte_374
  FFF0CE4E  A03C              mov.l   r4, 4[r3]
  FFF0CE50  E44302            mov.l   [r4], 8[r3]
  FFF0CE53  3C3C01            mov.b   #1, 0Ch[r3]
  FFF0CE56  3C3EE4            mov.b   #-1Ch, 0Eh[r3]
  FFF0CE59  02                rts
