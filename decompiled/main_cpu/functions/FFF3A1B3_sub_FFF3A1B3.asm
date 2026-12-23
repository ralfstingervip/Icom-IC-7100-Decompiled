; ============================================================================
; Function: sub_FFF3A1B3
; Address:  0xFFF3A1B3 - 0xFFF3A1F7 (size=68 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3A19B (sub_FFF3A18B) [Code_Near_Call]
;   <- 0xFFF3A475 (sub_FFF3A24B) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF06F1B (sub_FFF06F1B) [Code_Near_Call]
;   -> 0xFFF06EED (sub_FFF06EED) [Code_Near_Call]
;   -> 0xFFF3A8FA (sub_FFF3A8FA) [Code_Near_Call]
;   -> 0xFFF06EFF (sub_FFF06EFF) [Code_Near_Jump]
; ============================================================================

sub_FFF3A1B3:
  ; XREF IN: 0xFFF3A19B(Code_Near_Call), 0xFFF3A475(Code_Near_Call)
  FFF3A1B3  FB32CFC00000      mov.l   #byte_C0CF, r3  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3A1B9  593432            movu.b  32h[r3], r4
  FFF3A1BC  FDD945            shll    #19h, r4, r5
  FFF3A1BF  69C5              shlr    #1Ch, r5
  FFF3A1C1  6435              and     #3, r5
  FFF3A1C3  6125              cmp     #2, r5
  FFF3A1C5  1D                bne.s   loc_FFF3A1CA  ; XREF OUT: 0xFFF3A1CA:loc_FFF3A1CA
  FFF3A1C6  0555CDFC          bsr.a   sub_FFF06F1B  ; XREF OUT: 0xFFF06F1B:sub_FFF06F1B
loc_FFF3A1CA:
  ; XREF IN: 0xFFF3A1C5(Code_Near_Jump)
  FFF3A1CA  0523CDFC          bsr.a   sub_FFF06EED  ; XREF OUT: 0xFFF06EED:sub_FFF06EED
  FFF3A1CE  FB32CFC00000      mov.l   #byte_C0CF, r3  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3A1D4  593432            movu.b  32h[r3], r4
  FFF3A1D7  6D94              shll    #19h, r4
  FFF3A1D9  69C4              shlr    #1Ch, r4
  FFF3A1DB  5B45              movu.b  r4, r5
  FFF3A1DD  6175              cmp     #7, r5
  FFF3A1DF  2017              beq.b   loc_FFF3A1F6  ; XREF OUT: 0xFFF3A1F6:loc_FFF3A1F6
  FFF3A1E1  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3A1E7  F456              btst    #6, [r5].b
  FFF3A1E9  FCDB12            scgeu.l r1
  FFF3A1EC  390E07            bsr.w   sub_FFF3A8FA  ; XREF OUT: 0xFFF3A8FA:sub_FFF3A8FA
  FFF3A1EF  6101              cmp     #0, r1
  FFF3A1F1  15                beq.s   loc_FFF3A1F6  ; XREF OUT: 0xFFF3A1F6:loc_FFF3A1F6
  FFF3A1F2  040DCDFC          bra.a   sub_FFF06EFF  ; XREF OUT: 0xFFF06EFF:sub_FFF06EFF
loc_FFF3A1F6:
  ; XREF IN: 0xFFF3A1DF(Code_Near_Jump), 0xFFF3A1F1(Code_Near_Jump)
  FFF3A1F6  02                rts
