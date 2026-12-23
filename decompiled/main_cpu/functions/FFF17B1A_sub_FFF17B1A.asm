; ============================================================================
; Function: sub_FFF17B1A
; Address:  0xFFF17B1A - 0xFFF17B29 (size=15 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF17AC0 (sub_FFF17A88) [Code_Near_Call]
;   <- 0xFFF17AFD (sub_FFF17AE8) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF17B85 (sub_FFF17B85) [Code_Near_Call]
;   -> 0xFFF1B259 (sub_FFF1B259) [Code_Near_Jump]
; ============================================================================

sub_FFF17B1A:
  ; XREF IN: 0xFFF17AC0(Code_Near_Call), 0xFFF17AFD(Code_Near_Call)
  FFF17B1A  5B11              movu.b  r1, r1
  FFF17B1C  396900            bsr.w   sub_FFF17B85  ; XREF OUT: 0xFFF17B85:sub_FFF17B85
  FFF17B1F  75432A            mov.l   #2Ah, r3 ; '*'
  FFF17B22  754246            mov.l   #46h, r2 ; 'F'
  FFF17B25  04343700          bra.a   sub_FFF1B259  ; XREF OUT: 0xFFF1B259:sub_FFF1B259
