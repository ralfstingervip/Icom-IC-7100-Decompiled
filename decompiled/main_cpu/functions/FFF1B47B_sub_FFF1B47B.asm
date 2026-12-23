; ============================================================================
; Function: sub_FFF1B47B
; Address:  0xFFF1B47B - 0xFFF1B4B4 (size=57 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF37052 (sub_FFF36FF1) [Code_Near_Call]
;   <- 0xFFF37088 (sub_FFF36FF1) [Code_Near_Call]
;   <- 0xFFF370A2 (sub_FFF36FF1) [Code_Near_Call]
; ============================================================================

sub_FFF1B47B:
  ; XREF IN: 0xFFF37052(Code_Near_Call), 0xFFF37088(Code_Near_Call), 0xFFF370A2(Code_Near_Call)
  FFF1B47B  5B4F              movu.b  r4, r15
  FFF1B47D  EF24              mov.l   r2, r4
  FFF1B47F  EF35              mov.l   r3, r5
  FFF1B481  B102              movu.b  arg_0[sp], r2
  FFF1B483  5813              movu.b  [r1], r3
  FFF1B485  610F              cmp     #0, r15
  FFF1B487  2017              beq.b   loc_FFF1B49E  ; XREF OUT: 0xFFF1B49E:loc_FFF1B49E
  FFF1B489  5B55              movu.b  r5, r5
  FFF1B48B  4753              cmp     r5, r3
  FFF1B48D  2806              bge.b   loc_FFF1B493  ; XREF OUT: 0xFFF1B493:loc_FFF1B493
  FFF1B48F  6213              add     #1, r3
  FFF1B491  2E15              bra.b   loc_FFF1B4A6  ; XREF OUT: 0xFFF1B4A6:loc_FFF1B4A6
loc_FFF1B493:
  ; XREF IN: 0xFFF1B48D(Code_Near_Jump)
  FFF1B493  6102              cmp     #0, r2
  FFF1B495  15                beq.s   loc_FFF1B49A  ; XREF OUT: 0xFFF1B49A:loc_FFF1B49A
  FFF1B496  C314              mov.b   r4, [r1]
  FFF1B498  2E19              bra.b   loc_FFF1B4B1  ; XREF OUT: 0xFFF1B4B1:loc_FFF1B4B1
loc_FFF1B49A:
  ; XREF IN: 0xFFF1B495(Code_Near_Jump)
  FFF1B49A  660F              mov.l   #0, r15
  FFF1B49C  2E15              bra.b   loc_FFF1B4B1  ; XREF OUT: 0xFFF1B4B1:loc_FFF1B4B1
loc_FFF1B49E:
  ; XREF IN: 0xFFF1B487(Code_Near_Jump)
  FFF1B49E  5B44              movu.b  r4, r4
  FFF1B4A0  4743              cmp     r4, r3
  FFF1B4A2  2B07              ble.b   loc_FFF1B4A9  ; XREF OUT: 0xFFF1B4A9:loc_FFF1B4A9
  FFF1B4A4  6013              sub     #1, r3
loc_FFF1B4A6:
  ; XREF IN: 0xFFF1B491(Code_Near_Jump)
  FFF1B4A6  C313              mov.b   r3, [r1]
  FFF1B4A8  09                bra.s   loc_FFF1B4B1  ; XREF OUT: 0xFFF1B4B1:loc_FFF1B4B1
loc_FFF1B4A9:
  ; XREF IN: 0xFFF1B4A2(Code_Near_Jump)
  FFF1B4A9  6102              cmp     #0, r2
  FFF1B4AB  14                beq.s   loc_FFF1B4AF  ; XREF OUT: 0xFFF1B4AF:loc_FFF1B4AF
  FFF1B4AC  C315              mov.b   r5, [r1]
  FFF1B4AE  0B                bra.s   loc_FFF1B4B1  ; XREF OUT: 0xFFF1B4B1:loc_FFF1B4B1
loc_FFF1B4AF:
  ; XREF IN: 0xFFF1B4AB(Code_Near_Jump)
  FFF1B4AF  661F              mov.l   #1, r15
loc_FFF1B4B1:
  ; XREF IN: 0xFFF1B498(Code_Near_Jump), 0xFFF1B49C(Code_Near_Jump), 0xFFF1B4A8(Code_Near_Jump), 0xFFF1B4AE(Code_Near_Jump)
  FFF1B4B1  EFF1              mov.l   r15, r1
  FFF1B4B3  02                rts
