; ============================================================================
; Function: sub_FFF3C582
; Address:  0xFFF3C582 - 0xFFF3C5A8 (size=38 bytes, chunks=1)
; Callers (14):
;   <- 0xFFF07F3D (sub_FFF07EF7) [Code_Near_Call]
;   <- 0xFFF0A370 (sub_FFF0A281) [Code_Near_Call]
;   <- 0xFFF21AB7 (sub_FFF21A70) [Code_Near_Call]
;   <- 0xFFF22339 (sub_FFF222FA) [Code_Near_Call]
;   <- 0xFFF223DF (sub_FFF2237E) [Code_Near_Call]
;   <- 0xFFF2A92C (sub_FFF2A90F) [Code_Near_Call]
;   <- 0xFFF2AA83 (sub_FFF2A9CC) [Code_Near_Call]
;   <- 0xFFF2AC4A (sub_FFF2AB96) [Code_Near_Call]
;   <- 0xFFF2ACB0 (sub_FFF2AC55) [Code_Near_Call]
;   <- 0xFFF2AD32 (sub_FFF2ACDD) [Code_Near_Call]
;   <- 0xFFF2AD6E (sub_FFF2AD40) [Code_Near_Call]
;   <- 0xFFF2ADD4 (sub_FFF2AD84) [Code_Near_Call]
;   <- 0xFFF3E91D (sub_FFF3E8D8) [Code_Near_Call]
;   <- 0xFFF3EBE3 (sub_FFF3EB9F) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF3C35B (sub_FFF3C35B) [Code_Near_Call]
;   -> 0xFFF1104E (sub_FFF1104E) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
;   -> 0xFFF3C300 (sub_FFF3C300) [Code_Near_Jump]
; ============================================================================

sub_FFF3C582:
  ; XREF IN: 0xFFF07F3D(Code_Near_Call), 0xFFF0A370(Code_Near_Call), 0xFFF21AB7(Code_Near_Call), 0xFFF22339(Code_Near_Call), 0xFFF223DF(Code_Near_Call), 0xFFF2A92C(Code_Near_Call), 0xFFF2AA83(Code_Near_Call), 0xFFF2AC4A(Code_Near_Call), ... (+6)
  FFF3C582  754184            mov.l   #-7Ch, r1
  FFF3C585  39D6FD            bsr.w   sub_FFF3C35B  ; XREF OUT: 0xFFF3C35B:sub_FFF3C35B
  FFF3C588  6101              cmp     #0, r1
  FFF3C58A  210F              bne.b   loc_FFF3C599  ; XREF OUT: 0xFFF3C599:loc_FFF3C599
  FFF3C58C  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3C592  B94D              movu.w  0Ah[r4], r5
  FFF3C594  755585            cmp     #-7Bh, r5
  FFF3C597  2110              bne.b   loc_FFF3C5A7  ; XREF OUT: 0xFFF3C5A7:loc_FFF3C5A7
loc_FFF3C599:
  ; XREF IN: 0xFFF3C58A(Code_Near_Jump)
  FFF3C599  05B54AFD          bsr.a   sub_FFF1104E  ; XREF OUT: 0xFFF1104E:sub_FFF1104E
  FFF3C59D  0541AEFF          bsr.a   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
  FFF3C5A1  754183            mov.l   #-7Dh, r1
  FFF3C5A4  385CFD            bra.w   sub_FFF3C300  ; XREF OUT: 0xFFF3C300:sub_FFF3C300
loc_FFF3C5A7:
  ; XREF IN: 0xFFF3C597(Code_Near_Jump)
  FFF3C5A7  02                rts
