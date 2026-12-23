; ============================================================================
; Function: sub_FFF3AE1C
; Address:  0xFFF3AE1C - 0xFFF3AE65 (size=73 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3ADE6 (sub_FFF3AD60) [Code_Near_Call]
;   <- 0xFFF3AE16 (sub_FFF3ADF7) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF19602 (sub_FFF19602) [Code_Near_Call]
; ============================================================================

sub_FFF3AE1C:
  ; XREF IN: 0xFFF3ADE6(Code_Near_Call), 0xFFF3AE16(Code_Near_Call)
  FFF3AE1C  FB5202DA0000      mov.l   #byte_DA02, r5  ; XREF OUT: 0x0000DA02:byte_DA02
  FFF3AE22  FB22AC080000      mov.l   #byte_8AC, r2  ; XREF OUT: 0x000008AC:byte_8AC
  FFF3AE28  F85400            mov.b   #0, [r5]
  FFF3AE2B  B0A5              movu.b  2[r2], r5
  FFF3AE2D  6105              cmp     #0, r5
  FFF3AE2F  10                beq.s   loc_FFF3AE37  ; XREF OUT: 0xFFF3AE37:loc_FFF3AE37
  FFF3AE30  66A1              mov.l   #0Ah, r1
  FFF3AE32  754532            mov.l   #32h, r5 ; '2'
  FFF3AE35  2E21              bra.b   loc_FFF3AE56  ; XREF OUT: 0xFFF3AE56:loc_FFF3AE56
loc_FFF3AE37:
  ; XREF IN: 0xFFF3AE2F(Code_Near_Jump)
  FFF3AE37  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3AE3D  595330            movu.b  30h[r5], r3
  FFF3AE40  FB42C6CCF8FF      mov.l   #unk_FFF8CCC6, r4  ; XREF OUT: 0xFFF8CCC6:unk_FFF8CCC6
  FFF3AE46  FED345            movu.w  [r3, r4], r5
  FFF3AE49  6621              mov.l   #2, r1
  FFF3AE4B  76058813          cmp     #1388h, r5
  FFF3AE4F  2304              bltu.b  loc_FFF3AE53  ; XREF OUT: 0xFFF3AE53:loc_FFF3AE53
  FFF3AE51  66A1              mov.l   #0Ah, r1
loc_FFF3AE53:
  ; XREF IN: 0xFFF3AE4F(Code_Near_Jump)
  FFF3AE53  711505            add     #5, r1, r5
loc_FFF3AE56:
  ; XREF IN: 0xFFF3AE35(Code_Near_Jump)
  FFF3AE56  8125              mov.b   r5, 4[r2]
  FFF3AE58  05AAE7FD          bsr.a   sub_FFF19602  ; XREF OUT: 0xFFF19602:sub_FFF19602
  FFF3AE5C  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF3AE62  F057              bset    #7, [r5].b
  FFF3AE64  02                rts
