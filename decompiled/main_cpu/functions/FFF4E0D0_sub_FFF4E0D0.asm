; ============================================================================
; Function: sub_FFF4E0D0
; Address:  0xFFF4E0D0 - 0xFFF4E0D7 (size=7 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF4E31E (sub_FFF4E38A) [Code_Near_Call]
;   <- 0xFFF4E35D (sub_FFF4E38A) [Code_Near_Call]
;   <- 0xFFF4E549 (sub_FFF4E4FC) [Code_Near_Call]
;   <- 0xFFF56DA7 (sub_FFF56CE8) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF57B0A (sub_FFF57B0A) [Code_Near_Jump]
; ============================================================================

sub_FFF4E0D0:
  ; XREF IN: 0xFFF4E31E(Code_Near_Call), 0xFFF4E35D(Code_Near_Call), 0xFFF4E549(Code_Near_Call), 0xFFF56DA7(Code_Near_Call)
  FFF4E0D0  71111D            add     #1Dh, r1, r1
  FFF4E0D3  04379A00          bra.a   sub_FFF57B0A  ; XREF OUT: 0xFFF57B0A:sub_FFF57B0A
