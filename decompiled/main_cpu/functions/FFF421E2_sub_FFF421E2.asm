; ============================================================================
; Function: sub_FFF421E2
; Address:  0xFFF421E2 - 0xFFF42218 (size=54 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF412E3 (sub_FFF411F8) [Code_Near_Call]
;   <- 0xFFF4187F (sub_FFF4184B) [Code_Near_Call]
; ============================================================================

sub_FFF421E2:
  ; XREF IN: 0xFFF412E3(Code_Near_Call), 0xFFF4187F(Code_Near_Call)
  FFF421E2  FD74D201          xor     #1, r2
  FFF421E6  5B15              movu.b  r1, r5
  FFF421E8  EF21              mov.l   r2, r1
  FFF421EA  FB22B3C20000      mov.l   #byte_C2B3, r2  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF421F0  59235C            movu.b  5Ch[r2], r3
  FFF421F3  FB428C070000      mov.l   #byte_78C, r4  ; XREF OUT: 0x0000078C:byte_78C
  FFF421F9  6113              cmp     #1, r3
  FFF421FB  16                beq.s   loc_FFF42201  ; XREF OUT: 0xFFF42201:loc_FFF42201
  FFF421FC  6123              cmp     #2, r3
  FFF421FE  11                beq.s   loc_FFF42207  ; XREF OUT: 0xFFF42207:loc_FFF42207
  FFF421FF  2E13              bra.b   loc_FFF42212  ; XREF OUT: 0xFFF42212:loc_FFF42212
loc_FFF42201:
  ; XREF IN: 0xFFF421FB(Code_Near_Jump)
  FFF42201  75551B            cmp     #1Bh, r5
  FFF42204  2B0E              ble.b   loc_FFF42212  ; XREF OUT: 0xFFF42212:loc_FFF42212
  FFF42206  0E                bra.s   loc_FFF4220C  ; XREF OUT: 0xFFF4220C:loc_FFF4220C
loc_FFF42207:
  ; XREF IN: 0xFFF421FE(Code_Near_Jump)
  FFF42207  755516            cmp     #16h, r5
  FFF4220A  2B08              ble.b   loc_FFF42212  ; XREF OUT: 0xFFF42212:loc_FFF42212
loc_FFF4220C:
  ; XREF IN: 0xFFF42206(Code_Near_Jump)
  FFF4220C  7C01              btst    #0, r1
  FFF4220E  FCE442            bmgeu   #1, [r4].b
  FFF42211  02                rts
loc_FFF42212:
  ; XREF IN: 0xFFF421FF(Code_Near_Jump), 0xFFF42204(Code_Near_Jump), 0xFFF4220A(Code_Near_Jump)
  FFF42212  7C01              btst    #0, r1
  FFF42214  FCE042            bmgeu   #0, [r4].b
  FFF42217  02                rts
