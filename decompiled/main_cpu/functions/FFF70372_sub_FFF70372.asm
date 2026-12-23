; ============================================================================
; Function: sub_FFF70372
; Address:  0xFFF70372 - 0xFFF70377 (size=5 bytes, chunks=1)
; Callers (21):
;   <- 0xFFF70434 (sub_FFF703EC) [Code_Near_Call]
;   <- 0xFFF70533 (sub_FFF704D3) [Code_Near_Call]
;   <- 0xFFF7055E (sub_FFF704D3) [Code_Near_Call]
;   <- 0xFFF705E0 (sub_FFF7057E) [Code_Near_Call]
;   <- 0xFFF70616 (sub_FFF7057E) [Code_Near_Call]
;   <- 0xFFF70760 (sub_FFF706E6) [Code_Near_Call]
;   <- 0xFFF707A1 (sub_FFF706E6) [Code_Near_Call]
;   <- 0xFFF707D2 (sub_FFF706E6) [Code_Near_Call]
;   <- 0xFFF70802 (sub_FFF706E6) [Code_Near_Call]
;   <- 0xFFF709C1 (sub_FFF70974) [Code_Near_Call]
;   <- 0xFFF709C9 (sub_FFF70974) [Code_Near_Call]
;   <- 0xFFF709D3 (sub_FFF70974) [Code_Near_Call]
;   <- 0xFFF709DD (sub_FFF70974) [Code_Near_Call]
;   <- 0xFFF709F3 (sub_FFF70974) [Code_Near_Call]
;   <- 0xFFF70BB7 (sub_FFF70B3A) [Code_Near_Call]
;   <- 0xFFF70BBF (sub_FFF70B3A) [Code_Near_Call]
;   <- 0xFFF70BC9 (sub_FFF70B3A) [Code_Near_Call]
;   <- 0xFFF70BD3 (sub_FFF70B3A) [Code_Near_Call]
;   <- 0xFFF70C0B (sub_FFF70B3A) [Code_Near_Call]
;   <- 0xFFF71278 (sub_FFF71245) [Code_Near_Call]
;   <- 0xFFF715EC (sub_FFF715D5) [Code_Near_Call]
; ============================================================================

sub_FFF70372:
  ; XREF IN: 0xFFF70374(Code_Near_Jump), 0xFFF70434(Code_Near_Call), 0xFFF70533(Code_Near_Call), 0xFFF7055E(Code_Near_Call), 0xFFF705E0(Code_Near_Call), 0xFFF70616(Code_Near_Call), 0xFFF70760(Code_Near_Call), 0xFFF707A1(Code_Near_Call), ... (+14)
  FFF70372  6011              sub     #1, r1
  FFF70374  21FE              bne.b   sub_FFF70372  ; XREF OUT: 0xFFF70372:sub_FFF70372
  FFF70376  02                rts
