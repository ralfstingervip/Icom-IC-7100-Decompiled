; ============================================================================
; Function: sub_2400E
; Address:  0x0002400E - 0x00024034 (size=38 bytes, chunks=1)
; Callers (3):
;   <- 0x00028394 (sub_28383) [Code_Near_Call]
;   <- 0x0002947A (sub_29413) [Code_Near_Call]
;   <- 0x00029DB2 (sub_29D9B) [Code_Near_Call]
; ============================================================================

sub_2400E:
  ; XREF IN: 0x00028394(Code_Near_Call), 0x0002947A(Code_Near_Call), 0x00029DB2(Code_Near_Call)
  0002400E  4EFF              aadd    #-1, SP
  00024010  2242              mov     T0, AC2
  00024012  2201              mov     AC0, AC1
  00024014  2C21              xor     AC2, AC1
  00024016  3222              abs     AC2
  00024018  3200              abs     AC0
  0002401A  C200              mov     AC2, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  0002401C  130420            || cmp AC0 < AC2, TC1
  0002401F  66E4              bcc     loc_2402E, TC1  ; XREF OUT: 0x0002402E:loc_2402E
  00024021  4C0F              rpt     #0Fh
  00024023  DE0003            subc    IER0, AC0  ; XREF OUT: 0x00000000:MMR_IER0
  00024026  3400              neg     AC0
  00024028  9EA1              xccpart AC1 < #0
  0002402A  4E01              aadd    #1, SP
  0002402C  4804              ret
loc_2402E:
  ; XREF IN: 0x0002401F(Code_Near_Jump)
  0002402E  3C00              mov     #0, AC0
  00024030  4E01              aadd    #1, SP
  00024032  4804              ret
