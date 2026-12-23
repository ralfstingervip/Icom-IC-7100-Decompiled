; ============================================================================
; Function: sub_FFF4DAC9
; Address:  0xFFF4DAC9 - 0xFFF4DADD (size=20 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF4CB50 (sub_FFF4CB2B) [Code_Near_Call]
;   <- 0xFFF4CBE4 (sub_FFF4CB7D) [Code_Near_Call]
;   <- 0xFFF4CBFE (sub_FFF4CBF0) [Code_Near_Call]
;   <- 0xFFF4D82E (sub_FFF4D82A) [Code_Near_Jump]
;   <- 0xFFF4D835 (sub_FFF4D831) [Code_Near_Jump]
;   <- 0xFFF4DBAA (sub_FFF4DB72) [Code_Near_Call]
;   <- 0xFFF4DBEB (sub_FFF4DBB2) [Code_Near_Call]
; ============================================================================

sub_FFF4DAC9:
  ; XREF IN: 0xFFF4CB50(Code_Near_Call), 0xFFF4CBE4(Code_Near_Call), 0xFFF4CBFE(Code_Near_Call), 0xFFF4D82E(Code_Near_Jump), 0xFFF4D835(Code_Near_Jump), 0xFFF4DBAA(Code_Near_Call), 0xFFF4DBEB(Code_Near_Call)
  FFF4DAC9  FB52D6E60000      mov.l   #byte_E6D6, r5  ; XREF OUT: 0x0000E6D6:byte_E6D6
  FFF4DACF  FB42D9E90000      mov.l   #byte_E9D9, r4  ; XREF OUT: 0x0000E9D9:byte_E9D9
  FFF4DAD5  F84400            mov.b   #0, [r4]
  FFF4DAD8  C351              mov.b   r1, [r5]
  FFF4DADA  805A              mov.b   r2, 1[r5]
  FFF4DADC  02                rts
