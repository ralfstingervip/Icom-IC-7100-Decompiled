; ============================================================================
; Function: sub_16932
; Address:  0x00016932 - 0x0001695C (size=42 bytes, chunks=1)
; Callers (1):
;   <- 0x0001698C (sub_1695C) [Code_Near_Call]
; Callees (7):
;   -> 0x00016912 (sub_16912) [Code_Near_Call]
;   -> 0x00016B6E (sub_16B6E) [Code_Near_Call]
;   -> 0x00016171 (sub_16171) [Code_Near_Call]
;   -> 0x0001618D (sub_1618D) [Code_Near_Call]
;   -> 0x00016C3E (sub_16C3E) [Code_Near_Call]
;   -> 0x00012E62 (sub_12E62) [Code_Near_Call]
;   -> 0x0001619A (sub_1619A) [Code_Near_Call]
; ============================================================================

sub_16932:
  ; XREF IN: 0x0001698C(Code_Near_Call)
  00016932  4EFF              aadd    #-1, SP
  00016934  46B3              bset    INTM
  00016936  20                nop
  00016937  20                nop
  00016938  20                nop
  00016939  20                nop
  0001693A  20                nop
  0001693B  08FFD4            call    sub_16912  ; XREF OUT: 0x00016912:sub_16912
  0001693E  6C016B6E          call    sub_16B6E  ; XREF OUT: 0x00016B6E:sub_16B6E
  00016942  6C016171          call    sub_16171  ; XREF OUT: 0x00016171:sub_16171
  00016946  3C34              mov     #3, T0
  00016948  6C01618D          call    sub_1618D  ; XREF OUT: 0x0001618D:sub_1618D
  0001694C  6C016C3E          call    sub_16C3E  ; XREF OUT: 0x00016C3E:sub_16C3E
  00016950  6C012E62          call    sub_12E62  ; XREF OUT: 0x00012E62:sub_12E62
  00016954  6C01619A          call    sub_1619A  ; XREF OUT: 0x0001619A:sub_1619A
  00016958  4E01              aadd    #1, SP
  0001695A  4804              ret
