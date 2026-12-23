; ============================================================================
; Function: sub_FFF5F525
; Address:  0xFFF5F525 - 0xFFF5F54E (size=41 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF5E2C9 (sub_FFF5E2C9) [Code_Near_Jump]
;   <- 0xFFF5F71E (sub_FFF5F6C0) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF5D642 (sub_FFF5D642) [Code_Near_Call]
;   -> 0xFFF6153E (sub_FFF6153E) [Code_Near_Call]
;   -> 0xFFF5CF5E (sub_FFF5CF5E) [Code_Near_Call]
; ============================================================================

sub_FFF5F525:
  ; XREF IN: 0xFFF5E2C9(Code_Near_Jump), 0xFFF5F71E(Code_Near_Call)
  FFF5F525  7EA6              push.l  r6
  FFF5F527  7100CC            add     #-34h, sp, sp
  FFF5F52A  EF16              mov.l   r1, r6
  FFF5F52C  EF02              mov.l   sp, r2
  FFF5F52E  3914E1            bsr.w   sub_FFF5D642  ; XREF OUT: 0xFFF5D642:sub_FFF5D642
  FFF5F531  3E0900            mov.l   #0, 34h+var_10[sp]
  FFF5F534  EF02              mov.l   sp, r2
  FFF5F536  EF61              mov.l   r6, r1
  FFF5F538  390620            bsr.w   sub_FFF6153E  ; XREF OUT: 0xFFF6153E:sub_FFF6153E
  FFF5F53B  754246            mov.l   #46h, r2 ; 'F'
  FFF5F53E  3920DA            bsr.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
  FFF5F541  6101              cmp     #0, r1
  FFF5F543  10                beq.s   loc_FFF5F54B  ; XREF OUT: 0xFFF5F54B:loc_FFF5F54B
  FFF5F544  7501FB            cmp     #-5, r1
  FFF5F547  1C                bne.s   loc_FFF5F54B  ; XREF OUT: 0xFFF5F54B:loc_FFF5F54B
  FFF5F548  FB16F8            mov.l   #-8, r1
loc_FFF5F54B:
  ; XREF IN: 0xFFF5F543(Code_Near_Jump), 0xFFF5F547(Code_Near_Jump)
  FFF5F54B  3F660E            rtsd    #38h, r6-r6
