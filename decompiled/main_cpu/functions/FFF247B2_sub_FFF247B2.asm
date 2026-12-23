; ============================================================================
; Function: sub_FFF247B2
; Address:  0xFFF247B2 - 0xFFF247C8 (size=41 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF24717 (sub_FFF246FB) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF24955 (sub_FFF247A4) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF247B2..0xFFF247C8 ---
sub_FFF247B2:
  ; XREF IN: 0xFFF24717(Code_Near_Call)
  FFF247B2  FB4216DA0000      mov.l   #byte_DA16, r4  ; XREF OUT: 0x0000DA16:byte_DA16
  FFF247B8  B04D              movu.b  1[r4], r5
  FFF247BA  6155              cmp     #5, r5
  FFF247BC  290B              blt.b   loc_FFF247C7  ; XREF OUT: 0xFFF247C7:loc_FFF247C7
  FFF247BE  7541F0            mov.l   #-10h, r1
  FFF247C1  3C4100            mov.b   #0, 1[r4]
  FFF247C4  389101            bra.w   loc_FFF24955  ; XREF OUT: 0xFFF24955:loc_FFF24955
loc_FFF247C7:
  ; XREF IN: 0xFFF247BC(Code_Near_Jump)
  FFF247C7  02                rts
; --- Chunk 0xFFF24955..0xFFF24968 ---
loc_FFF24955:
  ; XREF IN: 0xFFF247AF(Code_Near_Jump), 0xFFF247C4(Code_Near_Jump)
  FFF24955  FB523BAB0000      mov.l   #byte_AB3B, r5  ; XREF OUT: 0x0000AB3B:byte_AB3B
  FFF2495B  FB421A340000      mov.l   #byte_341A, r4  ; XREF OUT: 0x0000341A:byte_341A
  FFF24961  C351              mov.b   r1, [r5]
  FFF24963  F84501            mov.w   #1, [r4]
  FFF24966  2E27              bra.b   loc_FFF2498D  ; XREF OUT: 0xFFF2498D:loc_FFF2498D
