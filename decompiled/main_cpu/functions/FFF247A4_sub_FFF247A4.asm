; ============================================================================
; Function: sub_FFF247A4
; Address:  0xFFF247A4 - 0xFFF247B2 (size=33 bytes, chunks=2)
; Callers (2):
;   <- 0xFFF2470F (sub_FFF246FB) [Code_Near_Call]
;   <- 0xFFF247C4 (sub_FFF247B2) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF2498D (sub_FFF24968) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF247A4..0xFFF247B2 ---
sub_FFF247A4:
  ; XREF IN: 0xFFF2470F(Code_Near_Call)
  FFF247A4  FB5280B90000      mov.l   #byte_B980, r5  ; XREF OUT: 0x0000B980:byte_B980
  FFF247AA  7541F1            mov.l   #-0Fh, r1
  FFF247AD  F05E              bclr    #6, [r5].b
  FFF247AF  38A601            bra.w   loc_FFF24955  ; XREF OUT: 0xFFF24955:loc_FFF24955
; --- Chunk 0xFFF24955..0xFFF24968 ---
loc_FFF24955:
  ; XREF IN: 0xFFF247AF(Code_Near_Jump), 0xFFF247C4(Code_Near_Jump)
  FFF24955  FB523BAB0000      mov.l   #byte_AB3B, r5  ; XREF OUT: 0x0000AB3B:byte_AB3B
  FFF2495B  FB421A340000      mov.l   #byte_341A, r4  ; XREF OUT: 0x0000341A:byte_341A
  FFF24961  C351              mov.b   r1, [r5]
  FFF24963  F84501            mov.w   #1, [r4]
  FFF24966  2E27              bra.b   loc_FFF2498D  ; XREF OUT: 0xFFF2498D:loc_FFF2498D
