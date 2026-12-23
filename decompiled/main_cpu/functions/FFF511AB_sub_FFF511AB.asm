; ============================================================================
; Function: sub_FFF511AB
; Address:  0xFFF511AB - 0xFFF51217 (size=108 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF38998 (sub_FFF38996) [Code_Near_Call]
;   <- 0xFFF389A9 (sub_FFF389A3) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF522D2 (sub_FFF522D2) [Code_Near_Call]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Call]
;   -> 0xFFF5906F (sub_FFF5906F) [Code_Near_Call]
;   -> 0xFFF50945 (sub_FFF50945) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF511AB:
  ; XREF IN: 0xFFF38998(Code_Near_Call), 0xFFF389A9(Code_Near_Call)
  FFF511AB  6E67              pushm   r6-r7
  FFF511AD  5B16              movu.b  r1, r6
  FFF511AF  392311            bsr.w   sub_FFF522D2  ; XREF OUT: 0xFFF522D2:sub_FFF522D2
  FFF511B2  6617              mov.l   #1, r7
  FFF511B4  6101              cmp     #0, r1
  FFF511B6  2112              bne.b   loc_FFF511C8  ; XREF OUT: 0xFFF511C8:loc_FFF511C8
  FFF511B8  6106              cmp     #0, r6
  FFF511BA  2058              beq.b   loc_FFF51212  ; XREF OUT: 0xFFF51212:loc_FFF51212
  FFF511BC  6603              mov.l   #0, r3
  FFF511BE  6612              mov.l   #1, r2
  FFF511C0  6631              mov.l   #3, r1
  FFF511C2  05ECFDFB          bsr.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
  FFF511C6  2E4C              bra.b   loc_FFF51212  ; XREF OUT: 0xFFF51212:loc_FFF51212
loc_FFF511C8:
  ; XREF IN: 0xFFF511B6(Code_Near_Jump)
  FFF511C8  6106              cmp     #0, r6
  FFF511CA  2046              beq.b   loc_FFF51210  ; XREF OUT: 0xFFF51210:loc_FFF51210
  FFF511CC  FB12700D0000      mov.l   #byte_D70, r1  ; XREF OUT: 0x00000D70:byte_D70
  FFF511D2  059D7E00          bsr.a   sub_FFF5906F  ; XREF OUT: 0xFFF5906F:sub_FFF5906F
  FFF511D6  FBF2C40C0000      mov.l   #byte_CC4, r15  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF511DC  58F2              movu.b  [r15], r2
  FFF511DE  FB12040D0000      mov.l   #byte_D04, r1  ; XREF OUT: 0x00000D04:byte_D04
  FFF511E4  C7F2E8            mov.b   r2, 0E8h[r15]
  FFF511E7  395EF7            bsr.w   sub_FFF50945  ; XREF OUT: 0xFFF50945:sub_FFF50945
  FFF511EA  FB12ADEA0000      mov.l   #byte_EAAD, r1  ; XREF OUT: 0x0000EAAD:byte_EAAD
  FFF511F0  FB22700D0000      mov.l   #byte_D70, r2  ; XREF OUT: 0x00000D70:byte_D70
  FFF511F6  75433F            mov.l   #3Fh, r3 ; '?'
  FFF511F9  7F8F              smovf
  FFF511FB  FBF2C40C0000      mov.l   #byte_CC4, r15  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF51201  F9F40801          mov.b   #1, 8[r15]
  FFF51205  F9F4EB00          mov.b   #0, 0EBh[r15]
  FFF51209  7541A9            mov.l   #-57h, r1
  FFF5120C  05E1AEFE          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
loc_FFF51210:
  ; XREF IN: 0xFFF511CA(Code_Near_Jump)
  FFF51210  6607              mov.l   #0, r7
loc_FFF51212:
  ; XREF IN: 0xFFF511BA(Code_Near_Jump), 0xFFF511C6(Code_Near_Jump)
  FFF51212  EF71              mov.l   r7, r1
  FFF51214  3F6702            rtsd    #8, r6-r7
