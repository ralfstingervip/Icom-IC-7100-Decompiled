; ============================================================================
; Function: sub_FFF2C26A
; Address:  0xFFF2C26A - 0xFFF2C291 (size=39 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF1FADF (sub_FFF1FA91) [Code_Near_Call]
;   <- 0xFFF2BF33 (sub_FFF2BEFF) [Code_Near_Call]
;   <- 0xFFF2E03F (sub_FFF37AED) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1D6DD (sub_FFF1D6DD) [Code_Near_Call]
; ============================================================================

sub_FFF2C26A:
  ; XREF IN: 0xFFF1FADF(Code_Near_Call), 0xFFF2BF33(Code_Near_Call), 0xFFF2E03F(Code_Near_Call)
  FFF2C26A  7EA6              push.l  r6
  FFF2C26C  5B11              movu.b  r1, r1
  FFF2C26E  6606              mov.l   #0, r6
  FFF2C270  75518E            cmp     #-72h, r1
  FFF2C273  16                beq.s   loc_FFF2C279  ; XREF OUT: 0xFFF2C279:loc_FFF2C279
  FFF2C274  75518D            cmp     #-73h, r1
  FFF2C277  2115              bne.b   loc_FFF2C28C  ; XREF OUT: 0xFFF2C28C:loc_FFF2C28C
loc_FFF2C279:
  ; XREF IN: 0xFFF2C273(Code_Near_Jump)
  FFF2C279  056414FF          bsr.a   sub_FFF1D6DD  ; XREF OUT: 0xFFF1D6DD:sub_FFF1D6DD
  FFF2C27D  6151              cmp     #5, r1
  FFF2C27F  210D              bne.b   loc_FFF2C28C  ; XREF OUT: 0xFFF2C28C:loc_FFF2C28C
  FFF2C281  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF2C287  F457              btst    #7, [r5].b
  FFF2C289  13                beq.s   loc_FFF2C28C  ; XREF OUT: 0xFFF2C28C:loc_FFF2C28C
  FFF2C28A  6616              mov.l   #1, r6
loc_FFF2C28C:
  ; XREF IN: 0xFFF2C277(Code_Near_Jump), 0xFFF2C27F(Code_Near_Jump), 0xFFF2C289(Code_Near_Jump)
  FFF2C28C  EF61              mov.l   r6, r1
  FFF2C28E  3F6601            rtsd    #4, r6-r6
