; ============================================================================
; Function: sub_FFF43463
; Address:  0xFFF43463 - 0xFFF43483 (size=32 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF3CAB5 (sub_FFF3CAA2) [Code_Near_Jump]
;   <- 0xFFF3F53E (sub_FFF3F511) [Code_Near_Call]
;   <- 0xFFF432CC (sub_FFF43283) [Code_Near_Call]
;   <- 0xFFF433C6 (sub_FFF43325) [Code_Near_Call]
;   <- 0xFFF43417 (sub_FFF43325) [Code_Near_Call]
;   <- 0xFFF43460 (sub_FFF4341F) [Code_Near_Jump]
; Callees (3):
;   -> 0xFFF1871B (sub_FFF1871B) [Code_Near_Call]
;   -> 0xFFF34ED3 (sub_FFF34ED3) [Code_Near_Call]
;   -> 0xFFF34F20 (sub_FFF34F20) [Code_Near_Jump]
; ============================================================================

sub_FFF43463:
  ; XREF IN: 0xFFF3CAB5(Code_Near_Jump), 0xFFF3F53E(Code_Near_Call), 0xFFF432CC(Code_Near_Call), 0xFFF433C6(Code_Near_Call), 0xFFF43417(Code_Near_Call), 0xFFF43460(Code_Near_Jump)
  FFF43463  FB42B7D50000      mov.l   #byte_D5B7, r4  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF43469  5845              movu.b  [r4], r5
  FFF4346B  6115              cmp     #1, r5
  FFF4346D  2012              beq.b   loc_FFF4347F  ; XREF OUT: 0xFFF4347F:loc_FFF4347F
  FFF4346F  05AC52FD          bsr.a   sub_FFF1871B  ; XREF OUT: 0xFFF1871B:sub_FFF1871B
  FFF43473  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF43479  F056              bset    #6, [r5].b
  FFF4347B  05581AFF          bsr.a   sub_FFF34ED3  ; XREF OUT: 0xFFF34ED3:sub_FFF34ED3
loc_FFF4347F:
  ; XREF IN: 0xFFF4346D(Code_Near_Jump)
  FFF4347F  04A11AFF          bra.a   sub_FFF34F20  ; XREF OUT: 0xFFF34F20:sub_FFF34F20
