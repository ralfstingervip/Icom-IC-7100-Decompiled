; ============================================================================
; Function: sub_FFF2B094
; Address:  0xFFF2B094 - 0xFFF2B0F0 (size=92 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF2A7CE (sub_FFF2A711) [Code_Near_Call]
;   <- 0xFFF2B0FB (sub_FFF2B0F0) [Code_Near_Jump]
;   <- 0xFFF2D169 (sub_FFF2D13E) [Code_Near_Call]
;   <- 0xFFF2D1C0 (sub_FFF2D1AC) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF2AF36 (sub_FFF2AF36) [Code_Near_Call]
;   -> 0xFFF299C5 (sub_FFF299C5) [Code_Near_Call]
;   -> 0xFFF2B285 (sub_FFF2B285) [Code_Near_Call]
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Call]
; ============================================================================

sub_FFF2B094:
  ; XREF IN: 0xFFF2A7CE(Code_Near_Call), 0xFFF2B0FB(Code_Near_Jump), 0xFFF2D169(Code_Near_Call), 0xFFF2D1C0(Code_Near_Call)
  FFF2B094  6E67              pushm   r6-r7
  FFF2B096  5B27              movu.b  r2, r7
  FFF2B098  EF16              mov.l   r1, r6
  FFF2B09A  755764            cmp     #64h, r7 ; 'd'
  FFF2B09D  2904              blt.b   loc_FFF2B0A1  ; XREF OUT: 0xFFF2B0A1:loc_FFF2B0A1
  FFF2B09F  6606              mov.l   #0, r6
loc_FFF2B0A1:
  ; XREF IN: 0xFFF2B09D(Code_Near_Jump)
  FFF2B0A1  FB22A6D50000      mov.l   #byte_D5A6, r2  ; XREF OUT: 0x0000D5A6:byte_D5A6
  FFF2B0A7  4427              cmp     [r2], r7
  FFF2B0A9  210E              bne.b   loc_FFF2B0B7  ; XREF OUT: 0xFFF2B0B7:loc_FFF2B0B7
  FFF2B0AB  5B66              movu.b  r6, r6
  FFF2B0AD  FB32A7D50000      mov.l   #byte_D5A7, r3  ; XREF OUT: 0x0000D5A7:byte_D5A7
  FFF2B0B3  4436              cmp     [r3], r6
  FFF2B0B5  2038              beq.b   loc_FFF2B0ED  ; XREF OUT: 0xFFF2B0ED:loc_FFF2B0ED
loc_FFF2B0B7:
  ; XREF IN: 0xFFF2B0A9(Code_Near_Jump)
  FFF2B0B7  FB32A7D50000      mov.l   #byte_D5A7, r3  ; XREF OUT: 0x0000D5A7:byte_D5A7
  FFF2B0BD  C327              mov.b   r7, [r2]
  FFF2B0BF  C336              mov.b   r6, [r3]
  FFF2B0C1  5B61              movu.b  r6, r1
  FFF2B0C3  EF72              mov.l   r7, r2
  FFF2B0C5  3971FE            bsr.w   sub_FFF2AF36  ; XREF OUT: 0xFFF2AF36:sub_FFF2AF36
  FFF2B0C8  6101              cmp     #0, r1
  FFF2B0CA  200F              beq.b   loc_FFF2B0D9  ; XREF OUT: 0xFFF2B0D9:loc_FFF2B0D9
  FFF2B0CC  FB124DD50000      mov.l   #byte_D54D, r1  ; XREF OUT: 0x0000D54D:byte_D54D
  FFF2B0D2  05F3E8FF          bsr.a   sub_FFF299C5  ; XREF OUT: 0xFFF299C5:sub_FFF299C5
  FFF2B0D6  3F6702            rtsd    #8, r6-r7
loc_FFF2B0D9:
  ; XREF IN: 0xFFF2B0CA(Code_Near_Jump)
  FFF2B0D9  5B61              movu.b  r6, r1
  FFF2B0DB  EF72              mov.l   r7, r2
  FFF2B0DD  39A801            bsr.w   sub_FFF2B285  ; XREF OUT: 0xFFF2B285:sub_FFF2B285
  FFF2B0E0  FB224DD50000      mov.l   #byte_D54D, r2  ; XREF OUT: 0x0000D54D:byte_D54D
  FFF2B0E6  754359            mov.l   #59h, r3 ; 'Y'
  FFF2B0E9  05C5C4FE          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
loc_FFF2B0ED:
  ; XREF IN: 0xFFF2B0B5(Code_Near_Jump)
  FFF2B0ED  3F6702            rtsd    #8, r6-r7
