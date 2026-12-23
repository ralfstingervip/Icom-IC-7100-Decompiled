; ============================================================================
; Function: sub_FFF0735C
; Address:  0xFFF0735C - 0xFFF0736E (size=18 bytes, chunks=1)
; Callers (11):
;   <- 0xFFF0737A (sub_FFF0736E) [Code_Near_Call]
;   <- 0xFFF07D82 (sub_FFF07CB4) [Code_Near_Call]
;   <- 0xFFF07E68 (sub_FFF07E0E) [Code_Near_Call]
;   <- 0xFFF084AB (sub_FFF08499) [Code_Near_Call]
;   <- 0xFFF08539 (sub_FFF084DF) [Code_Near_Call]
;   <- 0xFFF085B2 (sub_FFF0855F) [Code_Near_Call]
;   <- 0xFFF08662 (sub_FFF0860D) [Code_Near_Call]
;   <- 0xFFF08DA5 (sub_FFF08D70) [Code_Near_Call]
;   <- 0xFFF091EC (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF09605 (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF09C97 (sub_FFF09C87) [Code_Near_Call]
; ============================================================================

sub_FFF0735C:
  ; XREF IN: 0xFFF0737A(Code_Near_Call), 0xFFF07D82(Code_Near_Call), 0xFFF07E68(Code_Near_Call), 0xFFF084AB(Code_Near_Call), 0xFFF08539(Code_Near_Call), 0xFFF085B2(Code_Near_Call), 0xFFF08662(Code_Near_Call), 0xFFF08DA5(Code_Near_Call), ... (+3)
  FFF0735C  C021              mov.b   [r2], [r1]
  FFF0735E  5B33              movu.b  r3, r3
  FFF07360  C5210101          mov.b   1[r2], 1[r1]
  FFF07364  6113              cmp     #1, r3
  FFF07366  1F                bne.s   loc_FFF0736D  ; XREF OUT: 0xFFF0736D:loc_FFF0736D
  FFF07367  C41101            mov.b   [r1], 1[r1]
  FFF0736A  F81400            mov.b   #0, [r1]
loc_FFF0736D:
  ; XREF IN: 0xFFF07366(Code_Near_Jump)
  FFF0736D  02                rts
