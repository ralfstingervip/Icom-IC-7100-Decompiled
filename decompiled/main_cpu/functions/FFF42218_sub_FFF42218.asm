; ============================================================================
; Function: sub_FFF42218
; Address:  0xFFF42218 - 0xFFF4224B (size=51 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF41230 (sub_FFF411F8) [Code_Near_Call]
;   <- 0xFFF412FE (sub_FFF411F8) [Code_Near_Call]
; ============================================================================

sub_FFF42218:
  ; XREF IN: 0xFFF41230(Code_Near_Call), 0xFFF412FE(Code_Near_Call)
  FFF42218  FB22B3C20000      mov.l   #byte_C2B3, r2  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF4221E  59245C            movu.b  5Ch[r2], r4
  FFF42221  5B15              movu.b  r1, r5
  FFF42223  FB3E03C008        mov.l   #byte_8C003, r3  ; XREF OUT: 0x0008C003:byte_8C003
  FFF42228  6114              cmp     #1, r4
  FFF4222A  16                beq.s   loc_FFF42230  ; XREF OUT: 0xFFF42230:loc_FFF42230
  FFF4222B  6124              cmp     #2, r4
  FFF4222D  11                beq.s   loc_FFF42236  ; XREF OUT: 0xFFF42236:loc_FFF42236
  FFF4222E  2E14              bra.b   loc_FFF42242  ; XREF OUT: 0xFFF42242:loc_FFF42242
loc_FFF42230:
  ; XREF IN: 0xFFF4222A(Code_Near_Jump)
  FFF42230  75551B            cmp     #1Bh, r5
  FFF42233  2B0F              ble.b   loc_FFF42242  ; XREF OUT: 0xFFF42242:loc_FFF42242
  FFF42235  0E                bra.s   loc_FFF4223B  ; XREF OUT: 0xFFF4223B:loc_FFF4223B
loc_FFF42236:
  ; XREF IN: 0xFFF4222D(Code_Near_Jump)
  FFF42236  755516            cmp     #16h, r5
  FFF42239  2B09              ble.b   loc_FFF42242  ; XREF OUT: 0xFFF42242:loc_FFF42242
loc_FFF4223B:
  ; XREF IN: 0xFFF42235(Code_Near_Jump)
  FFF4223B  F53640            btst    #6, 40h[r3].b
  FFF4223E  FCDB52            scgeu.l r5
  FFF42241  0F                bra.s   loc_FFF42248  ; XREF OUT: 0xFFF42248:loc_FFF42248
loc_FFF42242:
  ; XREF IN: 0xFFF4222E(Code_Near_Jump), 0xFFF42233(Code_Near_Jump), 0xFFF42239(Code_Near_Jump)
  FFF42242  F53540            btst    #5, 40h[r3].b
  FFF42245  FCDB52            scgeu.l r5
loc_FFF42248:
  ; XREF IN: 0xFFF42241(Code_Near_Jump)
  FFF42248  EF51              mov.l   r5, r1
  FFF4224A  02                rts
