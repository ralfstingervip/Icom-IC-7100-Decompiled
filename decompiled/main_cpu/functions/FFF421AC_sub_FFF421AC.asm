; ============================================================================
; Function: sub_FFF421AC
; Address:  0xFFF421AC - 0xFFF421E2 (size=54 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF4124E (sub_FFF411F8) [Code_Near_Call]
;   <- 0xFFF4126D (sub_FFF411F8) [Code_Near_Call]
;   <- 0xFFF4186C (sub_FFF4184B) [Code_Near_Call]
;   <- 0xFFF41875 (sub_FFF4184B) [Code_Near_Call]
; ============================================================================

sub_FFF421AC:
  ; XREF IN: 0xFFF4124E(Code_Near_Call), 0xFFF4126D(Code_Near_Call), 0xFFF4186C(Code_Near_Call), 0xFFF41875(Code_Near_Call)
  FFF421AC  FB22B3C20000      mov.l   #byte_C2B3, r2  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF421B2  59245C            movu.b  5Ch[r2], r4
  FFF421B5  5B15              movu.b  r1, r5
  FFF421B7  FB329C070000      mov.l   #byte_79C, r3  ; XREF OUT: 0x0000079C:byte_79C
  FFF421BD  6114              cmp     #1, r4
  FFF421BF  16                beq.s   loc_FFF421C5  ; XREF OUT: 0xFFF421C5:loc_FFF421C5
  FFF421C0  6124              cmp     #2, r4
  FFF421C2  11                beq.s   loc_FFF421CB  ; XREF OUT: 0xFFF421CB:loc_FFF421CB
  FFF421C3  2E13              bra.b   loc_FFF421D6  ; XREF OUT: 0xFFF421D6:loc_FFF421D6
loc_FFF421C5:
  ; XREF IN: 0xFFF421BF(Code_Near_Jump)
  FFF421C5  75551B            cmp     #1Bh, r5
  FFF421C8  2B0E              ble.b   loc_FFF421D6  ; XREF OUT: 0xFFF421D6:loc_FFF421D6
  FFF421CA  0E                bra.s   loc_FFF421D0  ; XREF OUT: 0xFFF421D0:loc_FFF421D0
loc_FFF421CB:
  ; XREF IN: 0xFFF421C2(Code_Near_Jump)
  FFF421CB  755516            cmp     #16h, r5
  FFF421CE  2B08              ble.b   loc_FFF421D6  ; XREF OUT: 0xFFF421D6:loc_FFF421D6
loc_FFF421D0:
  ; XREF IN: 0xFFF421CA(Code_Near_Jump)
  FFF421D0  F431              btst    #1, [r3].b
  FFF421D2  FCDB12            scgeu.l r1
  FFF421D5  0E                bra.s   loc_FFF421DB  ; XREF OUT: 0xFFF421DB:loc_FFF421DB
loc_FFF421D6:
  ; XREF IN: 0xFFF421C3(Code_Near_Jump), 0xFFF421C8(Code_Near_Jump), 0xFFF421CE(Code_Near_Jump)
  FFF421D6  F430              btst    #0, [r3].b
  FFF421D8  FCDB12            scgeu.l r1
loc_FFF421DB:
  ; XREF IN: 0xFFF421D5(Code_Near_Jump)
  FFF421DB  FD74D101          xor     #1, r1
  FFF421DF  5B11              movu.b  r1, r1
  FFF421E1  02                rts
