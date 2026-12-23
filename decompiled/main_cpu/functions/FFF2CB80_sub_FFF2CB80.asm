; ============================================================================
; Function: sub_FFF2CB80
; Address:  0xFFF2CB80 - 0xFFF2CBB1 (size=49 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2BDD1 (sub_FFF2BC7E) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF395DA (sub_FFF395DA) [Code_Near_Call]
;   -> 0xFFF1A958 (sub_FFF1A958) [Code_Near_Call]
; ============================================================================

sub_FFF2CB80:
  ; XREF IN: 0xFFF2BDD1(Code_Near_Call)
  FFF2CB80  6E69              pushm   r6-r9
  FFF2CB82  FB9252B10000      mov.l   #byte_B152, r9  ; XREF OUT: 0x0000B152:byte_B152
  FFF2CB88  EF18              mov.l   r1, r8
  FFF2CB8A  EF91              mov.l   r9, r1
  FFF2CB8C  054ECA00          bsr.a   sub_FFF395DA  ; XREF OUT: 0xFFF395DA:sub_FFF395DA
  FFF2CB90  EF96              mov.l   r9, r6
  FFF2CB92  6677              mov.l   #7, r7
loc_FFF2CB94:
  ; XREF IN: 0xFFF2CB9F(Code_Near_Jump)
  FFF2CB94  5861              movu.b  [r6], r1
  FFF2CB96  05C2DDFE          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF2CB9A  FD2061            mov.b   r1, [r6+]
  FFF2CB9D  6017              sub     #1, r7
  FFF2CB9F  21F5              bne.b   loc_FFF2CB94  ; XREF OUT: 0xFFF2CB94:loc_FFF2CB94
  FFF2CBA1  5F88              movu.w  r8, r8
  FFF2CBA3  75587E            cmp     #7Eh, r8 ; '~'
  FFF2CBA6  18                bne.s   loc_FFF2CBAE  ; XREF OUT: 0xFFF2CBAE:loc_FFF2CBAE
  FFF2CBA7  F9940600          mov.b   #0, 6[r9]
  FFF2CBAB  3F6904            rtsd    #10h, r6-r9
loc_FFF2CBAE:
  ; XREF IN: 0xFFF2CBA6(Code_Near_Jump)
  FFF2CBAE  3F6904            rtsd    #10h, r6-r9
