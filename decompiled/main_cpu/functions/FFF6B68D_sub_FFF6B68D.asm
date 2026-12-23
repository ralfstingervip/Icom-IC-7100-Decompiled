; ============================================================================
; Function: sub_FFF6B68D
; Address:  0xFFF6B68D - 0xFFF6B6E0 (size=83 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2BB89 (sub_FFF2B8AD) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF6B793 (sub_FFF6B793) [Code_Near_Call]
;   -> 0xFFF6B488 (sub_FFF6B488) [Code_Near_Call]
;   -> 0xFFF6B630 (sub_FFF6B630) [Code_Near_Call]
;   -> 0xFFF5EB40 (sub_FFF5EB40) [Code_Near_Call]
; ============================================================================

sub_FFF6B68D:
  ; XREF IN: 0xFFF2BB89(Code_Near_Call)
  FFF6B68D  6E67              pushm   r6-r7
  FFF6B68F  FB4210210000      mov.l   #byte_2110, r4  ; XREF OUT: 0x00002110:byte_2110
  FFF6B695  EC45              mov.l   [r4], r5
  FFF6B697  EF17              mov.l   r1, r7
  FFF6B699  EF26              mov.l   r2, r6
  FFF6B69B  6105              cmp     #0, r5
  FFF6B69D  2B40              ble.b   loc_FFF6B6DD  ; XREF OUT: 0xFFF6B6DD:loc_FFF6B6DD
  FFF6B69F  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF6B6A5  5845              movu.b  [r4], r5
  FFF6B6A7  755515            cmp     #15h, r5
  FFF6B6AA  2033              beq.b   loc_FFF6B6DD  ; XREF OUT: 0xFFF6B6DD:loc_FFF6B6DD
  FFF6B6AC  FB5284220000      mov.l   #byte_2284, r5  ; XREF OUT: 0x00002284:byte_2284
  FFF6B6B2  F15778            bset    #7, 78h[r5].b
  FFF6B6B5  6601              mov.l   #0, r1
  FFF6B6B7  39DC00            bsr.w   sub_FFF6B793  ; XREF OUT: 0xFFF6B793:sub_FFF6B793
  FFF6B6BA  FB4284220000      mov.l   #byte_2284, r4  ; XREF OUT: 0x00002284:byte_2284
  FFF6B6C0  F14678            bset    #6, 78h[r4].b
  FFF6B6C3  5F66              movu.w  r6, r6
  FFF6B6C5  6A26              shar    #2, r6
  FFF6B6C7  90C7              mov.w   r7, 4[r4]
  FFF6B6C9  90CE              mov.w   r6, 6[r4]
  FFF6B6CB  39BDFD            bsr.w   sub_FFF6B488  ; XREF OUT: 0xFFF6B488:sub_FFF6B488
  FFF6B6CE  EF16              mov.l   r1, r6
  FFF6B6D0  3960FF            bsr.w   sub_FFF6B630  ; XREF OUT: 0xFFF6B630:sub_FFF6B630
  FFF6B6D3  EF12              mov.l   r1, r2
  FFF6B6D5  6603              mov.l   #0, r3
  FFF6B6D7  EF61              mov.l   r6, r1
  FFF6B6D9  056734FF          bsr.a   sub_FFF5EB40  ; XREF OUT: 0xFFF5EB40:sub_FFF5EB40
loc_FFF6B6DD:
  ; XREF IN: 0xFFF6B69D(Code_Near_Jump), 0xFFF6B6AA(Code_Near_Jump)
  FFF6B6DD  3F6702            rtsd    #8, r6-r7
