; ============================================================================
; Function: sub_FFF13887
; Address:  0xFFF13887 - 0xFFF138AF (size=40 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF13669 (sub_FFF13669) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF01F6E (sub_FFF01F6E) [Code_Near_Call]
;   -> 0xFFF01BDD (sub_FFF01BDD) [Code_Near_Jump]
; ============================================================================

sub_FFF13887:
  ; XREF IN: 0xFFF13669(Code_Near_Jump)
  FFF13887  6631              mov.l   #3, r1
  FFF13889  05E5E6FE          bsr.a   sub_FFF01F6E  ; XREF OUT: 0xFFF01F6E:sub_FFF01F6E
  FFF1388D  FB5E08C008        mov.l   #byte_8C008, r5  ; XREF OUT: 0x0008C008:byte_8C008
  FFF13892  F15820            bclr    #0, 20h[r5].b
  FFF13895  F15420            bset    #4, 20h[r5].b
  FFF13898  03                nop
  FFF13899  03                nop
  FFF1389A  03                nop
  FFF1389B  03                nop
  FFF1389C  03                nop
  FFF1389D  03                nop
  FFF1389E  03                nop
  FFF1389F  03                nop
  FFF138A0  03                nop
  FFF138A1  03                nop
  FFF138A2  F15020            bset    #0, 20h[r5].b
  FFF138A5  F15820            bclr    #0, 20h[r5].b
  FFF138A8  F15C20            bclr    #4, 20h[r5].b
  FFF138AB  0432E3FE          bra.a   sub_FFF01BDD  ; XREF OUT: 0xFFF01BDD:sub_FFF01BDD
