; ============================================================================
; Function: sub_FFF2BE7B
; Address:  0xFFF2BE7B - 0xFFF2BEA3 (size=40 bytes, chunks=1)
; Callers (19):
;   <- 0xFFF10FB6 (sub_FFF10FAE) [Code_Near_Call]
;   <- 0xFFF269AB (sub_FFF26956) [Code_Near_Call]
;   <- 0xFFF269CD (sub_FFF26956) [Code_Near_Call]
;   <- 0xFFF26A0C (sub_FFF26956) [Code_Near_Call]
;   <- 0xFFF28960 (sub_FFF288CC) [Code_Near_Call]
;   <- 0xFFF30733 (sub_FFF306E7) [Code_Near_Call]
;   <- 0xFFF31575 (sub_FFF312EB) [Code_Near_Call]
;   <- 0xFFF316B2 (sub_FFF316AD) [Code_Near_Call]
;   <- 0xFFF3186B (sub_FFF3185E) [Code_Near_Call]
;   <- 0xFFF318A1 (sub_FFF31894) [Code_Near_Call]
;   <- 0xFFF318D5 (sub_FFF318D0) [Code_Near_Call]
;   <- 0xFFF319F3 (sub_FFF31981) [Code_Near_Call]
;   <- 0xFFF31A60 (sub_FFF31A43) [Code_Near_Call]
;   <- 0xFFF31D13 (sub_FFF31CBC) [Code_Near_Call]
;   <- 0xFFF32826 (sub_FFF327DB) [Code_Near_Call]
;   <- 0xFFF33D2E (sub_FFF33C9F) [Code_Near_Call]
;   <- 0xFFF33FC2 (sub_FFF33F63) [Code_Near_Call]
;   <- 0xFFF33FF8 (sub_FFF33F63) [Code_Near_Call]
;   <- 0xFFF37D2A (sub_FFF37CA1) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF2BE69 (sub_FFF2BE69) [Code_Near_Jump]
; ============================================================================

sub_FFF2BE7B:
  ; XREF IN: 0xFFF10FB6(Code_Near_Call), 0xFFF269AB(Code_Near_Call), 0xFFF269CD(Code_Near_Call), 0xFFF26A0C(Code_Near_Call), 0xFFF28960(Code_Near_Call), 0xFFF30733(Code_Near_Call), 0xFFF31575(Code_Near_Call), 0xFFF316B2(Code_Near_Call), ... (+11)
  FFF2BE7B  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2BE81  B94D              movu.w  0Ah[r4], r5
  FFF2BE83  755526            cmp     #26h, r5 ; '&'
  FFF2BE86  2112              bne.b   loc_FFF2BE98  ; XREF OUT: 0xFFF2BE98:loc_FFF2BE98
  FFF2BE88  FB421E340000      mov.l   #byte_341E, r4  ; XREF OUT: 0x0000341E:byte_341E
  FFF2BE8E  5C45              movu.w  [r4], r5
  FFF2BE90  755579            cmp     #79h, r5 ; 'y'
  FFF2BE93  17                beq.s   loc_FFF2BE9A  ; XREF OUT: 0xFFF2BE9A:loc_FFF2BE9A
  FFF2BE94  75557A            cmp     #7Ah, r5 ; 'z'
  FFF2BE97  13                beq.s   loc_FFF2BE9A  ; XREF OUT: 0xFFF2BE9A:loc_FFF2BE9A
loc_FFF2BE98:
  ; XREF IN: 0xFFF2BE86(Code_Near_Jump)
  FFF2BE98  2ED1              bra.b   sub_FFF2BE69  ; XREF OUT: 0xFFF2BE69:sub_FFF2BE69
loc_FFF2BE9A:
  ; XREF IN: 0xFFF2BE93(Code_Near_Jump), 0xFFF2BE97(Code_Near_Jump)
  FFF2BE9A  FB4252B10000      mov.l   #byte_B152, r4  ; XREF OUT: 0x0000B152:byte_B152
  FFF2BEA0  5841              movu.b  [r4], r1
  FFF2BEA2  02                rts
