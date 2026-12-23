; ============================================================================
; Function: sub_FFF3C5A8
; Address:  0xFFF3C5A8 - 0xFFF3C5BC (size=20 bytes, chunks=1)
; Callers (15):
;   <- 0xFFF07F41 (sub_FFF07EF7) [Code_Near_Call]
;   <- 0xFFF080C1 (sub_FFF08046) [Code_Near_Call]
;   <- 0xFFF21ABB (sub_FFF21A70) [Code_Near_Call]
;   <- 0xFFF2233D (sub_FFF222FA) [Code_Near_Call]
;   <- 0xFFF223E3 (sub_FFF2237E) [Code_Near_Call]
;   <- 0xFFF2A930 (sub_FFF2A90F) [Code_Near_Call]
;   <- 0xFFF2AA87 (sub_FFF2A9CC) [Code_Near_Call]
;   <- 0xFFF2AC4E (sub_FFF2AB96) [Code_Near_Call]
;   <- 0xFFF2ACB6 (sub_FFF2AC55) [Code_Near_Jump]
;   <- 0xFFF2AD36 (sub_FFF2ACDD) [Code_Near_Call]
;   <- 0xFFF2AD72 (sub_FFF2AD40) [Code_Near_Jump]
;   <- 0xFFF2ADD8 (sub_FFF2AD84) [Code_Near_Jump]
;   <- 0xFFF3E921 (sub_FFF3E8D8) [Code_Near_Call]
;   <- 0xFFF3EBE7 (sub_FFF3EB9F) [Code_Near_Call]
;   <- 0xFFF3EEBB (sub_FFF3EDF6) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Jump]
; ============================================================================

sub_FFF3C5A8:
  ; XREF IN: 0xFFF07F41(Code_Near_Call), 0xFFF080C1(Code_Near_Call), 0xFFF21ABB(Code_Near_Call), 0xFFF2233D(Code_Near_Call), 0xFFF223E3(Code_Near_Call), 0xFFF2A930(Code_Near_Call), 0xFFF2AA87(Code_Near_Call), 0xFFF2AC4E(Code_Near_Call), ... (+7)
  FFF3C5A8  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3C5AE  B94D              movu.w  0Ah[r4], r5
  FFF3C5B0  7555C5            cmp     #-3Bh, r5
  FFF3C5B3  18                bne.s   loc_FFF3C5BB  ; XREF OUT: 0xFFF3C5BB:loc_FFF3C5BB
  FFF3C5B4  052AAEFF          bsr.a   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
  FFF3C5B8  38B7F9            bra.w   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF3C5BB:
  ; XREF IN: 0xFFF3C5B3(Code_Near_Jump)
  FFF3C5BB  02                rts
