; ============================================================================
; Function: sub_FFF3BD1D
; Address:  0xFFF3BD1D - 0xFFF3BD44 (size=39 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF3BD78 (sub_FFF3BD76) [Code_Near_Call]
;   <- 0xFFF3BE04 (sub_FFF3BE02) [Code_Near_Call]
;   <- 0xFFF3BE27 (sub_FFF3BE25) [Code_Near_Call]
;   <- 0xFFF3BEFC (sub_FFF3BEEE) [Code_Near_Call]
;   <- 0xFFF3C1AC (sub_FFF3C0ED) [Code_Near_Call]
;   <- 0xFFF3C49F (sub_FFF3C492) [Code_Near_Call]
;   <- 0xFFF3C4B7 (sub_FFF3C492) [Code_Near_Call]
; ============================================================================

sub_FFF3BD1D:
  ; XREF IN: 0xFFF3BD78(Code_Near_Call), 0xFFF3BE04(Code_Near_Call), 0xFFF3BE27(Code_Near_Call), 0xFFF3BEFC(Code_Near_Call), 0xFFF3C1AC(Code_Near_Call), 0xFFF3C49F(Code_Near_Call), 0xFFF3C4B7(Code_Near_Call)
  FFF3BD1D  5F11              movu.w  r1, r1
  FFF3BD1F  755124            cmp     #24h, r1 ; '$'
  FFF3BD22  2A11              bgt.b   loc_FFF3BD33  ; XREF OUT: 0xFFF3BD33:loc_FFF3BD33
  FFF3BD24  EF14              mov.l   r1, r4
  FFF3BD26  FB52D05EF8FF      mov.l   #unk_FFF85ED0, r5  ; XREF OUT: 0xFFF85ED0:unk_FFF85ED0
  FFF3BD2C  751418            mul     #18h, r4
  FFF3BD2F  4B45              add     r4, r5
  FFF3BD31  2E10              bra.b   loc_FFF3BD41  ; XREF OUT: 0xFFF3BD41:loc_FFF3BD41
loc_FFF3BD33:
  ; XREF IN: 0xFFF3BD22(Code_Near_Jump)
  FFF3BD33  7115DB            add     #-25h, r1, r5
  FFF3BD36  FB424862F8FF      mov.l   #unk_FFF86248, r4  ; XREF OUT: 0xFFF86248:unk_FFF86248
  FFF3BD3C  751518            mul     #18h, r5
  FFF3BD3F  4B45              add     r4, r5
loc_FFF3BD41:
  ; XREF IN: 0xFFF3BD31(Code_Near_Jump)
  FFF3BD41  EF51              mov.l   r5, r1
  FFF3BD43  02                rts
