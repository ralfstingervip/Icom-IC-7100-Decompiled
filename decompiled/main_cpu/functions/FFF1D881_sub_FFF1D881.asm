; ============================================================================
; Function: sub_FFF1D881
; Address:  0xFFF1D881 - 0xFFF1D88D (size=12 bytes, chunks=1)
; Callers (11):
;   <- 0xFFF1EBFE (sub_FFF1EBB1) [Code_Near_Call]
;   <- 0xFFF1ECCC (sub_FFF1EC80) [Code_Near_Call]
;   <- 0xFFF1F953 (sub_FFF1F93E) [Code_Near_Call]
;   <- 0xFFF1F9DD (sub_FFF1F9CC) [Code_Near_Call]
;   <- 0xFFF1FB15 (sub_FFF1FA91) [Code_Near_Call]
;   <- 0xFFF23A43 (sub_FFF23A32) [Code_Near_Call]
;   <- 0xFFF23C9B (sub_FFF23C03) [Code_Near_Call]
;   <- 0xFFF23E2F (sub_FFF23DA8) [Code_Near_Call]
;   <- 0xFFF23E6A (sub_FFF23E4F) [Code_Near_Call]
;   <- 0xFFF24019 (sub_FFF24012) [Code_Near_Call]
;   <- 0xFFF2414D (sub_FFF24104) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1D874 (sub_FFF1D874) [Code_Near_Call]
; ============================================================================

sub_FFF1D881:
  ; XREF IN: 0xFFF1EBFE(Code_Near_Call), 0xFFF1ECCC(Code_Near_Call), 0xFFF1F953(Code_Near_Call), 0xFFF1F9DD(Code_Near_Call), 0xFFF1FB15(Code_Near_Call), 0xFFF23A43(Code_Near_Call), 0xFFF23C9B(Code_Near_Call), 0xFFF23E2F(Code_Near_Call), ... (+3)
  FFF1D881  39F3FF            bsr.w   sub_FFF1D874  ; XREF OUT: 0xFFF1D874:sub_FFF1D874
  FFF1D884  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF1D88A  F052              bset    #2, [r5].b
  FFF1D88C  02                rts
