; ============================================================================
; Function: sub_FFF50F09
; Address:  0xFFF50F09 - 0xFFF50F43 (size=58 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF38982 (sub_FFF3897E) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF58D4D (sub_FFF58D4D) [Code_Near_Call]
;   -> 0xFFF58C82 (sub_FFF58C82) [Code_Near_Call]
;   -> 0xFFF58C9A (sub_FFF58C9A) [Code_Near_Call]
;   -> 0xFFF51D49 (sub_FFF51D49) [Code_Near_Call]
; ============================================================================

sub_FFF50F09:
  ; XREF IN: 0xFFF38982(Code_Near_Call)
  FFF50F09  6E67              pushm   r6-r7
  FFF50F0B  FB32C40C0000      mov.l   #byte_CC4, r3  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF50F11  B83C              movu.w  2[r3], r4
  FFF50F13  6626              mov.l   #2, r6
  FFF50F15  06C93402          add     4[r3].uw, r4
  FFF50F19  5F47              movu.w  r4, r7
  FFF50F1B  EF71              mov.l   r7, r1
  FFF50F1D  05307E00          bsr.a   sub_FFF58D4D  ; XREF OUT: 0xFFF58D4D:sub_FFF58D4D
  FFF50F21  6101              cmp     #0, r1
  FFF50F23  201B              beq.b   loc_FFF50F3E  ; XREF OUT: 0xFFF50F3E:loc_FFF50F3E
  FFF50F25  EF71              mov.l   r7, r1
  FFF50F27  055B7D00          bsr.a   sub_FFF58C82  ; XREF OUT: 0xFFF58C82:sub_FFF58C82
  FFF50F2B  6101              cmp     #0, r1
  FFF50F2D  1C                bne.s   loc_FFF50F31  ; XREF OUT: 0xFFF50F31:loc_FFF50F31
  FFF50F2E  6611              mov.l   #1, r1
  FFF50F30  0B                bra.s   loc_FFF50F33  ; XREF OUT: 0xFFF50F33:loc_FFF50F33
loc_FFF50F31:
  ; XREF IN: 0xFFF50F2D(Code_Near_Jump)
  FFF50F31  6601              mov.l   #0, r1
loc_FFF50F33:
  ; XREF IN: 0xFFF50F30(Code_Near_Jump)
  FFF50F33  EF72              mov.l   r7, r2
  FFF50F35  05657D00          bsr.a   sub_FFF58C9A  ; XREF OUT: 0xFFF58C9A:sub_FFF58C9A
  FFF50F39  39100E            bsr.w   sub_FFF51D49  ; XREF OUT: 0xFFF51D49:sub_FFF51D49
  FFF50F3C  6616              mov.l   #1, r6
loc_FFF50F3E:
  ; XREF IN: 0xFFF50F23(Code_Near_Jump)
  FFF50F3E  EF61              mov.l   r6, r1
  FFF50F40  3F6702            rtsd    #8, r6-r7
