; ============================================================================
; Function: sub_FFF167A1
; Address:  0xFFF167A1 - 0xFFF167D7 (size=54 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF241C6 (sub_FFF241B6) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF145AE (sub_FFF145AE) [Code_Near_Call]
; ============================================================================

sub_FFF167A1:
  ; XREF IN: 0xFFF241C6(Code_Near_Call)
  FFF167A1  7EA6              push.l  r6
  FFF167A3  5B11              movu.b  r1, r1
  FFF167A5  6616              mov.l   #1, r6
  FFF167A7  6131              cmp     #3, r1
  FFF167A9  2A24              bgt.b   loc_FFF167CD  ; XREF OUT: 0xFFF167CD:loc_FFF167CD
  FFF167AB  FB42F9050000      mov.l   #byte_5F9, r4  ; XREF OUT: 0x000005F9:byte_5F9
  FFF167B1  2E0D              bra.b   loc_FFF167BE  ; XREF OUT: 0xFFF167BE:loc_FFF167BE
loc_FFF167B3:
  ; XREF IN: 0xFFF167C0(Code_Near_Jump)
  FFF167B3  FEC145            movu.b  [r1, r4], r5
  FFF167B6  755520            cmp     #20h, r5 ; ' '
  FFF167B9  19                bne.s   loc_FFF167C2  ; XREF OUT: 0xFFF167C2:loc_FFF167C2
  FFF167BA  6011              sub     #1, r1
  FFF167BC  5B11              movu.b  r1, r1
loc_FFF167BE:
  ; XREF IN: 0xFFF167B1(Code_Near_Jump)
  FFF167BE  6101              cmp     #0, r1
  FFF167C0  2AF3              bgt.b   loc_FFF167B3  ; XREF OUT: 0xFFF167B3:loc_FFF167B3
loc_FFF167C2:
  ; XREF IN: 0xFFF167B9(Code_Near_Jump)
  FFF167C2  FB5250050000      mov.l   #byte_550, r5  ; XREF OUT: 0x00000550:byte_550
  FFF167C8  C751AE            mov.b   r1, 0AEh[r5]
  FFF167CB  6606              mov.l   #0, r6
loc_FFF167CD:
  ; XREF IN: 0xFFF167A9(Code_Near_Jump)
  FFF167CD  6611              mov.l   #1, r1
  FFF167CF  39DFDD            bsr.w   sub_FFF145AE  ; XREF OUT: 0xFFF145AE:sub_FFF145AE
  FFF167D2  EF61              mov.l   r6, r1
  FFF167D4  3F6601            rtsd    #4, r6-r6
