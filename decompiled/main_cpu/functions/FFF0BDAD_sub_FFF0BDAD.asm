; ============================================================================
; Function: sub_FFF0BDAD
; Address:  0xFFF0BDAD - 0xFFF0BDC3 (size=22 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0BD56 (sub_FFF0BBF7) [Code_Near_Call]
;   <- 0xFFF0BDCE (sub_FFF0BDC3) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF238F8 (sub_FFF238F8) [Code_Near_Call]
;   -> 0xFFF22661 (sub_FFF22661) [Code_Near_Call]
;   -> 0xFFF226EA (sub_FFF226EA) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
;   -> 0xFFF11097 (sub_FFF11097) [Code_Near_Jump]
; ============================================================================

sub_FFF0BDAD:
  ; XREF IN: 0xFFF0BD56(Code_Near_Call), 0xFFF0BDCE(Code_Near_Call)
  FFF0BDAD  054B7B01          bsr.a   sub_FFF238F8  ; XREF OUT: 0xFFF238F8:sub_FFF238F8
  FFF0BDB1  05B06801          bsr.a   sub_FFF22661  ; XREF OUT: 0xFFF22661:sub_FFF22661
  FFF0BDB5  05356901          bsr.a   sub_FFF226EA  ; XREF OUT: 0xFFF226EA:sub_FFF226EA
  FFF0BDB9  0525B602          bsr.a   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
  FFF0BDBD  6601              mov.l   #0, r1
  FFF0BDBF  04D85200          bra.a   sub_FFF11097  ; XREF OUT: 0xFFF11097:sub_FFF11097
