; ============================================================================
; Function: sub_FFF2433E
; Address:  0xFFF2433E - 0xFFF24386 (size=72 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28CEB (sub_FFF28C7C) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF2103B (sub_FFF2103B) [Code_Near_Call]
;   -> 0xFFF21A70 (sub_FFF21A70) [Code_Near_Jump]
; ============================================================================

sub_FFF2433E:
  ; XREF IN: 0xFFF28CEB(Code_Near_Call)
  FFF2433E  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF24344  F452              btst    #2, [r5].b
  FFF24346  210C              bne.b   loc_FFF24352  ; XREF OUT: 0xFFF24352:loc_FFF24352
  FFF24348  FB523FAA0000      mov.l   #byte_AA3F, r5  ; XREF OUT: 0x0000AA3F:byte_AA3F
  FFF2434E  F455              btst    #5, [r5].b
  FFF24350  2135              bne.b   loc_FFF24385  ; XREF OUT: 0xFFF24385:loc_FFF24385
loc_FFF24352:
  ; XREF IN: 0xFFF24346(Code_Near_Jump)
  FFF24352  39E9CC            bsr.w   sub_FFF2103B  ; XREF OUT: 0xFFF2103B:sub_FFF2103B
  FFF24355  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF2435B  F450              btst    #0, [r5].b
  FFF2435D  FCDB42            scgeu.l r4
  FFF24360  F456              btst    #6, [r5].b
  FFF24362  FCDB52            scgeu.l r5
  FFF24365  EF53              mov.l   r5, r3
  FFF24367  6101              cmp     #0, r1
  FFF24369  10                beq.s   loc_FFF24371  ; XREF OUT: 0xFFF24371:loc_FFF24371
  FFF2436A  FC3734            xor     r3, r4
  FFF2436D  2115              bne.b   loc_FFF24382  ; XREF OUT: 0xFFF24382:loc_FFF24382
  FFF2436F  2E16              bra.b   loc_FFF24385  ; XREF OUT: 0xFFF24385:loc_FFF24385
loc_FFF24371:
  ; XREF IN: 0xFFF24369(Code_Near_Jump)
  FFF24371  FB52B6B50000      mov.l   #byte_B5B6, r5  ; XREF OUT: 0x0000B5B6:byte_B5B6
  FFF24377  F456              btst    #6, [r5].b
  FFF24379  FCDB52            scgeu.l r5
  FFF2437C  5745              or      r4, r5
  FFF2437E  FC3735            xor     r3, r5
  FFF24381  14                beq.s   loc_FFF24385  ; XREF OUT: 0xFFF24385:loc_FFF24385
loc_FFF24382:
  ; XREF IN: 0xFFF2436D(Code_Near_Jump)
  FFF24382  38EED6            bra.w   sub_FFF21A70  ; XREF OUT: 0xFFF21A70:sub_FFF21A70
loc_FFF24385:
  ; XREF IN: 0xFFF24350(Code_Near_Jump), 0xFFF2436F(Code_Near_Jump), 0xFFF24381(Code_Near_Jump)
  FFF24385  02                rts
