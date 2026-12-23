; ============================================================================
; Function: sub_FFF6E406
; Address:  0xFFF6E406 - 0xFFF6E44C (size=70 bytes, chunks=1)
; Callers (9):
;   <- 0xFFF6DE16 (sub_FFF6DDEA) [Code_Near_Call]
;   <- 0xFFF6DE4A (sub_FFF6DE3F) [Code_Near_Jump]
;   <- 0xFFF6DE54 (sub_FFF6DE4D) [Code_Near_Jump]
;   <- 0xFFF6DE60 (sub_FFF6DE57) [Code_Near_Jump]
;   <- 0xFFF6DE6E (sub_FFF6DE67) [Code_Near_Jump]
;   <- 0xFFF6DE78 (sub_FFF6DE71) [Code_Near_Jump]
;   <- 0xFFF6DEA9 (sub_FFF6E395) [Code_Near_Call]
;   <- 0xFFF6DEE4 (sub_FFF6E395) [Code_Near_Call]
;   <- 0xFFF6E2AA (sub_FFF6E395) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF5FAC8 (sub_FFF5FAC8) [Code_Near_Call]
;   -> 0xFFF5CE63 (sub_FFF5CE63) [Code_Near_Jump]
; ============================================================================

sub_FFF6E406:
  ; XREF IN: 0xFFF6DE16(Code_Near_Call), 0xFFF6DE4A(Code_Near_Jump), 0xFFF6DE54(Code_Near_Jump), 0xFFF6DE60(Code_Near_Jump), 0xFFF6DE6E(Code_Near_Jump), 0xFFF6DE78(Code_Near_Jump), 0xFFF6DEA9(Code_Near_Call), 0xFFF6DEE4(Code_Near_Call), ... (+1)
  FFF6E406  6E67              pushm   r6-r7
  FFF6E408  FB327E260100      mov.l   #byte_1267E, r3  ; XREF OUT: 0x0001267E:byte_1267E
  FFF6E40E  5835              movu.b  [r3], r5
  FFF6E410  FB427F260100      mov.l   #byte_1267F, r4  ; XREF OUT: 0x0001267F:byte_1267F
  FFF6E416  6215              add     #1, r5
  FFF6E418  EF16              mov.l   r1, r6
  FFF6E41A  EF27              mov.l   r2, r7
  FFF6E41C  C335              mov.b   r5, [r3]
  FFF6E41E  F84401            mov.b   #1, [r4]
  FFF6E421  6101              cmp     #0, r1
  FFF6E423  2A06              bgt.b   loc_FFF6E429  ; XREF OUT: 0xFFF6E429:loc_FFF6E429
  FFF6E425  6621              mov.l   #2, r1
  FFF6E427  2E11              bra.b   loc_FFF6E438  ; XREF OUT: 0xFFF6E438:loc_FFF6E438
loc_FFF6E429:
  ; XREF IN: 0xFFF6E423(Code_Near_Jump), 0xFFF6E436(Code_Near_Jump)
  FFF6E429  6612              mov.l   #1, r2
  FFF6E42B  EF61              mov.l   r6, r1
  FFF6E42D  059B16FF          bsr.a   sub_FFF5FAC8  ; XREF OUT: 0xFFF5FAC8:sub_FFF5FAC8
  FFF6E431  6101              cmp     #0, r1
  FFF6E433  15                beq.s   loc_FFF6E438  ; XREF OUT: 0xFFF6E438:loc_FFF6E438
  FFF6E434  6101              cmp     #0, r1
  FFF6E436  28F3              bge.b   loc_FFF6E429  ; XREF OUT: 0xFFF6E429:loc_FFF6E429
loc_FFF6E438:
  ; XREF IN: 0xFFF6E427(Code_Near_Jump), 0xFFF6E433(Code_Near_Jump)
  FFF6E438  FB327E260100      mov.l   #byte_1267E, r3  ; XREF OUT: 0x0001267E:byte_1267E
  FFF6E43E  5835              movu.b  [r3], r5
  FFF6E440  5B72              movu.b  r7, r2
  FFF6E442  6015              sub     #1, r5
  FFF6E444  C335              mov.b   r5, [r3]
  FFF6E446  6F67              popm    r6-r7
  FFF6E448  041BEAFE          bra.a   sub_FFF5CE63  ; XREF OUT: 0xFFF5CE63:sub_FFF5CE63
