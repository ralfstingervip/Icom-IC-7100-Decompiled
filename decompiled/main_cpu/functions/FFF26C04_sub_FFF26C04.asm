; ============================================================================
; Function: sub_FFF26C04
; Address:  0xFFF26C04 - 0xFFF26C27 (size=35 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF26C7B (sub_FFF26C59) [Code_Near_Jump]
;   <- 0xFFF26C88 (sub_FFF26C7D) [Code_Near_Jump]
;   <- 0xFFF26CE2 (sub_FFF26C8B) [Code_Near_Call]
;   <- 0xFFF26D23 (sub_FFF26CE8) [Code_Near_Call]
;   <- 0xFFF26D64 (sub_FFF26D29) [Code_Near_Call]
;   <- 0xFFF26DAD (sub_FFF26D6A) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF26BB9 (sub_FFF26BB9) [Code_Near_Call]
; ============================================================================

sub_FFF26C04:
  ; XREF IN: 0xFFF26C7B(Code_Near_Jump), 0xFFF26C88(Code_Near_Jump), 0xFFF26CE2(Code_Near_Call), 0xFFF26D23(Code_Near_Call), 0xFFF26D64(Code_Near_Call), 0xFFF26DAD(Code_Near_Call)
  FFF26C04  FB42F0B10000      mov.l   #byte_B1F0, r4  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF26C0A  F944C601          mov.b   #1, 0C6h[r4]
  FFF26C0E  6040              sub     #4, sp
  FFF26C10  EC15              mov.l   [r1], r5
  FFF26C12  C11010            mov.b   10h[r1], 4+var_4[sp]
  FFF26C15  B314              movu.b  0Ch[r1], r4
  FFF26C17  5853              movu.b  [r5], r3
  FFF26C19  FB12B7B20000      mov.l   #byte_B2B7, r1  ; XREF OUT: 0x0000B2B7:byte_B2B7
  FFF26C1F  75423C            mov.l   #3Ch, r2 ; '<'
  FFF26C22  3997FF            bsr.w   sub_FFF26BB9  ; XREF OUT: 0xFFF26BB9:sub_FFF26BB9
  FFF26C25  6701              rtsd    #1
